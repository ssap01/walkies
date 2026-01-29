<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Item </span>LIST</h2>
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
		<c:forEach var="ivo" items="${itemList}">
			<li>
				<h4>${ivo.im_name}</h4>
				<a href="/user/rental/view?im_no=${ivo.im_no}"><img src="/attach/${ivo.im_thumbnail}"></a>
				<p class="brand">브랜드 : ${ivo.im_brand}</p>
				<p>제조연도 : ${ivo.im_year}</p>
				<p class="rental_able">
				<c:if test="${ivo.im_rental_able == 0}">
					용품상태 : 검토중
				</c:if>
				<c:if test="${ivo.im_rental_able == 1}">
					용품상태 : 대여 가능
				</c:if>
				<c:if test="${ivo.im_rental_able == 2}">
					용품상태 : 대여중
				</c:if>
				</p>
				
				<div class="im-rental-btn">
					<a href="/user/rental/view?im_no=${ivo.im_no}" class="btn btn-lg btn-primary">상세보기</a>
				</div>
			</li>
		</c:forEach>
		</ul>
    </section>

<%@ include file="../include/footer.jsp" %>