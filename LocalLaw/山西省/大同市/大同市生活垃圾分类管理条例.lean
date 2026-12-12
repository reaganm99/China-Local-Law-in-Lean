import Std

/-!
《大同市生活垃圾分类管理条例》 · 2025年10月30日通过，2025年11月26日批准，2026年8月26日修正，2026年9月24日批准，国家库索引公布日2026年10月8日
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812

第27条　生活垃圾转运设施内的生活垃圾存放时间不得超过二十四小时。

模型适用于生活垃圾转运设施运营单位，仅形式化第一项的存放时限。存放时长以整秒计。
-/

namespace LocalLaw.«山西省».«大同市».«生活垃圾分类管理»

/- 原文 · 第二十七条（全文）
第二十七条　生活垃圾转运设施的运营单位应当遵守下列规定：
（一）按照规定和技术标准分类接收、存放、转运生活垃圾，生活垃圾存放时间不得超过二十四小时；
（二）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的废气、废渣、噪音、粉尘、污水、渗滤液等，各类污染物排放达到国家、省和本市有关标准；
（三）法律、法规的其他规定。
-/
def meetsStorageLimit (seconds : Nat) : Prop :=
  seconds ≤ 86400

theorem storage_over_limit (seconds : Nat) (h : 86400 < seconds) :
    ¬ meetsStorageLimit seconds := by
  intro meets
  exact Nat.not_lt_of_ge meets h

example : meetsStorageLimit 86400 := by unfold meetsStorageLimit; decide
example : ¬ meetsStorageLimit 86401 := by unfold meetsStorageLimit; decide

end LocalLaw.«山西省».«大同市».«生活垃圾分类管理»
