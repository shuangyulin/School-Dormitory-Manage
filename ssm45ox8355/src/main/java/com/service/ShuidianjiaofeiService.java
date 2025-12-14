package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ShuidianjiaofeiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.ShuidianjiaofeiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ShuidianjiaofeiView;


/**
 * 水电缴费
 *
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
public interface ShuidianjiaofeiService extends IService<ShuidianjiaofeiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ShuidianjiaofeiVO> selectListVO(Wrapper<ShuidianjiaofeiEntity> wrapper);
   	
   	ShuidianjiaofeiVO selectVO(@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);
   	
   	List<ShuidianjiaofeiView> selectListView(Wrapper<ShuidianjiaofeiEntity> wrapper);
   	
   	ShuidianjiaofeiView selectView(@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<ShuidianjiaofeiEntity> wrapper);

   	

    List<Map<String, Object>> selectValue(Map<String, Object> params,Wrapper<ShuidianjiaofeiEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params,Wrapper<ShuidianjiaofeiEntity> wrapper);

    List<Map<String, Object>> selectGroup(Map<String, Object> params,Wrapper<ShuidianjiaofeiEntity> wrapper);



}

