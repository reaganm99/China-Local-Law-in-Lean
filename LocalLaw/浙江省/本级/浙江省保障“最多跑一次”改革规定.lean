import Std

/- 《浙江省保障“最多跑一次”改革规定》
浙江省人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
-/

namespace LocalLaw.«浙江省».«本级».«浙江省保障“最多跑一次”改革规定»

/- 原文
第十六条　商事登记实行多证合一、一照一码、证照分离、证照联办制度，推行全程电子化登记。
对商事登记环节中的申请材料按照国家规定实行形式审查，申请材料齐全、符合法定形式的，商事登记主管部门应当予以登记。
除涉及前置审批事项或者企业名称核准与企业设立登记不在同一机关的外，企业名称不再实行预先核准，申请人可以在申请办理企业登记时，以自主申报的企业名称一并申请名称核定。
-/

/- 第三款。企业名称可随企业设立登记一并申请核定，前置审批或名称核准与设立登记分属不同机关的情形适用例外。 -/
def canApplyForNameWithRegistration (priorApproval sameAuthority : Bool) : Bool :=
  !priorApproval && sameAuthority

theorem priorApprovalPrecludesJointNameApplication (sameAuthority : Bool) :
    canApplyForNameWithRegistration true sameAuthority = false := by
  rfl

example : canApplyForNameWithRegistration false true = true := by decide
example : canApplyForNameWithRegistration false false = false := by decide

/- 原文
第四十六条　开展"最多跑一次"改革过程中出现失误，但同时符合下列条件的，对有关单位和个人不作负面评价，免除相关责任：
（一）符合国家和省确定的改革方向；
（二）未违反法律、法规禁止性、义务性规定；
（三）决策程序符合法律、法规规定；
（四）勤勉尽责、未牟取私利；
（五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。
-/

/- 改革失误免责条件。将国家和省改革方向、禁止性和义务性规定及决策程序要求、勤勉与未谋私利、三类补救结果纳入规则。 -/
def reformMistakeExemption
    (mistake followsDirections obeysMandatoryRules lawfulProcedure diligent privateGain
      recoveredLoss removedAdverseImpact preventedHarm : Bool) : Bool :=
  mistake && followsDirections && obeysMandatoryRules && lawfulProcedure &&
    diligent && !privateGain && (recoveredLoss || removedAdverseImpact || preventedHarm)

theorem privateGainBarsReformExemption
    (mistake followsDirections obeysMandatoryRules lawfulProcedure diligent
      recoveredLoss removedAdverseImpact preventedHarm : Bool) :
    reformMistakeExemption mistake followsDirections obeysMandatoryRules lawfulProcedure
      diligent true recoveredLoss removedAdverseImpact preventedHarm = false := by
  simp [reformMistakeExemption]

example : reformMistakeExemption true true true true true false false false true = true := by decide
example : reformMistakeExemption true true true true true false false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省保障“最多跑一次”改革规定»
