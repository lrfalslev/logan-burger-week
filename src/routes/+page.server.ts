import type { PageServerLoad } from './$types';

type EventRow = {
    id: number;
    year: number;
    start_date: string;
    end_date: string;
    is_draft: boolean;
};

export const load: PageServerLoad = async ({ platform }) => {
    const result = await platform?.env.DB
        .prepare(`
            SELECT
                id,
                year,
                startDate,
                endDate,
                isDraft
            FROM events
        `)
        .all<EventRow>();

    return {
        events: result.results
    };
};
