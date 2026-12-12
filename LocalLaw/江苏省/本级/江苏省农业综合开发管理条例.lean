import Std

/- 《江苏省农业综合开发管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2018-03-28，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农业综合开发管理条例»

/- 原文
第二十条　农业综合开发财政资金应当按照国家和省农业综合开发主管部门规定的使用范围和财务、会计制度进行管理，实行专人管理、专账核算、专款专用。
农业综合开发财政资金的使用实行县级报账制。
-/

/- 财政资金管理及报账。资金须遵守规定的使用范围和财务、会计制度，并落实三项专门管理要求及县级报账。 -/
def FundAdministration (scope finance accounting dedicatedStaff separateAccounts earmarked countyClaims : Prop) : Prop :=
  scope ∧ finance ∧ accounting ∧ dedicatedStaff ∧ separateAccounts ∧ earmarked ∧ countyClaims

theorem fundAdministrationNeedsAccountsAndCountyClaims
    {scope finance accounting dedicatedStaff separateAccounts earmarked countyClaims : Prop}
    (h : FundAdministration scope finance accounting dedicatedStaff separateAccounts earmarked countyClaims) :
    separateAccounts ∧ countyClaims :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.2⟩

example : FundAdministration True True True True True True True := by
  unfold FundAdministration
  decide

example : ¬ FundAdministration True True True True True True False := by
  unfold FundAdministration
  decide

/- 原文
第二十二条　农业综合开发项目竣工后，由开发县审计机关，或者由农业综合开发主管部门通过政府采购随机选择具有相应资质的中介机构，对项目资金使用情况进行审计。
开发县农业综合开发主管部门应当将下一年度需要由审计机关进行竣工审计的农业综合开发项目提前函告同级审计机关，由审计机关依法安排年度审计项目计划及时予以审计。
-/

/- 竣工后项目资金使用审计的承办方式。开发县审计机关可以承办，也可以由主管部门通过政府采购随机选择有相应资质的中介机构承办。 -/
def CompletionAuditRoute
    (countyAudit authoritySelection procurement randomSelection qualified : Prop) : Prop :=
  countyAudit ∨ (authoritySelection ∧ procurement ∧ randomSelection ∧ qualified)

theorem intermediaryAuditNeedsAllSelectionConditions
    {countyAudit authoritySelection procurement randomSelection qualified : Prop}
    (h : CompletionAuditRoute countyAudit authoritySelection procurement randomSelection qualified)
    (noCountyAudit : ¬ countyAudit) :
    authoritySelection ∧ procurement ∧ randomSelection ∧ qualified :=
  h.resolve_left noCountyAudit

example : CompletionAuditRoute False True True True True := by
  unfold CompletionAuditRoute
  decide

example : ¬ CompletionAuditRoute False True True False True := by
  unfold CompletionAuditRoute
  decide

end LocalLaw.«江苏省».«本级».«江苏省农业综合开发管理条例»
