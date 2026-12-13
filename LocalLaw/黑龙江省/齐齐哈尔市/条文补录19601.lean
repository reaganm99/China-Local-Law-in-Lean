import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第六条（节选）　专家委员会由规划、建筑、房产、园林、文化、文物、历史、社会和法律等方面的专家组成，具体组成办法和工作规则由市人民政府规定。
指定办理主体与事项
-/
def check_7677cf8e5ebb_6 : Rule :=
  ⟨"市人民政府", "规定", .responsible⟩
def applies_7677cf8e5ebb_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "专家委员会由规划、建筑、房产、园林、文化、文物、历史、社会和法律等方面的专家组成，具体组成办法和工作规则" && review check_7677cf8e5ebb_6 e == .carriedOut
theorem rule_7677cf8e5ebb_6 (s : String → Bool) (e : Evidence) :
    applies_7677cf8e5ebb_6 s e = true ↔ s "专家委员会由规划、建筑、房产、园林、文化、文物、历史、社会和法律等方面的专家组成，具体组成办法和工作规则" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府" "规定" = .yes := by
  unfold applies_7677cf8e5ebb_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7677cf8e5ebb_6 e
example : tests check_7677cf8e5ebb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7677cf8e5ebb_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
