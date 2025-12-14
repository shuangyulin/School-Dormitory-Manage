package com.entity.view;

import com.entity.FangkeshenbaoEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 访客申报
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
@TableName("fangkeshenbao")
public class FangkeshenbaoView  extends FangkeshenbaoEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public FangkeshenbaoView(){
	}
 
 	public FangkeshenbaoView(FangkeshenbaoEntity fangkeshenbaoEntity){
 	try {
			BeanUtils.copyProperties(this, fangkeshenbaoEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
