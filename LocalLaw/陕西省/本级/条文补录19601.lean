import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第十条（节选）　企业缴纳的基本养老保险费由企业按月直接向社会保险经办机构缴纳；
指定办理主体与事项
-/
def check_2445d4f8a228_10 : Rule :=
  ⟨"企业按月直接向社会保险经办机构", "缴纳", .responsible⟩
def applies_2445d4f8a228_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "企业缴纳的基本养老保险费" && review check_2445d4f8a228_10 e == .carriedOut
theorem rule_2445d4f8a228_10 (s : String → Bool) (e : Evidence) :
    applies_2445d4f8a228_10 s e = true ↔ s "企业缴纳的基本养老保险费" = true ∧
    e.sameCase = true ∧ e.identity "企业按月直接向社会保险经办机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "缴纳" = .yes ∧ e.conditions = .yes ∧ e.action "企业按月直接向社会保险经办机构" "缴纳" = .yes := by
  unfold applies_2445d4f8a228_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2445d4f8a228_10 e
example : tests check_2445d4f8a228_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2445d4f8a228_10 (fun _ => false) e = false := rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第十九条（节选）　前款所规定场所的具体周边距离，由省人民政府另行规定。
指定办理主体与事项
-/
def check_a67d45cffd37_19 : Rule :=
  ⟨"省人民政府", "另行规定", .responsible⟩
def applies_a67d45cffd37_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "前款所规定场所的具体周边距离" && review check_a67d45cffd37_19 e == .carriedOut
theorem rule_a67d45cffd37_19 (s : String → Bool) (e : Evidence) :
    applies_a67d45cffd37_19 s e = true ↔ s "前款所规定场所的具体周边距离" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "另行规定" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "另行规定" = .yes := by
  unfold applies_a67d45cffd37_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a67d45cffd37_19 e
example : tests check_a67d45cffd37_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a67d45cffd37_19 (fun _ => false) e = false := rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十七条（节选）　征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织，本级卫生健康部门、公安机关分别负责实施，有关单位予以协助。
职责主体与前置条件
-/
def check_bdb3d05b3392_17 : Rule :=
  ⟨"本级卫生健康部门、公安机关", "实施", .responsible⟩
def applies_bdb3d05b3392_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织" && review check_bdb3d05b3392_17 e == .carriedOut
theorem rule_bdb3d05b3392_17 (s : String → Bool) (e : Evidence) :
    applies_bdb3d05b3392_17 s e = true ↔ s "征兵体格检查、政治考核由征集地的县级以上人民政府征兵办公室统一组织" = true ∧
    e.sameCase = true ∧ e.identity "本级卫生健康部门、公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "实施" = .yes ∧ e.conditions = .yes ∧ e.action "本级卫生健康部门、公安机关" "实施" = .yes := by
  unfold applies_bdb3d05b3392_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bdb3d05b3392_17 e
example : tests check_bdb3d05b3392_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bdb3d05b3392_17 (fun _ => false) e = false := rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十条（节选）　邮政营业场所、邮件处理和储运场所建设用地，由县级以上人民政府纳入土地利用总体规划，按照城市基础设施和公益事业用地依法供给，免征城市基础设施配套费。
指定办理主体与事项
-/
def check_1dd78c77459d_30 : Rule :=
  ⟨"县级以上人民政府", "纳入土地利用总体规划", .responsible⟩
def applies_1dd78c77459d_30 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "邮政营业场所、邮件处理和储运场所建设用地" && review check_1dd78c77459d_30 e == .carriedOut
theorem rule_1dd78c77459d_30 (s : String → Bool) (e : Evidence) :
    applies_1dd78c77459d_30 s e = true ↔ s "邮政营业场所、邮件处理和储运场所建设用地" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "纳入土地利用总体规划" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府" "纳入土地利用总体规划" = .yes := by
  unfold applies_1dd78c77459d_30
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1dd78c77459d_30 e
example : tests check_1dd78c77459d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1dd78c77459d_30 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
