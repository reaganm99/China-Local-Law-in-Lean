import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第二十六条（节选）　农业生产经营者不得违反规定，在特定区域、特定时段内或者对特定农作物使用列入限制使用农药名录的农药。
局部禁止事项与适用对象
-/
def check_25fcea670052_26 : Rule :=
  ⟨"本条适用范围与共同条件", "农业生产经营者", "", "违反规定，在特定区域、特定时段内或者对特定农作物使用列入限制使用农药名录的农药", .ban⟩
theorem rule_25fcea670052_26 (e : Evidence) :
    review check_25fcea670052_26 e = outcome check_25fcea670052_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_25fcea670052_26.context = .yes ∧ e.party check_25fcea670052_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25fcea670052_26.action = .yes ∧ qualification check_25fcea670052_26 e = .yes :=
  review_iff check_25fcea670052_26 e
example : tests check_25fcea670052_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十六条（节选）　各级监察部门应加强对国家工作人员违反土地管理法律、法规行为的监察，并及时调查处理。
局部规范明示行为与前置范围
-/
def check_148161758c79_16 : Rule :=
  ⟨"本条适用范围与共同条件", "各级监察部门", "", "加强对国家工作人员违反土地管理法律、法规行为的监察，并及时调查处理", .duty⟩
theorem rule_148161758c79_16 (e : Evidence) :
    review check_148161758c79_16 e = outcome check_148161758c79_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_148161758c79_16.context = .yes ∧ e.party check_148161758c79_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_148161758c79_16.action = .yes ∧ qualification check_148161758c79_16 e = .yes :=
  review_iff check_148161758c79_16 e
example : tests check_148161758c79_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
