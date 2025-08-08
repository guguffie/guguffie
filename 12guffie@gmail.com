- 👋 Hi, I’m @guguffie
- 👀 I’m interested in ...
- 🌱 I’m currently learning ...
- 💞️ I’m looking to collaborate on ...
- 📫 How to reach me ...

<!---
guguffie/guguffie is a ✨ special ✨ repository because its `README.md` (this file) appears on your GitHub profile.
You can click the Preview link to take a look at your changes.
--->// Octokit.js
// https://github.com/octokit/core.js#readme
const octokit = new Octokit({
  auth: 'YOUR-TOKEN'
})

await octokit.request('POST /orgs/{org}/personal-access-token-requests', {
  org: 'ORG',
  pat_request_ids: [
    42,
    73
  ],
  action: 'deny',
  reason: 'Access is too broad.',
  headers: {
    'X-GitHub-Api-Version': '2022-11-28'
  }
})