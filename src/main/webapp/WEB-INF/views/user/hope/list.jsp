<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Hope Item </span>LIST</h2>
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
		<c:forEach var="hivo" items="${hopeItemList}">
			<li>
				<h4>${hivo.hi_name}</h4>
				<p class="brand">브랜드 : ${hivo.hi_brand}</p>
				<p>제조사 : ${hivo.hi_manufacturer}</p>
				<p>제조연도 : ${hivo.hi_year}</p>
				<p>
				<c:if test="${hivo.hi_result == 0}">
					입고상태 : 검토중
				</c:if>
				<c:if test="${hivo.hi_result == 1}">
					입고상태 : 입고 완료
				</c:if>
				</p>
				<p>등록일 : <fmt:formatDate value="${hivo.hi_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				<p>수정일 : <fmt:formatDate value="${hivo.hi_moddate}" pattern="yyyy년 MM월 dd일" /></p>
			</li>
		</c:forEach>
		</ul>
    </section>

<%@ include file="../include/footer.jsp" %>