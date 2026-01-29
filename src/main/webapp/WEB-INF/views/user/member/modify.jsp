<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Member </span>MODIFY</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <section>
	    <form name="reg_frm" action="/user/member/modify" method="post">
	    	<ul class="mb-frm-wrap mb-mod-wrap">
	    		<li><input type="text" name="mb_id" value="${member.mb_id}" readonly class="form-control"></li>
	    		<li><input type="text" name="mb_nickname" value="${member.mb_nickname}" readonly class="form-control"></li>
	    		<li><input type="text" name="mb_name" value="${member.mb_name}" required class="form-control"></li>
	    		<li>
	    			<c:set var="gender" value="${member.mb_gender}" />
	    			<input id="man" type="radio" name="mb_gender" value="m" <c:if test="${gender eq 'm'}"> checked </c:if>>
	    			<label for="man" class="btn btn-primary">남성</label>
	    			<input id="woman" type="radio" name="mb_gender" value="w" <c:if test="${gender eq 'w'}"> checked </c:if>>
	    			<label for="woman" class="btn btn-primary">여성</label>
	    		</li>
	    		<li><input type="email" name="mb_mail" value="${member.mb_mail}" required class="form-control"></li>
	    		<li><input type="tel" name="mb_phone" value="${member.mb_phone}" required class="form-control"></li>
	    		<li>
	    			<input type="text" name="mb_zipcode" value="${member.mb_zipcode}" readonly class="form-control">
	    			<button type="button" onclick="getZipcode()" class="btn btn-primary">우편번호찾기</button>
	    		</li>
	    		<li><input type="text" name="mb_addr" value="${member.mb_addr}" class="form-control"></li>
	    		
	    		<li>
	    			<button type="submit" class="btn btn-success btn-lg">수 정</button>
	    			<a href="/user/member/mypage" class="btn btn-warning btn-lg">마이페이지</a>
	    		</li>
	    	</ul>
	    </form>
	    
	    <div class="msg-wrap">
    		<p class="alert alert-success">
    			비밀번호는 암호화 되어 있어 변경할 수 없습니다.<br>
    			비밀번호 변경을 원하는 경우<br>
    			새 비밀번호로 재 설정해야 합니다.<br>
    			비밀번호 재설정 문의 : <a href="tel:010-2222-1999">010-2222-1999</a>
    			<a href="/user/member/resetpwd" class="btn btn-lg btn-primary mt30">비밀번호 재설정</a>
    		</p>
    	</div>
    </section>
    
    <script>
    	function getZipcode() {
    		window.open('/user/member/get_zipcode', 'Get Zipcode', 'width=350, height=450, scrollbars=yes');
    	}
    </script>

<%@ include file="../include/footer.jsp" %>