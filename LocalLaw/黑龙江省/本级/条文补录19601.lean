import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十一条（节选）　除国务院授权省人民政府批准的农用地转为建设用地外，在国土空间规划确定的城市和村庄、集镇建设用地规模范围内，为实施该国土空间规划而将永久基本农田以外的农用地转为建设用地的，由市级人民政府批准。
指定办理主体与事项
-/
def check_c35184502caf_31 : Rule :=
  ⟨"市级人民政府", "批准", .responsible⟩
def applies_c35184502caf_31 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "除国务院授权省人民政府批准的农用地转为建设用地外，在国土空间规划确定的城市和村庄、集镇建设用地规模范围内，为实施该国土空间规划而将永久基本农田以外的农用地转为建设用地的" && review check_c35184502caf_31 e == .carriedOut
theorem rule_c35184502caf_31 (s : String → Bool) (e : Evidence) :
    applies_c35184502caf_31 s e = true ↔ s "除国务院授权省人民政府批准的农用地转为建设用地外，在国土空间规划确定的城市和村庄、集镇建设用地规模范围内，为实施该国土空间规划而将永久基本农田以外的农用地转为建设用地的" = true ∧
    e.sameCase = true ∧ e.identity "市级人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "批准" = .yes ∧ e.conditions = .yes ∧ e.action "市级人民政府" "批准" = .yes := by
  unfold applies_c35184502caf_31
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c35184502caf_31 e
example : tests check_c35184502caf_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c35184502caf_31 (fun _ => false) e = false := rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第二十四条（节选）　禁止生产、加工、储运、销售、进口和燃用不符合国家规定质量标准的商品煤，煤炭管理部门负责组织、会同有关部门实施监督管理，具体分工按照省人民政府有关规定执行。
职责主体与前置条件
-/
def check_97badc8bd6e7_24 : Rule :=
  ⟨"煤炭管理部门", "组织、会同有关部门实施监督管理", .responsible⟩
def applies_97badc8bd6e7_24 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "禁止生产、加工、储运、销售、进口和燃用不符合国家规定质量标准的商品煤" && review check_97badc8bd6e7_24 e == .carriedOut
theorem rule_97badc8bd6e7_24 (s : String → Bool) (e : Evidence) :
    applies_97badc8bd6e7_24 s e = true ↔ s "禁止生产、加工、储运、销售、进口和燃用不符合国家规定质量标准的商品煤" = true ∧
    e.sameCase = true ∧ e.identity "煤炭管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织、会同有关部门实施监督管理" = .yes ∧ e.conditions = .yes ∧ e.action "煤炭管理部门" "组织、会同有关部门实施监督管理" = .yes := by
  unfold applies_97badc8bd6e7_24
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_97badc8bd6e7_24 e
example : tests check_97badc8bd6e7_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_97badc8bd6e7_24 (fun _ => false) e = false := rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第五条（节选）　各级人民政府统一领导本行政区域内的气象灾害防御工作，县级以上气象主管机构具体负责组织实施本条例。
职责主体与前置条件
-/
def check_4d08e0b01843_5 : Rule :=
  ⟨"县级以上气象主管机构", "组织实施本条例", .responsible⟩
def applies_4d08e0b01843_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "各级人民政府统一领导本行政区域内的气象灾害防御工作" && review check_4d08e0b01843_5 e == .carriedOut
theorem rule_4d08e0b01843_5 (s : String → Bool) (e : Evidence) :
    applies_4d08e0b01843_5 s e = true ↔ s "各级人民政府统一领导本行政区域内的气象灾害防御工作" = true ∧
    e.sameCase = true ∧ e.identity "县级以上气象主管机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织实施本条例" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上气象主管机构" "组织实施本条例" = .yes := by
  unfold applies_4d08e0b01843_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4d08e0b01843_5 e
example : tests check_4d08e0b01843_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4d08e0b01843_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
