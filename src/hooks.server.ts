import { error, redirect, type Handle } from "@sveltejs/kit";
import { type User, UserRole } from '$lib/types/user';
import { PUBLIC_HANKO_API_URL } from '$env/static/public';

export const handle: Handle = async ({ event, resolve }) => {
    const hankoToken = event.cookies.get("hanko");
	const routeId = event.route.id;
    
    //Not valid route, return default 404
    if (!routeId)
		return resolve(event);

    if (hankoToken) {
        try {
            const res = await fetch(`${PUBLIC_HANKO_API_URL}/sessions/validate`, {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({ session_token: hankoToken })
            });

            if (res.ok) {
                const verifiedResponse = await res.json();
                if (verifiedResponse.is_valid && verifiedResponse.claims.subject) {
                    const hankoId = verifiedResponse.claims.subject;
                    //TODO: replace with db get/create
                    const user: User = {
                        id: "local-uuid-123-abc",
                        role: UserRole.User
                    };
                    event.locals.user = user;
                }
            }
        } catch (err) {
            console.error("Hanko session validation failed", err);
        }
    }

    const user = event.locals.user;

    if (routeId.startsWith('/(user)')) {
		if (!user) {
            throw redirect(303, `/login?redirectTo=${encodeURIComponent(event.url.pathname)}`);
		}
	}
    if (routeId.startsWith('/(host)')) {
		if (!user || (user.role != UserRole.Admin && user.role != UserRole.Host)) {
            throw redirect(303, `/`);
		}
	}

    if (routeId.startsWith('/(admin)/')) {
		if (!user || user.role != UserRole.Admin) {
            throw redirect(303, `/`);
		}
	}

    return resolve(event);
};