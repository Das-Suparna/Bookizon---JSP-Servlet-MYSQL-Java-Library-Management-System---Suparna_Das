<%-- 
    Document   : terminateMembership
    Created on : 27 Aug, 2024, 7:36:03 PM
    Author     : soma
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Terminate Membership</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
</head>
<body>
    <div class="container">
        <h2 class="mt-5">Terminate Membership</h2>
        <form action="TerminateMembershipServlet" method="post">
            <div class="mb-3">
                <label for="memberId" class="form-label">Member ID</label>
                <input type="text" class="form-control" id="memberId" name="memberId" required>
            </div>
            <button type="submit" class="btn btn-danger">Terminate</button>
        </form>
    </div>
</body>
</html>
