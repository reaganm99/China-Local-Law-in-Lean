import Std

/- 《山西省警务辅助人员条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-05-30
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
-/

namespace LocalLaw.«山西省».«本级».«山西省警务辅助人员条例»

/- 原文
第十八条　辅警薪酬标准应当根据其职业特点、分类分级管理方式以及所从事工作，参照当地上年度在岗职工平均工资合理确定，并动态调整。
-/

/- 辅警薪酬标准的确定和调整。以布尔值记录职业特点、分类分级管理、所从事工作、上年当地在岗职工平均工资以及动态调整要求 -/
def meetsPayStandardRequirements
    (occupation categoryAndGrade assignedWork localPriorYearAverage dynamicAdjustment : Bool) :
    Bool :=
  occupation && categoryAndGrade && assignedWork && localPriorYearAverage && dynamicAdjustment

theorem missingWageReference_fails (occupation categoryAndGrade assignedWork dynamicAdjustment : Bool) :
    meetsPayStandardRequirements occupation categoryAndGrade assignedWork false dynamicAdjustment =
      false := by
  simp [meetsPayStandardRequirements]

example : meetsPayStandardRequirements true true true true true = true := by decide
example : meetsPayStandardRequirements true true true true false = false := by decide

/- 原文
第二十八条　辅警在履行职责过程中，遇有可能影响其公正履职的情形需要回避的，应当回避。当事人或者其法定代理人有权提出回避申请。
前款规定的回避，由辅警所在的公安机关决定。
-/

/- 辅警履职回避义务和申请权。可能影响公正履职且需要回避时触发回避义务，当事人及其法定代理人均可申请，由辅警所在公安机关决定 -/
inductive RecusalApplicant where
  | party
  | legalRepresentative
  | other

def mayRequestRecusal : RecusalApplicant → Bool
  | .party | .legalRepresentative => true
  | .other => false

def mustRecuse (mayAffectImpartiality needsRecusal : Bool)
    (_application : Option RecusalApplicant) : Bool :=
  mayAffectImpartiality && needsRecusal

theorem recusalRequiredWithoutApplication :
    mustRecuse true true none = true := by decide

example : mayRequestRecusal .legalRepresentative = true := by decide
example : mayRequestRecusal .other = false := by decide
example : mustRecuse true false (some .party) = false := by decide

end LocalLaw.«山西省».«本级».«山西省警务辅助人员条例»
