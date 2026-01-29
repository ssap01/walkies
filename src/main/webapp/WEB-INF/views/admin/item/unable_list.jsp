<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Item </span>LIST</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    
    <script>
		$(function(){
			$('#staff-search').keyup(function(){
				// $('#staff-search').keyup() : 검색 입력폼에 검색어를 입력하면
				var value = $(this).val().toLowerCase();
				// 검색어를 얻은 후 모두 소문자로 변경하고 value 변수에 저장한다.
				$('.im-info-wrap > li').filter(function(){
					// filter(keyword) : keyword가 있는 요소를 선택한다.
					$(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
					// $(this).text() : 직원 정보를 얻는다.
					// indexOf(value) > -1 : 검색어(value)에 해당하는 용품 정보가 있는지 검색한다.
					// indexOf(value)는 검색어에 해당하는 용품 정보가 없으면 -1를 반환한다.
					// $(this).toggle() : 검색어에 해당하는 용품 정보가 있는 li 요소만 보여준다.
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
		<%-- items 속성으로 Controller에서 전달한 List를 받는다. --%>
		<%-- var 속성으로 List에 있는 ItemVO 하나를 순번(index)에 따라 받는다. --%>
		<%-- li 요소 내부에서 ItemVO의 인스턴스 변수에 저장된 값을 브라우저에 출력한다. --%>
			<li>
				<h4>${ivo.im_name}</h4>
				<img src="/attach/${ivo.im_thumbnail}">
				<p class="brand">브랜드 : ${ivo.im_brand}</p>
				<p>제조사 : ${ivo.im_manufacturer}</p>
				<p>제조연도 : ${ivo.im_year}</p>
				<p>대여가격 : <fmt:formatNumber value="${ivo.im_rental_price}" pattern="#,###,### 원" /></p>
				<p>용품유형 : ${ivo.im_type}</p>
				<p>모델번호 : ${ivo.im_model_no}</p>
				<p>일련번호 : ${ivo.im_serial_no}</p>
				<p>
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
				<%-- JSTL을 사용해 날짜 출력 형식을 '0000년 00월 00일'로 변경하여 출력한다. --%>
				<p>등록일 : <fmt:formatDate value="${ivo.im_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				<p class="moddate">수정일 : <fmt:formatDate value="${ivo.im_moddate}" pattern="yyyy년 MM월 dd일" /></p>
				
				<c:if test="${staff.staff_part eq '관리부' or staff.staff_id eq 'admin'}">
				<div class="im-group-btn">
					<a href="/admin/item/rental_able?im_no=${ivo.im_no}" class="btn btn-primary btn-lg">전 시</a>
					<%-- 0 : 검토중, 1 : 대여 가능, 2 : 대여중 --%>
					<a href="/admin/item/modify?im_no=${ivo.im_no}" class="btn btn-success btn-lg">수 정</a>
					<a href="" onclick="deleteItem(${ivo.im_no}, ${ivo.im_name})" class="btn btn-danger btn-lg">삭 제</a>
					<%-- 사용자 요청 URL에 데이터를 포함(URI)하여 전달한다. im_no 변수에 용품 번호 값을 저장하여 전달한다. --%>
				</div>
				</c:if>
			</li>
		</c:forEach>
		</ul>
    </section>
    
    <script>
    	function deleteItem(im_no, im_name) {
    		
    		var result = confirm(im_name+'용품를 삭제 하겠습니까?');
    		
    		if (result) {
    			location.href="/admin/item/delete?im_no="+im_no;
    		}
    		
    	}
    </script>

<%@ include file="../include/footer.jsp" %>