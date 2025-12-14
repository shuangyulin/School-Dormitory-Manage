package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.SushehuodongEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.SushehuodongVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.SushehuodongView;


/**
 * 宿舍活动
 *
 * @author 
 * @email 
 * @date 2025-05-09 17:19:28
 */
public interface SushehuodongService extends IService<SushehuodongEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<SushehuodongVO> selectListVO(Wrapper<SushehuodongEntity> wrapper);
   	
   	SushehuodongVO selectVO(@Param("ew") Wrapper<SushehuodongEntity> wrapper);
   	
   	List<SushehuodongView> selectListView(Wrapper<SushehuodongEntity> wrapper);
   	
   	SushehuodongView selectView(@Param("ew") Wrapper<SushehuodongEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<SushehuodongEntity> wrapper);

   	

}

