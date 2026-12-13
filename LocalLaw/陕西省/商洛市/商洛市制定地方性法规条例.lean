import Std

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
按索引 2025-04-14 公布版本，2025-04-14 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«商洛市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
公民、法人和其他组织可以对法规草案或者法规草案审议稿提出书面意见和建议，送法制工作委员会。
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

end LocalLaw.«陕西省».«商洛市».«草案征求意见»


/- 《商洛市制定地方性法规条例》
商洛市人民代表大会 · 索引公布日 2025-04-14，施行日 2025-04-14
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
-/

namespace LocalLaw.«陕西省».«商洛市».«商洛市制定地方性法规条例».Extra51

/- 原文
第五十一条　市地方性法规，在本市行政区域内适用。
-/

/- 全文。市地方性法规在本市行政区域内适用。 -/
def localRuleTerritorialScope51 (municipalLocalRegulation inMunicipalAdministrativeArea : Bool) : Bool := municipalLocalRegulation && inMunicipalAdministrativeArea
theorem localRuleTerritorialScope51Positive : localRuleTerritorialScope51 true true = true := rfl
example : localRuleTerritorialScope51 true true = true := rfl
example : localRuleTerritorialScope51 true false = false := rfl

/- 原文
第七十五条　政府规章的备案审查程序按市人大常委会关于规范性文件备案审查相关规定执行。
-/

/- 全文。政府规章按市人大常委会有关规范性文件备案审查规定执行。 -/
def governmentRuleReview75 (governmentRule filingReview underMunicipalStandingCommitteeNormativeDocumentRules : Bool) : Bool := governmentRule && filingReview && underMunicipalStandingCommitteeNormativeDocumentRules
theorem governmentRuleReview75Positive : governmentRuleReview75 true true true = true := rfl
example : governmentRuleReview75 true true true = true := rfl
example : governmentRuleReview75 true true false = false := rfl

end LocalLaw.«陕西省».«商洛市».«商洛市制定地方性法规条例».Extra51
