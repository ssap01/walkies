<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Item Register </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    
    <section>
    	<h3>용품 등록 실패</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-danger">※ 용품 등록에 실패했습니다.</p>
    		<a href="/admin/item/register" class="btn btn-primary mt50">용품 등록</a>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>