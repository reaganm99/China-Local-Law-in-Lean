import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第十四条（节选）　资质等级证书除应由国家制发的外，由省住房和城乡建设行政管理部门统一制发。
指定办理主体与事项
-/
def check_67368b9b6757_14 : Rule :=
  ⟨"省住房和城乡建设行政管理部门", "统一制发", .responsible⟩
def applies_67368b9b6757_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "资质等级证书除应由国家制发的外" && review check_67368b9b6757_14 e == .carriedOut
theorem rule_67368b9b6757_14 (s : String → Bool) (e : Evidence) :
    applies_67368b9b6757_14 s e = true ↔ s "资质等级证书除应由国家制发的外" = true ∧
    e.sameCase = true ∧ e.identity "省住房和城乡建设行政管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统一制发" = .yes ∧ e.conditions = .yes ∧ e.action "省住房和城乡建设行政管理部门" "统一制发" = .yes := by
  unfold applies_67368b9b6757_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_67368b9b6757_14 e
example : tests check_67368b9b6757_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_67368b9b6757_14 (fun _ => false) e = false := rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门主管本行政区域内植物保护工作，其所属的植物保护机构负责植物保护的具体工作。
职责主体与前置条件
-/
def check_3b05063f65c1_5 : Rule :=
  ⟨"其所属的植物保护机构", "植物保护的具体工作", .responsible⟩
def applies_3b05063f65c1_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府农业农村主管部门主管本行政区域内植物保护工作" && review check_3b05063f65c1_5 e == .carriedOut
theorem rule_3b05063f65c1_5 (s : String → Bool) (e : Evidence) :
    applies_3b05063f65c1_5 s e = true ↔ s "县级以上人民政府农业农村主管部门主管本行政区域内植物保护工作" = true ∧
    e.sameCase = true ∧ e.identity "其所属的植物保护机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "植物保护的具体工作" = .yes ∧ e.conditions = .yes ∧ e.action "其所属的植物保护机构" "植物保护的具体工作" = .yes := by
  unfold applies_3b05063f65c1_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3b05063f65c1_5 e
example : tests check_3b05063f65c1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3b05063f65c1_5 (fun _ => false) e = false := rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十三条（节选）　长江水域的禁捕品种、捕捞标准执行国家的统一规定，我省与湖北省共管水域的捕捞标准由共管双方渔业渔政主管部门商定。
指定办理主体与事项
-/
def check_120c656d809b_23 : Rule :=
  ⟨"共管双方渔业渔政主管部门", "商定", .responsible⟩
def applies_120c656d809b_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "长江水域的禁捕品种、捕捞标准执行国家的统一规定，我省与湖北省共管水域的捕捞标准" && review check_120c656d809b_23 e == .carriedOut
theorem rule_120c656d809b_23 (s : String → Bool) (e : Evidence) :
    applies_120c656d809b_23 s e = true ↔ s "长江水域的禁捕品种、捕捞标准执行国家的统一规定，我省与湖北省共管水域的捕捞标准" = true ∧
    e.sameCase = true ∧ e.identity "共管双方渔业渔政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "商定" = .yes ∧ e.conditions = .yes ∧ e.action "共管双方渔业渔政主管部门" "商定" = .yes := by
  unfold applies_120c656d809b_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_120c656d809b_23 e
example : tests check_120c656d809b_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_120c656d809b_23 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
