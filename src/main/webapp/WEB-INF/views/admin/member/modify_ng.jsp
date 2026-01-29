<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Member Modify </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <section>
    	<h3>회원 정보 수정 실패</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-danger">※ 회원 정보 수정에 실패했습니다.</p>
    		<a href="/admin/member/modify" class="btn btn-lg btn-primary mt50">회원 수정</a>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>