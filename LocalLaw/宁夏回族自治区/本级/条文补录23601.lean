import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第六条（节选）　审计机关依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉。
明示公职主体的承办范围
-/
def check_4fb2fbdb2a09_6 : Rule :=
  ⟨"审计机关", "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉", .responsible⟩
def applies_4fb2fbdb2a09_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_4fb2fbdb2a09_6 e == .carriedOut
theorem rule_4fb2fbdb2a09_6 (s : String → Bool) (e : Evidence) :
    applies_4fb2fbdb2a09_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "审计机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes ∧ e.conditions = .yes ∧ e.action "审计机关" "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes := by
  unfold applies_4fb2fbdb2a09_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4fb2fbdb2a09_6 e
example : tests check_4fb2fbdb2a09_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4fb2fbdb2a09_6 (fun _ => false) e = false := rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十四条（节选）　各单位、村（居）民委员会协助公安、司法机关监督、考察、教育本单位被依法管制、剥夺政治权利、缓刑、监外执行、假释的罪犯和监视居住的违法犯罪人员。
明示公职主体的承办范围
-/
def check_1563c21dc89d_14 : Rule :=
  ⟨"各单位、村（居）民委员会", "协助公安、司法机关监督、考察、教育本单位被依法管制、剥夺政治权利、缓刑、监外执行、假释的罪犯和监视居住的违法犯罪人员", .responsible⟩
def applies_1563c21dc89d_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1563c21dc89d_14 e == .carriedOut
theorem rule_1563c21dc89d_14 (s : String → Bool) (e : Evidence) :
    applies_1563c21dc89d_14 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "各单位、村（居）民委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助公安、司法机关监督、考察、教育本单位被依法管制、剥夺政治权利、缓刑、监外执行、假释的罪犯和监视居住的违法犯罪人员" = .yes ∧ e.conditions = .yes ∧ e.action "各单位、村（居）民委员会" "协助公安、司法机关监督、考察、教育本单位被依法管制、剥夺政治权利、缓刑、监外执行、假释的罪犯和监视居住的违法犯罪人员" = .yes := by
  unfold applies_1563c21dc89d_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1563c21dc89d_14 e
example : tests check_1563c21dc89d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1563c21dc89d_14 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
