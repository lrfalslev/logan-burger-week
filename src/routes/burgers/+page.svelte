
<script lang="ts">
	import type { PageData } from './$types';
    import Card, { type BurgerCardProps } from "./components/Card.svelte";
	export let data: PageData;

    let burgerProps: BurgerCardProps[] = [];
    data.restaurants.forEach(restaurant => {
        burgerProps.push({
            restaurantName: restaurant.restaurant_name,
            restaurantLocation: restaurant.address,
            burgerName: restaurant.burger_name,
            burgerDescription: restaurant.description,
            address: restaurant.address,
            imageUrl: "https://placehold.co/400"
        })
    });
</script>

<div class="h-full overflow-y-auto p-3 md:pb-8">
    <div class="text-center mb-8">
        <h1 class="text-4xl md:text-5xl font-extrabold text-yellow-500 tracking-tight">
            Meet the Burgers
        </h1>
        <div class="h-1 w-24 bg-yellow-500 mx-auto rounded-full"></div>
        <p class="mt-4 text-lg md:text-xl max-w-2xl mx-auto">
            Each restaurant is serving up something bold, juicy, and unforgettable.  
            Explore the lineup and plan your week.
        </p>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 justify-items-center">
        {#each burgerProps as burgerProp}
            <Card props={burgerProp}/>
        {/each}
    </div>
</div>