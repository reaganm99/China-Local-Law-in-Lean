import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第五条（节选）　县级以上人民政府对在水土保持工作中做出优异成绩的单位和个人，对检举揭发违反本条例行为的有功人员，给予相应的表彰和奖励。
明示公共机构与工作事项核对
-/
def check_77b68d9072af_5 : Rule :=
  ⟨"县级以上人民政府", "对在水土保持工作中做出优异成绩的单位和个人，对检举揭发违反本条例行为的有功人员，给予相应的表彰和奖励", .responsible⟩
theorem rule_77b68d9072af_5 (e : Evidence) :
    review check_77b68d9072af_5 e = finding check_77b68d9072af_5.role true ↔ e.sameCase = true ∧
    e.identity check_77b68d9072af_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77b68d9072af_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77b68d9072af_5.office check_77b68d9072af_5.remit = .yes :=
  seen_iff check_77b68d9072af_5 e
example : tests check_77b68d9072af_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第九条（节选）　交通运输部门按照公路管养权限，对设置的限高、限宽、路障等影响消防车通行的设施，依法予以处置。
明示公共机构与工作事项核对
-/
def check_27c0784fdc5b_9 : Rule :=
  ⟨"交通运输部门", "按照公路管养权限，对设置的限高、限宽、路障等影响消防车通行的设施，依法予以处置", .responsible⟩
theorem rule_27c0784fdc5b_9 (e : Evidence) :
    review check_27c0784fdc5b_9 e = finding check_27c0784fdc5b_9.role true ↔ e.sameCase = true ∧
    e.identity check_27c0784fdc5b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27c0784fdc5b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27c0784fdc5b_9.office check_27c0784fdc5b_9.remit = .yes :=
  seen_iff check_27c0784fdc5b_9 e
example : tests check_27c0784fdc5b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
