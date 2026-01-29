package org.walkies.reply.item;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;

@Service
public class ReplyItemService {
	
	@Inject
	private ReplyItemPersistence replyItemPersistence;
	
	
	// 용품 댓글 등록
	public void register(ReplyItemVO replyItemVO) throws Exception {
		replyItemPersistence.register(replyItemVO);
	}
	
	// 용품 댓글 목록
	public List<ReplyItemVO> getReplyList(int im_no) throws Exception {
		return replyItemPersistence.getReplyList(im_no);
	}
	
	// 용품 댓글 조회
	public ReplyItemVO getReplyItemOne(ReplyItemVO replyItemVO) throws Exception {
		return replyItemPersistence.getReplyItemOne(replyItemVO);
	}
	
	// 용품 댓글 수정
	public void modify(ReplyItemVO replyItemVO) throws Exception {
		replyItemPersistence.modify(replyItemVO);
	}
	
	// 용품 댓글 삭제
	public void delete(ReplyItemVO replyItemVO) throws Exception {
		replyItemPersistence.delete(replyItemVO);
	}

}