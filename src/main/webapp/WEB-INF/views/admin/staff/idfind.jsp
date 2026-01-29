<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Staff </span>ID FIND</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/staff.css">
    
    <section>
	    <form action="/admin/staff/idfind" method="post">
	    	<ul class="staff-login-frm">
	    		<li><input type="text" name="staff_name" placeholder="이름 입력" autofocus required class="form-control"></li>
	    		<li><input type="email" name="staff_mail" placeholder="이메일 입력" required class="form-control"></li>
	    		<li><input type="tel" name="staff_phone" placeholder="전화번호 입력" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-primary btn-lg">아이디 찾기</button>
	    			<a href="/admin/staff/register" class="btn btn-dark btn-lg">직원 가입</a>
	    		</li>
	    	</ul>
	    </form>
    </section>

<%@ include file="../include/footer.jsp" %>