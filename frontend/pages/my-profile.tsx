import { useEffect } from 'react';
import { useRouter } from 'next/router';
import { useAuth } from '../lib/auth';

/** "My profile" in the menu: sends the signed-in user to their own employee profile. */
export default function MyProfilePage() {
  const router = useRouter();
  const { isLoading, user } = useAuth();
  const employeeId = user?.employeeId ?? null;

  useEffect(() => {
    if (!isLoading && employeeId) router.replace(`/employee-profile/${employeeId}`);
  }, [isLoading, employeeId, router]);

  if (isLoading || employeeId) {
    return <p className="p-6 text-sm text-gray-500">Opening your profile…</p>;
  }

  return (
    <div className="p-6">
      <h1 className="text-lg font-semibold text-gray-900">My profile</h1>
      <p className="mt-2 text-sm text-gray-600">
        Your account is not linked to an employee record, so there is no profile to show.
      </p>
    </div>
  );
}
