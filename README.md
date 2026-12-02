# Responsive Flutter Portfolio Application & Website

Thank you for visiting my portfolio website repository. This Flutter-based website serves as a showcase of my skills, projects, certifications, and ways to get in touch with me. The website is designed with a strong focus on responsiveness, ensuring that it looks and works flawlessly across a range of devices, from large desktop screens to compact Android devices.

## Live Demo

You can explore the live version of the website [Click to see live demo](https://iamthahir.github.io/Portfolio/#/).

## Screenshots

<img src="assets/images/showcase.png" alt="Flutter Portfolio running on desktop, tablet and mobile">

## Table of Contents

- [Key Features](#key-features)
- [Technologies and Packages Used](#technologies-and-packages-used)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [CI/CD](#cicd)
- [Usage Guide](#usage-guide)
- [Contributions](#contributions)
- [Contact Me](#contact-me)
- [License](#license)

## Key Features

- **Responsive Design:** The portfolio website is meticulously designed to provide a consistent and visually pleasing experience across a wide variety of devices. Whether you're accessing the website on a large desktop screen, a laptop, a tablet, or a small Android smartphone, the layout and content will adapt gracefully to ensure optimal usability.

- **Project Showcase:** The heart of the portfolio lies in its project showcase. Each project is presented with a captivating card that provides a glimpse of the project's essence. Visitors have the option to click on these cards to delve deeper into the details of each project. Furthermore, a direct link to the corresponding GitHub repository allows visitors to explore the codebase and gain a comprehensive understanding of the project's technical aspects.

- **Certifications and Achievements:** I believe in continuous learning and growth, which is why the portfolio features a dedicated section showcasing my certifications and achievements. This provides insight into my professional journey, highlighting the skills and expertise I've acquired along the way.

- **Contact and Interaction:** To facilitate easy communication, the portfolio provides multiple avenues to get in touch with me. The side drawer lists my phone number, email address, LinkedIn and GitHub, and the site links directly to WhatsApp, LinkedIn, GitHub and Instagram. Whether you're a potential collaborator, an employer, or just someone interested in connecting, I'm always open to meaningful conversations.

- **Elegant UI and Animations:** The user interface of the portfolio is thoughtfully designed to not only be functional but also visually appealing. Subtle animations are integrated throughout the website to create an engaging and delightful browsing experience. These animations are carefully balanced to enhance user engagement without overwhelming the content.

## Technologies and Packages Used

The portfolio website is built using Flutter, a powerful open-source UI software development toolkit. The following packages were utilized to enhance various aspects of the website:

- [google_fonts](https://pub.dev/packages/google_fonts): Incorporates visually appealing and readable fonts from the Google Fonts library into the website.
- [flutter_svg](https://pub.dev/packages/flutter_svg): Enables the seamless integration and rendering of SVG images, ensuring high-quality graphics across all devices.
- [photo_view](https://pub.dev/packages/photo_view): Provides an elegant and user-friendly image viewer for an enhanced visual experience.
- [url_launcher](https://pub.dev/packages/url_launcher): Enables easy integration with external links, allowing visitors to quickly navigate to external resources.
- [font_awesome_flutter](https://pub.dev/packages/font_awesome_flutter): Introduces a wide variety of customizable icons from the FontAwesome library, enhancing the visual representation of the website's features.

No state-management package is needed: the only state (card hover effects and section navigation) is handled with plain `StatefulWidget`s.

## Project Structure

The code is organised **feature-first**: each section of the site has its own folder under `lib/features/`, and shared code lives in `lib/core/`.

```
lib/
├── main.dart       # entry point
├── app.dart        # MaterialApp, theme, section order
├── core/           # shared constants, theme, utils and widgets
└── features/       # splash, home, intro, about, projects, certifications, profile
```

Content such as projects, certificates, skills and the bio is kept in each feature's `<feature>_data.dart` file, so you can update it without touching any UI code. See [ARCHITECTURE.md](ARCHITECTURE.md) for details and for how to add a new section.

## Getting Started

To explore and interact with the portfolio website on your local machine, follow these steps:

1. **Clone the Repository:**
   ```bash
   git clone https://github.com/iamthahir/iamthahir.github.io.git
   cd iamthahir.github.io
   ```
2. **Install Dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the Application:**
   ```bash
   flutter run -d chrome
   ```
4. **Build for the Web (optional):**
   ```bash
   flutter build web --release
   ```

## CI/CD

The app is checked and deployed automatically with **GitHub Actions**. Both workflows live in `.github/workflows/`.

| Workflow | File | Runs when | What it does |
|---|---|---|---|
| **CI** | `ci.yml` | A push to `main`, or a pull request into `main` | Installs dependencies, runs `flutter analyze` and `flutter test`, and builds the web app to make sure nothing is broken. |
| **Deploy to GitHub Pages** | `deploy.yml` | A push to `main`, or a manual run from the Actions tab | Runs the same checks, builds the web app, and publishes `build/web` to GitHub Pages. |

```
push / pull request ──► flutter pub get ──► analyze ──► test ──► build web
                                                                   │
                                          (deploy.yml, main only)  ▼
                                                     upload to GitHub Pages ──► live site
```

### One-time setup

1. Push the repository to GitHub.
2. Open **Settings → Pages** and set **Source** to **GitHub Actions**.
3. Push to `main`. The site will be published at `https://<your-username>.github.io/`.

### Day-to-day workflow

1. Create a branch, make your changes and run the same checks locally:
   ```bash
   flutter analyze
   flutter test
   flutter build web --release
   ```
2. Open a pull request into `main`. The **CI** workflow runs and shows a ✅ or ❌ on the pull request.
3. Merge when CI passes. **Deploy to GitHub Pages** then builds and publishes the new version automatically, usually within a few minutes.
4. To redeploy without a code change, open **Actions → Deploy to GitHub Pages → Run workflow**.

### Notes

- **Base path:** the site is built with `--base-href "/"`, which suits a user site such as `iamthahir.github.io`. If you deploy to a project repository instead (for example `github.com/<user>/Portfolio`), change it to `--base-href "/Portfolio/"` in `deploy.yml`.
- **Page refreshes:** the workflow copies `index.html` to `404.html`, so refreshing the page or opening a deep link still loads the app.
- **Warnings don't block deploys:** analysis runs with `--no-fatal-infos --no-fatal-warnings`, so only real errors and failing tests stop a deployment.
- **Checking a run:** open the **Actions** tab, click a run and expand a step to see its logs.

## Usage Guide

Once the website is up and running, you'll find a range of sections to explore:

- **Home:** The landing page welcomes visitors with an overview of the website's contents and purpose, plus a button to download my CV.
- **About me:** A short introduction to who I am and what I work on.
- **Projects:** Navigate through my various projects, each displayed as an interactive card. Clicking on a card opens a zoomable screenshot, and each card links directly to its GitHub repository.
- **Certifications:** Explore my certifications, gaining insight into my professional development journey.
- **Contact:** Open the side menu for my contact details and skills, or use the WhatsApp button and social media links.


## Contributions

I welcome contributions and suggestions from the community! If you come across any issues, have ideas for improvements, or wish to contribute in any way, feel free to open an issue or submit a pull request. Let's collaborate to make this portfolio even better!

## Contact Me

Your feedback and thoughts are highly valued. Feel free to connect with me through:

- **Email:** thahirac8@gmail.com
- **LinkedIn:** [Muhammed Thahir A C](https://www.linkedin.com/in/thahir-muhammed)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

### Designed and developed with ❤️ by [Muhammed Thahir A C](https://www.linkedin.com/in/thahir-muhammed/).
