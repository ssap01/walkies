<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Item </span>REGISTER</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    <script src="/resources/ckeditor/ckeditor.js"></script>
    <%-- 용품 상세 설명 작성에 CKEditor 사용을 위해 ckeditor.js를 포함시킨다. --%>
    
    <section>
	    <form action="/admin/item/register" method="post" enctype="multipart/form-data">
	    <%--
	    첨부 파일 업로드를 위해 form 요소에 enctype="multipart/form-data"를 추가한다.
	    ① 입력폼에 입력한 값은 ItemVO의 인스턴스 변수에 저장하여 tbl_item 테이블에 저장한다.
	    ② 첨부 파일 업로드(서버 폴더에 저장)는 UploadFileService 객체에서 수행한다.
	    --%>
	    	<input type="hidden" name="staff_id" value="${staff.staff_id}">
	    	<%-- 직원이 아니면 용품 등록을 못하도록 tbl_item 테이블의 staff_id 컬럼에서 tbl_staff 테이블의 staff_id 컬럼으로 외래키를 설정했다. 로그인한 직원의 아이디(세션(staff)에 있는 staff_id 변수의 값)를 ItemVO의 인스턴스 변수 staff_id에 저장한 후 tbl_item 테이블에 저장한다. --%>
	    	<%-- input 요소의 type 속성값이 hidden이면 브라우저에 출력되지 않는다. --%>
	    	<%-- input 요소 중 type="file"인 요소는 첨부 파일을 선택할 수 있는 [찾아보기] 버튼을 제공한다. 첨부 파일은 덮어쓰기 방지를 위해 파일명을 변경한 후 ItemVO의 인스턴스 변수 im_thumbnail에 저장한 후 tbl_item 테이블에 저장한다. --%>
	    	<ul class="im-reg-wrap">
	    		<li><input type="text" name="im_name" placeholder="용품명 입력" autofocus required class="form-control"></li>
	    		<li><input type="text" name="im_brand" placeholder="브랜드 입력" required class="form-control"></li>
	    		<li><input type="text" name="im_manufacturer" placeholder="제조사 입력" required class="form-control"></li>
	    		<li><input type="date" name="im_year" placeholder="제조연도 입력" required class="form-control"></li>
	    		<li><input type="number" name="im_rental_price" placeholder="대여가격 입력" class="form-control"></li>
	    		<li>
	    			<label>용품 유형 : </label>
	    			<input id="stroller" type="radio" name="im_type" value="유모차" checked>
				    <label for="stroller" class="btn btn-secondary btn-blank">유모차</label>
				    <input id="toy" type="radio" name="im_type" value="장난감">
				    <label for="toy" class="btn btn-secondary btn-blank">장난감</label>
				    <input id="collar_harness" type="radio" name="im_type" value="목줄/하네스">
				    <label for="collar_harness" class="btn btn-secondary btn-blank">목줄/하네스</label>
				    <input id="bed_cushion" type="radio" name="im_type" value="침대/방석">
				    <label for="bed_cushion" class="btn btn-secondary btn-blank">침대/방석</label>
	    		</li>
	    		<li>
	    			<label>용품 사진 첨부 : </label>
	    			<input type="file" name="file" class="form-control">
	    			<%-- name 속성값인 file에는 원본 첨부 파일이 저장된다. --%>
	    			<%-- UploadFileService 객체에서 UUID 클래스의 randomUUID()로 랜덤한 값(중복 X)을 얻어서 파일명을 변경한 후 ItemVO의 인스턴스 변수 im_thumbnail에 저장하여 덮어쓰기를 방지한다. --%>
	    		</li>
	    		<li>
	    			<label>용품 상세 설명</label>
	    			<textarea id="contents" name="im_content" class="form-control"></textarea>
					<script>
						var ckeditor_config = { // CKEditor 설정
							width: '100%',
							height: '500px',
							resize_enable: false,
							enterMode: CKEDITOR.ENTER_BR, // enter 키를 누르면 줄바꿈
							shiftEnterMode: CKEDITOR.ENTER_P,
							filebrowserUploadUrl: "/common/ckUpload"
							// 사용자 요청 URL(CkUploadController에서 매핑한다.)
						};
				
						CKEDITOR.replace("contents", ckeditor_config);
						// CKEditor가 적용된 <textarea>로 변경한다.
					</script>
	    		</li>
	    		<li><input type="text" name="im_model_no" placeholder="모델 번호 입력" required class="form-control"></li>
	    		<li><input type="text" name="im_serial_no" placeholder="일련 번호 입력" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-lg btn-dark">용품 등록</button>
	    			<a href="/admin/item/list" class="btn btn-lg btn-primary">용품 목록</a>
	    		</li>
	    	</ul>
	    </form>
    </section>

<%@ include file="../include/footer.jsp" %>