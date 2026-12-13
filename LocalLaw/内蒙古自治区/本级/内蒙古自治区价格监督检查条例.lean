import Std

/- 《内蒙古自治区价格监督检查条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2015-05-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区价格监督检查条例»

/- 原文
第九条　价格主管部门实施价格监督检查警示告诫措施，可以采取公告、会议、书面、约谈等方式。
价格主管部门实施价格监督检查警示告诫措施包含以下内容：
(一)警示告诫的对象；
(二)价格法律、法规和政策的规定；
(三)警示告诫对象应当履行的价格义务；
(四)不规范的价格行为表现形式；
(五)对警示告诫对象规范价格行为的意见、要求、期限等；
(六)警示告诫对象违反法律、法规应当承担的责任。
-/

/- 警示告诫的内容与方式。六项法定内容均须具备，公告和约谈并不改变内容要求 -/
inductive WarningMethod where
  | announcement | meeting | writing | interview | other

structure WarningContents where
  target : Bool
  legalBasis : Bool
  pricingObligations : Bool
  irregularConduct : Bool
  correctiveRequirements : Bool
  liability : Bool

def completeWarning (contents : WarningContents) : Bool :=
  contents.target && contents.legalBasis && contents.pricingObligations &&
  contents.irregularConduct && contents.correctiveRequirements && contents.liability

def warningContentCheck (_method : WarningMethod) (contents : WarningContents) : Bool :=
  completeWarning contents

theorem warning_missing_liability (contents : WarningContents)
    (missing : contents.liability = false) :
    warningContentCheck .announcement contents = false ∧
      warningContentCheck .interview contents = false := by
  simp [warningContentCheck, completeWarning, missing]

example : warningContentCheck .writing ⟨true, true, true, true, true, true⟩ = true := by decide
example : warningContentCheck .meeting ⟨true, false, true, true, true, true⟩ = false := by decide

/- 原文
第十一条　价格监督检查机构进行调查或者检查时，当事人及有关人员应当在规定时间内，如实提供价格监督检查所需资料，不得拒绝提供或者提供虚假资料，不得作虚假陈述。
-/

/- 价格监督检查中的资料与陈述义务。调查或检查中须在规定时限内如实提供所需资料且不得作虚假陈述 -/
inductive ReviewEvent where
  | investigation | inspection | other

inductive MaterialsResponse where
  | truthfulInTime | truthfulLate | refused | falseMaterials

def reviewDutySatisfied (event : ReviewEvent) (materials : MaterialsResponse)
    (falseStatement : Bool) : Bool :=
  match event, materials with
  | .other, _ => true
  | _, .truthfulInTime => !falseStatement
  | _, _ => false

theorem false_statement_fails_duty (materials : MaterialsResponse) :
    reviewDutySatisfied .investigation materials true = false ∧
      reviewDutySatisfied .inspection materials true = false := by
  cases materials <;> decide

example : reviewDutySatisfied .inspection .truthfulInTime false = true := by decide
example : reviewDutySatisfied .investigation .truthfulLate false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区价格监督检查条例»
