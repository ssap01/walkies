<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Member Register </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <section>
    	<h3>회원 가입 실패</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-danger">※ 회원 가입에 실패했습니다.</p>
    		<a href="/user/member/register" class="btn btn-lg btn-primary mt30">회원 가입</a>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>