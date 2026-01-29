<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Staff </span>REGISTER</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/staff.css">
    
    <script>
    	$(function(){
    		// Ajax는 비동기식(새로고침과 페이지 전환이 없음)으로 데이터를 처리한다.
			// Ajax는 데이터 형식으로 JSON(JavaScript Object Notation) 형식({속성:속성값})을 사용한다.
    		$('#staff-id-check').click(function(){
    			
    			if ($('#staff-id').val().trim().length === 0) { // 아이디 입력폼에 값이 없는 경우
        			alert('아이디 입력폼에 아이디를  입력하세요.');
        			$('#staff-id').val('');
        			$('#staff-id').focus();
        		} else {
        			var id = {staff_id: $('#staff-id').val()};
        			// { }(JSON 형식)는 자바스크립트 객체(JavaScript Object)이다.
        			
        			$.ajax(
        				{
        					url: '/admin/staff/idcheck', // 사용자 요청 URL은 Controller에서 매핑한다.
        					type: 'post', // 데이터 전달 방식(Get 또는 Post)을 지정한다.
        					data: id, // Controller의 메소드로 전달되는 데이터이다.
        					
        					success: function(data) {
        						// 아이디가 중복되면 Controller에서 data 변수에 'success'가 전달된다.
        						// 아이디 중복이 없으면 Controller에서 data 변수에 null이 전달된다.
        						if (data === 'success') { // 아이디가 중복된 경우
        							$('#id-check-msg').text('※ 아이디가 중복되어 사용할 수 없습니다.');
        							$('#staff-id').val(''); // 아이디 입력폼의 값을 제거한다.
        							$('#staff-id').focus(); // 아이디 입력폼에 커서를 위치시킨다.
        							$('#reg-btn').attr('disabled', 'disabled'); // 관리자 가입 버튼을 비활성화 시킨다.
        						} else { // 사용 가능한 아이디인 경우
        							$('#id-check-msg').text('※ 입력한 아이디는 사용 가능한 아이디입니다.');
        							$('#reg-btn').removeAttr('disabled'); // disabled 속성을 제거하여 관리자 가입 버튼을 활성화 시킨다.
        						}
        					}
        				}
        			); // ajax() - end
        			
        		} // if - end
        		
    		}); // $('#staff-id-check').click() - end
    		
    	});
    </script>
    
    <section>
	    <form name="reg_frm" action="/admin/staff/register" method="post">
	    	<ul class="staff-reg-frm">
	    		<li>
	    			<input id="staff-id" type="text" name="staff_id" placeholder="아이디 입력" autofocus class="form-control">
	    			<button id="staff-id-check" type="button" class="btn btn-secondary">아이디중복확인</button>
	    		</li>
	    		<li><p id="id-check-msg" class="staff-msg">※ 아이디중복확인 버튼을 눌러 아이디 중복을 확인하세요.</p></li>
	    		<li><input type="password" name="staff_pw" placeholder="비밀번호 입력" class="form-control"></li>
	    		<li><input type="password" name="staff_repw" placeholder="비밀번호 확인" class="form-control"></li>
	    		<li><input type="text" name="staff_name" placeholder="이름 입력" class="form-control"></li>
	    		<li>
	    			<input id="man" type="radio" name="staff_gender" value="m">
	    			<label for="man" class="btn btn-secondary btn-blank">남성</label>
	    			<input id="woman" type="radio" name="staff_gender" value="w">
	    			<label for="woman" class="btn btn-secondary btn-blank">여성</label>
	    		</li>
	    		<li><input type="email" name="staff_mail" placeholder="이메일 입력" class="form-control"></li>
	    		<li><input type="tel" name="staff_phone" placeholder="전화번호 입력" class="form-control"></li>
	    		<li>
	    			<button id="reg-btn" type="button" onclick="checkData()" class="btn btn-dark btn-lg" disabled="disabled">직원 가입</button>
	    			<%-- 직원 가입 버튼을 클릭하면 입력폼에 입력된 값에 대한 유효성 검증을 하는 checkData()를 호출한다. --%>
	    			<a href="/admin/staff/login" class="btn btn-primary btn-lg">로그인</a>
	    		</li>
	    	</ul>
	    </form>
    </section>
    
    <script>
    	function checkData() { // 입력폼에 입력된 값에 대한 유효성 검증 함수
    		
    		if(document.reg_frm.staff_id.value=="") { // 아이디 입력폼에 값이 없으면
    			// document(html 문서).reg_frm(form 요소의 이름).staff_id(입력폼의 이름).value(값을 얻음)
    			alert("아이디를 입력하세요.");
    			document.reg_frm.staff_id.focus(); // 아이디 입력폼에 커서를 위치시킨다.
    			return; // checkData()를 종료한다.
    		}
    		
    		if(document.reg_frm.staff_pw.value=="") { // 비밀번호 입력폼에 값이 없으면
    			alert("비밀번호를 입력하세요.");
    			document.reg_frm.staff_pw.focus(); // 비밀번호 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		if(document.reg_frm.staff_repw.value=="") { // 비밀번호 확인 입력폼에 값이 없으면
    			alert("비밀번호 확인을 입력하세요.");
    			document.reg_frm.staff_repw.focus(); // 비밀번호 확인 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		if(document.reg_frm.staff_pw.value != document.reg_frm.staff_repw.value) {
    			// 비밀번호 입력폼과 비밀번호 확인 입력폼에 입력한 값이 다르면
    			alert("비밀번호가 일치하지 않습니다.");
    			document.reg_frm.staff_repw.value="";
    			// 비밀번호 확인 입력폼의 값을 공백처리한다.
    			document.reg_frm.staff_repw.focus();
    			// 비밀번호 확인 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		if(document.reg_frm.staff_name.value=="") { // 이름 입력폼에 값이 없으면
    			alert("이름을 입력해 주세요.");
    			document.reg_frm.staff_name.focus(); // 이름 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		if(document.reg_frm.staff_mail.value=="") { // 메일 입력폼에 값이 없으면
    			alert("이메일을 입력해 주세요.");
    			document.reg_frm.staff_mail.focus(); // 메일 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    	    var str=document.reg_frm.staff_mail.value; // email 입력폼에 입력한 값을 얻는다.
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
    	          alert('이메일 형식이 잘못되었습니다.\n\r다시 입력해 주세요!');
    		      document.reg_frm.staff_mail.focus();
    			  return;
    	    }
    	    
    		if(document.reg_frm.staff_phone.value=="") { // 전화번호 입력폼에 값이 없으면
    			alert("전화번호를 입력하세요.");
    			document.reg_frm.staff_phone.focus(); // 전화번호 입력폼에 커서를 위치시킨다.
    			return;
    		}
    		
    		document.reg_frm.submit(); // 유효성 검증이 완료되면 서브밋을 수행한다.
    		
    	}    	
    </script>

<%@ include file="../include/footer.jsp" %>