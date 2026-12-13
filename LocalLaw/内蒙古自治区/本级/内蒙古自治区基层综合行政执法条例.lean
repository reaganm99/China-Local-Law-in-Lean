import Std

/- 《内蒙古自治区基层综合行政执法条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-07-23，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区基层综合行政执法条例»

/- 原文
第五条　基层综合行政执法工作所需经费和装备由旗县级人民政府财政予以保障。严格执行罚缴分离和收支两条线管理制度，不得以罚没款作为经费来源，不得将罚没款作为考核指标。
-/

/- 罚没款的用途和考核约束。罚没款既不得作为经费来源，也不得作为考核指标 -/
def confiscationRestriction (fundingSource performanceMetric : Bool) : Prop :=
  fundingSource = false ∧ performanceMetric = false

theorem confiscationRestriction_iff (fundingSource performanceMetric : Bool) :
    confiscationRestriction fundingSource performanceMetric ↔
      (fundingSource || performanceMetric) = false := by
  unfold confiscationRestriction
  cases fundingSource <;> cases performanceMetric <;> decide

example : confiscationRestriction false false := by
  unfold confiscationRestriction
  decide

example : ¬ confiscationRestriction false true := by
  unfold confiscationRestriction
  decide

/- 原文
第十六条　管辖区域相邻的基层综合行政执法机构查处行政区域接壤地区流动性的违法行为，可以约定共同管辖。约定共同管辖的，报共同的上一级人民政府备案。共同管辖区域内的违法行为，由最先发现的基层综合行政执法机构查处。
管辖权发生争议的，报请共同的上一级人民政府指定管辖。
-/

/- 约定共同管辖的适用范围。相邻机构可就接壤地区的流动性违法行为约定共同管辖 -/
def mayAgreeJointJurisdiction (neighboring sharedBorder mobileConduct : Bool) : Prop :=
  neighboring = true ∧ sharedBorder = true ∧ mobileConduct = true

theorem jointJurisdiction_excludesNonMobileConduct (neighboring sharedBorder : Bool) :
    ¬ mayAgreeJointJurisdiction neighboring sharedBorder false := by
  intro conditions
  cases conditions.2.2

example : mayAgreeJointJurisdiction true true true := by
  unfold mayAgreeJointJurisdiction
  decide

example : ¬ mayAgreeJointJurisdiction true false true := by
  unfold mayAgreeJointJurisdiction
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区基层综合行政执法条例»
