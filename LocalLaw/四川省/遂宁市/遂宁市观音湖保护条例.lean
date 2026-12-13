import Std

/- 《遂宁市观音湖保护条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市观音湖保护条例»

/- 原文
第三条　观音湖保护范围东至黄荆壕堤、东区堤、广济堤堤脚，西至北固堤、城区堤、南强堤堤脚，南至过军渡电站枢纽大坝，北至唐家渡电航枢纽大坝。
-/

/- 观音湖保护范围四至。以原文四至作为是否指认某一边界的依据 -/
inductive LakeLimit where
  | east | west | south | north
  deriving DecidableEq

def lakeLimit (side : LakeLimit) : String :=
  match side with
  | .east => "黄荆壕堤、东区堤、广济堤堤脚"
  | .west => "北固堤、城区堤、南强堤堤脚"
  | .south => "过军渡电站枢纽大坝"
  | .north => "唐家渡电航枢纽大坝"

theorem northSouthLimits :
    lakeLimit .south = "过军渡电站枢纽大坝" ∧
      lakeLimit .north = "唐家渡电航枢纽大坝" := by decide

example : lakeLimit .east = "黄荆壕堤、东区堤、广济堤堤脚" := by decide
example : lakeLimit .west ≠ "唐家渡电航枢纽大坝" := by decide

/- 原文
第四条　观音湖保护坚持科学规划、严格保护、合理利用、公众参与的原则。
-/

/- 观音湖保护原则。保护须坚持科学规划、严格保护、合理利用、公众参与 -/
def lakeProtectionPrinciplesRule (scientificPlanning strictProtection reasonableUse publicParticipation : Bool) : Bool :=
  scientificPlanning && strictProtection && reasonableUse && publicParticipation

theorem lakeProtectionPrinciples (scientificPlanning strictProtection reasonableUse publicParticipation : Bool) : lakeProtectionPrinciplesRule scientificPlanning strictProtection reasonableUse publicParticipation = true ↔ scientificPlanning = true ∧ strictProtection = true ∧ reasonableUse = true ∧ publicParticipation = true := by
  cases scientificPlanning <;> cases strictProtection <;> cases reasonableUse <;> cases publicParticipation <;> decide

example : lakeProtectionPrinciplesRule true true true true = true := by decide
example : lakeProtectionPrinciplesRule true true true false = false := by decide

/- 原文
第十七条　在观音湖保护范围内新建、改建、扩建排污口，应当经过生态环境主管部门同意，并由生态环境主管部门对该建设项目的环境影响报告书进行审批。
禁止私设暗管，利用渗井、渗坑，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物。
-/

/- 保护范围内排污口建设的审批条件。新建、改建、扩建排污口须经生态环境主管部门同意，且项目环境影响报告书须经该部门审批 -/
def outletEnvironmentalReviewRule (authorityConsent environmentalReportApproved : Bool) : Bool :=
  authorityConsent && environmentalReportApproved

theorem outletEnvironmentalReview (authorityConsent environmentalReportApproved : Bool) : outletEnvironmentalReviewRule authorityConsent environmentalReportApproved = true ↔ authorityConsent = true ∧ environmentalReportApproved = true := by
  cases authorityConsent <;> cases environmentalReportApproved <;> decide

example : outletEnvironmentalReviewRule true true = true := by decide
example : outletEnvironmentalReviewRule true false = false := by decide

/- 原文
第三十一条　本条例自2020年1月1日起施行。
-/

/- 说明：原文施行日起点。以原文记载的2020年1月1日为起点 -/
def lakeCommencementRule (date : Nat) : Bool :=
  decide (20200101 ≤ date)

theorem lakeCommencementDay : lakeCommencementRule 20200101 = true := by decide

example : lakeCommencementRule 20200102 = true := by decide
example : lakeCommencementRule 20191231 = false := by decide

end LocalLaw.«四川省».«遂宁市».«遂宁市观音湖保护条例»


/- 《遂宁市观音湖保护条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市观音湖保护条例».Extra21

/- 原文
第二十一条　禁止在观音湖保护范围内实施破坏植被、违法砍伐树木、违法猎捕和随意放生野生动物、随意引进外来物种等行为。
-/

/- 保护范围内禁止行为。观音湖保护范围内禁止破坏植被、违法砍伐和猎捕、随意放生野生动物、随意引进外来物种等行为。 -/
inductive LakeConduct where
  | vegetationDamage | unlawfulLogging | unlawfulHunting | arbitraryWildlifeRelease
  | arbitraryAlienSpeciesIntroduction | similarCoveredConduct | other
  deriving DecidableEq
def guanyinLakeConductBanned (withinProtectedArea : Bool) (conduct : LakeConduct) : Bool :=
  withinProtectedArea && (conduct != .other)
theorem guanyinLakeLoggingProhibitionIff (withinProtectedArea : Bool) :
    guanyinLakeConductBanned withinProtectedArea .unlawfulLogging = true ↔ withinProtectedArea = true := by
  cases withinProtectedArea <;> decide
example : guanyinLakeConductBanned true .vegetationDamage = true := by decide
example : guanyinLakeConductBanned false .vegetationDamage = false := by decide

end LocalLaw.«四川省».«遂宁市».«遂宁市观音湖保护条例».Extra21
