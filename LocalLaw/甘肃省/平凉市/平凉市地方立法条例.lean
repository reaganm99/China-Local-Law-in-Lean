import Std

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
按索引 2024-08-01 公布版本，2024-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«平凉市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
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

end LocalLaw.«甘肃省».«平凉市».«草案征求意见»


/- 《平凉市地方立法条例》
平凉市人民代表大会 · 索引公布日 2024-08-01，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市地方立法条例».Extra52

/- 原文
第五十二条　交付市人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出
-/

/- 全文。法规案全体会议未通过，提案人认为必须制定，可按本条例程序重提。 -/
def resubmitRejectedBill52 (legislativeBill rejectedAtFullSession sponsorConsidersNecessary followsStatutoryProcedure : Bool) : Bool := legislativeBill && rejectedAtFullSession && sponsorConsidersNecessary && followsStatutoryProcedure
theorem resubmitRejectedBill52Positive : resubmitRejectedBill52 true true true true = true := rfl
example : resubmitRejectedBill52 true true true true = true := rfl
example : resubmitRejectedBill52 true true true false = false := rfl

/- 原文
第六十二条　市人民代表大会及其常务委员会制定的地方性法规和市人民政府制定的规章，在本市行政区域内适用。
-/

/- 全文。市人大及常委会法规和市政府规章均在本市行政区域适用。 -/
def municipalLawTerritorial62 (localRegulationFromCityCongress regulationFromStandingCommittee ruleFromCityGovernment insideCity : Bool) : Bool := (localRegulationFromCityCongress || regulationFromStandingCommittee || ruleFromCityGovernment) && insideCity
theorem municipalLawTerritorial62Positive : municipalLawTerritorial62 false false true true = true := rfl
example : municipalLawTerritorial62 false false true true = true := rfl
example : municipalLawTerritorial62 true true true false = false := rfl

end LocalLaw.«甘肃省».«平凉市».«平凉市地方立法条例».Extra52
