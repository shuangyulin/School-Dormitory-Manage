package com.dao;

import com.entity.WeiguifenleiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.WeiguifenleiVO;
import com.entity.view.WeiguifenleiView;


/**
 * 违规分类
 * 
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
public interface WeiguifenleiDao extends BaseMapper<WeiguifenleiEntity> {
	
	List<WeiguifenleiVO> selectListVO(@Param("ew") Wrapper<WeiguifenleiEntity> wrapper);
	
	WeiguifenleiVO selectVO(@Param("ew") Wrapper<WeiguifenleiEntity> wrapper);
	
	List<WeiguifenleiView> selectListView(@Param("ew") Wrapper<WeiguifenleiEntity> wrapper);

	List<WeiguifenleiView> selectListView(Pagination page,@Param("ew") Wrapper<WeiguifenleiEntity> wrapper);

	
	WeiguifenleiView selectView(@Param("ew") Wrapper<WeiguifenleiEntity> wrapper);
	

}
