import Std

/- 《辽宁省人力资源市场条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人力资源市场条例»

/- 原文
第十一条　省、市、县人民政府及其有关部门充分发挥人力资源市场引才荐才的作用，吸引集聚各类人才，围绕国家重大战略、本省重大工程和项目，根据重点产业、新兴产业、未来产业等方面的人才需求，积极引育高层次、高技能和急需紧缺人才。
-/

/- 人才引育的行政范围。按省、市、县人民政府及其有关部门和三类人才建模 -/
inductive TalentAuthority
  | province | city | county | other

def article11PriorityTalent (authority : TalentAuthority) (highLevel highSkill urgentShortage : Bool) : Bool :=
  match authority with
  | .province | .city | .county => highLevel || highSkill || urgentShortage
  | .other => false

theorem article11_priority_talent (authority : TalentAuthority) (highLevel highSkill : Bool)
    (localAuthority : authority ≠ .other) :
    article11PriorityTalent authority highLevel highSkill true = true := by
  cases authority <;> simp_all [article11PriorityTalent]

example : article11PriorityTalent .county false true false = true := by decide
example : article11PriorityTalent .other true true true = false := by decide
example : article11PriorityTalent .city false false false = false := by decide

/- 原文
第十五条　市、县人民政府根据本行政区域实际，组织有关部门建设区域性行业性零工市场、功能化便捷化零工驿站，搭建灵活就业人员用工服务平台，创新开展线上线下相结合的零工服务方式，强化零工岗位收集、供需对接，开展技能培训、就业创业指导、困难帮扶服务，推动零工市场便利化、规范化发展。
-/

/- 零工服务中岗位收集和供需对接。市、县人民政府组织有关部门强化这两项工作 -/
def article15EmploymentMatching (cityGovernment countyGovernment gathersPostings matchesSupplyDemand : Bool) : Bool :=
  (cityGovernment || countyGovernment) && gathersPostings && matchesSupplyDemand

theorem article15_matching_pair (city county collects aligns : Bool)
    (h : article15EmploymentMatching city county collects aligns = true) :
    collects = true ∧ aligns = true := by
  simp [article15EmploymentMatching, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : article15EmploymentMatching false true true true = true := by decide
example : article15EmploymentMatching true false true false = false := by decide
example : article15EmploymentMatching false false true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省人力资源市场条例»
