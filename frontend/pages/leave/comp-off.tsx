import { useEffect } from 'react';
import { useRouter } from 'next/router';

/** My comp off was removed (the balance is on My leave); this keeps saved links working. */
export default function MyCompOffPage() {
  const router = useRouter();
  useEffect(() => { router.replace('/leave/my'); }, [router]);
  return null;
}
