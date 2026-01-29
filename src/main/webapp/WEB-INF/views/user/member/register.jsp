<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Member </span>REGISTER</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <script>
    	$(function(){
			// Ajax는 데이터 형식으로 JSON(JavaScript Object Notation) 형식({속성:속성값})을 사용한다.
    		$('#mb-id-check').click(function(){
    			if ($('#mb-id').val().trim().length === 0) { // 아이디 입력폼에 값이 없는 경우
        			alert('아이디 입력폼에 아이디를  입력하세요.');
        			$('#mb-id').val('');
        			$('#mb-id').focus();
        		} else {
        			var id = {mb_id: $('#mb-id').val()};
        			// { }(JSON 형식)는 자바스크립트 객체(JavaScript Object)이다.
        			
        			$.ajax(
        				{
        					url: '/user/member/idcheck', // 사용자 요청 URL은 Controller에서 매핑한다.
        					type: 'post', // 데이터 전달 방식(Get 또는 Post)을 지정한다.
        					data: id, // Controller의 메소드로 전달되는 데이터이다.
        					
        					success: function(data) {
        						// 아이디가 중복되면 Controller에서 data 변수에 'success'가 전달된다.
        						// 아이디 중복이 없으면 Controller에서 data 변수에 null이 전달된다.
        						if (data === 'success') { // 아이디가 중복된 경우
        							$('#id-check-msg').text('※ 아이디가 중복되어 사용할 수 없습니다.');
        							$('#mb-id').val(''); // 아이디 입력폼의 값을 제거한다.
        							$('#mb-id').focus(); // 아이디 입력폼에 커서를 위치시킨다.
        							$('#reg-btn').attr('disabled', 'disabled'); // 회원가입 버튼을 비활성화 시킨다.
        						} else { // 사용 가능한 아이디인 경우
        							$('#id-check-msg').text('※ 입력한 아이디는 사용 가능한 아이디입니다.');
        							$('#mb-id-check').addClass('click'); // 아이디 중복 확인 버튼에 click 클래스명을 추가한다.
        							if ($('#mb-id-check').hasClass('click') && $('#mb-nickname-check').hasClass('click')) { // 아이디 중복 확인 버튼과 닉네임 중복 확인 버튼에 클래스명 click이 있으면
        								$('#reg-btn').removeAttr('disabled');
        								// disabled 속성을 제거하여 회원가입 버튼을 활성화 시킨다.
        							}
        						}
        					}
        				}
        			); // ajax() - end
        		} // if - end
    		}); // $('#mb-id-check').click() - end
    		
    		
			$('#mb-nickname-check').click(function(){
    			if ($('#mb-nickname').val().trim().length === 0) {
        			alert('닉네임 입력폼에 닉네임을  입력하세요.');
        			$('#mb-nickname').val('');
        			$('#mb-nickname').focus();
        		} else {
        			var nickname = {mb_nickname: $('#mb-nickname').val()};
        			
        			$.ajax(
        				{
        					url: '/user/member/nickcheck',
        					type: 'post',
        					data: nickname,
        					
        					success: function(data) {
        						if (data === 'success') {
        							$('#nickname-check-msg').text('※ 닉네임이 중복되어 사용할 수 없습니다.');
        							$('#mb-nickname').val('');
        							$('#mb-nickname').focus();
        							$('#reg-btn').attr('disabled', 'disabled');
        						} else {
        							$('#nickname-check-msg').text('※ 입력한 닉네임은 사용 가능한 닉네임입니다.');
        							$('#mb-nickname-check').addClass('click');
        							if ($('#mb-id-check').hasClass('click') && $('#mb-nickname-check').hasClass('click')) {
        								$('#reg-btn').removeAttr('disabled');
        							}
        						}
        					}
        				}
        			); // ajax() - end
        		} // if - end
    		}); // $('#mb-nickname-check').click() - end
    		
    	});
    </script>
    
    <section>
	    <form name="reg_frm" action="/user/member/register" method="post">
	    	<ul class="mb-frm-wrap mb-reg-wrap">
	    		<li>
	    			<input id="mb-id" type="text" name="mb_id" placeholder="아이디 입력" autofocus class="form-control">
	    			<button id="mb-id-check" type="button" class="btn btn-primary">아이디중복확인</button>
	    		</li>
	    		<li><p id="id-check-msg" class="mb-msg">※ 아이디중복확인 버튼을 눌러 아이디 중복을 확인하세요.</p></li>
	    		<li><input type="password" name="mb_pw" placeholder="비밀번호 입력" class="form-control"></li>
	    		<li><input type="password" name="mb_repw" placeholder="비밀번호 확인" class="form-control"></li>
	    		<li><input type="text" name="mb_name" placeholder="이름 입력" class="form-control"></li>
	    		<li>
	    			<input id="mb-nickname" type="text" name="mb_nickname" placeholder="닉네임 입력" class="form-control">
	    			<button id="mb-nickname-check" type="button" class="btn btn-primary">닉네임중복확인</button>
	    		</li>
	    		<li><p id="nickname-check-msg" class="mb-msg">※ 닉네임중복확인 버튼을 눌러 닉네임 중복을 확인하세요.</p></li>
	    		<li>
	    			<input id="man" type="radio" name="mb_gender" value="m">
	    			<label for="man" class="btn btn-primary btn-blank">남성</label>
	    			<input id="woman" type="radio" name="mb_gender" value="w">
	    			<label for="woman" class="btn btn-primary btn-blank">여성</label>
	    		</li>
	    		<li><input type="email" name="mb_mail" placeholder="이메일 입력" class="form-control"></li>
	    		<li><input type="tel" name="mb_phone" placeholder="전화번호 입력" class="form-control"></li>
	    		<li>
	    			<input type="text" name="mb_zipcode" readonly class="form-control">
	    			<button type="button" onclick="getZipcode()" class="btn btn-primary">우편번호찾기</button>
	    		</li>
	    		<li><input type="text" name="mb_addr" class="form-control"></li>
	    		<li>
	    			<button id="reg-btn" type="button" onclick="checkData()" class="btn btn-dark btn-lg" disabled="disabled">회원 가입</button>
	    			<%-- 회원 가입 버튼을 클릭하면 입력폼에 입력된 값에 대한 유효성 검증을 하는 checkData()를 호출한다. --%>
	    			<a href="/user/member/login" class="btn btn-lg btn-primary">로그인</a>
	    		</li>
	    	</ul>
	    </form>
	    
	    <div class="msg-wrap mt50">
	    	<p class="alert alert-primary">
				※ 우편번호찾기 버튼을 눌러 주소를 검색하세요.<br>
				※ 세부 주소를 입력하세요.
			</p>
	    </div>
    </section>
    
    <script>
    	function getZipcode() {
    		window.open('/user/member/get_zipcode', 'Get Zipcode', 'width=350, height=450, scrollbars=yes');
    		// window.open() : 새 브라우저를 생성하여 띄운다.
    		// 첫번째 매개값 : 사용자 요청 URL, 두번째 매개값 : 새 브라우저 이름, 세번째 매개값 : 옵션
    	}
    
    
    	function checkData() { // 입력폼에 입력된 값에 대한 유효성 검증 함수
    		
    		if(document.reg_frm.mb_id.value=="") { // 아이디 입력폼에 값이 없으면
    			// ※ 자바스크립트는 이름(name 속성값)으로 요소를 선택한다.
    			// document(html 문서).reg_frm(form 요소의 이름).mb_id(입력폼의 이름).value(값을 얻음)
    			alert("아이디 입력폼에 아이디를 입력하세요.");
    			document.reg_frm.mb_id.focus(); // 아이디 입력폼에 커서를 위치시킨다.
    			return; // checkData()를 종료한다.(서브밋 수행 X)
    		}
    		
    		if(document.reg_frm.mb_pw.value=="") { // 비밀번호 입력폼에 값이 없으면
    			alert("비밀번호 입력폼에 비밀번호를 입력하세요.");
    			document.reg_frm.mb_pw.focus(); // 비밀번호 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		if(document.reg_frm.mb_repw.value=="") { // 비밀번호 확인 입력폼에 값이 없으면
    			alert("비밀번호 확인 입력폼에 비밀번호를 입력하세요.");
    			document.reg_frm.mb_repw.focus(); // 비밀번호 확인 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		if(document.reg_frm.mb_pw.value != document.reg_frm.mb_repw.value) {
    			// 비밀번호 입력폼과 비밀번호 확인 입력폼에 입력한 값이 다르면
    			alert("비밀번호가 일치하지 않습니다.");
    			document.reg_frm.mb_repw.value="";
    			// 비밀번호 확인 입력폼의 값을 공백처리한다.
    			document.reg_frm.mb_repw.focus();
    			// 비밀번호 확인 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		if(document.reg_frm.mb_name.value=="") { // 이름 입력폼에 값이 없으면
    			alert("이름 입력폼에 이름을 입력해 주세요.");
    			document.reg_frm.mb_name.focus(); // 이름 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		if(document.reg_frm.mb_mail.value=="") { // 메일 입력폼에 값이 없으면
    			alert("메일 입력폼에 이메일을 입력해 주세요.");
    			document.reg_frm.mb_mail.focus(); // 메일 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    	    var str=document.reg_frm.mb_mail.value; // email 입력폼에 입력한 값을 얻는다.
    	    var atPos = str.indexOf('@'); // 문자열에서 '@'의 인덱스 값을 얻는다.
    	 	// 문자열.indexOf(str)는 문자열에서 지정한 문자열(str)의 인덱스 값을 반환한다.
    	    var atLastPos = str.lastIndexOf('@'); // 문자열에서 '@'가 여러개 존재할 때 마지막 @의 인덱스 값을 얻는다.
    	 	// 문자열.lastIndexOf(str)는 문자열에서 지정한 문자열(str)이 여러개 존재할 경우 마지막 문자열에 해당하는 인덱스 값을 반환한다.
    	    var dotPos = str.indexOf('.'); // 문자열에서 '.' 의 인덱스 값을 얻는다.
    	    var spacePos = str.indexOf(' '); // 문자열에서 공백의 인덱스 값을 얻는다.
    	    var commaPos = str.indexOf(','); // 문자열에서 ',' 의 인덱스 값을 얻는다.
    	    var eMailSize = str.length; // 문자열의 크기를 얻는다.
    		/*
    		※ 이메일 작성 형식에 대한 유효성 검증
    			- atPos > 1 는 '@' 앞에 문자열이 있다.
    			- atPos == atLastPos 는 '@'을 한번만 사용했다.
    			- dotPos > 3 는 .(dot)이 '@' 뒤에 위치하며, '.' 앞에 문자열이 있다.
    			- spacePos == -1 는 공백이 없다.
    			- commaPos == -1 는 ',' 가 없다.
    			- atPos + 1 < dotPos 는 '@' 과 '.' 사이에 문자열이 있다.
    			- dotPos + 1 < eMailSize 는 '.' 뒤에 문자열이 있다.
    		*/
    	    if (atPos > 1 && atPos == atLastPos && 
    		   dotPos > 3 && spacePos == -1 && commaPos == -1 
    		   && atPos + 1 < dotPos && dotPos + 1 < eMailSize);
    	    else {
    	          alert('이메일 형식이 잘못되었습니다.\n다시 입력해 주세요!');
    		      document.reg_frm.mb_mail.focus();
    			  return;
    	    }
    	    
    		if(document.reg_frm.mb_phone.value=="") { // 전화번호 입력폼에 값이 없으면
    			alert("전화번호 입력폼에 전화번호를 입력하세요.");
    			document.reg_frm.mb_phone.focus(); // 전화번호 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		document.reg_frm.submit(); // 유효성 검증이 완료되면 서브밋을 수행한다.
    		
    	}
    </script>

<%@ include file="../include/footer.jsp" %>