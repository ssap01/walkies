<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Staff </span>LIST</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/staff.css">
    
    <script>
		$(function(){
			$('#staff-search').keyup(function(){
				// $('#staff-search').keyup() : 검색 입력폼에 검색어를 입력하면
				var value = $(this).val().toLowerCase();
				// 검색어를 얻은 후 모두 소문자로 변경하고 value 변수에 저장한다.
				$('.staff-info-wrap > li').filter(function(){
					// filter(keyword) : keyword가 있는 요소를 선택한다.
					$(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
					// $(this).text() : 직원 정보를 얻는다.
					// indexOf(value) > -1 : 검색어(value)에 해당하는 직원 정보가 있는지 검색한다.
					// indexOf(value)는 검색어에 해당하는 직원 정보가 없으면 -1를 반환한다.
					// $(this).toggle() : 검색어에 해당하는 직원 정보가 있는 li 요소만 보여준다.
				});
			});
		});
	</script>
    
    <section>
	    <div class="search-wrap">
			<input type="search" id="staff-search" placeholder="검색어 입력" class="form-control">
		</div>
		
		<ul class="staff-info-wrap">
		<c:forEach var="svo" items="${staffList}">
		<%-- items 속성으로 Controller에서 전달한 List를 받는다. --%>
		<%-- var 속성으로 List에 있는 AdminStaffVO 하나를 순번(index)에 따라 받는다. --%>
		<%-- li 요소 내부에서 AdminStaffVO의 인스턴스 변수에 저장된 값을 브라우저에 출력한다. --%>
			<li>
				<h4>${svo.staff_name} 님</h4>
				<p>아이디 : ${svo.staff_id}</p>
				<p>
				<%-- JSTL을 사용해 staff_gender 변수의 값이 m인 경우 '성 별 : 남자'를 브라우저에 출력한다. --%>
				<c:if test="${svo.staff_gender eq 'm'}">
					성 별 : 남자
				</c:if>
				<%-- JSTL을 사용해 staff_gender 변수의 값이 w인 경우 '성 별 : 여자'를 브라우저에 출력한다. --%>
				<c:if test="${svo.staff_gender eq 'w'}">
					성 별 : 여자
				</c:if>
				</p>
				<p>부 서 : ${svo.staff_part}</p>
				<p>직 급 : ${svo.staff_position}</p>
				<p>메 일 : ${svo.staff_mail}</p>
				<p>전 화 : ${svo.staff_phone}</p>
				<p>
				<%-- JSTL을 사용해 staff_approval 변수의 값이 1인 경우 '승인여부 : 승인'를 브라우저에 출력한다. --%>
				<c:if test="${svo.staff_approval != 0}">
					승인여부 : 승인
				</c:if>
				<%-- JSTL을 사용해 staff_approval 변수의 값이 0인 경우 '승인여부 : 미승인'를 브라우저에 출력한다. --%>
				<c:if test="${svo.staff_approval == 0}">
					승인여부 : 미승인
				</c:if>
				</p>
				<%-- JSTL을 사용해 날짜 출력 형식을 '0000년 00월 00일'로 변경하여 출력한다. --%>
				<p>등록일 : <fmt:formatDate value="${svo.staff_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				<p>수정일 : <fmt:formatDate value="${svo.staff_moddate}" pattern="yyyy년 MM월 dd일" /></p>
				<%-- JSTL을 사용해 최고 관리자(admin)인 경우만 수정, 삭제 버튼을 브라우저에 출력한다. --%>
				<c:if test="${staff.staff_id eq 'admin'}"><%-- staff은 세션명이다. --%>
				<div class="staff-group-btn">
					<a href="/admin/staff/modify?staff_id=${svo.staff_id}" class="btn btn-success btn-lg">수 정</a>
					<%-- 사용자 요청 URL에 데이터를 포함(URI)하여 전달한다. staff_id 변수에 직원의 아이디 값을 저장하여 전달한다. --%>
					<a href="/admin/staff/delete?staff_id=${svo.staff_id}" class="btn btn-danger btn-lg">삭 제</a>
				</div>
				</c:if>
			</li>
		</c:forEach>
		</ul>		
    </section>

<%@ include file="../include/footer.jsp" %>