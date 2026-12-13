import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文节选
第三条（节选）　各地级以上市人民政府商务主管部门负责对直通港澳自货自运厂车行政许可的审批，省公安部门负责核发直通港澳自货自运厂车及驾驶员的入出境批准通知书和车辆牌照。
职责主体与前置条件
-/
def check_2be31e462720_3 : Rule :=
  ⟨"各地级以上市人民政府商务主管部门", "对直通港澳自货自运厂车行政许可的审批", .responsible⟩
def applies_2be31e462720_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_2be31e462720_3 e == .carriedOut
theorem rule_2be31e462720_3 (s : String → Bool) (e : Evidence) :
    applies_2be31e462720_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "各地级以上市人民政府商务主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "对直通港澳自货自运厂车行政许可的审批" = .yes ∧ e.conditions = .yes ∧ e.action "各地级以上市人民政府商务主管部门" "对直通港澳自货自运厂车行政许可的审批" = .yes := by
  unfold applies_2be31e462720_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2be31e462720_3 e
example : tests check_2be31e462720_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2be31e462720_3 (fun _ => false) e = false := rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十二条（节选）　七级至十级伤残职工劳动、聘用合同终止或者依法与用人单位解除劳动关系的，除享受基本养老保险待遇或者死亡情形之外，由工伤保险基金支付一次性工伤医疗补助金，由用人单位支付一次性伤残就业补助金，终结工伤保险关系。
指定办理主体与事项
-/
def check_bc79c915c2e6_32 : Rule :=
  ⟨"用人单位", "支付一次性伤残就业补助金", .responsible⟩
def applies_bc79c915c2e6_32 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "七级至十级伤残职工劳动、聘用合同终止或者依法与用人单位解除劳动关系的，除享受基本养老保险待遇或者死亡情形之外，由工伤保险基金支付一次性工伤医疗补助金" && review check_bc79c915c2e6_32 e == .carriedOut
theorem rule_bc79c915c2e6_32 (s : String → Bool) (e : Evidence) :
    applies_bc79c915c2e6_32 s e = true ↔ s "七级至十级伤残职工劳动、聘用合同终止或者依法与用人单位解除劳动关系的，除享受基本养老保险待遇或者死亡情形之外，由工伤保险基金支付一次性工伤医疗补助金" = true ∧
    e.sameCase = true ∧ e.identity "用人单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "支付一次性伤残就业补助金" = .yes ∧ e.conditions = .yes ∧ e.action "用人单位" "支付一次性伤残就业补助金" = .yes := by
  unfold applies_bc79c915c2e6_32
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bc79c915c2e6_32 e
example : tests check_bc79c915c2e6_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bc79c915c2e6_32 (fun _ => false) e = false := rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第十二条（节选）　专用水文测站及水文监测设施由设立单位负责管理，也可以委托省水文机构及其派出机构管理，管理费用由委托单位承担。
指定办理主体与事项
-/
def check_a1b48d54ba55_12 : Rule :=
  ⟨"设立单位", "负责管理", .responsible⟩
def applies_a1b48d54ba55_12 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "专用水文测站及水文监测设施" && review check_a1b48d54ba55_12 e == .carriedOut
theorem rule_a1b48d54ba55_12 (s : String → Bool) (e : Evidence) :
    applies_a1b48d54ba55_12 s e = true ↔ s "专用水文测站及水文监测设施" = true ∧
    e.sameCase = true ∧ e.identity "设立单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责管理" = .yes ∧ e.conditions = .yes ∧ e.action "设立单位" "负责管理" = .yes := by
  unfold applies_a1b48d54ba55_12
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a1b48d54ba55_12 e
example : tests check_a1b48d54ba55_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a1b48d54ba55_12 (fun _ => false) e = false := rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十八条（节选）　食盐由省盐业行政主管部门按照国家下达的计划分配调拨，由各级盐业公司统一经营。
指定办理主体与事项
-/
def check_c7a0b5ac66f3_18 : Rule :=
  ⟨"各级盐业公司", "统一经营", .responsible⟩
def applies_c7a0b5ac66f3_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "食盐由省盐业行政主管部门按照国家下达的计划分配调拨" && review check_c7a0b5ac66f3_18 e == .carriedOut
theorem rule_c7a0b5ac66f3_18 (s : String → Bool) (e : Evidence) :
    applies_c7a0b5ac66f3_18 s e = true ↔ s "食盐由省盐业行政主管部门按照国家下达的计划分配调拨" = true ∧
    e.sameCase = true ∧ e.identity "各级盐业公司" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统一经营" = .yes ∧ e.conditions = .yes ∧ e.action "各级盐业公司" "统一经营" = .yes := by
  unfold applies_c7a0b5ac66f3_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c7a0b5ac66f3_18 e
example : tests check_c7a0b5ac66f3_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c7a0b5ac66f3_18 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
