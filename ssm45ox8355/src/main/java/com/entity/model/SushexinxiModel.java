package com.entity.model;

import com.entity.SushexinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;
import java.io.Serializable;
 

/**
 * 宿舍信息
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2025-05-09 17:19:28
 */
public class SushexinxiModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 宿舍数
	 */
	
	private String susheshu;
		
	/**
	 * 楼层数
	 */
	
	private String loucengshu;
		
	/**
	 * 宿舍类型
	 */
	
	private String susheleixing;
		
	/**
	 * 宿舍分类
	 */
	
	private String sushefenlei;
		
	/**
	 * 图片
	 */
	
	private String tupian;
		
	/**
	 * 宿舍详情
	 */
	
	private String sushexiangqing;
		
	/**
	 * 宿管账号
	 */
	
	private String suguanzhanghao;
		
	/**
	 * 宿管姓名
	 */
	
	private String suguanxingming;
				
	
	/**
	 * 设置：宿舍数
	 */
	 
	public void setSusheshu(String susheshu) {
		this.susheshu = susheshu;
	}
	
	/**
	 * 获取：宿舍数
	 */
	public String getSusheshu() {
		return susheshu;
	}
				
	
	/**
	 * 设置：楼层数
	 */
	 
	public void setLoucengshu(String loucengshu) {
		this.loucengshu = loucengshu;
	}
	
	/**
	 * 获取：楼层数
	 */
	public String getLoucengshu() {
		return loucengshu;
	}
				
	
	/**
	 * 设置：宿舍类型
	 */
	 
	public void setSusheleixing(String susheleixing) {
		this.susheleixing = susheleixing;
	}
	
	/**
	 * 获取：宿舍类型
	 */
	public String getSusheleixing() {
		return susheleixing;
	}
				
	
	/**
	 * 设置：宿舍分类
	 */
	 
	public void setSushefenlei(String sushefenlei) {
		this.sushefenlei = sushefenlei;
	}
	
	/**
	 * 获取：宿舍分类
	 */
	public String getSushefenlei() {
		return sushefenlei;
	}
				
	
	/**
	 * 设置：图片
	 */
	 
	public void setTupian(String tupian) {
		this.tupian = tupian;
	}
	
	/**
	 * 获取：图片
	 */
	public String getTupian() {
		return tupian;
	}
				
	
	/**
	 * 设置：宿舍详情
	 */
	 
	public void setSushexiangqing(String sushexiangqing) {
		this.sushexiangqing = sushexiangqing;
	}
	
	/**
	 * 获取：宿舍详情
	 */
	public String getSushexiangqing() {
		return sushexiangqing;
	}
				
	
	/**
	 * 设置：宿管账号
	 */
	 
	public void setSuguanzhanghao(String suguanzhanghao) {
		this.suguanzhanghao = suguanzhanghao;
	}
	
	/**
	 * 获取：宿管账号
	 */
	public String getSuguanzhanghao() {
		return suguanzhanghao;
	}
				
	
	/**
	 * 设置：宿管姓名
	 */
	 
	public void setSuguanxingming(String suguanxingming) {
		this.suguanxingming = suguanxingming;
	}
	
	/**
	 * 获取：宿管姓名
	 */
	public String getSuguanxingming() {
		return suguanxingming;
	}
			
}
