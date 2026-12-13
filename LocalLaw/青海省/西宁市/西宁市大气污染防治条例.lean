import Std

/- 《西宁市大气污染防治条例》
西宁市人民代表大会常务委员会 · 索引公布日 2025-04-27，施行日 2025-04-27
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市大气污染防治条例»

/- 原文
第三条　大气污染防治坚持规划先行、预防为主、防治结合、区域联动、公众参与、损害担责的原则。
-/

/- 防治工作原则。该条列举六项防治原则。 -/
inductive Approach where
  | planningFirst | preventionFirst | preventionAndControl | regionalCoordination
  | publicParticipation | liabilityForHarm | other
def statutoryApproach : Approach → Bool
  | .other => false
  | _ => true
theorem planningAndParticipationListed :
    statutoryApproach .planningFirst = true ∧ statutoryApproach .publicParticipation = true := by decide
example : statutoryApproach .regionalCoordination = true := by decide
example : statutoryApproach .other = false := by decide

/- 原文
第三十一条　在用机动车应当按照机动车安全技术检验周期，接受安全技术检测和排气污染定期检测。经检测合格的，方可上路行驶。在用机动车未经机动车排气污染定期检测，或者经检测排放的污染物超过规定的排放标准，公安机关交通管理部门不得核发安全技术检验合格标志。
-/

/- 在用机动车路检与标志核发。两项检测均合格才满足本条上路条件。缺排气定检或排放超标均阻却核发标志。 -/
def satisfiesRoadInspection (safetyPassed emissionsTested emissionsOverLimit : Bool) : Bool :=
  safetyPassed && emissionsTested && !emissionsOverLimit
def mustWithholdInspectionMark (emissionsTested emissionsOverLimit : Bool) : Bool :=
  !emissionsTested || emissionsOverLimit
theorem missingEmissionTestBlocks (safetyPassed emissionsOverLimit : Bool) :
    satisfiesRoadInspection safetyPassed false emissionsOverLimit = false ∧
    mustWithholdInspectionMark false emissionsOverLimit = true := by
  cases safetyPassed <;> cases emissionsOverLimit <;> decide
example : satisfiesRoadInspection true true false = true := by decide
example : mustWithholdInspectionMark true true = true := by decide
example : mustWithholdInspectionMark true false = false := by decide

/- 原文
第三十三条　市人民政府对未取得安全技术检验合格标志或者被标识为高污染的机动车，可以采取限制行驶的管理措施。
-/

/- 市政府限制行驶权限。无安全技术检验合格标志或被标识为高污染时，市人民政府可以限制行驶。 -/
def mayRestrictDriving (hasMark designatedHighPollution : Bool) : Bool :=
  !hasMark || designatedHighPollution
theorem highPollutionPermitsRestriction (hasMark : Bool) :
    mayRestrictDriving hasMark true = true := by cases hasMark <;> decide
example : mayRestrictDriving false false = true := by decide
example : mayRestrictDriving true false = false := by decide

/- 原文
第四十七条　堆存、装卸煤炭、水泥、石灰、石膏、渣土、砂石、垃圾等易产生扬尘的作业，作业单位或者个人应当采取密闭方式，不能密闭的，应当采取遮盖、喷淋、围挡等有效措施，防止抛洒、扬尘。
-/

/- 易扬尘堆存装卸作业。可以密闭时采用密闭方式，否则应当采取有效的替代措施。 -/
def dustControlComplies (canEnclose enclosed effectiveAlternative : Bool) : Bool :=
  if canEnclose then enclosed else effectiveAlternative
theorem alternativeInsufficientWhenEnclosurePossible :
    dustControlComplies true false true = false := by decide
example : dustControlComplies false false true = true := by decide
example : dustControlComplies false false false = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市大气污染防治条例»
