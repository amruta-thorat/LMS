<%-- 
    Document   : index
    Created on : 25 Dec 2025, 9:14:11 pm
    Author     : Amruta05
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp"/>
<body>

    <main>

        <nav class="navbar navbar-expand-lg">
            <div class="container">
                <a class="navbar-brand" href="index.html">
                    <i class="navbar-brand-icon bi-book me-2"></i>
                    <span>LMS</span>
                </a>

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-lg-auto me-lg-4">
                        <li class="nav-item">
                            <a class="nav-link click-scroll" href="#section_1">Home</a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link" href="courses.jsp">courses</a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link click-scroll" href="#section_2">about</a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link click-scroll" href="#section_5">Contact</a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link" href="register.jsp">sign up</a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link" href="login_page.jsp">log in</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>


        <section class="hero-section d-flex justify-content-center align-items-center" id="section_1">
            <div class="container">
                <div class="row">

                    <div class="col-lg-7 col-12 mb-5 pb-5 pb-lg-0 mb-lg-0 h-100">

                        <h6 data-aos="fade-right">Introducing to</h6>

                        <h1 class="text-white mb-4">Learning Management System</h1>

                        <a href="#section_4" class="btn custom-btn smoothscroll me-3">Start your journy now !</a>


                    </div>

                    <div class="hero-image-wrap col-lg-5 col-12 mt-3 mt-lg-0 text-center h-100">
                        <img src="images/front-view-stacked-books-graduation-cap-ladders-education-day-removebg-preview.png" class="hero-image img-fluid " height="1000px" alt="education online books">
                    </div>

                </div>
            </div>
        </section>


        <section class="featured-section">
            <div class="container">
                <div class="row">

                    <div class="col-lg-8 col-12">
                        <h2 class="text-white">learn, track, progress...</h2>
                    </div>
                </div>
            </div>
        </section>



        <section class="book-section section-padding" id="section_2">
            <div class="container">
                <div class="row">

                    <div class="col-lg-6 col-12 pt-3">
                        <img src="images/e-learning.webp" class="img-fluid img-thumbnail rounded-5" alt="">
                    </div>

                    <div class="col-lg-6 col-12">


                        <h2 class="mb-4">About The LMS</h2>

                        <p class="text-justify"> Our Learning Management System (LMS) is a smart digital platform that supports online learning by managing courses, assessments, and student progress in one place. It helps teachers track performance and enables students to learn efficiently through structured content and analytics.</p>
                        <h6>Highlights:</h6>
                        <ul>
                            <li>Online courses and assessments</li>
                            <li>Performance tracking and reports</li>
                            <li>Secure, role-based access</li>
                        </ul>
                    </div>

                </div>
            </div>
        </section>


        <section>
            <div class="container">
                <div class="row">

                    <div class="col-lg-12 col-12 text-center">
                        <h6>What's inside?</h6>
                        <h2 class="mb-5">Preview of LMS</h2>
                    </div>

                    <div class="col-lg-4 col-12">
                        <nav id="navbar-example3" class="h-100 flex-column align-items-stretch">
                            <nav class="nav nav-pills flex-column">
                                <a class="nav-link smoothscroll" href="#item-1">Learning Made Smart</a>

                                <a class="nav-link smoothscroll" href="#item-2">Student Dashboard – <strong>Your Learning Hub</strong></a>

                                <a class="nav-link smoothscroll" href="#item-3">Teacher Dashboard – <strong>Teach. Track. Transform.</strong></a>

                                <a class="nav-link smoothscroll" href="#item-4">Performance Analysis – <strong>See Progress, Create Impact</strong></a>

                            </nav>
                        </nav>
                    </div>

                    <div class="col-lg-8 col-12">
                        <div data-bs-spy="scroll" data-bs-target="#navbar-example3" data-bs-smooth-scroll="true" class="scrollspy-example-2" tabindex="0">
                            <div class="scrollspy-example-item" id="item-1">
                                <h5>Introducing LMS</h5>

                                <p>LMS is a powerful digital space where learning meets technology. It simplifies education by bringing courses, assessments, and progress tracking together in one seamless platform.</p>

                                <blockquote class="blockquote">Smart learning today builds a stronger tomorrow</blockquote>

                                <p>With dedicated dashboards for students and teachers and intelligent performance analysis, the system turns academic data into meaningful insights, helping learners grow and educators guide more effectively.</p>
                            </div>

                            <div class="scrollspy-example-item" id="item-2">
                                <h5>Your Learning Hub</h5>

                                <p>The student dashboard is designed to give learners complete control over their courses and learning journey. From accessing study materials to attempting quizzes and tracking progress, everything is organized in one intuitive interface.</p>

                                <p>Take a look at the screenshots below to see how students can easily navigate their courses, check assignments, and monitor their performance in real time.</p>

                                <div class="row">
                                    <div class="col-lg-6 col-12 mb-3">
                                        <img src="images/portrait-mature-smiling-authoress-sitting-desk.jpg" class="scrollspy-example-item-image img-fluid" alt="">
                                    </div>

                                    <div class="col-lg-6 col-12 mb-3">
                                        <img src="images/businessman-sitting-by-table-cafe.jpg" class="scrollspy-example-item-image img-fluid" alt="">
                                    </div>
                                </div>

                                <p>student can track his learning progress and performance for self improvement</p>
                            </div>

                            <div class="scrollspy-example-item" id="item-3">
                                <h5>Teach. Track. Transform.</h5>

                                <p>The teacher dashboard provides educators with a powerful platform to manage courses, upload study materials, create quizzes, and evaluate student performance effortlessly.</p>
                                <p> It organizes classroom activities digitally, allowing teachers to monitor engagement, guide students effectively, and make data-driven decisions.</p>
                                <p>Effective teaching begins with the right tools.</p>

                                <div class="row align-items-center">
                                    <div class="col-lg-6 col-12">
                                        <img src="images/tablet-screen-contents.jpg" class="img-fluid" alt="">
                                    </div>

                                    <div class="col-lg-6 col-12">
                                        <p>Empower Your Classroom</p>

                                        <p><strong>Turn teaching into a seamless experience! Upload materials, design quizzes, and track student progress in real time, all from one smart dashboard.</strong></p>
                                    </div>
                                </div>
                            </div>

                            <div class="scrollspy-example-item" id="item-4">
                                <h5>Performance Analysis – See Progress, Create Impact</h5>

                                <p>The performance analysis feature gives students and teachers a clear view of academic progress. It tracks marks, quizzes, assignments, and attendance in one place, making it easy to identify strengths and areas that need improvement.</p>

                                <p>Visual reports and charts provide quick insights, helping learners focus on what matters most and enabling teachers to make data-driven decisions that enhance learning outcomes.</p>                                    
                                <img src="images/portrait-mature-smiling-authoress-sitting-desk.jpg" class="scrollspy-example-item-image img-fluid mb-3" alt="">
                                <blockquote class="blockquote">Insights today create better learners tomorrow</blockquote>
                            </div>


                        </div>
                    </div>

                </div>
            </div>
        </section>


        <section class="author-section section-padding" id="section_3">
            <div class="container">
                <div class="row">

                    <div class="col-lg-6 col-12">
                        <img src="images/portrait-mature-smiling-authoress-sitting-desk.jpg" class="author-image img-fluid" alt="">
                    </div>

                    <div class="col-lg-6 col-12 mt-5 mt-lg-0">
                        <h6>Meet Author</h6>

                        <h2 class="mb-4">Ms Amruta Thorat</h2>

                        <p>This Learning Management System is designed and developed as an academic project with a focus on smart learning and performance analysis. </p>

                        <p>The goal is to combine technology and education to create a meaningful digital learning experience.</p>
                    </div>

                </div>
            </div>
        </section>


        <section class="reviews-section section-padding" id="section_4">
            <div class="container">
                <div class="row">

                    <div class="col-lg-12 col-12 text-center mb-5">
                        <h6>Reviews</h6>

                        <h2>What people saying...</h2>
                    </div>

                    <div class="col-lg-4 col-12 my-5 my-lg-0">
                        <div class="custom-block d-flex flex-wrap">
                            <div class="custom-block-image-wrap d-flex flex-column justify-content-center align-items-center">
                                <img src="images/avatar/pretty-blonde-woman.jpg" class="img-fluid avatar-image" alt="">
                                <div class="text-center mt-3">                                    
                                    <strong class="d-block text-white">sita mahalaxmi</strong>
                                    <span class="text-white">student</span>
                                </div>
                            </div>
                            <div class="custom-block-info">  
                                <div class="reviews-group mb-3">
                                    <strong>5</strong>

                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                </div>
                                <p class="mb-0">this website help me a lot in academics, i can track my progress and can improve my performance using it</p>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-12 my-5 my-lg-0">
                        <div class="custom-block d-flex flex-wrap">
                            <div class="custom-block-image-wrap d-flex flex-column justify-content-center align-items-center">
                                <img src="images/avatar/pretty-blonde-woman.jpg" class="img-fluid avatar-image" alt="">
                                <div class="text-center mt-3">                                    
                                    <strong class="d-block text-white">sita mahalaxmi</strong>
                                    <span class="text-white">student</span>
                                </div>
                            </div>
                            <div class="custom-block-info">  
                                <div class="reviews-group mb-3">
                                    <strong>5</strong>

                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                </div>
                                <p class="mb-0">this website help me a lot in academics, i can track my progress and can improve my performance using it</p>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-4 col-12 my-5 my-lg-0">
                        <div class="custom-block d-flex flex-wrap">
                            <div class="custom-block-image-wrap d-flex flex-column justify-content-center align-items-center">
                                <img src="images/avatar/pretty-blonde-woman.jpg" class="img-fluid avatar-image" alt="">
                                <div class="text-center mt-3">                                    
                                    <strong class="d-block text-white">sita mahalaxmi</strong>
                                    <span class="text-white">student</span>
                                </div>
                            </div>
                            <div class="custom-block-info">  
                                <div class="reviews-group mb-3">
                                    <strong>5</strong>

                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                    <i class="bi-star-fill"></i>
                                </div>
                                <p class="mb-0">this website help me a lot in academics, i can track my progress and can improve my performance using it</p>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </section>


        <section class="contact-section p-5" id="section_5">
            <div class="container">
                <div class="row">

                    <div class="col-lg-5 col-12 mx-auto">
                        <form class="custom-form register-form bg-white shadow p-5 rounded"  method="post" action="contact">
                            <div class="text-center mb-5">
                                <h5 class="mb-1">Get in touch with us</h5>
                            </div>

                            <div class="register-form-body">
                                <div class="input-group mb-4">
                                    <input type="text" name="name" id="user-name"  class="form-control" aria-label="form-name" aria-describedby="basic-addon1" placeholder="Your full name" required>

                                    <span class="input-group-text" id="basic-addon1">
                                        <i class="custom-form-icon bi-person"></i>
                                    </span>
                                </div>
                                <div class="input-group mb-4">
                                    <input type="number" name="contact" id="contact" pattern="[0-9]" class="form-control" aria-label="form-contact" aria-describedby="basic-addon1" placeholder="Your contact number" required>

                                    <span class="input-group-text" id="basic-addon1">
                                        <i class="custom-form-icon bi-telephone"></i>
                                    </span>
                                </div>
                                <div class="input-group mb-4">
                                    <input type="email" name="email" id="ebook-form-name" pattern="[^ @]*@[^ @]*" class="form-control" aria-label="form-email" aria-describedby="basic-addon1" placeholder="Your email" required>

                                    <span class="input-group-text" id="basic-addon1">
                                        <i class="custom-form-icon bi-envelope"></i>
                                    </span>
                                </div>
                                <div class="input-group mb-4">
                                    <textarea rows="5" class="form-control rounded" name="message" placeholder="leave your message here..."></textarea>
                                </div>
                                

                                <div class="col-lg-8 col-md-10 col-8 mx-auto">
                                    <button type="submit" class="form-control" >save</button>
                                </div>
                            </div>
                        </form>
                    </div>

                    <div class="col-lg-6 col-12">
                        <h6 class="mt-5">Say hi and talk to us</h6>

                        <h2 class="mb-4">Contact</h2>

                        <p class="mb-3">
                            <i class="bi-geo-alt me-2"></i>
                            bajajnagar, sambhajinagar
                        </p>

                        <p class="mb-2">
                            <a href="#" class="contact-link">
                                010-020-0340
                            </a>
                        </p>

                        <p>
                            <a href="#" class="contact-link">
                                amrutabthorat2505@gmail.com
                            </a>
                        </p>

                        <h6 class="site-footer-title mt-5 mb-3">Social</h6>

                        <ul class="social-icon mb-4">
                            <li class="social-icon-item">
                                <a href="#" class="social-icon-link bi-instagram"></a>
                            </li>

                            <li class="social-icon-item">
                                <a href="#" class="social-icon-link bi-twitter"></a>
                            </li>

                            <li class="social-icon-item">
                                <a href="#" class="social-icon-link bi-facebook"></a>
                            </li>

                            <li class="social-icon-item">
                                <a href="#" class="social-icon-link bi-whatsapp"></a>
                            </li>
                        </ul>

                        <p class="copyright-text">Copyright © 2026 xyz company</p>
                    </div>

                </div>
            </div>
        </section>
    </main>

    <!-- JAVASCRIPT FILES -->
    <script src="js/jquery.min.js"></script>
    <script src="js/bootstrap.bundle.min.js"></script>
    <script src="js/jquery.sticky.js"></script>
    <script src="js/click-scroll.js"></script>
    <script src="js/custom.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
        integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
        crossorigin="anonymous"></script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.min.js"
        integrity="sha384-BBtl+eGJRgqQAUMxJ7pMwbEyER4l1g+O15P+16Ep7Q9Q+zqX6gSbd85u4mG4QzX+"
        crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        AOS.init({
                duration:1000,
                once:false
            });
    </script>

</body>
</html>
