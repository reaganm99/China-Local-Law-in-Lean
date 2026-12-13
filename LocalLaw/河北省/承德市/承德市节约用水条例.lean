import Std

/- 《承德市节约用水条例》
承德市人民代表大会常务委员会 · 索引公布日 2024-07-31，施行日 2024-08-10
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
-/

namespace LocalLaw.«河北省».«承德市».«承德市节约用水条例»

/- 原文
第九条　市、县级人民政府水行政主管部门会同有关部门依据用水总量和用水效率控制指标，制定本行政区域年度用水计划，实施用水定额管理，推进水资源集约节约利用。
-/

/- 年度用水计划依据。市、县级人民政府水行政主管部门会同有关部门依据用水总量和用水效率控制指标制定年度用水计划 -/
def article9PlanningBasis (totalUseIndicator efficiencyIndicator : Bool) : Bool :=
  totalUseIndicator && efficiencyIndicator

theorem article9_requires_efficiency_indicator (totalUseIndicator : Bool) :
    article9PlanningBasis totalUseIndicator false = false := by
  cases totalUseIndicator <;> rfl

example : article9PlanningBasis true true = true := rfl
example : article9PlanningBasis false true = false := rfl

/- 原文
第二十九条　建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，以及生产、销售或者在生产经营中使用国家明令淘汰的落后的、耗水量高的技术、工艺、设备和产品的，由有关部门依照《中华人民共和国水法》有关规定给予处罚。
-/

/- 建设项目节水设施处罚情形。节水设施未建成或者未达国家规定要求且擅自投入使用的，由有关部门按水法有关规定给予处罚 -/
def article29FacilityPenaltyApplies
    (unauthorizedUse completed meetsNationalRequirements : Bool) : Bool :=
  unauthorizedUse && (!completed || !meetsNationalRequirements)

theorem article29_unauthorized_use_with_noncompliant_facilities (completed : Bool) :
    article29FacilityPenaltyApplies true completed false = true := by
  cases completed <;> rfl

example : article29FacilityPenaltyApplies true false true = true := rfl
example : article29FacilityPenaltyApplies false false false = false := rfl
example : article29FacilityPenaltyApplies true true true = false := rfl

end LocalLaw.«河北省».«承德市».«承德市节约用水条例»
