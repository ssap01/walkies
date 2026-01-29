<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

	<link rel="stylesheet" href="/resources/css/staff.css">
	
	<div class="adm-bn">
		<h2><span>Member </span>MODIFY</h2>
	</div>
	
	<section>
		<form name="mb_mod_frm" action="/admin/member/modify" method="post" autocomplete="off">
			<ul class="mb-frm-wrap mb-mod-wrap">
				<li><input type="text" name="mb_id" value="${modify.mb_id}" readonly disabled class="form-control"></li>
				<li><input type="text" name="mb_nickname" value="${modify.mb_nickname}" readonly disabled class="form-control">
				<li><input type="text" name="mb_name" value="${modify.mb_name}" required class="form-control"></li>
				<li>
					<c:set var="gender" value="${modify.mb_gender }" />
					<input id="man" type="radio" name="mb_gender" value="남자" <c:if test="${gender eq 'm'}"> checked </c:if>>
					<label for="man" class="btn btn-default">남 자</label>
					<input id="woman" type="radio" name="mb_gender" value="여자" <c:if test="${gender eq 'w'}"> checked </c:if>>
					<label for="woman" class="btn btn-default">여 자</label>
				</li>
				<li><input type="email" name="mb_mail" value="${modify.mb_mail}" class="form-control"></li>
				<li><input type="tel" name="mb_phone" value="${modify.mb_phone}" class="form-control"></li>
				<li>
					<input type="text" name="mb_zipcode" value="${modify.mb_zipcode}" readonly class="form-control">
					<button onclick="getZipcode()" type="button" class="btn btn-secondary">우편번호 찾기</button>
				</li>
				<li><input type="text" name="mb_addr" value="${modify.mb_addr}" class="form-control"></li>
				<li>
					<input type="number" name="mb_state" value="${modify.mb_state}" class="form-control">
					<p class="mb-msg">※ 비회원은 0, 회원은 1을 입력하세요.</p>
				</li>
				<li>
					<button id="register-btn" type="submit" class="btn btn-lg btn-success">수 정</button>
					<a href="/admin/member/list" class="btn btn-lg btn-primary">목 록</a>
				</li>
			</ul>
		</form>

		<div class="msg-wrap">
    		<p class="alert alert-success">
    			비밀번호는 암호화 되어 있어 변경할 수 없습니다.<br>
    			비밀번호 변경을 원하는 경우<br>
    			새 비밀번호로 재 설정해야 합니다.<br>
    			비밀번호 재설정 문의 : <a href="tel:010-2222-1999">010-2222-1999</a>
    			<a href="/admin/member/resetpwd" class="btn btn-lg btn-primary mt30">비밀번호 재설정</a>
    		</p>
    	</div>
	</section>
	
	<script>
		function getZipcode() {
			window.open('/admin/member/get_zipcode', 'Get Zipcode', 'width=350,height=450,scrollbars=yes');
		}
	</script>

<%@ include file="../include/footer.jsp" %>