/-
北京市接诉即办工作条例
北京市人民代表大会常务委员会，2021年9月24日通过并公布，自公布之日起施行。
法源 https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
-/

namespace LocalLaw.«北京市».«接诉即办»

/-
第十二条　市民热线服务工作机构应当按照以下流程派单：

（一）对权责明确、管辖清晰的，直接派单至承办单位；其中，直接派单至街道办事处、乡镇人民政府的，同时送区人民政府督促协调解决；

（二）无法直接派单至具体承办单位，但能够确定诉求所属行政区域的，派单至区人民政府协调办理。区人民政府应当组织相关单位推动诉求解决。

市民热线服务工作机构应当建立健全派单工作机制，完善派单标准和工作规范，提升派单精准度，对疑难复杂诉求可以在派单前进行会商。

承办单位对职责、管辖等有异议的，可以向市民热线服务工作机构提出；市政务服务部门应当建立派单异议审核机制，协调解决派单异议。

建模范围：第一款。
-/
inductive DispatchFacts where
  | streetOrTownship | otherResponsibleUnit | districtOnly | districtUnknown

inductive DispatchProcedure where
  | directAndCopyDistrict | directOnly | districtCoordinates | unspecified
  deriving DecidableEq

def dispatchProcedure : DispatchFacts → DispatchProcedure
  | .streetOrTownship => .directAndCopyDistrict
  | .otherResponsibleUnit => .directOnly
  | .districtOnly => .districtCoordinates
  | .districtUnknown => .unspecified

theorem districtCopyIffTownship (facts : DispatchFacts) :
    dispatchProcedure facts = .directAndCopyDistrict ↔
      facts = .streetOrTownship := by
  cases facts <;> simp [dispatchProcedure]

example : dispatchProcedure .streetOrTownship = .directAndCopyDistrict := rfl
example : dispatchProcedure .districtOnly ≠ .directAndCopyDistrict := by decide

/-
第十四条　本市对接诉即办工作实行首接负责制，接到派单的单位不得推诿。

办理诉求涉及其他单位的，首接单位应当牵头协调办理，其他有关单位应当配合，并在规定期限内将办理结果报送至首接单位；不能按期办结的，应当说明理由并报告阶段性工作情况。

提出派单异议的，按照第十二条第三款规定处理。

建模范围：第二款。
-/
def givesReason (otherUnits canFinishOnTime : Bool) : Bool :=
  otherUnits && !canFinishOnTime

def reportsProgress (otherUnits canFinishOnTime : Bool) : Bool :=
  otherUnits && !canFinishOnTime

theorem delayRequiresBoth (otherUnits canFinishOnTime : Bool) :
    (givesReason otherUnits canFinishOnTime = true ∧
      reportsProgress otherUnits canFinishOnTime = true) ↔
      otherUnits = true ∧ canFinishOnTime = false := by
  cases otherUnits <;> cases canFinishOnTime <;> decide

example : givesReason true false = true ∧ reportsProgress true false = true := by decide
example : reportsProgress true true = false := rfl

/-
第十五条　承办单位办理诉求应当遵守下列规定：

（一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况。

（二）依法履行职责，及时办理诉求；确需依法延长办理时限的，向诉求人说明理由，并通报市民热线服务工作机构；对受客观因素制约暂时无法解决的，向诉求人做好解释工作。

（三）在规定时限内向诉求人和市民热线服务工作机构反馈办理情况。

建模范围：第二项中延期要求、第三项。
-/
def satisfiesExtensionCommunication (extensionNeeded explained reported : Bool) : Bool :=
  !extensionNeeded || (explained && reported)

theorem extensionNeedsBoth (explained reported : Bool) :
    satisfiesExtensionCommunication true explained reported = true ↔
      explained = true ∧ reported = true := by
  cases explained <;> cases reported <;> decide

example : satisfiesExtensionCommunication true true true = true := rfl
example : satisfiesExtensionCommunication true true false = false := rfl
example : satisfiesExtensionCommunication false false false = true := rfl

def satisfiesTimelyFeedback (timelyToRequester timelyToHotline : Bool) : Bool :=
  timelyToRequester && timelyToHotline

example : satisfiesTimelyFeedback true true = true := rfl
example : satisfiesTimelyFeedback false true = false := rfl

/-
第二十九条　市民热线服务工作机构在工作中发现可能发生突发事件的情况或者风险，应当即时向政府有关部门报告情况。

建模范围：全条。
-/
def requiresImmediateReport (situationFound riskFound : Bool) : Bool :=
  situationFound || riskFound

theorem riskAloneTriggersReport (situationFound : Bool) :
    requiresImmediateReport situationFound true = true := by
  cases situationFound <;> rfl

example : requiresImmediateReport false true = true := rfl
example : requiresImmediateReport false false = false := rfl

end LocalLaw.«北京市».«接诉即办»
