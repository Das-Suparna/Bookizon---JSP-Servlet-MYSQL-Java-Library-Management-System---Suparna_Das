

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<style>

</style>
</head>

<body>
     <nav class="navbar navbar-expand-lg bg-white text-black fixed-top shadow">
        <div class="container-fluid" style="font-weight: bold;">
            <a style="color: black" class="navbar-brand" href="library_home_page.html"><img
                    src="https://via.placeholder.com/50" alt="logo" width="50px"><strong>&nbsp;&nbsp;BOOKIZON</strong>
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNavDropdown"
                aria-controls="navbarNavDropdown" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-center" id="navbarNavDropdown">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a style="color: black" class="nav-link text-black active" aria-current="page"
                            href="index.html">BACK TO HOME</a>
                    </li>
                  
                   
                </ul>
            </div>
        </div>
     </nav><br><br><br><br><br>
<section >
<div class="container-fluid h-custom">
<div class="row d-flex justify-content-center align-items-center h-100">
<div class="col-md-9 col-lg-6 col-xl-5">
<img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-login-form/draw2.webp"
class="img-fluid" alt="Sample image">
</div>
<div class="col-md-8 col-lg-6 col-xl-4 offset-xl-1">
<form action="RegisterServlet" method="post">

<!-- First Name input -->
<div class="form-outline mb-4">
<input type="text" id="firstname" name="firstname" class="form-control " required>
<label class="form-label" for="firstname">First Name</label>
</div>

<!-- Last Name input -->
<div class="form-outline mb-4">
<input type="text" id="lastname" name="lastname" class="form-control " required>
<label class="form-label" for="lastname">Last Name</label>
</div>

<!-- Contact No input -->
<div class="form-outline mb-4">
<input type="number" id="contactno" name="contactno" class="form-control " required>
<label class="form-label" for="contactno">Contact No</label>
</div>

<!-- Email input -->
<div class="form-outline mb-4">
<input type="email" id="email" name="email" class="form-control " required>
<label class="form-label" for="email">Email Address</label>
</div>

<!-- Password input -->
<div class="form-outline mb-4">
<input type="password" id="password" name="password" class="form-control " required>
<label class="form-label" for="password">Password</label>
</div>

<!-- Submit button -->
<div class="text-center text-lg-start mt-4 pt-2">
<button type="submit" class="btn btn-primary btn-lg" style="padding-left: 2.5rem; padding-right: 2.5rem;">
Register
</button>
<p class="small fw-bold mt-2 pt-1 mb-0">Already have an account? <a href="login.jsp" class="link-danger">Login</a></p>
</div>

<!-- Error Message -->
<c:if test="${not empty errorMessage}">
<p class="error-message">${errorMessage}</p>
</c:if>
</form>
</div>
</div>
</div>
<div class="d-flex flex-column flex-md-row text-center text-md-start justify-content-between py-4 px-4 px-xl-5 bg-primary">
<!-- Copyright -->
<div class="text-white mb-3 mb-md-0">
Copyright © 2024. All rights reserved.
</div>
</div>
</section>
</body>
</html>