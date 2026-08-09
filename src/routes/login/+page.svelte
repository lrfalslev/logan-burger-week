<script>
    import HankoAuth from "$lib/components/hanko/HankoAuth.svelte";
    import { logout } from "$lib/components/hanko/HankoLogout.svelte";
    import { Button } from "$lib/components/ui/button";
    import { page } from "$app/state";
    import { UserRole } from "$lib/types/user";
</script>

<main class="flex flex-1 items-center justify-center overflow-y-auto py-8">
    <div class="w-full max-w-sm px-6">
        <div class="bg-secondary rounded-lg shadow-md p-6 text-center">
            {#if page.data.user}
                <h2 class="text-lg font-semibold mb-2 text-yellow-500">
                    Welcome Back
                </h2>
                <p class="mb-6">
                    {#if page.data.user.role === UserRole.User}
                        You're logged in.
                    {:else}
                        You're logged in as <span class="font-bold tracking-tighter">{page.data.user.role}.</span>
                    {/if}
                </p>
                <Button variant="outline" class="w-full justify-center cursor-pointer" onclick={logout}>
                    <span>Logout</span>
                </Button>
            {:else}
                <HankoAuth />
            {/if}
        </div>
    </div>
</main>