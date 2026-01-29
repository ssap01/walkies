package org.walkies.board;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.walkies.board.BoardPersistence;
import org.walkies.board.BoardVO;
import org.walkies.board.ReplyPersistence;

@Service
public class BoardService {
	
	@Inject
	private BoardPersistence boardPersistence;
	
	@Inject
	private ReplyPersistence replyPersistence;
	

	// 게시물 목록
	public List<BoardVO> getBoardList() throws Exception {
		return boardPersistence.getBoardList();
	}
	
	// 게시물 개수
	public int getCount() throws Exception {
		return boardPersistence.getCount();
	}
	
	// 게시물 조회
	public BoardVO getBoardOne(int bno) throws Exception {
		return boardPersistence.getBoardOne(bno);
	}
	
	// 게시물 조회수 증가
	public void upCount(int bno) throws Exception {
		boardPersistence.upCount(bno);
	}
	
	// 게시물 등록
	public void register(BoardVO bvo) throws Exception {
		boardPersistence.register(bvo);
	}

	

	

	public void update(BoardVO bvo) throws Exception {
		boardPersistence.update(bvo);
	}

	@Transactional
	public void delete(int bno) throws Exception {
		replyPersistence.boardReplyDelete(bno);
		boardPersistence.delete(bno);
	}

}