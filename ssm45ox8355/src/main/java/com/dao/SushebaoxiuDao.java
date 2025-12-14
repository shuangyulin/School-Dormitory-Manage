package com.dao;

import com.entity.SushebaoxiuEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.SushebaoxiuVO;
import com.entity.view.SushebaoxiuView;


/**
 * 宿舍报修
 * 
 * @author 
 * @email 
 * @date 2025-05-09 17:19:28
 */
public interface SushebaoxiuDao extends BaseMapper<SushebaoxiuEntity> {
	
	List<SushebaoxiuVO> selectListVO(@Param("ew") Wrapper<SushebaoxiuEntity> wrapper);
	
	SushebaoxiuVO selectVO(@Param("ew") Wrapper<SushebaoxiuEntity> wrapper);
	
	List<SushebaoxiuView> selectListView(@Param("ew") Wrapper<SushebaoxiuEntity> wrapper);

	List<SushebaoxiuView> selectListView(Pagination page,@Param("ew") Wrapper<SushebaoxiuEntity> wrapper);

	
	SushebaoxiuView selectView(@Param("ew") Wrapper<SushebaoxiuEntity> wrapper);
	

    List<Map<String, Object>> selectValue(@Param("params")Map<String, Object> params,@Param("ew") Wrapper<SushebaoxiuEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<SushebaoxiuEntity> wrapper);

    List<Map<String, Object>> selectGroup(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<SushebaoxiuEntity> wrapper);



}
