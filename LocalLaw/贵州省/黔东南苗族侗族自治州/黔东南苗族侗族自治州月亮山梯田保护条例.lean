import Std

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
黔东南苗族侗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
-/

namespace LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州月亮山梯田保护条例»

/- 原文
第十五条　梯田保护区范围内重大项目的建设应当征求月亮山梯田利害关系人和有关方面的意见，必要时组织召开听证会。
-/

/- 梯田保护区内重大项目建设。征求利害关系人与有关方面意见，必要时组织听证会 -/
def majorProjectProcedureMet (stakeholdersConsulted othersConsulted hearingNeeded hearingHeld : Bool) : Bool :=
  stakeholdersConsulted && othersConsulted && (!hearingNeeded || hearingHeld)

theorem majorProjectRequiresHearingWhenNecessary (hearingHeld : Bool) :
    majorProjectProcedureMet true true true hearingHeld = hearingHeld := rfl

example : majorProjectProcedureMet true true false false = true := rfl
example : majorProjectProcedureMet true false false false = false := rfl
example : majorProjectProcedureMet true true true false = false := rfl

/- 原文
第二十九条　利用梯田文化景观资源、农作物季节性景观资源、民族特色村寨和传统村落景观资源等开展经营活动的单位、个人，应当与资源提供者建立收益分享机制或者补偿机制。
梯田保护区范围内的经营业态应当与月亮山梯田优秀传统文化相协调。
-/

/- 使用梯田等景观资源开展经营活动且位于保护区内。与资源提供者建立收益分享或者补偿机制，业态须与优秀传统文化协调 -/
def landscapeBusinessConditionsMet (revenueSharing compensation culturallyCompatible : Bool) : Bool :=
  (revenueSharing || compensation) && culturallyCompatible

theorem compensationSatisfiesMechanismRequirement (revenueSharing : Bool) :
    landscapeBusinessConditionsMet revenueSharing true true = true := by
  cases revenueSharing <;> rfl

example : landscapeBusinessConditionsMet true false true = true := rfl
example : landscapeBusinessConditionsMet false false true = false := rfl
example : landscapeBusinessConditionsMet true true false = false := rfl

end LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州月亮山梯田保护条例»
