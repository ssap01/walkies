<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Staff </span>LOGIN</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/staff.css">
    
    <section>
	    <form action="/admin/staff/login" method="post">
	    	<ul class="staff-login-frm">
	    		<li><input type="text" name="staff_id" placeholder="아이디 입력" autofocus required class="form-control"></li>
	    		<li><input type="password" name="staff_pw" placeholder="비밀번호 입력" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-dark btn-lg" >로그인</button>
	    			<a href="/admin/staff/register" class="btn btn-primary btn-lg">직원 가입</a>
	    			<a href="/admin/staff/idfind" class="btn btn-primary btn-lg">아이디 찾기</a>
	    		</li>
	    	</ul>
	    </form>
	    
	    <div class="msg-wrap">
	    	<%-- AdminStaffController의 login()에서 idfind를 전달한다. --%>
	    	<c:if test="${idfind == true}">
	    	<p class="alert alert-primary">※ 찾는 아이디는 ${staff_id} 입니다.</p>
	    	</c:if>
	    	<c:if test="${idfind == false}">
	    	<p class="alert alert-danger">※ 아이디를 찾을 수 없습니다.</p>
	    	</c:if>
	   		<p class="alert alert-success">
	   			※ 비밀번호는 암호화 되어 찾을 수 없습니다. 새 비밀번호로 재 설정해야 합니다.<br>
	   			※ 비밀번호 재설정 문의 : <a href="tel:010-2222-1999">010-2222-1999</a>
	   			<a href="/admin/staff/resetpwd" class="btn btn-success btn-lg btn-resetpwd">비밀번호 재설정</a>
	   		</p>
	   	</div>
    </section>

<%@ include file="../include/footer.jsp" %>