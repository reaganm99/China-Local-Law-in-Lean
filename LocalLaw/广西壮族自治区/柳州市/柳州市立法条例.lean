import Std

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
按索引 2025-06-18 公布版本，2025-06-18 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
经一次常务委员会会议审议即交付表决的法规案，不适用前款的规定。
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

end LocalLaw.«广西壮族自治区».«柳州市».«草案征求意见»


/- 《柳州市立法条例》
柳州市人民代表大会 · 索引公布日 2025-06-18，施行日 2025-06-18
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市立法条例».Extra64

/- 原文
第六十四条　报请批准的地方性法规，自治区人民代表大会常务委员会不予批准的，如果提案人认为必须制定，可以按照本条例规定的程序重新提出法规案。
-/

/- 第六十四条。报请批准的地方性法规未获自治区人大常委会批准，且提案人认为必须制定时，可以依条例规定的程序重新提出法规案。 -/
def mayResubmit (submittedForApproval approvalRefused proposerDeemsNecessary : Bool) : Bool :=
  submittedForApproval && approvalRefused && proposerDeemsNecessary

theorem resubmissionAllowedWhenConditionsMet
    (submittedForApproval approvalRefused proposerDeemsNecessary : Bool) :
    mayResubmit submittedForApproval approvalRefused proposerDeemsNecessary = true ↔
    submittedForApproval = true ∧ approvalRefused = true ∧ proposerDeemsNecessary = true := by
  cases submittedForApproval <;> cases approvalRefused <;> cases proposerDeemsNecessary <;> decide

example : mayResubmit true true true = true := by decide
example : mayResubmit true false true = false := by decide
example : mayResubmit true true false = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市立法条例».Extra64
