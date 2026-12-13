import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第五十条（节选）　违反本办法第三十四条规定，在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家禽家畜，拒不改正的，除按规定进行处罚外，由城市管理行政执法部门依法对饲养场所进行清理。
指定办理主体与事项
-/
def check_6b5b02c7cf71_50 : Rule :=
  ⟨"城市管理行政执法部门", "依法对饲养场所进行清理", .responsible⟩
def applies_6b5b02c7cf71_50 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本办法第三十四条规定，在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家禽家畜，拒不改正的，除按规定进行处罚外" && review check_6b5b02c7cf71_50 e == .carriedOut
theorem rule_6b5b02c7cf71_50 (s : String → Bool) (e : Evidence) :
    applies_6b5b02c7cf71_50 s e = true ↔ s "违反本办法第三十四条规定，在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家禽家畜，拒不改正的，除按规定进行处罚外" = true ∧
    e.sameCase = true ∧ e.identity "城市管理行政执法部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法对饲养场所进行清理" = .yes ∧ e.conditions = .yes ∧ e.action "城市管理行政执法部门" "依法对饲养场所进行清理" = .yes := by
  unfold applies_6b5b02c7cf71_50
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_6b5b02c7cf71_50 e
example : tests check_6b5b02c7cf71_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_6b5b02c7cf71_50 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
