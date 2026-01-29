<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Staff </span>MODIFY</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/staff.css">
    
    <section>
	    <form action="/admin/staff/modify" method="post">
	    	<ul class="staff-mod-frm">
	    		<li><input type="text" name="staff_id" value="${modify.staff_id}" readonly class="form-control"></li>
	    		<li><input type="text" name="staff_name" value="${modify.staff_name}" required class="form-control"></li>
	    		<li>
	    			<c:set var="gender" value="${modify.staff_gender}" />
	    			<%-- AdminStaffVO 빈의 staff_gender 변수의 값을 gender 변수에 설정한다. --%>
	    			<input id="man" type="radio" name="staff_gender" value="m" <c:if test="${gender eq 'm'}"> checked </c:if>>
	    			<%-- gender 변수의 값이 'm' 이면 radio 버튼에 checked 속성을 넣는다. --%>
	    			<label for="man" class="btn btn-secondary">남성</label>
	    			<input id="woman" type="radio" name="staff_gender" value="w" <c:if test="${gender eq 'w'}"> checked </c:if>>
	    			<%-- gender 변수의 값이 'w' 이면 radio 버튼에 checked 속성을 넣는다. --%>
	    			<label for="woman" class="btn btn-secondary">여성</label>
	    		</li>
	    		<c:if test="${staff.staff_id eq 'admin'}"><%-- staff은 세션명이다. --%>
	    		<%-- 최고 관리자(admin)이 로그인한 경우 부서 설정과 직급 설정을 브라우저에 출력한다. --%>
	    		<li>
	    			<c:set var="part" value="${modify.staff_part}" />
	    			<%-- AdminStaffVO 빈의 staff_part 변수의 값을 part 변수에 설정한다. --%>
	    			<input id="manage" type="radio" name="staff_part" value="관리부" <c:if test="${part eq '관리부'}"> checked </c:if>>
	    			<%-- part 변수의 값이 '관리부' 이면 radio 버튼에 checked 속성을 넣는다. --%>
	    			<label for="manage" class="btn btn-secondary">관리부</label>
	    			<input id="process" type="radio" name="staff_part" value="전산실" <c:if test="${part eq '전산실'}"> checked </c:if>>
	    			<%-- part 변수의 값이 '전산실' 이면 radio 버튼에 checked 속성을 넣는다. --%>
	    			<label for="process" class="btn btn-secondary">전산실</label>
	    		</li>
	    		<li>
	    			<c:set var="position" value="${modify.staff_position}" />
	    			<%-- AdminStaffVO 빈의 staff_position 변수의 값을 position 변수에 설정한다. --%>
	    			<input id="pos7" type="radio" name="staff_position" value="대표이사" <c:if test="${position eq '대표이사'}"> checked </c:if>>
	    			<%-- position 변수의 값이 '대표이사' 이면 radio 버튼에 checked 속성을 넣는다. --%>
	    			<label for="pos7" class="btn btn-secondary">대표이사</label>
	    			<input id="pos6" type="radio" name="staff_position" value="이사" <c:if test="${position eq '이사'}"> checked </c:if>>
	    			<label for="pos6" class="btn btn-secondary">이사</label>
	    			<input id="pos5" type="radio" name="staff_position" value="부장" <c:if test="${position eq '부장'}"> checked </c:if>>
	    			<label for="pos5" class="btn btn-secondary">부장</label>
	    			<input id="pos4" type="radio" name="staff_position" value="과장" <c:if test="${position eq '과장'}"> checked </c:if>>
	    			<label for="pos4" class="btn btn-secondary">과장</label>
	    			<input id="pos3" type="radio" name="staff_position" value="대리" <c:if test="${position eq '대리'}"> checked </c:if>>
	    			<label for="pos3" class="btn btn-secondary">대리</label>
	    			<input id="pos2" type="radio" name="staff_position" value="주임" <c:if test="${position eq '주임'}"> checked </c:if>>
	    			<label for="pos2" class="btn btn-secondary">주임</label>
	    			<input id="pos1" type="radio" name="staff_position" value="사원" <c:if test="${position eq '사원'}"> checked </c:if>>
	    			<label for="pos1" class="btn btn-secondary">사원</label>
	    		</li>
	    		</c:if>
	    		<li><input type="email" name="staff_mail" value="${modify.staff_mail}" class="form-control"></li>
	    		<li><input type="tel" name="staff_phone" value="${modify.staff_phone}" class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-success btn-lg">수 정</button>
	    			<c:if test="${staff.staff_id eq 'admin'}"><%-- 최고 관리자(admin)가 로그인한 경우 --%>
	    			<a href="/admin/staff/list" class="btn btn-info btn-lg">전체 직원 목록</a>
	    			</c:if>
	    			<a href="/admin/staff/mypage" class="btn btn-warning btn-lg">마이페이지</a>
	    		</li>
	    	</ul>
	    </form>
	    
	    <div class="msg-wrap">
    		<p class="alert alert-success">
    			※ 비밀번호는 암호화 되어 있어 변경할 수 없습니다.
    			비밀번호 변경을 원하는 경우 새 비밀번호로 재 설정해야 합니다.<br>
    			비밀번호 재설정 문의 : <a href="tel:010-2222-1999">010-2222-1999</a>
    			<a href="/admin/staff/changepwd" class="btn btn-dark btn-lg">비밀번호 재설정</a>
    		</p>
    	</div>
    </section>

<%@ include file="../include/footer.jsp" %>