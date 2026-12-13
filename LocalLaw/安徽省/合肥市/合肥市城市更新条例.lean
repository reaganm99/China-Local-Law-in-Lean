import Std

/- 《合肥市城市更新条例》
合肥市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市城市更新条例»

/- 原文
第三十二条　城市更新范围内无法单独出具规划条件或者难以独立开发的零星地块，在符合国土空间详细规划的前提下，经有批准权的人民政府批准，以划拨或者协议有偿使用方式纳入周边地块一并更新。
-/

/- 全文。零星地块符合无法独立出具规划条件或开发困难、规划合规和有权政府批准条件，可经划拨或有偿协议与相邻地块一并更新。 -/
def jointParcelRenewal32 (withinRenewal scatteredParcel noSeparatePlanningConditions difficultStandalone compliesDetailedPlan authorizedGovernmentApproved allocation negotiatedPaidUse : Bool) : Bool := withinRenewal && scatteredParcel && (noSeparatePlanningConditions || difficultStandalone) && compliesDetailedPlan && authorizedGovernmentApproved && (allocation || negotiatedPaidUse)
theorem jointParcelRenewal32Positive : jointParcelRenewal32 true true false true true true false true = true := rfl
example : jointParcelRenewal32 true true false true true true false true = true := rfl
example : jointParcelRenewal32 true true false true true false true false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市城市更新条例»
