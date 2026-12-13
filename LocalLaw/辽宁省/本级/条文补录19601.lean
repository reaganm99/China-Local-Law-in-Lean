import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第四条（节选）　分管安全生产的负责人具体负责本单位安全生产管理工作；
职责主体与前置条件
-/
def check_bc112a34703f_4 : Rule :=
  ⟨"分管安全生产的负责人", "本单位安全生产管理工作", .responsible⟩
def applies_bc112a34703f_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_bc112a34703f_4 e == .carriedOut
theorem rule_bc112a34703f_4 (s : String → Bool) (e : Evidence) :
    applies_bc112a34703f_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "分管安全生产的负责人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本单位安全生产管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "分管安全生产的负责人" "本单位安全生产管理工作" = .yes := by
  unfold applies_bc112a34703f_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bc112a34703f_4 e
example : tests check_bc112a34703f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bc112a34703f_4 (fun _ => false) e = false := rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）渔业行政主管部门主管本行政区域内的水产苗种工作，其所属的水产苗种管理机构具体负责水产苗种管理工作。
职责主体与前置条件
-/
def check_24cfc3f36006_3 : Rule :=
  ⟨"其所属的水产苗种管理机构", "水产苗种管理工作", .responsible⟩
def applies_24cfc3f36006_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "省、市、县（含县级市、区，下同）渔业行政主管部门主管本行政区域内的水产苗种工作" && review check_24cfc3f36006_3 e == .carriedOut
theorem rule_24cfc3f36006_3 (s : String → Bool) (e : Evidence) :
    applies_24cfc3f36006_3 s e = true ↔ s "省、市、县（含县级市、区，下同）渔业行政主管部门主管本行政区域内的水产苗种工作" = true ∧
    e.sameCase = true ∧ e.identity "其所属的水产苗种管理机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "水产苗种管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "其所属的水产苗种管理机构" "水产苗种管理工作" = .yes := by
  unfold applies_24cfc3f36006_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_24cfc3f36006_3 e
example : tests check_24cfc3f36006_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_24cfc3f36006_3 (fun _ => false) e = false := rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第四十三条（节选）　本条例规定范围以外鸭、鹅、食用犬等畜禽的定点屠宰，由省人民政府根据具体情况规定，其中行政审批的设置和程序依照本条例的规定执行。
指定办理主体与事项
-/
def check_c7178334f4ab_43 : Rule :=
  ⟨"省人民政府", "根据具体情况规定", .responsible⟩
def applies_c7178334f4ab_43 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例规定范围以外鸭、鹅、食用犬等畜禽的定点屠宰" && review check_c7178334f4ab_43 e == .carriedOut
theorem rule_c7178334f4ab_43 (s : String → Bool) (e : Evidence) :
    applies_c7178334f4ab_43 s e = true ↔ s "本条例规定范围以外鸭、鹅、食用犬等畜禽的定点屠宰" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "根据具体情况规定" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "根据具体情况规定" = .yes := by
  unfold applies_c7178334f4ab_43
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c7178334f4ab_43 e
example : tests check_c7178334f4ab_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c7178334f4ab_43 (fun _ => false) e = false := rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十七条（节选）　高速公路车辆通行费由省高速公路管理部门设立的收费站负责计收，其他任何单位和个人无权计收。
指定办理主体与事项
-/
def check_8f1a263e830b_27 : Rule :=
  ⟨"省高速公路管理部门", "设立的收费站负责计收", .responsible⟩
def applies_8f1a263e830b_27 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "高速公路车辆通行费" && review check_8f1a263e830b_27 e == .carriedOut
theorem rule_8f1a263e830b_27 (s : String → Bool) (e : Evidence) :
    applies_8f1a263e830b_27 s e = true ↔ s "高速公路车辆通行费" = true ∧
    e.sameCase = true ∧ e.identity "省高速公路管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设立的收费站负责计收" = .yes ∧ e.conditions = .yes ∧ e.action "省高速公路管理部门" "设立的收费站负责计收" = .yes := by
  unfold applies_8f1a263e830b_27
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8f1a263e830b_27 e
example : tests check_8f1a263e830b_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8f1a263e830b_27 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
