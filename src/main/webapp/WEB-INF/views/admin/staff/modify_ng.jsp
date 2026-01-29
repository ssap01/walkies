<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Staff Modify </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/staff.css">
    
    <section>
    	<h3>직원 수정 실패</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-danger">※ 직원 수정에 실패했습니다.</p>
    		<a href="/admin/staff/modify" class="btn btn-primary mt50">직원 수정</a>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>