<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Rental Item </span>LIST</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    
    <script>
		$(function(){
			$('#staff-search').keyup(function(){
				var value = $(this).val().toLowerCase();
				
				$('.im-info-wrap > li').filter(function(){
					$(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
				});
			});
		});
	</script>
    
    <section>
	    <div class="search-wrap">
			<input type="search" id="staff-search" placeholder="검색어 입력" class="form-control">
		</div>
		
		<ul class="im-info-wrap">
		<c:forEach var="ridto" items="${rentalList}">
			<li>
				<h4>${ridto.im_name}</h4>
				<p class="brand">브랜드 : ${ridto.im_brand}</p>
				<p>제조사 : ${ridto.im_manufacturer}</p>
				<p>대여가격 : ${ridto.im_rental_price}</p>
				<p class="rental_able">
				<c:if test="${ridto.im_rental_able == 0}">
					용품상태 : 검토중
				</c:if>
				<c:if test="${ridto.im_rental_able == 1}">
					용품상태 : 대여 가능
				</c:if>
				<c:if test="${ridto.im_rental_able == 2}">
					용품상태 : 대여중
				</c:if>
				</p>
				
				<p>아이디 : ${ridto.mb_id}</p>
				<p>이름 : ${ridto.mb_name}</p>
				<p>닉네임 : ${ridto.mb_nickname}</p>
				<p>전화번호 : ${ridto.mb_phone}</p>
				<p>주소 : ${ridto.mb_zipcode} | ${ridto.mb_addr}</p>
				
				<p>대여 시작일 : ${ridto.ri_start_date}</p>
				<p>대여 종료일 : ${ridto.ri_end_date}</p>
				<p>대여 반납일 : ${ridto.ri_return_date}</p>
				
				<div class="im-info-btn">
					<a href="/admin/rental/return?ri_no=${ridto.ri_no}&im_no=${ridto.im_no}" class="btn btn-success btn-lg">반 납</a>
				</div>
			</li>
		</c:forEach>
		</ul>
    </section>

<%@ include file="../include/footer.jsp" %>