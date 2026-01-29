<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Item Stock </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    
    <section>
    	<h3>희망 용품 입고 처리 성공</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-primary">※ 희망 용품 입고 처리에 성공했습니다.</p>
    		<a href="/admin/item/unable_list" class="btn btn-primary mt50">미입고 용품 목록</a>
    	</div>
    	
    	<div class="msg-wrap">
	    	<p class="alert alert-warning">희망 용품을 입고 처리한 후 미입고 용품 목록에서 전시 버튼을 눌러 용품 목록에 전시하세요.</p>
	   	</div>
    </section>

<%@ include file="../include/footer.jsp" %>