import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十二条（节选）　自治州县级人民政府指导村容村貌管理相关工作，乡镇人民政府、街道办事处负责辖区内的村容村貌管理工作。
职责主体与前置条件
-/
def check_03f029b654ac_32 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "辖区内的村容村貌管理工作", .responsible⟩
def applies_03f029b654ac_32 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "自治州县级人民政府指导村容村貌管理相关工作" && review check_03f029b654ac_32 e == .carriedOut
theorem rule_03f029b654ac_32 (s : String → Bool) (e : Evidence) :
    applies_03f029b654ac_32 s e = true ↔ s "自治州县级人民政府指导村容村貌管理相关工作" = true ∧
    e.sameCase = true ∧ e.identity "乡镇人民政府、街道办事处" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "辖区内的村容村貌管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "乡镇人民政府、街道办事处" "辖区内的村容村貌管理工作" = .yes := by
  unfold applies_03f029b654ac_32
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_03f029b654ac_32 e
example : tests check_03f029b654ac_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_03f029b654ac_32 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
