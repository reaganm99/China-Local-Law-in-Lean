import Std

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-05-26，施行日 2021-05-26
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国水法》办法»

/- 原文
第二十六条　县级以上人民政府水行政主管部门或者其授权发放取水许可证的部门应当自收到取水许可证申请之日起二十日内决定批准或者不批准；对急需取水的，应当在十日内决定批准或者不批准。
-/

/- 取水许可证申请审批时限。自收到申请日起，普通申请二十日内作出决定，急需取水适用十日 -/
def decisionWithinTime (urgent : Bool) (daysSinceReceipt : Nat) : Bool :=
  decide (daysSinceReceipt ≤ if urgent then 10 else 20)

theorem urgentDecisionAfterTenIsLate (days : Nat) (h : 10 < days) :
    decisionWithinTime true days = false := by
  simp [decisionWithinTime, Nat.not_le.mpr h]

example : decisionWithinTime true 10 = true := by decide
example : decisionWithinTime true 11 = false := by decide
example : decisionWithinTime false 20 = true := by decide
example : decisionWithinTime false 21 = false := by decide

/- 原文
第二十八条　直接从江河、湖泊或者地下取水并需申请取水许可证的新建、改建或者扩建的建设项目，建设项目业主应当进行建设项目水资源论证，编制建设项目水资源论证报告书。
未提交建设项目水资源论证报告书的，受理机关不得受理取水许可申请。
-/

/- 新建、改建或扩建项目取水许可申请。直接从江河、湖泊或地下取水且需申请许可时，未提交水资源论证报告书即不得受理 -/
inductive ProjectKind where
  | newBuild | modification | expansion | other
  deriving DecidableEq

inductive DirectWaterSource where
  | river | lake | groundwater | other
  deriving DecidableEq

def reportBarsAcceptance (kind : ProjectKind) (source : DirectWaterSource)
    (permitRequired reportSubmitted : Bool) : Bool :=
  (kind != .other) && (source != .other) && permitRequired && !reportSubmitted

theorem coveredProjectWithoutReportCannotBeAccepted
    (kind : ProjectKind) (source : DirectWaterSource)
    (hKind : kind ≠ .other) (hSource : source ≠ .other) :
    reportBarsAcceptance kind source true false = true := by
  simp [reportBarsAcceptance, hKind, hSource]

example : reportBarsAcceptance .expansion .lake true false = true := by decide
example : reportBarsAcceptance .newBuild .river true true = false := by decide
example : reportBarsAcceptance .modification .groundwater false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国水法》办法»
