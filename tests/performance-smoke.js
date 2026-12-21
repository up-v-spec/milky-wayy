import http from 'k6/http';
import { check, sleep } from 'k6';

export const options = {
  vus: 10,
  duration: '30s',
  thresholds: {
    http_req_failed: ['rate<0.01'],
    http_req_duration: ['p(95)<2000'],
  },
};

const baseUrl = __ENV.BASE_URL || 'https://up-v-spec.github.io/milky-wayy/';

export default function () {
  const response = http.get(baseUrl, { tags: { name: 'milky-way-homepage' } });
  check(response, {
    'homepage returns HTTP 200': (r) => r.status === 200,
    'homepage contains MILKY WAY title': (r) => String(r.body).includes('MILKY WAY'),
    'homepage includes emerald design system': (r) => String(r.body).includes('--emerald:#10b981'),
  });
  sleep(1);
}
