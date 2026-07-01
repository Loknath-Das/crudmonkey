export const profile = {
  name: "Loknath",
  title: "DevOps Engineer",
  location: "India",
  tagline:
    "Hi, I'm Loknath, a DevOps Engineer. I build and run cloud infrastructure, with focus on security, realibility, and cost optimization and I'm digging deeper into backend, AI and distributed systems.",
  email: "loknathdas183@gmail.com",
  social: [
    { label: "GitHub", href: "https://github.com/Loknath-Das", icon: "github" },
    { label: "LinkedIn", href: "https://linkedin.com/in/loknath-das", icon: "linkedin" },
    { label: "X", href: "https://x.com/loknathdas183", icon: "x" },
  ],
};

export const skills = [
  { category: "Languages", items: ["Python", "Bash",] },
  { category: "Infra", items: ["Terraform", "Docker", "Kubernetes", "Azure", "AWS"] },
  { category: "Observability", items: ["Prometheus", "Grafana", "OpenTelemetry"] },
  { category: "CI/CD", items: ["GitHub Actions"] },
];

export const projects = [
  {
    name: "crudmonkey.in",
    desc: "This site is an Astro web/blog running on Azure.",
    tags: ["Astro", "Terraform", "Azure"],
    href: "https://github.com/",
  },
];
