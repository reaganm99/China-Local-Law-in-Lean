import Std

/- 《内蒙古自治区计量管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-11-16，施行日 2021-11-16
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区计量管理条例»

/- 原文
第十四条　经营商品或者提供服务按量结算的，应当使用计量器具，保证量值准确，不得估量计费。不具备计量条件并经贸易当事人同意的除外。
-/

/- 按量结算和例外。按量结算原则上应使用计量器具、保证量值准确并禁止估量计费，仅在不具备计量条件且贸易当事人同意时适用例外。 -/
def quantitySettlementRequirements (settlesByQuantity canMeasure partiesAgree : Bool) : Bool :=
  settlesByQuantity && !(!canMeasure && partiesAgree)

theorem availableMeasurementPreservesRequirements (partiesAgree : Bool) :
    quantitySettlementRequirements true true partiesAgree = true := by rfl

example : quantitySettlementRequirements true false true = false := by decide
example : quantitySettlementRequirements true false false = true := by decide

/- 原文
第二十六条　市场监督管理部门工作人员不得泄露被检查单位或者个人的商业秘密。
市场监督管理行政执法人员在检查、抽取样品时必须严格执行国家有关规定，并妥善保管样品。监督检查结束后，除正常损耗和国家另有规定外，抽取的样品应当退还被检查者。
-/

/- 监督检查结束后样品退还。监督检查结束后应当退还抽取的样品，正常损耗和国家另有规定属于明示例外。 -/
def mustReturnSample (inspectionEnded sampleTaken normalLoss nationalException : Bool) : Bool :=
  (inspectionEnded && sampleTaken) && !(normalLoss || nationalException)

theorem returnWhenInspectionEndedAndSampleTaken (inspectionEnded sampleTaken : Bool) :
    mustReturnSample inspectionEnded sampleTaken false false = (inspectionEnded && sampleTaken) := by
  cases inspectionEnded <;> cases sampleTaken <;> rfl

example : mustReturnSample true true false false = true := by decide
example : mustReturnSample true true true false = false := by decide
example : mustReturnSample true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区计量管理条例»
