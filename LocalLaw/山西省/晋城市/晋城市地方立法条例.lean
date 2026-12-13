import Std

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
按索引 2024-08-08 公布版本，2024-08-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«晋城市».«草案征求意见»

/- 原文 · 第五十四条
第五十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在晋城人大网、《太行日报》、“晋城在线”和其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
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

end LocalLaw.«山西省».«晋城市».«草案征求意见»


/- 《晋城市地方立法条例》
晋城市人民代表大会 · 索引公布日 2024-08-08，施行日 2024-08-08
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市地方立法条例».Extra3

/- 原文
第三条　本条例所称地方性法规（以下简称法规），是指按照法定职权和程序，由市人民代表大会及其常务委员会制定并经省人民代表大会常务委员会批准的条例、规定、办法等规范性文件。
本条例所称地方政府规章（以下简称规章），是指按照法定职权和程序，由市人民政府根据法律、行政法规、本级和上级人民代表大会及其常务委员会制定的法规制定的实施细则、规定、规则、办法等规范性文件。
-/

/- 地方性法规和地方政府规章。区分制定主体，并分别体现省人大常委会批准和上位法依据。 -/
inductive Issuer where
  | cityCongress | cityStandingCommittee | cityGovernment | other
  deriving DecidableEq

inductive Basis where
  | statute | administrativeRegulation | competentPeopleCongressRegulation | other
  deriving DecidableEq

def localRegulation (issuer : Issuer) (lawful approved normative : Bool) : Bool :=
  lawful && normative && approved &&
    (decide (issuer = .cityCongress) || decide (issuer = .cityStandingCommittee))

def governmentRule (issuer : Issuer) (basis : Basis) (lawful normative : Bool) : Bool :=
  lawful && normative && decide (issuer = .cityGovernment) && decide (basis ≠ .other)

theorem localRegulationRequiresApproval (issuer : Issuer) (lawful normative : Bool) :
    localRegulation issuer lawful false normative = false := by
  cases lawful <;> cases normative <;> rfl

example : localRegulation .cityStandingCommittee true true true = true := by decide
example : localRegulation .cityGovernment true true true = false := by decide
example : governmentRule .cityGovernment .statute true true = true := by decide
example : governmentRule .cityGovernment .other true true = false := by decide

/- 原文
第三十八条　经市人民代表大会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，应当按照本章规定的程序重新提出。
-/

/- 未获全体会议通过的法规案。市人大全体会议表决未通过，且提案人认为必须制定时，应按本章程序重新提出。 -/
def mustReintroduceUnderChapter (failedPlenaryVote proposerDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary

theorem failedBillMustBeReintroduced (failedPlenaryVote proposerDeemsNecessary : Bool)
    (vote : failedPlenaryVote = true) (necessity : proposerDeemsNecessary = true) :
    mustReintroduceUnderChapter failedPlenaryVote proposerDeemsNecessary = true := by
  simp [mustReintroduceUnderChapter, vote, necessity]

example : mustReintroduceUnderChapter true true = true := by decide
example : mustReintroduceUnderChapter true false = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市地方立法条例».Extra3
