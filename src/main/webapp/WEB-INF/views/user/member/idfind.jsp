<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Member </span>ID FIND</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <section>
	    <form action="/user/member/idfind" method="post">
	    	<ul class="mb-frm-wrap">
	    		<li><input type="text" name="mb_name" placeholder="이름 입력" autofocus required class="form-control"></li>
	    		<li><input type="email" name="mb_mail" placeholder="이메일 입력" required class="form-control"></li>
	    		<li><input type="tel" name="mb_phone" placeholder="전화번호 입력" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-lg btn-primary">아이디 찾기</button>
	    			<a href="/user/member/register" class="btn btn-lg btn-dark">회원 가입</a>
	    		</li>
	    	</ul>
	    </form>
    </section>

<%@ include file="../include/footer.jsp" %>