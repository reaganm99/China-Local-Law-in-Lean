import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四十八条（节选）　本条例规定的城市园林绿化违法行为由城市园林绿化主管部门负责查处。
指定办理主体与事项
-/
def check_11d468cecb90_48 : Rule :=
  ⟨"城市园林绿化主管部门", "负责查处", .responsible⟩
def applies_11d468cecb90_48 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例规定的城市园林绿化违法行为" && review check_11d468cecb90_48 e == .carriedOut
theorem rule_11d468cecb90_48 (s : String → Bool) (e : Evidence) :
    applies_11d468cecb90_48 s e = true ↔ s "本条例规定的城市园林绿化违法行为" = true ∧
    e.sameCase = true ∧ e.identity "城市园林绿化主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责查处" = .yes ∧ e.conditions = .yes ∧ e.action "城市园林绿化主管部门" "负责查处" = .yes := by
  unfold applies_11d468cecb90_48
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_11d468cecb90_48 e
example : tests check_11d468cecb90_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_11d468cecb90_48 (fun _ => false) e = false := rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第三十七条（节选）　除本条例规定由燃气管理部门实施的行政处罚外，其他行政处罚由有关行政管理部门按照有关法律、法规规定实施。
指定办理主体与事项
-/
def check_cd55c1200222_37 : Rule :=
  ⟨"燃气管理部门", "实施的行政处罚外", .responsible⟩
def applies_cd55c1200222_37 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "除本条例规定" && review check_cd55c1200222_37 e == .carriedOut
theorem rule_cd55c1200222_37 (s : String → Bool) (e : Evidence) :
    applies_cd55c1200222_37 s e = true ↔ s "除本条例规定" = true ∧
    e.sameCase = true ∧ e.identity "燃气管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "实施的行政处罚外" = .yes ∧ e.conditions = .yes ∧ e.action "燃气管理部门" "实施的行政处罚外" = .yes := by
  unfold applies_cd55c1200222_37
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_cd55c1200222_37 e
example : tests check_cd55c1200222_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_cd55c1200222_37 (fun _ => false) e = false := rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第十六条（节选）　非强制检定计量器具，由使用单位依法自主管理，并定期检定，其检定周期和检定方式由使用单位自行决定。
指定办理主体与事项
-/
def check_450c84cac489_16 : Rule :=
  ⟨"使用单位", "依法自主管理", .responsible⟩
def applies_450c84cac489_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "非强制检定计量器具" && review check_450c84cac489_16 e == .carriedOut
theorem rule_450c84cac489_16 (s : String → Bool) (e : Evidence) :
    applies_450c84cac489_16 s e = true ↔ s "非强制检定计量器具" = true ∧
    e.sameCase = true ∧ e.identity "使用单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法自主管理" = .yes ∧ e.conditions = .yes ∧ e.action "使用单位" "依法自主管理" = .yes := by
  unfold applies_450c84cac489_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_450c84cac489_16 e
example : tests check_450c84cac489_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_450c84cac489_16 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
