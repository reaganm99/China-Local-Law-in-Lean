import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第十五条（节选）　门楼牌号的编排由建设单位、产权单位或者个人提出申请，由公安机关办理。
指定办理主体与事项
-/
def check_1deeda4d6617_15 : Rule :=
  ⟨"公安机关", "办理", .responsible⟩
def applies_1deeda4d6617_15 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "门楼牌号的编排由建设单位、产权单位或者个人提出申请" && review check_1deeda4d6617_15 e == .carriedOut
theorem rule_1deeda4d6617_15 (s : String → Bool) (e : Evidence) :
    applies_1deeda4d6617_15 s e = true ↔ s "门楼牌号的编排由建设单位、产权单位或者个人提出申请" = true ∧
    e.sameCase = true ∧ e.identity "公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "办理" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关" "办理" = .yes := by
  unfold applies_1deeda4d6617_15
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1deeda4d6617_15 e
example : tests check_1deeda4d6617_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1deeda4d6617_15 (fun _ => false) e = false := rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四十五条（节选）　地方性法规解释草案由常务委员会工作机构研究拟订，由主任会议决定列入常务委员会会议议程。
指定办理主体与事项
-/
def check_2f5eb3d9452c_45 : Rule :=
  ⟨"主任会议", "决定列入常务委员会会议议程", .responsible⟩
def applies_2f5eb3d9452c_45 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "地方性法规解释草案由常务委员会工作机构研究拟订" && review check_2f5eb3d9452c_45 e == .carriedOut
theorem rule_2f5eb3d9452c_45 (s : String → Bool) (e : Evidence) :
    applies_2f5eb3d9452c_45 s e = true ↔ s "地方性法规解释草案由常务委员会工作机构研究拟订" = true ∧
    e.sameCase = true ∧ e.identity "主任会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "决定列入常务委员会会议议程" = .yes ∧ e.conditions = .yes ∧ e.action "主任会议" "决定列入常务委员会会议议程" = .yes := by
  unfold applies_2f5eb3d9452c_45
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2f5eb3d9452c_45 e
example : tests check_2f5eb3d9452c_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2f5eb3d9452c_45 (fun _ => false) e = false := rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第十二条（节选）　居民委员会的换届选举工作由市人民政府统一部署，受区人民政府和街道办事处及乡、民族乡、镇人民政府的指导，由居民会议通过的居民委员会换届选举工作领导小组主持。
指定办理主体与事项
-/
def check_20c636b1e497_12 : Rule :=
  ⟨"市人民政府", "统一部署", .responsible⟩
def applies_20c636b1e497_12 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "居民委员会的换届选举工作" && review check_20c636b1e497_12 e == .carriedOut
theorem rule_20c636b1e497_12 (s : String → Bool) (e : Evidence) :
    applies_20c636b1e497_12 s e = true ↔ s "居民委员会的换届选举工作" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统一部署" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府" "统一部署" = .yes := by
  unfold applies_20c636b1e497_12
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_20c636b1e497_12 e
example : tests check_20c636b1e497_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_20c636b1e497_12 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
