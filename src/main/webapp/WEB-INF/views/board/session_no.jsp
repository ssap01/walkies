<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../user/include/header.jsp" %>

    <div class="bn">
    	<h2><span>Member </span>SESSION</h2>
    </div>
    
    <section>
    	<h3>로그인 인증 상태</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-danger">로그아웃 상태이므로 작업을 수행할 수 없습니다.</p>
    		<a href="/user/member/login" class="btn btn-lg btn-primary mt50">로그인</a>
    	</div>
    </section>

<%@ include file="../user/include/footer.jsp" %>