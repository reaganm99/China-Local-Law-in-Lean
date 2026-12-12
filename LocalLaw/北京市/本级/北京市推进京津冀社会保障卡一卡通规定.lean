import Std

/-
《北京市推进京津冀社会保障卡一卡通规定》 · 2024年9月27日通过并施行
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
-/

namespace LocalLaw.«北京市».«京津冀社会保障卡»

/- 原文
第十一条　参加基本医疗保险的京津冀社会保障卡持卡人，可以持社会保障卡在三地的定点医药机构就医购药，发生的医疗费用可以直接结算。
-/

-- 限于京津冀社会保障卡持卡人持卡在三地发生的就医购药费用。
@[reducible]
def directSettlement (enrolled designatedProvider : Bool) : Prop :=
  enrolled = true ∧ designatedProvider = true

theorem directSettlementRequiresEnrollmentAndDesignation {enrolled designatedProvider : Bool}
    (allowed : directSettlement enrolled designatedProvider) :
    enrolled = true := allowed.1

example : directSettlement true true := by decide
example : ¬ directSettlement false true := by decide
example : ¬ directSettlement true false := by decide

/- 原文
第十二条　京津冀社会保障卡持卡人可以持加载交通功能的社会保障卡在三地乘坐常规公共汽车、无轨电车、轨道交通等公共交通工具。
-/

-- 限于京津冀社会保障卡持卡人，公共交通类别依原文认定。
@[reducible]
def mayUseCardForTransport (transportFunctionLoaded eligibleTrip : Bool) : Prop :=
  transportFunctionLoaded = true ∧ eligibleTrip = true

theorem publicTransportNeedsLoadedFunction (eligibleTrip : Bool) :
    ¬ mayUseCardForTransport false eligibleTrip := by
  simp [mayUseCardForTransport]

example : mayUseCardForTransport true true := by decide
example : ¬ mayUseCardForTransport false true := by decide
example : ¬ mayUseCardForTransport true false := by decide

/- 原文
第十七条　国家和本市确定应当使用社会保障卡的领域，不再发放功能重复的民生服务卡（码）。国家另有发卡（码）要求的，按照规定实现融合使用，推动多卡集成、多码融合、一码通用。
-/

-- 仅判断第十七条所列发卡码限制及融合使用例外。
@[reducible]
def duplicateIssuanceBarred (designatedField duplicatesFunction nationalRequirement : Bool) :
    Prop :=
  designatedField = true ∧ duplicatesFunction = true ∧ nationalRequirement = false

theorem nationalRequirementDisplacesDuplicateIssuanceBar (designatedField duplicatesFunction : Bool) :
    ¬ duplicateIssuanceBarred designatedField duplicatesFunction true := by
  simp [duplicateIssuanceBarred]

example : duplicateIssuanceBarred true true false := by decide
example : ¬ duplicateIssuanceBarred true true true := by decide
example : ¬ duplicateIssuanceBarred true false false := by decide

end LocalLaw.«北京市».«京津冀社会保障卡»
