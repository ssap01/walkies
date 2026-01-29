<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Item Delete </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    
    <section>
    	<h3>용품 삭제 실패</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-danger">※ 용품 삭제에 실패했습니다.</p>
    		<a href="/admin/item/list" class="btn btn-primary mt50">용품 목록</a>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>