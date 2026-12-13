import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十六条（节选）　本市创造条件，逐步建立由政府、台湾同胞投资者和商业保险机构共同参与的台湾同胞投资者财产损失和意外人身伤害保险机制。
指定办理主体与事项
-/
def check_22888001b60e_26 : Rule :=
  ⟨"政府、台湾同胞投资者和商业保险机构", "共同参与的台湾同胞投资者财产损失和意外人身伤害保险机制", .responsible⟩
def applies_22888001b60e_26 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本市创造条件，逐步建立" && review check_22888001b60e_26 e == .carriedOut
theorem rule_22888001b60e_26 (s : String → Bool) (e : Evidence) :
    applies_22888001b60e_26 s e = true ↔ s "本市创造条件，逐步建立" = true ∧
    e.sameCase = true ∧ e.identity "政府、台湾同胞投资者和商业保险机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "共同参与的台湾同胞投资者财产损失和意外人身伤害保险机制" = .yes ∧ e.conditions = .yes ∧ e.action "政府、台湾同胞投资者和商业保险机构" "共同参与的台湾同胞投资者财产损失和意外人身伤害保险机制" = .yes := by
  unfold applies_22888001b60e_26
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_22888001b60e_26 e
example : tests check_22888001b60e_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_22888001b60e_26 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
