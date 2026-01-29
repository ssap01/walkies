<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Item Register </span>RESULT</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    
    <section>
    	<h3>희망 용품 등록 성공</h3>
    	
    	<div class="msg-wrap">
    		<p class="alert alert-primary">※ 희망 용품 등록에 성공했습니다.</p>
    		<a href="/admin/hope/list" class="btn btn-primary mt50">희망 용품 요청 목록</a>
    	</div>
    	
    	<div class="msg-wrap">
	    	<p class="alert alert-warning">희망 용품을 등록한 후 희망 용품가 입고 되면 희망 용품 목록에서 입고 버튼을 눌러 입고 처리 하세요.</p>
	   	</div>
    </section>

<%@ include file="../include/footer.jsp" %>