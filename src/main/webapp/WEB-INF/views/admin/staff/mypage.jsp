<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Staff </span>MYPAGE</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/staff.css">
    
    <section>
		<ul class="staff-info-wrap">
			<li><%-- staff은 세션명이다. --%>
				<h4>${staff.staff_name} 님</h4>
				<p>아이디 : ${staff.staff_id}</p>
				<c:if test="${staff.staff_gender eq 'm'}">
				<%-- staff_gender 변수의 값이 'm'이면 --%>
				<p>성 별 : 남자</p>
				</c:if>
				<c:if test="${staff.staff_gender eq 'w'}">
				<%-- staff_gender 변수의 값이 'w'이면 --%>
				<p>성 별 : 여자</p>
				</c:if>
				<p>부 서 : ${staff.staff_part}</p>
				<p>직 급 : ${staff.staff_position}</p>
				<p>메 일 : ${staff.staff_mail}</p>
				<p>전 화 : ${staff.staff_phone}</p>
				<p>
				<c:if test="${staff.staff_approval != 0}">
				<%-- staff_approval 변수의 값이 '1'이면 --%>
					승인여부 : 승인
				</c:if>
				<c:if test="${staff.staff_approval == 0}">
				<%-- staff_approval 변수의 값이 '0'이면 --%>
					승인여부 : 미승인
				</c:if>
				</p>
				<%-- JSTL을 사용해 날짜 출력 형식을 '0000년 00월 00일'로 변경하여 출력한다. --%>
				<p>등록일 : <fmt:formatDate value="${staff.staff_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				<p>수정일 : <fmt:formatDate value="${staff.staff_moddate}" pattern="yyyy년 MM월 dd일" /></p>

				<div class="staff-group-btn">
					<a href="/admin/staff/modify?staff_id=${staff.staff_id}" class="btn btn-success btn-lg">수 정</a>
					<%-- 사용자 요청 URL에 데이터를 포함(URI)하여 전달한다. staff_id 변수에 로그인한 직원의 아이디 값을 저장하여 전달한다. --%>
				</div>
			</li>
		</ul>		
    </section>

<%@ include file="../include/footer.jsp" %>