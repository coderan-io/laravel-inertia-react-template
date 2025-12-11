import { IGlobalState } from './IGlobalState';

declare module '@inertiajs/core' {

    // @ts-expect-error We expect the duplicate identifier error, since we
    // intentionally want to override it
    type PageProps = IGlobalState;
}
