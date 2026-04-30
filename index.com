
<html lang="fr" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Créateur de Sites Web Portfolio</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- FontAwesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'sans-serif'],
                    },
                    colors: {
                        brand: {
                            50: '#f0fdfa',
                            100: '#ccfbf1',
                            500: '#14b8a6', // Teal
                            600: '#0d9488',
                            900: '#134e4a',
                        }
                    }
                }
            }
        }
    </script>
    <style>
        body { font-family: 'Inter', sans-serif; }
        .fade-in-up { animation: fadeInUp 0.8s ease-out forwards; opacity: 0; transform: translateY(20px); }
        @keyframes fadeInUp {
            to { opacity: 1; transform: translateY(0); }
        }
        .delay-100 { animation-delay: 0.1s; }
        .delay-200 { animation-delay: 0.2s; }
        .delay-300 { animation-delay: 0.3s; }
    </style>
</head>
<body class="bg-white text-gray-800 antialiased selection:bg-brand-500 selection:text-white">

    <!-- Navigation -->
    <nav class="fixed w-full bg-white/90 backdrop-blur-md z-50 border-b border-gray-100">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between items-center h-20">
                <!-- Logo -->
                <div class="flex-shrink-0 flex items-center gap-2 cursor-pointer">
                    <div class="w-8 h-8 bg-black text-white flex items-center justify-center rounded-sm font-bold text-xl">P</div>
                    <span class="font-bold text-xl tracking-tight">PortfolioBuilder</span>
                </div>

                <!-- Desktop Menu -->
                <div class="hidden md:flex space-x-8 text-sm font-medium text-gray-600">
                    <a href="#templates" class="hover:text-black transition-colors">Templates</a>
                    <a href="#fonctionnalites" class="hover:text-black transition-colors">Fonctionnalités</a>
                    <a href="#marketing" class="hover:text-black transition-colors">Marketing</a>
                    <a href="#vendre" class="hover:text-black transition-colors">Vendre</a>
                </div>

                <!-- CTA Button -->
                <div class="hidden md:flex items-center">
                    <a href="#commencer" class="bg-black hover:bg-gray-800 text-white px-6 py-2.5 rounded-full text-sm font-semibold transition-all hover:scale-105 duration-300">
                        COMMENCER
                    </a>
                </div>

                <!-- Mobile menu button -->
                <div class="md:hidden flex items-center">
                    <button class="text-gray-600 hover:text-black focus:outline-none">
                        <i class="fas fa-bars text-2xl"></i>
                    </button>
                </div>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="pt-32 pb-20 lg:pt-48 lg:pb-32 overflow-hidden">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
            <h1 class="text-5xl md:text-7xl font-bold tracking-tight text-gray-900 mb-6 fade-in-up">
                Créez un portfolio web <br class="hidden md:block"/> <span class="text-transparent bg-clip-text bg-gradient-to-r from-gray-900 to-gray-500">qui impressionne</span>
            </h1>
            <p class="mt-4 text-xl text-gray-500 max-w-2xl mx-auto mb-10 fade-in-up delay-100">
                Commencez par un template de portfolio web. Présentez votre travail et votre expérience grâce à des dispositions conçues par des professionnels et adaptées aux appareils mobiles.
            </p>
            <div class="flex flex-col sm:flex-row gap-4 justify-center fade-in-up delay-200">
                <a href="#commencer" class="bg-black hover:bg-gray-800 text-white px-8 py-4 rounded-full text-lg font-medium transition-all hover:shadow-lg">
                    COMMENCER
                </a>
                <a href="#ia" class="bg-gray-100 hover:bg-gray-200 text-black px-8 py-4 rounded-full text-lg font-medium transition-all flex items-center justify-center gap-2">
                    <i class="fas fa-wand-magic-sparkles text-brand-500"></i> CRÉER LE VÔTRE AVEC L'IA
                </a>
            </div>
            
            <!-- Hero Mockup Image -->
            <div class="mt-20 fade-in-up delay-300 relative mx-auto max-w-5xl">
                <div class="aspect-[16/9] rounded-2xl bg-gray-100 overflow-hidden shadow-2xl border border-gray-200 relative">
                    <img src="https://images.unsplash.com/photo-1460925895917-afdab827c52f?ixlib=rb-4.0.3&auto=format&fit=crop&w=2000&q=80" alt="Interface de création de site web" class="object-cover w-full h-full opacity-90">
                    <div class="absolute inset-0 bg-gradient-to-t from-gray-900/40 to-transparent"></div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section 1: Presentation -->
    <section id="fonctionnalites" class="py-24 bg-gray-50">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="text-center max-w-3xl mx-auto mb-16">
                <h2 class="text-3xl md:text-4xl font-bold mb-4">Présentez votre travail avec un portfolio personnalisé</h2>
                <p class="text-gray-600 text-lg">Personnalisez chaque page pour présenter votre travail sous son meilleur jour. Créez un projet, puis publiez-le immédiatement ou selon votre calendrier.</p>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-12">
                <!-- Card 1 -->
                <div class="bg-white p-8 rounded-2xl shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
                    <div class="w-12 h-12 bg-gray-100 rounded-xl flex items-center justify-center mb-6 text-xl text-gray-800">
                        <i class="fas fa-paint-roller"></i>
                    </div>
                    <h3 class="text-xl font-bold mb-3">Personnalisable pour chaque projet</h3>
                    <p class="text-gray-600 leading-relaxed">Adaptez les mises en page pour mettre en valeur chaque type de réalisation avec précision et esthétisme.</p>
                </div>
                <!-- Card 2 -->
                <div class="bg-white p-8 rounded-2xl shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
                    <div class="w-12 h-12 bg-gray-100 rounded-xl flex items-center justify-center mb-6 text-xl text-gray-800">
                        <i class="fas fa-address-book"></i>
                    </div>
                    <h3 class="text-xl font-bold mb-3">Recueillez des infos prospects</h3>
                    <p class="text-gray-600 leading-relaxed">Développez votre clientèle grâce à des formulaires de contact personnalisables. Ajoutez un CV ou une page À propos.</p>
                </div>
                <!-- Card 3 -->
                <div class="bg-white p-8 rounded-2xl shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
                    <div class="w-12 h-12 bg-gray-100 rounded-xl flex items-center justify-center mb-6 text-xl text-gray-800">
                        <i class="fas fa-hand-pointer"></i>
                    </div>
                    <h3 class="text-xl font-bold mb-3">Édition en glisser-déposer</h3>
                    <p class="text-gray-600 leading-relaxed">Les templates flexibles et l'éditeur intuitif vous permettent de contrôler la présentation de vos pages sans coder.</p>
                </div>
                <!-- Card 4 -->
                <div class="bg-white p-8 rounded-2xl shadow-sm border border-gray-100 hover:shadow-md transition-shadow">
                    <div class="w-12 h-12 bg-gray-100 rounded-xl flex items-center justify-center mb-6 text-brand-500">
                        <i class="fas fa-robot"></i>
                    </div>
                    <h3 class="text-xl font-bold mb-3">Texte généré par l'IA</h3>
                    <p class="text-gray-600 leading-relaxed">Utilisez le rédacteur IA pour créer un brouillon pour vos projets, puis modifiez le texte pour le publier en quelques minutes.</p>
                </div>
            </div>
            
            <div class="mt-12 text-center">
                <a href="#tout-afficher" class="text-black font-semibold hover:underline flex items-center justify-center gap-2">
                    TOUT AFFICHER <i class="fas fa-arrow-right text-sm"></i>
                </a>
            </div>
        </div>
    </section>

    <!-- Marketing Section -->
    <section id="marketing" class="py-24 bg-white">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex flex-col lg:flex-row items-center gap-16">
                <div class="lg:w-1/2">
                    <h2 class="text-3xl md:text-4xl font-bold mb-6">Des outils pour développer votre clientèle</h2>
                    <p class="text-gray-600 text-lg mb-8">Créez un portfolio conçu pour attirer l'attention et augmentez votre clientèle grâce à de puissants outils de marketing qui mettent en avant vos projets et vos compétences.</p>
                    
                    <div class="space-y-6">
                        <div class="flex gap-4">
                            <div class="mt-1"><i class="fas fa-envelope-open-text text-2xl text-gray-400"></i></div>
                            <div>
                                <h4 class="font-bold text-lg">Marketing par e-mail et newsletters</h4>
                                <p class="text-gray-600 mt-1">Utilisez les templates prédéfinis de Campagnes e-mail pour envoyer à votre liste d'abonnés des promotions personnalisées.</p>
                            </div>
                        </div>
                        <div class="flex gap-4">
                            <div class="mt-1"><i class="fas fa-magnifying-glass-chart text-2xl text-gray-400"></i></div>
                            <div>
                                <h4 class="font-bold text-lg">Outils SEO et réseaux sociaux</h4>
                                <p class="text-gray-600 mt-1">Optimisez la découverte de votre portfolio grâce à des outils SEO, à l'optimisation IA intégrée, et à la synchronisation sociale.</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="mt-10">
                        <a href="#commencer" class="bg-black text-white px-8 py-3 rounded-full font-medium hover:bg-gray-800 transition">COMMENCER</a>
                    </div>
                </div>
                <div class="lg:w-1/2">
                    <img src="https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80" alt="Marketing tools analytics" class="rounded-2xl shadow-xl">
                </div>
            </div>
        </div>
    </section>

    <!-- Sales & Monetization -->
    <section id="vendre" class="py-24 bg-gray-900 text-white">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex flex-col lg:flex-row-reverse items-center gap-16">
                <div class="lg:w-1/2">
                    <h2 class="text-3xl md:text-4xl font-bold mb-6">Augmentez vos revenus grâce aux outils de vente</h2>
                    <p class="text-gray-300 text-lg mb-10">Créez une boutique en ligne, envoyez des factures à vos clients, acceptez des rendez-vous et traitez les paiements rapidement et en toute sécurité, le tout sur un seul site web.</p>
                    
                    <ul class="space-y-4 mb-10 text-gray-300">
                        <li class="flex items-center gap-3"><i class="fas fa-check-circle text-brand-500"></i> Boutique en ligne intégrée</li>
                        <li class="flex items-center gap-3"><i class="fas fa-check-circle text-brand-500"></i> Facturation et devis</li>
                        <li class="flex items-center gap-3"><i class="fas fa-check-circle text-brand-500"></i> Prise de rendez-vous</li>
                        <li class="flex items-center gap-3"><i class="fas fa-check-circle text-brand-500"></i> Paiements sécurisés</li>
                    </ul>

                    <a href="#commencer" class="bg-white text-black px-8 py-3 rounded-full font-medium hover:bg-gray-200 transition">COMMENCER</a>
                </div>
                <div class="lg:w-1/2">
                    <!-- Abstract representation of a store/dashboard -->
                    <div class="bg-gray-800 p-6 rounded-2xl border border-gray-700 shadow-2xl">
                        <div class="flex justify-between items-center mb-6 border-b border-gray-700 pb-4">
                            <div class="font-bold">Tableau de bord - Ventes</div>
                            <div class="text-brand-500">€ EUR</div>
                        </div>
                        <div class="space-y-4">
                            <div class="bg-gray-700 h-24 rounded-lg flex items-center justify-between p-4">
                                <div>
                                    <div class="text-sm text-gray-400">Revenus du mois</div>
                                    <div class="text-2xl font-bold mt-1">2 450,00 €</div>
                                </div>
                                <i class="fas fa-chart-line text-3xl text-gray-500"></i>
                            </div>
                            <div class="flex gap-4">
                                <div class="bg-gray-700 h-20 rounded-lg w-1/2 p-4">
                                    <div class="text-sm text-gray-400">Rendez-vous</div>
                                    <div class="text-xl font-bold mt-1">12</div>
                                </div>
                                <div class="bg-gray-700 h-20 rounded-lg w-1/2 p-4">
                                    <div class="text-sm text-gray-400">Factures payées</div>
                                    <div class="text-xl font-bold mt-1">8</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- AI Blueprint Banner -->
    <section class="py-16 bg-gradient-to-r from-blue-50 via-purple-50 to-brand-50 border-y border-gray-200">
        <div class="max-w-4xl mx-auto px-4 text-center">
            <div class="inline-block mb-4 p-3 bg-white rounded-full shadow-sm">
                <i class="fas fa-wand-magic-sparkles text-2xl text-purple-600"></i>
            </div>
            <h2 class="text-2xl md:text-3xl font-bold text-gray-900 mb-4">Grâce au Kit de design avec IA, générez un site web personnalisé en quelques minutes.</h2>
            <p class="text-gray-500 mb-8 text-sm uppercase tracking-widest">Disponible uniquement sur ordinateur</p>
            <a href="#blueprint" class="inline-block bg-black text-white px-8 py-4 rounded-full font-bold tracking-wide hover:scale-105 transition duration-300 shadow-lg">
                DISCOVER BLUEPRINT AI
            </a>
        </div>
    </section>

    <!-- FAQ & Support Mini-Section -->
    <section class="py-12 bg-white">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex flex-wrap justify-center gap-8 md:gap-16 text-center">
                <a href="#faq" class="text-gray-600 hover:text-black font-medium flex flex-col items-center gap-2">
                    <i class="far fa-question-circle text-2xl mb-1"></i>
                    Comment créer votre portfolio en ligne
                </a>
                <a href="#faq-2" class="text-gray-600 hover:text-black font-medium flex flex-col items-center gap-2">
                    <i class="fas fa-list text-2xl mb-1"></i>
                    Foire aux questions
                </a>
                <a href="#support" class="text-gray-600 hover:text-black font-medium flex flex-col items-center gap-2">
                    <i class="far fa-life-ring text-2xl mb-1"></i>
                    Assistance 24 h/24, 7 j/7
                </a>
            </div>
        </div>
    </section>

    <!-- Final CTA -->
    <section class="py-24 bg-gray-50 text-center">
        <div class="max-w-3xl mx-auto px-4">
            <h2 class="text-4xl font-bold mb-4">Un site web rend tout possible</h2>
            <p class="text-xl text-gray-600 mb-8">Démarrez votre essai gratuit. Aucune carte bancaire requise. Annulez à tout moment.</p>
            <a href="#commencer" class="bg-black text-white px-10 py-4 rounded-full text-lg font-bold hover:bg-gray-800 transition shadow-lg inline-block">
                COMMENCER
            </a>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-white border-t border-gray-200 pt-16 pb-8 text-sm">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <!-- Language & Currency -->
            <div class="flex flex-wrap gap-4 border-b border-gray-200 pb-8 mb-8">
                <button class="flex items-center gap-2 text-gray-600 hover:text-black">
                    <i class="fas fa-globe"></i> Français <i class="fas fa-chevron-down text-xs"></i>
                </button>
                <button class="flex items-center gap-2 text-gray-600 hover:text-black ml-4">
                    € EUR <i class="fas fa-chevron-down text-xs"></i>
                </button>
            </div>

            <!-- Links Grid -->
            <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-8 mb-12 text-gray-600">
                <div>
                    <h5 class="font-bold text-gray-900 mb-4">Produits</h5>
                    <ul class="space-y-2">
                        <li><a href="#" class="hover:underline">Templates</a></li>
                        <li><a href="#" class="hover:underline">Websites</a></li>
                        <li><a href="#" class="hover:underline">E-commerce</a></li>
                    </ul>
                </div>
                <div>
                    <h5 class="font-bold text-gray-900 mb-4">Solutions</h5>
                    <ul class="space-y-2">
                        <li><a href="#" class="hover:underline">Portfolio</a></li>
                        <li><a href="#" class="hover:underline">Blog</a></li>
                        <li><a href="#" class="hover:underline">Professionnels</a></li>
                    </ul>
                </div>
                <div>
                    <h5 class="font-bold text-gray-900 mb-4">Ressources</h5>
                    <ul class="space-y-2">
                        <li><a href="#" class="hover:underline">Centre d'aide</a></li>
                        <li><a href="#" class="hover:underline">Forum</a></li>
                        <li><a href="#" class="hover:underline">Webinaires</a></li>
                    </ul>
                </div>
                <div>
                    <h5 class="font-bold text-gray-900 mb-4">Assistance</h5>
                    <ul class="space-y-2">
                        <li><a href="#" class="hover:underline">Nous contacter</a></li>
                        <li><a href="#" class="hover:underline">Assistance technique</a></li>
                    </ul>
                </div>
                <div>
                    <h5 class="font-bold text-gray-900 mb-4">Entreprise</h5>
                    <ul class="space-y-2">
                        <li><a href="#" class="hover:underline">À propos</a></li>
                        <li><a href="#" class="hover:underline">Carrières</a></li>
                        <li><a href="#" class="hover:underline">Investisseurs</a></li>
                    </ul>
                </div>
                <div>
                    <h5 class="font-bold text-gray-900 mb-4">Nous suivre</h5>
                    <div class="flex gap-4">
                        <a href="#" class="text-gray-400 hover:text-black text-lg"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="text-gray-400 hover:text-black text-lg"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-gray-400 hover:text-black text-lg"><i class="fab fa-linkedin"></i></a>
                    </div>
                </div>
            </div>

            <!-- Bottom Legal -->
            <div class="flex flex-col md:flex-row justify-between items-center border-t border-gray-200 pt-8 text-gray-500 text-xs">
                <div class="mb-4 md:mb-0">
                    <p>Nous sommes un bureau d’enregistrement accrédité par l’ICANN.</p>
                    <p class="mt-1">© 2003–2026 PortfolioBuilder, Inc.</p>
                </div>
                <div class="flex flex-wrap gap-4">
                    <a href="#" class="hover:text-black hover:underline">Conditions générales</a>
                    <a href="#" class="hover:text-black hover:underline">Confidentialité</a>
                    <a href="#" class="hover:text-black hover:underline">Législation de l’UE</a>
                    <a href="#" class="hover:text-black hover:underline">Préférences de cookies</a>
                    <a href="#" class="hover:text-black hover:underline">Mesures de sécurité</a>
                    <a href="#" class="hover:text-black hover:underline">Plan du site</a>
                </div>
            </div>
        </div>
    </footer>

</body>
</html>
