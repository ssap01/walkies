<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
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
		<c:forEach var="hidto" items="${hopeItemList}">
			<li>
				<h4>${hidto.hi_name}</h4>
				<p class="brand">브랜드 : ${hidto.hi_brand}</p>
				<p>제조사 : ${hidto.hi_manufacturer}</p>
				<p>제조연도 : ${hidto.hi_year}</p>
				<p>
				<c:if test="${hidto.hi_result == 0}">
					입고상태 : 검토중
				</c:if>
				<c:if test="${hidto.hi_result == 1}">
					입고상태 : 입고 완료
				</c:if>
				</p>
				<p>아이디 : ${hidto.mb_id}</p>
				<p>이 름 : ${hidto.mb_name}</p>
				<p>닉네임 : ${hidto.mb_nickname}</p>
				<p>전화번호 : ${hidto.mb_phone}</p>
				<p>등록일 : <fmt:formatDate value="${hidto.hi_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				<p>수정일 : <fmt:formatDate value="${hidto.hi_moddate}" pattern="yyyy년 MM월 dd일" /></p>
				
				<c:if test="${staff.staff_part eq '관리부' or staff.staff_id eq 'admin'}">
				<div class="im-group-btn">
				<c:if test="${hidto.hi_result == 0}">
					<a href="/admin/hope/register?hi_name=${hidto.hi_name}&hi_brand=${hidto.hi_brand}&hi_manufacturer=${hidto.hi_manufacturer}&hi_year=${hidto.hi_year}" class="btn btn-success btn-lg">신규 용품 등록</a>
					<a href="/admin/hope/setStock?hi_no=${hidto.hi_no}" class="btn btn-warning btn-lg">입 고</a>
				</c:if>
				<c:if test="${hidto.hi_result == 1}">
					<a href="/admin/item/list" class="btn btn-success btn-lg">용품 목록</a>
				</c:if>
					<a href="" class="btn btn-danger btn-lg">삭 제</a>
				</div>
				</c:if>
			</li>
		</c:forEach>
		</ul>
    </section>

<%@ include file="../include/footer.jsp" %>