<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>Walkies</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<link rel="stylesheet" href="/resources/css/reset.css">
<style>
	.container {width:325px; margin:0 auto; padding:25px 5px;}
	.search-wrap {display:flex;}
	.search-wrap button {width:180px; margin-left:5px;}
	
	.close {position:fixed; right:15px; bottom:25px;}
	
	.addr-msg {margin-top:15px;}
</style>
</head>
<body>
	<div class="container">
		<%-- 주소 검색 --%>
		<form action="/admin/member/get_zipcode" method="post">
		<div class="search-wrap">
			<input type="search" name="area3" placeholder="동 입력" required class="form-control">
			<button type="submit" class="btn btn-dark">주소 검색</button>
		</div>
		</form>
		
		<button type="button" onclick="self.close()" class="btn btn-danger close">닫기</button>
		
		<div class="alert alert-primary addr-msg">
			※ 주소를 클릭하면 우편번호와 주소가 자동으로 입력됩니다.
		</div>
		
		<%-- 주소 목록(우편번호) --%>
		<div class="addr-list">
			<c:forEach var="addr" items="${addrList}">
			<a href="javascript:sendAddr('${addr.zipcode}', '${addr.area1}', '${addr.area2}', '${addr.area3}', '${addr.area4}')">
				${addr.zipcode} ${addr.area1} ${addr.area2} ${addr.area3} ${addr.area4}
			</a>
			</c:forEach>
		</div>
	</div>
	
	<script>
		function sendAddr(zipcode, area1, area2, area3, area4) {
			var address = area1+' '+area2+' '+area3+' '+area4;
			
			opener.document.mb_mod_frm.mb_zipcode.value = zipcode;
			opener.document.mb_mod_frm.mb_addr.value = address;
			
			self.close();
		}
	</script>
</body>
</html>