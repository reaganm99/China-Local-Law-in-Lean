import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十三条（节选）　省人民代表大会主席团交付常务委员会审议的议案，由有关的专门委员会审议、提出报告，再由主任会议提请常务委员会会议审议。
指定办理主体与事项
-/
def check_5b9d75f7c1e4_13 : Rule :=
  ⟨"有关的专门委员会", "审议、提出报告", .responsible⟩
def applies_5b9d75f7c1e4_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "省人民代表大会主席团交付常务委员会审议的议案" && review check_5b9d75f7c1e4_13 e == .carriedOut
theorem rule_5b9d75f7c1e4_13 (s : String → Bool) (e : Evidence) :
    applies_5b9d75f7c1e4_13 s e = true ↔ s "省人民代表大会主席团交付常务委员会审议的议案" = true ∧
    e.sameCase = true ∧ e.identity "有关的专门委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "审议、提出报告" = .yes ∧ e.conditions = .yes ∧ e.action "有关的专门委员会" "审议、提出报告" = .yes := by
  unfold applies_5b9d75f7c1e4_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5b9d75f7c1e4_13 e
example : tests check_5b9d75f7c1e4_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5b9d75f7c1e4_13 (fun _ => false) e = false := rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第十八条（节选）　高速公路养护由高速公路经营管理者负责，普通国道、省道养护由公路管理机构负责，农村公路养护按照本条例第六章有关规定执行。
指定事项与负责主体
-/
def check_831da815302e_18 : Rule :=
  ⟨"高速公路经营管理者", "高速公路养护", .responsible⟩
def applies_831da815302e_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "高速公路养护" && review check_831da815302e_18 e == .carriedOut
theorem rule_831da815302e_18 (s : String → Bool) (e : Evidence) :
    applies_831da815302e_18 s e = true ↔ s "高速公路养护" = true ∧
    e.sameCase = true ∧ e.identity "高速公路经营管理者" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "高速公路养护" = .yes ∧ e.conditions = .yes ∧ e.action "高速公路经营管理者" "高速公路养护" = .yes := by
  unfold applies_831da815302e_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_831da815302e_18 e
example : tests check_831da815302e_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_831da815302e_18 (fun _ => false) e = false := rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第十三条（节选）　长江干线航道以外的其他内河高等级航道由省、设区的市人民政府共同负责组织建设，其他等级航道由沿线设区的市、县级人民政府负责组织建设。
指定办理主体与事项
-/
def check_44737141bb83_13 : Rule :=
  ⟨"省、设区的市人民政府", "共同负责组织建设", .responsible⟩
def applies_44737141bb83_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "长江干线航道以外的其他内河高等级航道" && review check_44737141bb83_13 e == .carriedOut
theorem rule_44737141bb83_13 (s : String → Bool) (e : Evidence) :
    applies_44737141bb83_13 s e = true ↔ s "长江干线航道以外的其他内河高等级航道" = true ∧
    e.sameCase = true ∧ e.identity "省、设区的市人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "共同负责组织建设" = .yes ∧ e.conditions = .yes ∧ e.action "省、设区的市人民政府" "共同负责组织建设" = .yes := by
  unfold applies_44737141bb83_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_44737141bb83_13 e
example : tests check_44737141bb83_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_44737141bb83_13 (fun _ => false) e = false := rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十八条（节选）　省人民政府自然资源主管部门负责全省除导航电子地图制作甲级之外的测绘资质的审批和管理工作，并可以委托设区的市人民政府自然资源主管部门承担本行政区域内乙级测绘资质的受理和审查。
职责主体与前置条件
-/
def check_7233263cad29_18 : Rule :=
  ⟨"省人民政府自然资源主管部门", "全省除导航电子地图制作甲级之外的测绘资质的审批和管理工作", .responsible⟩
def applies_7233263cad29_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_7233263cad29_18 e == .carriedOut
theorem rule_7233263cad29_18 (s : String → Bool) (e : Evidence) :
    applies_7233263cad29_18 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府自然资源主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "全省除导航电子地图制作甲级之外的测绘资质的审批和管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府自然资源主管部门" "全省除导航电子地图制作甲级之外的测绘资质的审批和管理工作" = .yes := by
  unfold applies_7233263cad29_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7233263cad29_18 e
example : tests check_7233263cad29_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7233263cad29_18 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
