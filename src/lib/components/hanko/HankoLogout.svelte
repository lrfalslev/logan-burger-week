<script context="module" lang="ts">
    import { goto, invalidateAll } from "$app/navigation";
    import { page } from "$app/state";
    import { PUBLIC_HANKO_API_URL } from '$env/static/public';

    export async function logout() {
        const { Hanko } = await import("@teamhanko/hanko-elements"); //defer import to ensure client-only execution
        const hanko = new Hanko(PUBLIC_HANKO_API_URL);

        await hanko.logout().catch(console.error);
        await invalidateAll();
        goto(page.url.pathname);
    }
</script>