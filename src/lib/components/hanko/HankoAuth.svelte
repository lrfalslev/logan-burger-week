<script lang="ts">
    import { onMount } from "svelte";
    import { goto, invalidateAll } from "$app/navigation";
    import { page } from "$app/state";
    import { register } from "@teamhanko/hanko-elements";
    import { PUBLIC_HANKO_API_URL } from '$env/static/public';

    const redirectAfterLogin = async () => {
        const redirectTo = page.url.searchParams.get("redirectTo") || "/";
        await invalidateAll();
        goto(redirectTo);
    };

    onMount(async () => {
        register(PUBLIC_HANKO_API_URL).catch((error) => {
            console.log(error);
        });
    });
</script>

<hanko-login on:onSessionCreated={redirectAfterLogin}></hanko-login>
