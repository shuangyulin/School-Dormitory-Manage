package com.entity.view;

import com.entity.WeiguidengjiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 违规登记
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
@TableName("weiguidengji")
public class WeiguidengjiView  extends WeiguidengjiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public WeiguidengjiView(){
	}
 
 	public WeiguidengjiView(WeiguidengjiEntity weiguidengjiEntity){
 	try {
			BeanUtils.copyProperties(this, weiguidengjiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
