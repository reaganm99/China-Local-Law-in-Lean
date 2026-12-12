import Std

/- 《无锡市水环境保护条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市水环境保护条例»

/- 原文
第二十条　设置入河排污口，或者入河排污口位置、排放方式等需要调整的，应当依法经过生态环境部门批准。
市、县级市、区人民政府应当对本行政区域的入河排污口组织开展排查整治，明确责任主体，实施分类管理。
入河排污口的责任主体应当加强源头治理、排污通道巡查维护和入河排污口整治、规范化建设、维护管理等。
-/

/- 第一款。设置入河排污口或者需要调整其位置、排放方式的，须依法经生态环境部门批准 -/
def riverOutfallApprovalRequired (newOutlet moveOutlet changeDischargeMethod : Bool) : Bool :=
  newOutlet || moveOutlet || changeDischargeMethod

theorem riverOutfallApprovalTriggers :
    ∀ a b c, riverOutfallApprovalRequired a b c = true ↔
      a = true ∨ b = true ∨ c = true := by
  intro a b c
  cases a <;> cases b <;> cases c <;> decide

example : riverOutfallApprovalRequired false false true = true := by decide
example : riverOutfallApprovalRequired false false false = false := by decide

/- 原文
第四十三条　在地下水禁采区，除法律、法规规定的情形外，禁止任何单位和个人取用地下水。
市、县级市、区人民政府应当组织有关部门开展地下水状况调查评价，包括地下水资源调查评价、地下水污染调查评价和水文地质勘查评价等，并采取相应风险防范措施，保障地下水资源安全。地下水状况调查评价结论应当依法向社会公开。
-/

/- 第一款。禁采区内的地下水取用受禁止，法律、法规规定情形除外 -/
def groundwaterTakingProhibited (inProhibitedArea statutoryException : Bool) : Bool :=
  inProhibitedArea && !statutoryException

theorem groundwaterBanConditions :
    ∀ a b, groundwaterTakingProhibited a b = true ↔ a = true ∧ b = false := by
  intro a b
  cases a <;> cases b <;> decide

example : groundwaterTakingProhibited true false = true := by decide
example : groundwaterTakingProhibited true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市水环境保护条例»
