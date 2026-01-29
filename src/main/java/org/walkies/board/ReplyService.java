package org.walkies.board;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.walkies.board.BoardPersistence;
import org.walkies.board.ReplyPersistence;
import org.walkies.board.ReplyVO;

@Service
public class ReplyService {
	
	@Inject
	private ReplyPersistence replyPersistence;
	
	@Inject
	private BoardPersistence boardPersistence;

	
	@Transactional
	public void write(ReplyVO rvo) throws Exception {
		boardPersistence.upReplyCnt(rvo);
		replyPersistence.write(rvo);
	}

	public List<ReplyVO> getReplyList(int bno) throws Exception {
		return replyPersistence.getReplyList(bno);
	}

	public ReplyVO getReplyOne(ReplyVO rvo) throws Exception {
		return replyPersistence.getReplyOne(rvo);
	}

	public void modify(ReplyVO rvo) throws Exception {
		replyPersistence.modify(rvo);
	}

	@Transactional
	public void delete(ReplyVO rvo) throws Exception {
		boardPersistence.downReplyCnt(rvo.getBno());
		replyPersistence.delete(rvo);
	}

}