<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Item Rental </span>LIST</h2>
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
	    <div class="im-search-wrap">
			<input type="search" id="staff-search" placeholder="검색어 입력" class="form-control">
		</div>
		
		<ul class="im-info-wrap">
		<c:forEach var="ridto" items="${itemList}">
			<li>
				<h4>${ridto.im_name}</h4>
				<img src="/attach/${ridto.im_thumbnail}">
				<p class="brand">브랜드 : ${ridto.im_brand}</p>
				<p>제조사 : ${ridto.im_manufacturer}</p>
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
				<p>대여 시작일 : ${ridto.ri_start_date}</p>
				<p>대여 종료일 : ${ridto.ri_end_date}</p>
				<p>대여 반납일 : ${ridto.ri_return_date}</p>
			</li>
		</c:forEach>
		</ul>		
    </section>

<%@ include file="../include/footer.jsp" %>