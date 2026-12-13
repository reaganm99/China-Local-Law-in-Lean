import Std

/- 《宜昌市城区建筑物外立面管理条例》
宜昌市人民代表大会常务委员会 · 索引公布日 2017-04-07，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
-/

namespace LocalLaw.«湖北省».«宜昌市».«宜昌市城区建筑物外立面管理条例»

/- 原文
第十四条　任何单位和个人不得有下列行为：
（一）在本市城区主要街道两侧建筑物和重点地区临街建筑物的阳台外、窗外和屋顶吊挂、堆放有碍市容的物品；
（二）损坏、擅自拆除建筑物外立面统一设置的各类设施或者改变其位置、规格、式样以及颜色；
[（三）擅自]{.smallcaps}在建筑物外立面开门开窗，改设橱窗；
（四）擅自在建筑物外立面设置显示屏等发光设施；
（五）擅自在建筑物外立面涂写、刻画、张贴；
（六）擅自在建筑物外立面搭建建筑物、构筑物；
（七）其他违反本市城市容貌标准的行为。
-/

/- 第（四）项擅设发光设施。禁止擅自在建筑物外立面设置显示屏等发光设施。 -/
def prohibitedFacadeLighting (installsLightEmittingFacility onBuildingFacade unauthorized : Bool) : Bool :=
  installsLightEmittingFacility && onBuildingFacade && unauthorized

theorem prohibitedFacadeLighting_requires_unauthorized (installsLightEmittingFacility onBuildingFacade unauthorized : Bool)
    (h : prohibitedFacadeLighting installsLightEmittingFacility onBuildingFacade unauthorized = true) : unauthorized = true := by
  unfold prohibitedFacadeLighting at h
  exact (Bool.and_eq_true_iff.mp h).2

example : prohibitedFacadeLighting true true true = true := by decide
example : prohibitedFacadeLighting true true false = false := by decide

end LocalLaw.«湖北省».«宜昌市».«宜昌市城区建筑物外立面管理条例»
