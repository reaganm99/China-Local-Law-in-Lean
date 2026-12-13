import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第八条（节选）　城市人民政府应对城市总体规划实施情况定期进行检查，每两年向同级人民代表大会或其常务委员会及城市总体规划的批准机关作出报告。
局部规范明示行为与前置范围
-/
def check_2665932de1b0_8 : Rule :=
  ⟨"本条适用范围与共同条件", "城市人民政府", "", "对城市总体规划实施情况定期进行检查，每两年向同级人民代表大会或其常务委员会及城市总体规划的批准机关作出报告", .duty⟩
theorem rule_2665932de1b0_8 (e : Evidence) :
    review check_2665932de1b0_8 e = outcome check_2665932de1b0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2665932de1b0_8.context = .yes ∧ e.party check_2665932de1b0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2665932de1b0_8.action = .yes ∧ qualification check_2665932de1b0_8 e = .yes :=
  review_iff check_2665932de1b0_8 e
example : tests check_2665932de1b0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十四条（节选）　对违反本条例行为进行检举、揭发的单位或个人应予以保护和奖励。
局部规范明示行为与前置范围
-/
def check_2665932de1b0_54 : Rule :=
  ⟨"本条适用范围与共同条件", "对违反本条例行为进行检举、揭发的单位或个人", "", "予以保护和奖励", .duty⟩
theorem rule_2665932de1b0_54 (e : Evidence) :
    review check_2665932de1b0_54 e = outcome check_2665932de1b0_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_2665932de1b0_54.context = .yes ∧ e.party check_2665932de1b0_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2665932de1b0_54.action = .yes ∧ qualification check_2665932de1b0_54 e = .yes :=
  review_iff check_2665932de1b0_54 e
example : tests check_2665932de1b0_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三十七条（节选）　各级人民政府应采取有效措施，稳定、巩固和发展农村科学技术队伍，改善农业生产第一线科学技术人员的工作、学习条件和生活待遇，在工资、住房、子女就业等方面给予照顾。
局部规范明示行为与前置范围
-/
def check_01507dc4aa16_37 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "采取有效措施，稳定、巩固和发展农村科学技术队伍，改善农业生产第一线科学技术人员的工作、学习条件和生活待遇，在工资、住房、子女就业等方面给予照顾", .duty⟩
theorem rule_01507dc4aa16_37 (e : Evidence) :
    review check_01507dc4aa16_37 e = outcome check_01507dc4aa16_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_01507dc4aa16_37.context = .yes ∧ e.party check_01507dc4aa16_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01507dc4aa16_37.action = .yes ∧ qualification check_01507dc4aa16_37 e = .yes :=
  review_iff check_01507dc4aa16_37 e
example : tests check_01507dc4aa16_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
