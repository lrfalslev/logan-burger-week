export enum UserRole {
    Admin = 'admin',
    User = 'user',
    Host = 'host',
}

export type User = {
    id: string;
    role: UserRole;
}