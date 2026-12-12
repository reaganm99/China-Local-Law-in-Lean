import Std

/- 《丽水市城市市容和环境卫生管理条例》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市城市市容和环境卫生管理条例»

/- 原文
第二十条　机动车、非机动车应当在划定的停车区域有序停放，不得占用盲道、消防通道，不得影响市容和通行。
住宅小区范围内，两端连接主次干道、允许社会机动车通行、具有城市道路功能的道路的车辆停放由公安机关交通管理部门管理。
本条第二款规定之外，属于住宅小区范围内的其他公共场所的车辆停放，由住宅小区的责任人进行管理，对乱停乱放影响通行的车主或者驾驶人及时进行劝阻；对不听从劝阻的，报告公安机关依法处理。
城市人行道的车辆停放由城市管理行政执法部门管理。
-/

/- 第二款。住宅小区内道路须同时具备干道连接、社会机动车通行和城市道路功能，停车由公安机关交通管理部门管理 -/
def trafficPoliceParking (inEstate connectsArterials publicVehicleAccess urbanRoadFunction : Bool) : Bool :=
  inEstate && connectsArterials && publicVehicleAccess && urbanRoadFunction

theorem noPublicVehicleAccess (inEstate connectsArterials urbanRoadFunction : Bool) :
    trafficPoliceParking inEstate connectsArterials false urbanRoadFunction = false := by
  simp [trafficPoliceParking]

example : trafficPoliceParking true true true true = true := rfl
example : trafficPoliceParking true false true true = false := rfl

/- 原文
第二十九条　装饰、装修房屋产生的建筑垃圾和废弃的家具、电器等大件垃圾，应当按照物业服务人或者社区居民委员会在责任区内指定的地点堆放，并及时清运。
随意倾倒前款规定的垃圾的，依照《中华人民共和国生态环境法典》第一千一百六十九条的规定予以处罚。
-/

/- 第一款。该款所列垃圾须堆放在物业服务人或社区居委会于责任区内指定的地点，并及时清运 -/
def coveredWasteHandling (inResponsibilityArea propertyDesignated committeeDesignated timelyRemoval : Bool) : Bool :=
  inResponsibilityArea && (propertyDesignated || committeeDesignated) && timelyRemoval

theorem untimelyRemovalFails (inResponsibilityArea propertyDesignated committeeDesignated : Bool) :
    coveredWasteHandling inResponsibilityArea propertyDesignated committeeDesignated false = false := by
  simp [coveredWasteHandling]

example : coveredWasteHandling true false true true = true := rfl
example : coveredWasteHandling false true false true = false := rfl

end LocalLaw.«浙江省».«丽水市».«丽水市城市市容和环境卫生管理条例»
