import Std

/- 《辽宁省物业管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-05-29
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省物业管理条例»

/- 原文
第三十条　不具备成立业主大会条件的物业管理区域，或者具备成立条件而未成立，且经街道办事处或者乡镇人民政府指导后仍不能成立的物业管理区域，可以由街道办事处或者乡镇人民政府指导物业管理区域所在的居（村）民委员会临时代行业主委员会职责。
-/

/- 居（村）民委员会临时代行业主委员会职责。欠缺成立条件，或者具备条件但未成立且经指导仍不能成立的，可以指导临时代行。 -/
def mayGuideTemporarySubstitution (eligible alreadyEstablished stillUnableAfterGuidance : Bool) : Bool :=
  !eligible || (eligible && !alreadyEstablished && stillUnableAfterGuidance)

theorem mayGuideTemporarySubstitution_iff (eligible established unable : Bool) :
    mayGuideTemporarySubstitution eligible established unable = true ↔
      eligible = false ∨ (eligible = true ∧ established = false ∧ unable = true) := by
  cases eligible <;> cases established <;> cases unable <;> decide

example : mayGuideTemporarySubstitution false false false = true := by decide
example : mayGuideTemporarySubstitution true false true = true := by decide
example : mayGuideTemporarySubstitution true false false = false := by decide

/- 原文
第五十五条　物业服务企业撤离后，仍未选聘到新物业服务企业的，经业主委员会或者业主代表申请，街道办事处或者乡镇人民政府应当进行应急管理。在街道办事处或者乡镇人民政府指导和监督下，居（村）民委员会可以根据应急管理的需要提供基本保洁、秩序维护等服务，服务期限协商确定，费用由业主承担。
-/

/- 街道办事处或乡镇人民政府的应急管理义务。物业企业撤离且未选聘到替代企业，经业主委员会或业主代表申请，应当进行应急管理。 -/
def mustProvideEmergencyManagement (departed replacementSelected committeeApplied representativesApplied : Bool) : Bool :=
  departed && !replacementSelected && (committeeApplied || representativesApplied)

theorem mustProvideEmergencyManagement_iff (departed replacement committee representatives : Bool) :
    mustProvideEmergencyManagement departed replacement committee representatives = true ↔
      departed = true ∧ replacement = false ∧
        (committee = true ∨ representatives = true) := by
  cases departed <;> cases replacement <;> cases committee <;> cases representatives <;> decide

example : mustProvideEmergencyManagement true false false true = true := by decide
example : mustProvideEmergencyManagement true true true true = false := by decide
example : mustProvideEmergencyManagement true false false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省物业管理条例»
