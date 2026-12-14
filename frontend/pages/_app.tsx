import type { AppProps } from 'next/app';
import { AuthProvider } from '../lib/auth';
import Layout from '../components/Layout';
import { BrandingProvider } from '../lib/branding';
import { BranchProvider, useBranch } from '../lib/branch';
import { ToastProvider } from '../lib/toast';
import '../styles/globals.css';
import '../styles/theme.css';
import '../styles/employee-profile.css';
import '../styles/attendance-mark.css';
import '../styles/attendance-my.css';
import '../styles/my-profile.css';
import '../styles/employees.css';
import '../styles/login.css';
import '@pglejzer/datepicker-ui/index.css';
import '../styles/date-picker.css';

/** Remounts the page when the branch changes, so its data reloads for the new branch. */
function PageForBranch({ Component, pageProps }: Pick<AppProps, 'Component' | 'pageProps'>) {
  const { version } = useBranch();
  return <Component key={version} {...pageProps} />;
}

function MyApp({ Component, pageProps }: AppProps) {
  return (
    <BrandingProvider>
      <ToastProvider>
        <AuthProvider>
          <BranchProvider>
            <Layout>
              <PageForBranch Component={Component} pageProps={pageProps} />
            </Layout>
          </BranchProvider>
        </AuthProvider>
      </ToastProvider>
    </BrandingProvider>
  );
}

export default MyApp;
