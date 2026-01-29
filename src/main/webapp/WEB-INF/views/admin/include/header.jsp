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
    <link rel="shortcut icon" href="/resources/imgs/favicon.ico">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="/resources/css/reset.css">
    <link rel="stylesheet" href="/resources/css/adm-common.css">
    <script src="/resources/js/jquery-1.12.4.min.js"></script>
    <script src="/resources/js/dropdown.js"></script>
    <script src="/resources/js/trigger.js"></script>
</head>
<body>
	<nav>
	    <h1><a href="/admin" class="logo"><span>Walkies </span>ADMIN</a></h1>
	    
	    <a href="#" id="trigger">
	        <span></span>
	        <span></span>
	        <span></span>
	    </a>

	    <ul id="main-menu">
	        <li>
	            <a href="#">회원 관리</a>
	            <ul class="sub-menu">
	                <li><a href="/admin/member/list">회원 목록</a></li>
	                <li><a href="/admin/member/nonlist">비회원 목록</a></li>
	            </ul>
	        </li>
	        <li>
	            <a href="#">직원 관리</a>
	            <ul class="sub-menu">
	            	<c:if test="${staff.staff_id eq 'admin'}">
	                <li><a href="/admin/staff/list">전체 직원 목록</a></li>
	                <li><a href="/admin/staff/disapproval_list">비승인 직원 목록</a></li>
	            	</c:if>
	            	<c:if test="${staff.staff_part eq '관리부'}">
	                <li><a href="/admin/staff/partlist?staff_part=${staff.staff_part}">관리부 직원 목록</a></li>
					</c:if>
					<c:if test="${staff.staff_part eq '전산실'}">
	                <li><a href="/admin/staff/partlist?staff_part=${staff.staff_part}">전산실 직원 목록</a></li>
	            	</c:if>
	            </ul>
	        </li>
	        <li>
	        	<a href="#">용품 관리</a>
	        	<ul class="sub-menu">
	        		<li><a href="/admin/item/list">용품 목록</a></li>
	        		<c:if test="${staff.staff_part eq '관리부' or staff.staff_id eq 'admin'}">
	        		<%-- 직원의 부서가 '관리부'이거나 '최고 관리자'만 용품 등록 메뉴를 브라우저에 출력한다. --%>
	                <li><a href="/admin/item/unable_list">미입고 용품 목록</a></li>
	                <li><a href="/admin/item/register">용품 등록</a></li>
	                </c:if>
	            </ul>
	        </li>
	        <c:if test="${staff.staff_part eq '관리부' or staff.staff_id eq 'admin'}">
	        <li><a href="/admin/rental/list">용품 대여 목록</a></li>
	        <li><a href="/admin/hope/list">희망 용품 요청 목록</a></li>
	        </c:if>
	        <li><a href="/board/list">문의 게시판</a></li>
	    </ul>
		
		<c:if test="${staff == null}">
	    <ul class="top-menu">
	        <li><a href="/admin/staff/login"><span class="dt">로그인</span><i class="bi bi-person-check-fill mb"></i></a></li>
	        <li><a href="/admin/staff/register"><span class="dt">직원가입</span><i class="bi bi-person-plus-fill mb"></i></a></li>
	    </ul>
	    </c:if>

		<c:if test="${staff != null}">
	    <ul class="top-menu">
	    	<li>${staff.staff_name} 님</li>
	        <li><a href="/admin/staff/logout"><span class="dt">로그아웃</span><i class="bi bi-person-dash-fill mb"></i></a></li>
	        <li><a href="/admin/staff/mypage"><span class="dt">마이페이지</span><i class="bi bi-person-lines-fill mb"></i></a></li>
	    </ul>
	    </c:if>
	</nav>