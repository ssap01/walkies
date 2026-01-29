<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file="include/header.jsp" %>
	<link rel="stylesheet" href="/resources/css/adm-index.css">

    <div class="adm-bn">
    	<h2><span>Walkies </span>ADMIN</h2>
    </div>
    
    <section>
    	<div class="progress-wrap">
	    	<div class="progress-result">
	    		<h4>회원 성별 분석</h4>
	    		<p>총인원 : ${mb_total} 명 / 남성 : ${m_cnt} 명 / 여성 : ${w_cnt} 명</p>
	    		<progress id="m_cnt" max="${mb_total}" value="${m_cnt}" class="progress-blue"></progress>
	    		<progress id="w_cnt" max="${mb_total}" value="${w_cnt}" class="progress-red"></progress>
	    		<input type="hidden" id="mb_total" value="${mb_total}">
	    		<div class="gender-txt gender-txt1">
	    			<strong id="m_result"></strong> <strong>%</strong>
	    		</div>
	    		<div class="gender-txt gender-txt2">
	    			<strong id="w_result"></strong> <strong>%</strong>
	    		</div>
	    	</div>
	    	<script>
	    		var mb_total = $('#mb_total').val();
	    		var m_cnt = $('#m_cnt').val();
	    		var w_cnt = $('#w_cnt').val();
	    		
	    		$('#m_result').text(Math.round(m_cnt / mb_total * 100));
	    		$('#w_result').text(Math.round(w_cnt / mb_total * 100));
	    	</script>
	    	
	    	<div class="progress-result">
	    	</div>
	    	
	    	<div class="progress-result">
	    	</div>
	    </div>
	    
	    <h3>용품 대여 목록</h3>
	    <ul class="adm-walkies title">
    		<li>회원명</li>
    		<li>전화번호</li>
    		<li>용품명</li>
    		<li>대여가격</li>
    		<li>대여상태</li>
    		<li>대여 시작일</li>
    		<li>대여 종료일</li>
    		<li>대여 반납일</li>
    		<li></li>
    	</ul>
    	
	    <div class="adm-wrap">
	    	<c:forEach var="rid" items="${rentalList}">
	    	<ul class="adm-walkies list">
	    		<li>${rid.mb_name}</li>
	    		<li>${rid.mb_phone}</li>
	    		<li>${rid.im_name}</li>
	    		<li>${rid.im_rental_price}</li>
	    		<li>${rid.im_rental_able}</li>
	    		<li>${rid.ri_start_date}</li>
	    		<li>${rid.ri_end_date}</li>
	    		<li>${rid.ri_return_date}</li>
	    		<li>
	    			<a href="/admin/rental/return?ri_no=${ridto.ri_no}&im_no=${ridto.im_no}" class="btn btn-sm btn-success">반납</a>
	    			<a href="" class="btn btn-sm btn-danger">삭제</a>
	    		</li>
	    	</ul>
	    	</c:forEach>
	    </div>
	    
	    
	    <h3>희망 용품 목록</h3>
	    <ul class="adm-hopeitem title">
    		<li>용품명</li>
    		<li>브랜드</li>
    		<li>제조사</li>
    		<li>입고상태</li>
    		<li>아이디</li>
    		<li>회원명</li>
    		<li>닉네임</li>
    		<li>전화번호</li>
    		<li></li>
    	</ul>
    	
	    <div class="adm-wrap">
	    	<c:forEach var="hi" items="${hopeItemList}">
	    	<ul class="adm-hopeitem list">
	    		<li>${hi.hi_name}</li>
	    		<li>${hi.hi_brand}</li>
	    		<li>${hi.hi_manufacturer}</li>
	    		<li>${hi.hi_result}</li>
	    		<li>${hi.mb_id}</li>
	    		<li>${hi.mb_name}</li>
	    		<li>${hi.mb_nickname}</li>
	    		<li>${hi.mb_phone}</li>
	    		<li>
	    			<c:if test="${hi.hi_result == 0}">
						<a href="/admin/hope/setStock?hi_no=${hi.hi_no}" class="btn btn-primary btn-sm">입 고</a>
					</c:if>
					<a href="" class="btn btn-danger btn-sm">삭 제</a>
	    		</li>
	    	</ul>
	    	</c:forEach>
	    </div>
    	
    </section>

<%@ include file="include/footer.jsp" %>