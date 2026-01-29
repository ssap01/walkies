<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Pet Delete </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/pet.css">
    
    <section>
    	<h3>마이펫 삭제 성공</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-primary">※ 마이펫 삭제에 성공했습니다.</p>
    		<a href="/user/pet/register" class="btn btn-primary mt50">마이펫 목록</a>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>