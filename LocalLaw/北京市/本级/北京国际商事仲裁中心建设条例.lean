import Std

/-
《北京国际商事仲裁中心建设条例》 · 2025年9月26日通过，2025年12月1日起施行
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
-/

namespace LocalLaw.«北京市».«国际商事仲裁中心»

/- 原文
第十七条　在京仲裁机构办理的仲裁地在境外的涉外仲裁案件，当事人可以约定仲裁协议和仲裁程序适用的法律。
-/

-- 只判断第十七条规定的法律选择权。
@[reducible]
def articleAllowsChoiceOfLaw (beijingInstitution foreignRelated foreignSeat : Bool) : Prop :=
  beijingInstitution = true ∧ foreignRelated = true ∧ foreignSeat = true

theorem foreignSeatNecessaryUnderArticle {institution foreignRelated seat : Bool}
    (h : articleAllowsChoiceOfLaw institution foreignRelated seat) : seat = true := h.2.2

example : articleAllowsChoiceOfLaw true true true := by decide
example : ¬ articleAllowsChoiceOfLaw true true false := by decide
example : ¬ articleAllowsChoiceOfLaw false true true := by decide

/- 原文
第二十条　涉外海事争议或者在境内自由贸易试验区以及国家规定的其他区域内设立的企业之间发生的涉外商事争议，当事人可以约定进行特别仲裁。

特别仲裁案件的当事人可以从在京仲裁机构、境外仲裁业务机构公布的仲裁员名册中选定仲裁员，也可以选择其他符合法定条件的人员担任仲裁员。

特别仲裁案件的当事人可以约定适用联合国国际贸易法委员会仲裁规则，在京仲裁机构、境外仲裁业务机构、境外知名仲裁机构、行业协会、商会制定并发布的特别仲裁规则，或者自行约定能够适用的仲裁规则。当事人没有约定特定仲裁规则，已经组成仲裁庭的，由仲裁庭确定适用的仲裁规则。
-/

-- 区域条件按设立地认定，限于境内自贸试验区及国家规定的其他区域。
@[reducible]
def mayAgreeSpecialArbitration (foreignMaritime foreignCommercial qualifyingEnterprises : Bool) : Prop :=
  foreignMaritime = true ∨ (foreignCommercial = true ∧ qualifyingEnterprises = true)

theorem maritimeDisputeIndependentOfZone (commercial qualifyingEnterprises : Bool) :
    mayAgreeSpecialArbitration true commercial qualifyingEnterprises := Or.inl rfl

example : mayAgreeSpecialArbitration false true true := by decide
example : ¬ mayAgreeSpecialArbitration false true false := by decide
example : ¬ mayAgreeSpecialArbitration false false true := by decide

/- 原文
第二十一条　特别仲裁案件的当事人可以协议指定在京仲裁机构、境外仲裁业务机构为特别仲裁提供协助。鼓励在京仲裁机构、境外仲裁业务机构制定特别仲裁服务指引，根据当事人的约定或者请求，提供特别仲裁协助。

当事人对组成仲裁庭等事项没有约定或者约定不明确，也未就提供协助的仲裁机构达成合意，且依据案件适用的仲裁规则仍无法确定组庭等事项的，可以请求北京仲裁协会提供协助。
-/

-- 限于特别仲裁案件中的组庭等事项。
@[reducible]
def mayRequestAssociationHelp (clearAgreement agreedInstitution ruleDetermines : Bool) : Prop :=
  clearAgreement = false ∧ agreedInstitution = false ∧ ruleDetermines = false

theorem availableRulesForecloseAssociationRoute (agreement institution : Bool) :
    ¬ mayRequestAssociationHelp agreement institution true := by
  simp [mayRequestAssociationHelp]

example : mayRequestAssociationHelp false false false := by decide
example : ¬ mayRequestAssociationHelp false true false := by decide
example : ¬ mayRequestAssociationHelp false false true := by decide

/- 原文
第二十二条　在京仲裁机构和境外仲裁业务机构受理的仲裁案件，当事人及其代理人因客观原因不能自行收集证据，仲裁庭调查收集也存在困难，但确有必要收集的，人民法院可以根据仲裁机构的申请依法予以协助。
-/

-- 限于在京仲裁机构、境外仲裁业务机构受理的案件。
@[reducible]
def judicialEvidenceHelpEligible
    (objectiveInability tribunalDifficulty necessary institutionRequests : Bool) : Prop :=
  objectiveInability = true ∧ tribunalDifficulty = true ∧ necessary = true ∧
    institutionRequests = true

theorem judicialEvidenceSupportNeedsInstitutionRequest
    {inability difficulty necessary request : Bool}
    (h : judicialEvidenceHelpEligible inability difficulty necessary request) : request = true :=
  h.2.2.2

example : judicialEvidenceHelpEligible true true true true := by decide
example : ¬ judicialEvidenceHelpEligible true true true false := by decide
example : ¬ judicialEvidenceHelpEligible true false true true := by decide

end LocalLaw.«北京市».«国际商事仲裁中心»
