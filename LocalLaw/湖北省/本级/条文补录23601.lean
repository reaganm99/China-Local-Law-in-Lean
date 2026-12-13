import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十条（节选）　管委会依法公布行政权力清单，推行行政许可权、行政处罚权和行政强制权相对集中行使，建立合作协调和联动工作机制，优化执法环境，提高行政效率。
列明单位的具体履职事项
-/
def check_db4bbb9103b7_10 : Rule :=
  ⟨"管委会", "依法公布行政权力清单，推行行政许可权、行政处罚权和行政强制权相对集中行使，建立合作协调和联动工作机制，优化执法环境，提高行政效率", .responsible⟩
def applies_db4bbb9103b7_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_db4bbb9103b7_10 e == .carriedOut
theorem rule_db4bbb9103b7_10 (s : String → Bool) (e : Evidence) :
    applies_db4bbb9103b7_10 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法公布行政权力清单，推行行政许可权、行政处罚权和行政强制权相对集中行使，建立合作协调和联动工作机制，优化执法环境，提高行政效率" = .yes ∧ e.conditions = .yes ∧ e.action "管委会" "依法公布行政权力清单，推行行政许可权、行政处罚权和行政强制权相对集中行使，建立合作协调和联动工作机制，优化执法环境，提高行政效率" = .yes := by
  unfold applies_db4bbb9103b7_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_db4bbb9103b7_10 e
example : tests check_db4bbb9103b7_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_db4bbb9103b7_10 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
