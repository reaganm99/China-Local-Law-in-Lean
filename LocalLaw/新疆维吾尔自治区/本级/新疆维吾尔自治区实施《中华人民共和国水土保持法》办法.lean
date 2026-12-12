import Std

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2013-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国水土保持法》办法»

/- 原文
第十九条　生产建设单位应当按照下列规定向水行政主管部门报批生产建设项目水土保持方案：
（一）实行审批制的项目，在报送可行性研究报告前报批；
（二）实行核准制的项目，在提交核准项目申请报告前报批；
（三）实行备案制的项目，在办理备案手续后至项目开工前报批；
（四）不需办理立项手续的项目，在项目开工前报批。
-/

/- 不同立项制度下水土保持方案报批时点。审批制在报送可研报告前，核准制在提交核准申请报告前，备案制在办完备案后且开工前，无需立项的在开工前报批。 -/
inductive ProjectProcedure where
  | approval | authorization | filing | noInitiation

def submissionTimed (procedure : ProjectProcedure)
    (beforeFeasibility beforeApplication afterFiling beforeStart : Bool) : Bool :=
  match procedure with
  | .approval => beforeFeasibility
  | .authorization => beforeApplication
  | .filing => afterFiling && beforeStart
  | .noInitiation => beforeStart

theorem filingRequiresBothEvents (f a completed early : Bool) :
    submissionTimed .filing f a completed early = true ↔ completed = true ∧ early = true := by
  cases completed <;> cases early <;> simp [submissionTimed]

example : submissionTimed .filing false false true true = true := by decide
example : submissionTimed .filing true true false true = false := by decide
example : submissionTimed .filing true true true false = false := by decide
example : submissionTimed .approval true false false false = true := by decide

/- 原文
第二十条　依法应当编制水土保持方案的生产建设项目，占地面积在五万平方米以上或者挖、填土石方总量在五万立方米以上的，应当编制水土保持方案报告书；占地面积不满五万平方米且挖、填土石方总量不满五万立方米的，应当编制水土保持方案报告表。
-/

/- 依法应编制水土保持方案的项目所用报告类型。占地面积或挖填土石方总量任一达到五万即编报告书，两个指标均低于五万时编报告表。 -/
inductive ConservationReport where
  | full | form
  deriving DecidableEq

def conservationReport (areaM2 volumeM3 : Nat) : ConservationReport :=
  if 50000 ≤ areaM2 ∨ 50000 ≤ volumeM3 then .full else .form

theorem reportFormExactlyBelowBothThresholds (areaM2 volumeM3 : Nat) :
    conservationReport areaM2 volumeM3 = .form ↔ areaM2 < 50000 ∧ volumeM3 < 50000 := by
  unfold conservationReport
  split
  next large =>
    constructor
    · intro h
      cases h
    · intro h
      omega
  next small =>
    constructor
    · intro _
      omega
    · intro _
      rfl

example : conservationReport 49999 49999 = .form := by decide
example : conservationReport 50000 0 = .full := by decide
example : conservationReport 0 50000 = .full := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国水土保持法》办法»
