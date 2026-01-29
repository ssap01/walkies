<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Item Rental </span>REGISTER</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/rental.css">
    
	<section>
	    <form action="/user/rental/register" method="post">
	    	<input type="hidden" name="im_no" value="${item.im_no}">
	    	<input type="hidden" name="mb_id" value="${member.mb_id}">
	    	
	    	<ul class="ri-frm-wrap">
	    		<li>
	    			<label>용품 대여 시작일 : </label>
	    			<input type="date" name="ri_start_date" autofocus required class="form-control">
	    		</li>
	    		<li>
	    			<label>용품 대여 종료일 : </label>
	    			<input type="date" name="ri_end_date" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-lg btn-danger">용품 대여</button>
	    			<a href="/user/rental/list" class="btn btn-lg btn-primary">용품 목록</a>
	    		</li>
	    	</ul>
	    </form>
	    
	    <div class="msg-wrap">
    		<p class="alert alert-danger">
    			※ 대여 시작일은 3일 이내로 입력하세요.<br>
    			※ 대여 시작일을 3일 이내로 입력하지 않으면 용품 대여가 반납됩니다.
    		</p>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>