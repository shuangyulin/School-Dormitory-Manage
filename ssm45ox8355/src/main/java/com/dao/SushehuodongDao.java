package com.dao;

import com.entity.SushehuodongEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.SushehuodongVO;
import com.entity.view.SushehuodongView;


/**
 * 宿舍活动
 * 
 * @author 
 * @email 
 * @date 2025-05-09 17:19:28
 */
public interface SushehuodongDao extends BaseMapper<SushehuodongEntity> {
	
	List<SushehuodongVO> selectListVO(@Param("ew") Wrapper<SushehuodongEntity> wrapper);
	
	SushehuodongVO selectVO(@Param("ew") Wrapper<SushehuodongEntity> wrapper);
	
	List<SushehuodongView> selectListView(@Param("ew") Wrapper<SushehuodongEntity> wrapper);

	List<SushehuodongView> selectListView(Pagination page,@Param("ew") Wrapper<SushehuodongEntity> wrapper);

	
	SushehuodongView selectView(@Param("ew") Wrapper<SushehuodongEntity> wrapper);
	

}
