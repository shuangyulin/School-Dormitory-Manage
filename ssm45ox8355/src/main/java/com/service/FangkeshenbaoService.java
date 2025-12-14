package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.FangkeshenbaoEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.FangkeshenbaoVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.FangkeshenbaoView;


/**
 * 访客申报
 *
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
public interface FangkeshenbaoService extends IService<FangkeshenbaoEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<FangkeshenbaoVO> selectListVO(Wrapper<FangkeshenbaoEntity> wrapper);
   	
   	FangkeshenbaoVO selectVO(@Param("ew") Wrapper<FangkeshenbaoEntity> wrapper);
   	
   	List<FangkeshenbaoView> selectListView(Wrapper<FangkeshenbaoEntity> wrapper);
   	
   	FangkeshenbaoView selectView(@Param("ew") Wrapper<FangkeshenbaoEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<FangkeshenbaoEntity> wrapper);

   	

}

