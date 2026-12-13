import Std

/- 《永州市文明行为促进条例》
永州市人民代表大会常务委员会 · 索引公布日 2022-08-26，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
-/

namespace LocalLaw.«湖南省».«永州市».«永州市文明行为促进条例»

/- 原文
第十四条　倡导下列文明餐饮行为：
（一）节约粮食，适量点餐、取餐，践行"光盘行动"；
（二）文明饮酒，不劝酒、拼酒、酗酒；
（三）不在非用餐公共场所食用刺激性气味强、影响他人的食物；
（四）形成科学的饮食习惯和方式，聚餐时使用公勺、公筷。
-/

/- 第三项。在非用餐公共场所，倡导不食用刺激性气味强且影响他人的食物 -/
def diningAdvisory (nonDiningPublicPlace strongOdor affectsOthers : Bool) : Bool :=
  nonDiningPublicPlace && strongOdor && affectsOthers

theorem diningPlaceExcludesAdvisory (strongOdor affectsOthers : Bool) :
    diningAdvisory false strongOdor affectsOthers = false := rfl

example : diningAdvisory true true true = true := by decide
example : diningAdvisory true true false = false := by decide

/- 原文
第二十五条　在社区文明方面，重点治理下列不文明行为：
（一）在居民小区公共区域乱搭乱建，在楼道、消防通道、安全出口等区域乱堆乱放；
（二）占用居民小区公共区域、公用设施，在建筑物的露台、阳台、屋顶等公共空间种植；
（三）在禁止区域饲养家禽家畜；
（四）擅自接拉电线为电动车辆充电，在高层民用建筑的公共门厅、疏散走道、楼梯间、安全出口处停放电动自行车或者为电动自行车充电；
（五）进行室内装修活动，违反规定作业时间装修或者未采取有效措施造成噪声污染的。
-/

/- 第五项。室内装修违反规定作业时间或未采取有效措施并造成噪声污染的，列为重点治理情形 -/
def renovationPriority (indoor outsideHours effectiveMeasures noisePollution : Bool) : Bool :=
  indoor && (outsideHours || (!effectiveMeasures && noisePollution))

theorem inHoursRenovation (effectiveMeasures noisePollution : Bool) :
    renovationPriority true false effectiveMeasures noisePollution =
      (!effectiveMeasures && noisePollution) := rfl

example : renovationPriority true true true false = true := by decide
example : renovationPriority true false false false = false := by decide

end LocalLaw.«湖南省».«永州市».«永州市文明行为促进条例»


/- 《永州市文明行为促进条例》
永州市人民代表大会常务委员会 · 索引公布日 2022-08-26，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
-/

namespace LocalLaw.«湖南省».«永州市».«永州市文明行为促进条例».Extra9

/- 原文
第九条　倡导下列维护公共环境卫生行为：
（一）爱护公共卫生设施，保持个人卫生，在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（二）在非禁止吸烟场所（区域）吸烟（含电子烟）时合理避开他人；
（三）保持公共厕所卫生，文明如厕。
-/

/- 节选建模：第二项吸烟时合理避开他人的倡导。在非禁止吸烟区域吸烟或者使用电子烟时，本项倡导合理避开他人 -/
inductive Conduct where
  | smoking | electronicSmoking | other

def encouragesAvoidingOthers (smokingProhibited : Bool) (conduct : Conduct) : Bool :=
  match conduct with
  | .smoking | .electronicSmoking => !smokingProhibited
  | .other => false

theorem avoidance_applies_to_both_forms :
    encouragesAvoidingOthers false .smoking = true ∧
    encouragesAvoidingOthers false .electronicSmoking = true := by decide

example : encouragesAvoidingOthers false .electronicSmoking = true := by decide
example : encouragesAvoidingOthers true .smoking = false := by decide
example : encouragesAvoidingOthers false .other = false := by decide

/- 原文
第十五条　倡导下列网络文明行为：
（一）维护网络安全，遵守网络秩序；
（二）文明互动，理性表达，尊重他人权利；
（三）传播健康信息，拒绝网络暴力。
-/

/- 节选建模：第二项文明互动、理性表达及尊重他人权利。在网络互动中倡导文明互动、理性表达、尊重他人权利 -/
inductive Conduct15 where
  | civilInteraction | rationalExpression | respectsOthersRights | unrelated

def encouragesConduct15 (online : Bool) (conduct : Conduct15) : Bool :=
  match conduct with
  | .civilInteraction | .rationalExpression | .respectsOthersRights => online
  | .unrelated => false

theorem all_listed_online_conduct_encouraged :
    encouragesConduct15 true .civilInteraction = true ∧
    encouragesConduct15 true .rationalExpression = true ∧
    encouragesConduct15 true .respectsOthersRights = true := by decide

example : encouragesConduct15 true .rationalExpression = true := by decide
example : encouragesConduct15 false .civilInteraction = false := by decide
example : encouragesConduct15 true .unrelated = false := by decide

end LocalLaw.«湖南省».«永州市».«永州市文明行为促进条例».Extra9
