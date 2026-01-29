<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Staff Login </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/staff.css">
    
    <section>
    	<h3>직원 로그인 실패</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-danger">
    			<c:if test="${staff_id == false}">※ 아이디가 틀려 로그인에 실패했습니다.</c:if>
    			<c:if test="${staff_pw == false}">※ 비밀번호가 틀려 로그인에 실패했습니다.</c:if>
    			<c:if test="${staff_approval == false}">※ 승인이 안되어 로그인에 실패했습니다. 관리자에게 승인 요청하세요.</c:if>
    		</p>
    		<a href="/admin/staff/login" class="btn btn-primary mt50">로그인</a>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>