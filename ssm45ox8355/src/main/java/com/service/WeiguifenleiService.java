package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.WeiguifenleiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.WeiguifenleiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.WeiguifenleiView;


/**
 * 违规分类
 *
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
public interface WeiguifenleiService extends IService<WeiguifenleiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WeiguifenleiVO> selectListVO(Wrapper<WeiguifenleiEntity> wrapper);
   	
   	WeiguifenleiVO selectVO(@Param("ew") Wrapper<WeiguifenleiEntity> wrapper);
   	
   	List<WeiguifenleiView> selectListView(Wrapper<WeiguifenleiEntity> wrapper);
   	
   	WeiguifenleiView selectView(@Param("ew") Wrapper<WeiguifenleiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WeiguifenleiEntity> wrapper);

   	

}

