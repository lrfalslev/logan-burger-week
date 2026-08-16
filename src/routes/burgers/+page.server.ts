import type { PageServerLoad } from './$types';

type RestaurantRow = {
	restaurant_name: string;
	address: string;
	logo: string;
	burger_name: string;
	description: string;
	photo: string;
};

export const load: PageServerLoad = async ({ platform }) => {
	const result = await platform?.env.DB
		.prepare(`
			SELECT
				r.name AS restaurant_name,
				r.address,
				r.logo,
				b.name AS burger_name,
				b.description,
				b.photo
			FROM restaurants r
			JOIN burgers b ON b.restaurantId = r.id
			JOIN events e ON e.id = b.eventId
			WHERE e.year = ?
		`)
		.bind(2026)
		.all<RestaurantRow>();

	return {
		restaurants: result.results
	};
};
