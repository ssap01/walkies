<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Hope Item </span>REGISTER</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <section>
	    <form action="/user/hope/register" method="post">
	    	<input type="hidden" name="mb_id" value="${member.mb_id}">
	    	
	    	<ul class="mb-frm-wrap">
	    		<li><input type="text" name="hi_name" placeholder="용품명 입력" autofocus required class="form-control"></li>
	    		<li><input type="text" name="hi_brand" placeholder="브랜드 입력" required class="form-control"></li>
	    		<li><input type="text" name="hi_manufacturer" placeholder="제조사 입력" required class="form-control"></li>
	    		<li><input type="date" name="hi_year" placeholder="제조연도 입력" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-lg btn-dark">희망 용품 요청</button>
	    			<a href="/user/hope/list" class="btn btn-lg btn-primary">희망 용품 목록</a>
	    		</li>
	    	</ul>
	    </form>
    </section>

<%@ include file="../include/footer.jsp" %>