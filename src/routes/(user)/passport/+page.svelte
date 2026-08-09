<script lang="ts">
  import { page } from "$app/state";
</script>

<p>
  User Passport
</p>

{#if page.data.user}
<p>
  {page.data.user.id} : {page.data.user.role}
</p>
{:else}
<p>
  No User
</p>
{/if}
