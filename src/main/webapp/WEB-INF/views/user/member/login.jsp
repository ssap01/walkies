<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

	<div class="bn">
    	<h2><span>Member </span>LOGIN</h2>
    </div>
 
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <section>
	    <form action="/user/member/login" method="post">
	    	<ul class="mb-frm-wrap">
	    		<li><input type="text" name="mb_id" placeholder="아이디 입력" autofocus required class="form-control"></li>
	    		<li><input type="password" name="mb_pw" placeholder="비밀번호 입력" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-lg btn-dark" >로그인</button>
	    			<a href="/user/member/register" class="btn btn-lg btn-primary">회원 가입</a>
	    			<a href="/user/member/idfind" class="btn btn-lg btn-secondary">아이디 찾기</a>
	    		</li>
	    	</ul>
	    </form>
	    
	    <div class="msg-wrap">
	    	<c:if test="${idfind == true}">
	    	<p class="alert alert-primary">※ 찾는 아이디는 ${mb_id} 입니다.</p>
	    	</c:if>
	    	<c:if test="${idfind == false}">
	    	<p class="alert alert-danger">※ 아이디를 찾을 수 없습니다.</p>
	    	</c:if>
	    	<c:if test="${reset_pwd == true}">
	    	<p class="alert alert-success">※ 비밀번호 재설정에 성공했습니다.</p>
	    	</c:if>
	   		<p class="alert alert-success">
	   			비밀번호는 암호화 되어 찾을 수 없습니다.<br>
	   			새 비밀번호로 재 설정해야 합니다.<br>
	   			비밀번호 재설정 문의 : <a href="tel:010-2222-1999">010-2222-1999</a>
	   			<a href="/user/member/resetpwd" class="btn btn-lg btn-success mt30">비밀번호 재설정</a>
	   		</p>
	   	</div>
    </section>

<%@ include file="../include/footer.jsp" %>