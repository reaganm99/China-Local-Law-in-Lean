import Std

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
按索引 2025-09-30 公布版本，2025-09-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。收集到的意见由常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«草案征求意见»


/- 《来宾市立法条例》
来宾市人民代表大会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市立法条例».Extra6

/- 原文
第六条　立法的规定应当明确、具体，符合本市实际，体现地方特色，具有针对性和可执行性；对上位法已经明确规定的内容，一般不作重复性规定。
-/

/- 立法规定的质量要求与避免重复的一般规则。立法规定应同时满足六项要求；上位法已有明确规定时，一般不重复规定 -/
def legislativeQuality (clear specific localFit localFeatures targeted enforceable : Bool) : Bool :=
  clear && specific && localFit && localFeatures && targeted && enforceable

theorem legislativeQuality_iff (a b c d e f : Bool) :
    legislativeQuality a b c d e f = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true := by
  simp [legislativeQuality, Bool.and_eq_true, and_assoc]

def fallsUnderGeneralNonduplicationRule (higherLawExplicit repeatsProvision : Bool) : Bool :=
  higherLawExplicit && repeatsProvision

theorem fallsUnderGeneralNonduplicationRule_iff (higherLawExplicit repeatsProvision : Bool) :
    fallsUnderGeneralNonduplicationRule higherLawExplicit repeatsProvision = true ↔
      higherLawExplicit = true ∧ repeatsProvision = true := by
  simp [fallsUnderGeneralNonduplicationRule]

example : legislativeQuality true true true true true true = true := by decide
example : legislativeQuality true true true true true false = false := by decide
example : fallsUnderGeneralNonduplicationRule true true = true := by decide
example : fallsUnderGeneralNonduplicationRule false true = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市立法条例».Extra6
