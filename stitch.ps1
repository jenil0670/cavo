$workspace = "c:\Users\Admin\Desktop\CAVO"

# Define the unified header
$unifiedHeader = @"
<!-- TopNavBar -->
<header class="fixed top-0 left-0 w-full z-50 bg-surface/80 backdrop-blur-md border-b border-outline-variant/30 shadow-md">
  <nav class="flex justify-between items-center w-full px-margin-mobile md:px-margin-desktop py-4 max-w-container-max mx-auto">
    <!-- Logo & Title -->
    <a href="index.html" class="flex items-center gap-4 hover:opacity-90 transition-opacity">
      <img alt="CAVO Logo" class="h-10 w-auto" src="https://lh3.googleusercontent.com/aida-public/AB6AXuAlp0OfivAEqCzjQCDed0MuTFq9MF_4Lq3URvCGIyrvCjPWgrMnAtqTihfnvlcWuDFfB-1kSiUncfdKjY3lZ1pp2p3yXiXrhE4gwMtg75nxczyNUI_UuQwIiN-xcyKfv8j8QZWFCCCzInhCy84G-Sluu5sPJrxZ9KCryXj6iGrfQZoGbm4tsE9jTtnQ2z5cK2QI9hKV33E4sc8gVma1daKDpVKOmN15EAbgu-yNZ4BG69osUgap5pKD2iYGrN5dPHkPF_g"/>
      <span class="font-display-lg text-display-lg text-primary-container tracking-tighter hidden sm:block">CAVO</span>
    </a>
    
    <!-- Desktop Links -->
    <div class="hidden md:flex items-center gap-8">
      <a id="nav-home" class="text-on-surface-variant hover:text-primary transition-colors duration-300 text-label-sm font-label-sm uppercase tracking-widest" href="index.html">Home</a>
      <a id="nav-story" class="text-on-surface-variant hover:text-primary transition-colors duration-300 text-label-sm font-label-sm uppercase tracking-widest" href="story.html">Story</a>
      <a id="nav-menu" class="text-on-surface-variant hover:text-primary transition-colors duration-300 text-label-sm font-label-sm uppercase tracking-widest" href="menu.html">Menu</a>
      <a id="nav-location" class="text-on-surface-variant hover:text-primary transition-colors duration-300 text-label-sm font-label-sm uppercase tracking-widest" href="location.html">Location</a>
      <a id="nav-events" class="text-on-surface-variant hover:text-primary transition-colors duration-300 text-label-sm font-label-sm uppercase tracking-widest" href="events.html">Events</a>
      <a id="nav-contact" class="text-on-surface-variant hover:text-primary transition-colors duration-300 text-label-sm font-label-sm uppercase tracking-widest" href="contact.html">Contact</a>
    </div>
    
    <!-- CTA Button & Hamburger -->
    <div class="flex items-center gap-4">
      <a href="contact.html" class="hidden sm:inline-block bg-primary text-on-primary px-6 py-2 font-headline-md text-label-sm uppercase tracking-widest hover:bg-primary-container transition-all active:scale-95 duration-150 rounded-sm">
        Book Now
      </a>
      <button id="mobile-menu-toggle" class="md:hidden text-primary focus:outline-none p-2" aria-label="Toggle Menu">
        <span class="material-symbols-outlined text-3xl">menu</span>
      </button>
    </div>
  </nav>
</header>

<!-- Mobile Menu Overlay -->
<div id="mobile-menu" class="fixed inset-0 z-[60] bg-surface/98 backdrop-blur-lg flex flex-col items-center justify-center gap-8 translate-x-full transition-transform duration-300 md:hidden">
  <!-- Close Button -->
  <button id="mobile-menu-close" class="absolute top-6 right-6 text-primary p-2" aria-label="Close Menu">
    <span class="material-symbols-outlined text-3xl">close</span>
  </button>
  <!-- Logo -->
  <div class="font-display-lg text-display-lg text-primary-container tracking-tighter mb-4">CAVO</div>
  <!-- Links -->
  <a id="mob-nav-home" class="text-on-surface-variant hover:text-primary transition-colors text-2xl uppercase tracking-widest font-label-sm" href="index.html">Home</a>
  <a id="mob-nav-story" class="text-on-surface-variant hover:text-primary transition-colors text-2xl uppercase tracking-widest font-label-sm" href="story.html">Story</a>
  <a id="mob-nav-menu" class="text-on-surface-variant hover:text-primary transition-colors text-2xl uppercase tracking-widest font-label-sm" href="menu.html">Menu</a>
  <a id="mob-nav-location" class="text-on-surface-variant hover:text-primary transition-colors text-2xl uppercase tracking-widest font-label-sm" href="location.html">Location</a>
  <a id="mob-nav-events" class="text-on-surface-variant hover:text-primary transition-colors text-2xl uppercase tracking-widest font-label-sm" href="events.html">Events</a>
  <a id="mob-nav-contact" class="text-on-surface-variant hover:text-primary transition-colors text-2xl uppercase tracking-widest font-label-sm" href="contact.html">Contact</a>
  <!-- CTA Button -->
  <a href="contact.html" class="mt-4 bg-primary text-on-primary px-8 py-3 font-headline-md text-label-sm uppercase tracking-widest hover:bg-primary-container transition-all active:scale-95 duration-150 rounded-sm">
    Book Now
  </a>
</div>
"@

# Define the unified footer
$unifiedFooter = @"
<footer class="bg-surface-container-lowest full-width py-12 border-t border-outline-variant/50 relative z-10">
  <div class="grid grid-cols-1 md:grid-cols-3 gap-gutter px-margin-mobile md:px-margin-desktop max-w-container-max mx-auto">
    <!-- Logo & Info -->
    <div class="space-y-6">
      <div class="flex items-center gap-4">
        <img alt="CAVO Logo Footer" class="h-12 w-auto grayscale brightness-150" src="https://lh3.googleusercontent.com/aida-public/AB6AXuC9_oZHVXk1XYLMXPWQDoXog67C3M0LzaqiG3LG0BOQHevJwev34u8Mj1orz0s35RH5U8bUTNKHyR30ckSJs7yFWACbTLFNb_e2WB6tqcgIb6HIQRS9-EJYTI8XNc1g2YtcTzXrawbdaVFhSwd7MaMFBblSuVaONI--QIIl8_V2umWEFuKzNqbmarkO8vmc8Wt9M4PbKF32wzzt6zpEYeqzOSOAR4TnLvM6b8jF00dCxvUEU0hHt6r0QOA5RbGOE0vLB4o"/>
        <span class="font-display-lg text-headline-lg text-primary-container">CAVO</span>
      </div>
      <p class="text-label-sm font-label-sm text-on-tertiary-fixed-variant">
        URBAN TRIBE CAFE<br/>
        42 Primal Way, Urban District<br/>
        Neo Lagos, 101233
      </p>
    </div>
    
    <!-- Quick Links -->
    <div class="flex flex-col gap-4">
      <h4 class="font-headline-md text-headline-md uppercase text-secondary">The Journey</h4>
      <nav class="flex flex-col gap-2">
        <a class="text-on-tertiary-fixed-variant hover:text-primary transition-colors text-body-md" href="index.html">Home</a>
        <a class="text-on-tertiary-fixed-variant hover:text-primary transition-colors text-body-md" href="story.html">Story</a>
        <a class="text-on-tertiary-fixed-variant hover:text-primary transition-colors text-body-md" href="menu.html">Menu</a>
        <a class="text-on-tertiary-fixed-variant hover:text-primary transition-colors text-body-md" href="location.html">Location</a>
        <a class="text-on-tertiary-fixed-variant hover:text-primary transition-colors text-body-md" href="events.html">Events</a>
        <a class="text-on-tertiary-fixed-variant hover:text-primary transition-colors text-body-md" href="contact.html">Contact</a>
      </nav>
    </div>
    
    <!-- Mailing List & Socials -->
    <div class="space-y-6">
      <h4 class="font-headline-md text-headline-md uppercase text-secondary">Stay Tuned</h4>
      <div class="relative">
        <input class="w-full bg-transparent border-b border-secondary/50 py-3 text-label-sm font-label-sm uppercase placeholder:text-on-surface-variant/40 focus:outline-none focus:border-primary transition-colors" placeholder="JOIN THE MAILING LIST" type="email"/>
        <button class="absolute right-0 bottom-3" aria-label="Subscribe">
          <span class="material-symbols-outlined text-primary">arrow_forward</span>
        </button>
      </div>
      <div class="flex gap-4">
        <a class="w-10 h-10 flex items-center justify-center rim-light hover:scale-110 duration-200 transition-all rounded-sm" href="#" aria-label="Instagram">
          <img alt="Instagram" class="w-5 h-5 invert opacity-50" src="https://lh3.googleusercontent.com/aida-public/AB6AXuDKhldtlXfoHldi10kA3MnyoHLc5cxeBXxa1h7Gu3bEK1jsqURt9mOuedwybXHlOqdN_E37KeUZZgmKTZnNeI6uBNulrexVHapRoE6glaZ-tpFJLHj1KDUJn9K3Z2NJlp2VT5a3cFGScZ8W5K5WxJHlI29RNr6kxaI-CINE0crebz104PFOsrPkya3pb75iUQ0juJrbvDeu1iJaNrJ4uWu4QAX8rAOwE0Hzlta-2jaaEgghoNdIVA4fhA"/>
        </a>
        <a class="w-10 h-10 flex items-center justify-center rim-light hover:scale-110 duration-200 transition-all rounded-sm" href="#" aria-label="Facebook">
          <img alt="Facebook" class="w-5 h-5 invert opacity-50" src="https://lh3.googleusercontent.com/aida-public/AB6AXuD5mXCxTeuPo8Mxq2NLslQrzqXGs7h-QYowPAAF5EonrqEKn1MAQJoPoH6ZewOLUdarK6XnhgHr07otjENhXNJKVGRWawo7ycFoqX44m9jVOB7quwMFvYznvZhgzCxBimbKhK4hgJduGcP-wo5_NPOCEjXKxId1Hw1rkcrBC1RBYmODFF5OxfYLhzN2ZWxajeNT5vix3PAuWg4TboRHni9fqP-Z_ByUiuO0zdlDSYNZ4Vs-7EJm2S7iZA"/>
        </a>
        <a class="w-10 h-10 flex items-center justify-center rim-light hover:scale-110 duration-200 transition-all rounded-sm" href="#" aria-label="Twitter">
          <img alt="Twitter" class="w-5 h-5 invert opacity-50" src="https://lh3.googleusercontent.com/aida-public/AB6AXuD0amGAFtLgnnUfANyltqEOr9APsL8O5ddOJbwhsD_-so8jnyMsRNfIhH2zQXeyVwBvMv28-kxp_Bl4pAbfDgh0iyCkO2G5qfXAJ7Ta3omzA_V3Vvzynk4VLJwJjtgXHZbrNjEiCPiLP4x-z9hXiu3P4y5LX8rOUAswRrSA_znYP_hDDHaaLLq9L89-iEQ7Ur1f9b2r0PcToilHh6eKONtYpXQeDnmtYljAeq0xbQUnZJWlTgjY7tCxXw"/>
        </a>
      </div>
    </div>
  </div>
  
  <div class="mt-12 pt-8 border-t border-outline-variant/20 px-margin-mobile md:px-margin-desktop max-w-container-max mx-auto flex flex-col md:flex-row justify-between items-center gap-4">
    <span class="text-label-sm font-label-sm text-on-tertiary-fixed-variant">© 2026 CAVO Urban Tribe Cafe. All rights reserved.</span>
    <div class="flex gap-8">
      <a class="text-label-sm font-label-sm text-on-tertiary-fixed-variant hover:text-primary" href="#">Privacy Policy</a>
      <a class="text-label-sm font-label-sm text-on-tertiary-fixed-variant hover:text-primary" href="#">Terms of Service</a>
    </div>
  </div>
</footer>
"@

# Define the mobile navigation handler script
$mobileNavScript = @"
<!-- Mobile Navigation Handler -->
<script>
  document.addEventListener('DOMContentLoaded', () => {
    const toggleBtn = document.getElementById('mobile-menu-toggle');
    const closeBtn = document.getElementById('mobile-menu-close');
    const mobileMenu = document.getElementById('mobile-menu');
    
    if (toggleBtn && closeBtn && mobileMenu) {
      toggleBtn.addEventListener('click', () => {
        mobileMenu.classList.remove('translate-x-full');
        mobileMenu.classList.add('translate-x-0');
      });
      closeBtn.addEventListener('click', () => {
        mobileMenu.classList.add('translate-x-full');
        mobileMenu.classList.remove('translate-x-0');
      });
      // Close menu on link click
      const links = mobileMenu.querySelectorAll('a');
      links.forEach(link => {
        link.addEventListener('click', () => {
          mobileMenu.classList.add('translate-x-full');
          mobileMenu.classList.remove('translate-x-0');
        });
      });
    }
  });
</script>
"@

# Mapping of file source to final destination filename and its page identifier
$pages = @(
    @{ Source = "stitch_cavo_urban_tribe_website/code.html"; Dest = "index.html"; PageId = "home" },
    @{ Source = "stitch_cavo_urban_tribe_website (1)/code.html"; Dest = "story.html"; PageId = "story" },
    @{ Source = "stitch_cavo_urban_tribe_website (2)/code.html"; Dest = "menu.html"; PageId = "menu" },
    @{ Source = "stitch_cavo_urban_tribe_website (3)/code.html"; Dest = "location.html"; PageId = "location" },
    @{ Source = "stitch_cavo_urban_tribe_website (4)/code.html"; Dest = "events.html"; PageId = "events" },
    @{ Source = "stitch_cavo_urban_tribe_website (6)/code.html"; Dest = "contact.html"; PageId = "contact" }
)

function Set-ActiveLink($html, $pageId) {
    # Active class for desktop: text-primary font-bold border-b-2 border-primary pb-1
    $desktopActive = "text-primary font-bold border-b-2 border-primary pb-1 text-label-sm font-label-sm uppercase tracking-widest"
    # Active class for mobile: text-primary font-bold
    $mobileActive = "text-primary font-bold text-2xl uppercase tracking-widest font-label-sm"
    
    $desktopTarget = "id=`"nav-$pageId`" class=`"text-on-surface-variant hover:text-primary transition-colors duration-300 text-label-sm font-label-sm uppercase tracking-widest`""
    $desktopReplacement = "id=`"nav-$pageId`" class=`"$desktopActive`""
    
    $mobileTarget = "id=`"mob-nav-$pageId`" class=`"text-on-surface-variant hover:text-primary transition-colors text-2xl uppercase tracking-widest font-label-sm`""
    $mobileReplacement = "id=`"mob-nav-$pageId`" class=`"$mobileActive`""
    
    $html = $html.Replace($desktopTarget, $desktopReplacement)
    $html = $html.Replace($mobileTarget, $mobileReplacement)
    
    return $html
}

foreach ($p in $pages) {
    $srcPath = Join-Path $workspace $p.Source
    $destPath = Join-Path $workspace $p.Dest
    
    Write-Output "Processing $($p.Source) -> $($p.Dest) (PageId: $($p.PageId))"
    
    if (-not (Test-Path $srcPath)) {
        Write-Output "Error: Source path $srcPath does not exist!"
        continue
    }
    
    # Read source code
    $html = [System.IO.File]::ReadAllText($srcPath)
    
    # 1. Replace first occurrence of header or nav with unified header
    $navRegex = [regex]"(?s)<(header|nav)\b[^>]*>.*?</\1>"
    $html = $navRegex.Replace($html, $unifiedHeader, 1)
    
    # 2. Replace footer with unified footer
    $html = [regex]::Replace($html, "(?s)<footer\b[^>]*>.*?</footer>", $unifiedFooter)
    
    # 3. Set the active link classes for this specific page
    $html = Set-ActiveLink $html $p.PageId
    
    # 4. Inject mobile nav script right before </body>
    $html = $html -replace "(</body>)", "$mobileNavScript`n`1"
    
    # Save the output
    [System.IO.File]::WriteAllText($destPath, $html)
    Write-Output "Saved to $destPath"
}
Write-Output "Stitching complete!"
