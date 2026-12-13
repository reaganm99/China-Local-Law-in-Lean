import Std

/- 《忻州市节约用水条例》
忻州市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市节约用水条例»

/- 原文
第六条　市、县（市、区）人民政府应当组织开展节约用水宣传教育和科学普及**，**增强全民节水意识。
新闻媒体应当开展节约用水公益宣传，对浪费水资源的行为进行舆论监督。
-/

/- 新闻媒体的节水宣传和舆论监督。新闻媒体应开展节水公益宣传，并对浪费水资源的行为进行舆论监督。 -/
def mediaDutiesMet (publicity oversight : Bool) : Bool :=
  publicity && oversight

theorem publicityWithoutOversightIsInsufficient :
    mediaDutiesMet true false = false := rfl

example : mediaDutiesMet true true = true := rfl
example : mediaDutiesMet false true = false := rfl

/- 原文
第十一条　市、县（市、区）人民政府水行政主管部门应当将下列取用水单位和个人纳入计划用水管理：
（一）纳入取水许可管理的；
（二）从供水单位或公共供水管网取水、不需办理取水许可证并且用水量达到规定用水规模的；
（三）法律、法规规定的其他应当纳入计划用水管理的。
-/

/- 取用水单位和个人纳入计划用水管理。取水许可管理、符合条件的供水取水以及法律法规规定的其他情形，均触发纳入。 -/
def plannedWaterRequired (permitManaged fromSupplier fromPublicNetwork permitExempt
    reachesThreshold otherwiseRequired : Bool) : Bool :=
  permitManaged || ((fromSupplier || fromPublicNetwork) && permitExempt && reachesThreshold) ||
    otherwiseRequired

theorem supplyBelowThresholdDoesNotQualify (fromSupplier fromPublicNetwork : Bool) :
    plannedWaterRequired false fromSupplier fromPublicNetwork true false false = false := by
  cases fromSupplier <;> cases fromPublicNetwork <;> rfl

example : plannedWaterRequired false false true true true false = true := rfl
example : plannedWaterRequired false true false false true false = false := rfl

end LocalLaw.«山西省».«忻州市».«忻州市节约用水条例»
