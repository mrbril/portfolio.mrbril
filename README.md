# mrbril_portfolio



# Portfolio OS

A high-performance, App-like portfolio experience built with Flutter Web. 
This project defies the "standard scrolling website" trend by implementing a
window-based Desktop environment for browsers, fully optimized for both ultra-wide
monitors and mobile devices.



## System Architecture

###  Entrance (Hybrid Core)
   Lightweight Landing: A vanilla `index.html` + `CSS` hero page for instant LCP 
   (Largest Contentful Paint) and SEO indexing.
   The "Boot" Sequence: A smooth transition from the landing page into the 
   Flutter-driven OS environment.

### OS Experience (Desktop View)
 1.   Multi-Window Management: Open, minimize, and switch between multiple "apps" 
   simultaneously using a custom Z-index stack.
 2.   Acrylic Sidebar: A persistent, glassmorphic navigation hub for 
        quick access to system modules.
 3. Functional Taskbar: Tracks active windows and system status (Clock, Network, Theme).

###  The Mobile Shell
   Adaptive UI: Automatically transforms from a Desktop Window Manager into a
   Native Mobile App interface.
   Gesture Navigation: Swipe-to-dismiss windows and bottom-sheet 
   menus for a tactile smartphone feel.



##  Built-in "Apps"

### The Terminal (`sys.terminal`)
A fully functional command-line interface for power users.
   Commands: `ls` (list projects), `cat about.txt`, `contact --send`, and `clear`.
   Easter Eggs: Secret commands hidden within the terminal for curious developers.

###  Works & Projects (`sys.explorer`)
An interactive gallery of my professional contributions:
   PastPro: Deep dive into the exam preparation platform architecture.
   BCode Academy: Overview of curriculum development and technical training.
   SAE Systems: Showcasing specific engineering and software solutions.

### Background (`sys.info`)
   Experience: A timeline-based view of professional growth and teaching.
   Tech Stack: Visualized proficiency in Dart/Flutter, Node.js, and UI/UX Design.



## Tech Stack

   Framework: Flutter Web (Stable)
   State Management: Provider  (Handling window focus and lifecycle)
   Animations: `flutter_animate` & Implicit Animations for window snapping.
   Hosting: [Vercel / Netlify / Firebase Hosting]
   Styles: Custom Glassmorphism & Material 3 design tokens.



## Getting Started

1.  Clone the repo:
    ```bash
    git clone https://github.com/your-username/portfolio-os.git
    ```
2.  Install dependencies:
    ```bash
    flutter pub get
    ```
3.  Run the web server:
    ```bash
    flutter run -d chrome --web-renderer canvaskit
    ```



##  Personalization Note
> This portfolio is built to be login-free. 
> All "User Data" is locally handled via the session to ensure a seamless, 
> high-speed exploration of my work without the friction of authentication.



Built with ❤️ and a lot of Dart.
