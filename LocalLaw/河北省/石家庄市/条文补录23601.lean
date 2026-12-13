import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第六十一条（节选）　监察机关依法对所有行使公权力的公职人员履行优化营商环境工作职责的情况进行监督，依法对招标投标、政府采购、国有资产资源出让、政务服务、监管执法等活动中的职务违法和职务犯罪问题进行调查、处置。
明示公职主体的承办范围
-/
def check_cc0a9c3d7703_61 : Rule :=
  ⟨"监察机关", "依法对所有行使公权力的公职人员履行优化营商环境工作职责的情况进行监督，依法对招标投标、政府采购、国有资产资源出让、政务服务、监管执法等活动中的职务违法和职务犯罪问题进行调查、处置", .responsible⟩
def applies_cc0a9c3d7703_61 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_cc0a9c3d7703_61 e == .carriedOut
theorem rule_cc0a9c3d7703_61 (s : String → Bool) (e : Evidence) :
    applies_cc0a9c3d7703_61 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "监察机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法对所有行使公权力的公职人员履行优化营商环境工作职责的情况进行监督，依法对招标投标、政府采购、国有资产资源出让、政务服务、监管执法等活动中的职务违法和职务犯罪问题进行调查、处置" = .yes ∧ e.conditions = .yes ∧ e.action "监察机关" "依法对所有行使公权力的公职人员履行优化营商环境工作职责的情况进行监督，依法对招标投标、政府采购、国有资产资源出让、政务服务、监管执法等活动中的职务违法和职务犯罪问题进行调查、处置" = .yes := by
  unfold applies_cc0a9c3d7703_61
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_cc0a9c3d7703_61 e
example : tests check_cc0a9c3d7703_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_cc0a9c3d7703_61 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
