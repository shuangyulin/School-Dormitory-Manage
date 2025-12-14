package com.entity.view;

import com.entity.ShuidianjiaofeiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 水电缴费
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
@TableName("shuidianjiaofei")
public class ShuidianjiaofeiView  extends ShuidianjiaofeiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ShuidianjiaofeiView(){
	}
 
 	public ShuidianjiaofeiView(ShuidianjiaofeiEntity shuidianjiaofeiEntity){
 	try {
			BeanUtils.copyProperties(this, shuidianjiaofeiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
