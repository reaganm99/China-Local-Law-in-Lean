import Std

/- 《江苏省招标投标条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-01-12，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
-/

namespace LocalLaw.«江苏省».«本级».«江苏省招标投标条例»

/- 原文
第六十五条　招标投标行政监督部门应当建立投诉处理机制，依法受理招标投标活动相关投诉，对投诉进行调查、核实和处理。处理投诉期间，不暂停招标投标活动将难以保证公平公正的，招标投标行政监督部门应当责令暂停，但暂停将对国家利益、公共利益造成重大损害的除外。
-/

/- 第二句。处理投诉期间，继续招标投标活动将难以保证公平公正时应责令暂停，但暂停将造成法定重大损害的除外。 -/
def suspensionRequired (handlingComplaint fairnessAtRisk majorHarmToState majorHarmToPublic : Bool) : Bool :=
  handlingComplaint && fairnessAtRisk && !(majorHarmToState || majorHarmToPublic)

theorem noSuspensionDutyWhenMajorHarm (handlingComplaint fairnessAtRisk : Bool) :
    suspensionRequired handlingComplaint fairnessAtRisk true false = false ∧
    suspensionRequired handlingComplaint fairnessAtRisk false true = false := by
  cases handlingComplaint <;> cases fairnessAtRisk <;> decide

example : suspensionRequired true true false false = true := by decide
example : suspensionRequired true false false false = false := by decide

/- 原文
第八十条　不属于依法必须进行招标的项目，由采购人自主确定采购方式，任何单位和个人不得强制其进行招标；采购人采用招标方式采购的，可以简化招标程序，但应当在招标文件中载明，并不得违反法律、行政法规的强制性规定，不得损害国家利益、公共利益和他人合法权益。
-/

/- 第二句。非依法必须招标项目采用招标方式时，简化程序须在招标文件载明，且不得违反强制性规定或损害规定利益、权益。 -/
def simplifiedProcedureAllowed
    (mandatoryTender usesTender disclosed violatesMandatoryRule harmsProtectedInterest : Bool) : Bool :=
  !mandatoryTender && usesTender && disclosed && !violatesMandatoryRule && !harmsProtectedInterest

theorem simplificationRequiresDisclosure
    (mandatoryTender usesTender violatesMandatoryRule harmsProtectedInterest : Bool) :
    simplifiedProcedureAllowed mandatoryTender usesTender false violatesMandatoryRule harmsProtectedInterest =
      false := by
  cases mandatoryTender <;> cases usesTender <;> cases violatesMandatoryRule <;> cases harmsProtectedInterest <;> decide

example : simplifiedProcedureAllowed false true true false false = true := by decide
example : simplifiedProcedureAllowed false true true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省招标投标条例»
