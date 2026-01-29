<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Member Login </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <section>
    	<h3>회원 로그인 실패</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-danger">
    			<c:if test="${mb_id == false}">※ 아이디가 틀려 로그인에 실패했습니다.</c:if>
    			<c:if test="${mb_state == false}">휴면 상태이므로 로그인에 실패했습니다.<br>관리자에게 해제 요청하세요.</c:if>
    			<c:if test="${mb_pw == false}">※ 비밀번호가 틀려 로그인에 실패했습니다.</c:if>
    		</p>
    		<a href="/user/member/login" class="btn btn-lg btn-primary mt50">로그인</a>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>