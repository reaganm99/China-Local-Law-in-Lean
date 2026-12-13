import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第四十七条（节选）　市旅游管理部门依据市人民政府及相关部门发布的通告，将旅游区域发生自然灾害、流行性疾病或者其他可能危及旅游者人身和财产安全等情况，及时向旅游经营者和旅游者发布旅游警示信息。
分句明示机构与承办事项
-/
def check_ef06595ad1cd_47 : Rule :=
  ⟨"市旅游管理部门", "依据市人民政府及相关部门发布的通告，将旅游区域发生自然灾害、流行性疾病或者其他可能危及旅游者人身和财产安全等情况，及时向旅游经营者和旅游者发布旅游警示信息", .responsible⟩
theorem rule_ef06595ad1cd_47 (e : Evidence) :
    review check_ef06595ad1cd_47 e = finding check_ef06595ad1cd_47.role true ↔ e.sameCase = true ∧
    e.identity check_ef06595ad1cd_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef06595ad1cd_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef06595ad1cd_47.office check_ef06595ad1cd_47.remit = .yes :=
  seen_iff check_ef06595ad1cd_47 e
example : tests check_ef06595ad1cd_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
