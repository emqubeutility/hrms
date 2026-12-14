import React, { useEffect } from 'react';
import { useRouter } from 'next/router';

/** Document expiry is now a tab of Documents; this keeps old links and bookmarks working. */
export default function DocumentExpiryRedirect() {
  const router = useRouter();
  useEffect(() => {
    router.replace('/documents?tab=expiring');
  }, [router]);
  return null;
}
