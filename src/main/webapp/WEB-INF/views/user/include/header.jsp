<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Walkies</title>
    <link rel="shortcut icon" href="/resources/imgs/common/favicon.ico">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="/resources/css/reset.css">
    <link rel="stylesheet" href="/resources/css/us-common.css">
    <script src="/resources/js/jquery-1.12.4.min.js"></script>
    <script src="/resources/js/dropdown.js"></script>
    <script src="/resources/js/trigger.js"></script>
    <script src="/resources/js/scroll.js"></script>
</head>
<body>
    <header>
        <nav>
            <a href="/user" class="logo">
                <img src="/resources/imgs/common/logo-gold-dt.png" alt="Walkies logo" class="dt">
                <img src="/resources/imgs/common/logo-gold-mb.png" alt="Walkies logo" class="mb">
            </a>
			
            <a href="#" id="trigger">
                <span></span>
                <span></span>
                <span></span>
            </a>
			
            <ul id="main-menu">
                <li>
                    <a href="#">산책 소개</a>
                    <ul class="sub-menu">
                        <li><a href="/user/presentation/walking">산책 정보</a></li>
                        <li><a href="/user/presentation/walkingspots">산책 장소</a></li>
                        <li><a href="/user/presentation/supplies">산책 추천 용품</a></li>
                        <li><a href="/user/presentation/health">반려 건강</a></li>
                        <li><a href="/user/presentation/registration">반려견 등록제</a></li>
                    </ul>
                </li>
				<li><a href="/user/rental/list">산책 용품</a></li>
				<li>
					<a href="#">희망 산책 용품</a>
					<c:if test="${member != null}">
                    <ul class="sub-menu">
                        <li><a href="/user/hope/register">희망 용품 요청</a></li>
                        <li><a href="/user/hope/list">희망 용품 목록</a></li>
                    </ul>
                    </c:if>
				</li>
                <li><a href="/board/list">문의 게시판</a></li>
            </ul>
			
			<c:if test="${member == null}">
            <ul class="top-menu">
                <li><a href="/user/member/login"><span class="dt">로그인</span><i class="bi bi-person mb"></i></a></li>
                <li><a href="/user/member/register"><span class="dt">회원가입</span><i class="bi bi-person-add mb"></i></a></li>
            </ul>
            </c:if>
            
            <c:if test="${member != null}">
		    <ul class="top-menu">
		    	<li class="nickname">${member.mb_nickname} 님</li>
		    	<li class="pet"><a href="/user/pet/register" title="마이펫">마이펫</a></li>
		        <li><a href="/user/member/logout" title="로그아웃"><span class="dt">로그아웃</span><i class="bi bi-person-dash-fill mb"></i></a></li>
		        <li><a href="/user/member/mypage" title="마이페이지"><span class="dt">마이페이지</span><i class="bi bi-person-lines-fill mb"></i></a></li>
		    </ul>
		    </c:if>
        </nav>
    </header>
    
    
    
    
    
    
    
    
