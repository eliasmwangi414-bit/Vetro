$standardNavMenu = @'
                            <ul class="navbar-nav mx-auto" id="menu">
                                <li class="nav-item"><a class="nav-link" href="index.html">Home</a></li>
                                <li class="nav-item"><a class="nav-link" href="about.html">About Us</a></li>
                                <li class="nav-item submenu"><a class="nav-link" href="#">SEO</a>
                                    <ul>
                                        <li class="nav-item"><a class="nav-link" href="seo-copywriting.html">SEO
                                                Copywriting</a></li>
                                        <li class="nav-item"><a class="nav-link" href="ecommerce-seo.html">Ecommerce
                                                SEO</a></li>
                                        <li class="nav-item"><a class="nav-link" href="local-seo.html">Local SEO</a>
                                        </li>
                                        <li class="nav-item"><a class="nav-link" href="off-page-seo.html">Off-Page
                                                SEO</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="seo-maintenance-monitoring.html">SEO Maintenance and
                                                Monitoring</a></li>
                                    </ul>
                                </li>
                                <li class="nav-item submenu"><a class="nav-link" href="#">Web Development</a>
                                    <ul>
                                        <li class="nav-item"><a class="nav-link" href="web-design-development.html">Web
                                                Design and Development</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="ecommerce-website-development.html">Ecommerce Website
                                                Development</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="e-commerce-solutions.html">E-commerce Solutions</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="wordpress-web-development.html">WordPress Web Development</a></li>
                                        <li class="nav-item"><a class="nav-link" href="shopify-development.html">Shopify
                                                Development</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="front-end-development.html">Front-End Development</a></li>
                                        <li class="nav-item"><a class="nav-link" href="ux-ui-design.html">UX/UI
                                                Design</a></li>
                                        <li class="nav-item"><a class="nav-link" href="web-consultancy.html">Web
                                                Consultancy</a></li>
                                        <li class="nav-item"><a class="nav-link" href="cms-development.html">CMS
                                                Development</a></li>
                                    </ul>
                                </li>
                                <li class="nav-item submenu"><a class="nav-link" href="#">Digital Marketing</a>
                                    <ul>
                                        <li class="nav-item"><a class="nav-link" href="ppc-management-services.html">PPC
                                                Management Services</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="branding-and-identity.html">Branding
                                                and Identity</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="creative-content-production.html">Creative Content Production</a>
                                        </li>
                                        <li class="nav-item"><a class="nav-link" href="content-creation.html">Content
                                                Creation</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="whatsapp-blaster-services.html">WhatsApp Blaster Services</a></li>
                                        <li class="nav-item"><a class="nav-link" href="google-ads-services.html">Google
                                                Ads Services</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="google-my-business-optimization.html">Google My Business
                                                Optimization</a></li>
                                        <li class="nav-item"><a class="nav-link"
                                                href="real-estate-digital-marketing.html">Real Estate Digital
                                                Marketing</a></li>
                                    </ul>
                                </li>

                                <li class="nav-item"><a class="nav-link" href="contact.html">Contact Us</a></li>
                            </ul>
'@

# Get all HTML files except index.html and about.html (already updated)
$filesToUpdate = Get-ChildItem -Path "c:\My Web Sites\vetro dmeo" -Filter "*.html" | Where-Object { $_.Name -notin @('index.html', 'about.html') }

foreach ($file in $filesToUpdate) {
    $content = Get-Content $file.FullName -Raw
    
    # Match the navbar menu section
    if ($content -match '(<ul class="navbar-nav mx-auto" id="menu">)([\s\S]*?)(</ul>)') {
        $newContent = $content -replace '(<ul class="navbar-nav mx-auto" id="menu">)([\s\S]*?)(</ul>)', $standardNavMenu
        Set-Content -Path $file.FullName -Value $newContent -NoNewline
        Write-Host "Updated: $($file.Name)"
    }
}

Write-Host "`nNavigation update completed!"
