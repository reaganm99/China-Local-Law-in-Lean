import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四条（节选）　市、区县、镇（街道）企业民主管理领导机构负责统筹规划、组织协调、检查监督本行政区域内的企业民主管理工作。
职责主体与前置条件
-/
def check_450c1c9ee4cc_4 : Rule :=
  ⟨"市、区县、镇（街道）企业民主管理领导机构", "统筹规划、组织协调、检查监督本行政区域内的企业民主管理工作", .responsible⟩
def applies_450c1c9ee4cc_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_450c1c9ee4cc_4 e == .carriedOut
theorem rule_450c1c9ee4cc_4 (s : String → Bool) (e : Evidence) :
    applies_450c1c9ee4cc_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市、区县、镇（街道）企业民主管理领导机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统筹规划、组织协调、检查监督本行政区域内的企业民主管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "市、区县、镇（街道）企业民主管理领导机构" "统筹规划、组织协调、检查监督本行政区域内的企业民主管理工作" = .yes := by
  unfold applies_450c1c9ee4cc_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_450c1c9ee4cc_4 e
example : tests check_450c1c9ee4cc_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_450c1c9ee4cc_4 (fun _ => false) e = false := rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第三十二条（节选）　城市建成区主次干道两侧公共厕所，由住房城乡建设或者城市管理部门按照城市环境卫生专项规划和有关要求组织修建，由城市管理部门负责维护和管理。
指定办理主体与事项
-/
def check_a8d377d02356_32 : Rule :=
  ⟨"住房城乡建设或者城市管理部门", "按照城市环境卫生专项规划和有关要求组织修建", .responsible⟩
def applies_a8d377d02356_32 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "城市建成区主次干道两侧公共厕所" && review check_a8d377d02356_32 e == .carriedOut
theorem rule_a8d377d02356_32 (s : String → Bool) (e : Evidence) :
    applies_a8d377d02356_32 s e = true ↔ s "城市建成区主次干道两侧公共厕所" = true ∧
    e.sameCase = true ∧ e.identity "住房城乡建设或者城市管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "按照城市环境卫生专项规划和有关要求组织修建" = .yes ∧ e.conditions = .yes ∧ e.action "住房城乡建设或者城市管理部门" "按照城市环境卫生专项规划和有关要求组织修建" = .yes := by
  unfold applies_a8d377d02356_32
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a8d377d02356_32 e
example : tests check_a8d377d02356_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a8d377d02356_32 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
