import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第十七条（节选）　市、县（市、区）人民政府环境卫生等主管部门应当组织对城乡生活垃圾进行清扫、收集、运输和处理,可以通过招标等方式选择具备条件的单位从事生活垃圾的清扫、收集、运输和处理。
局部规范明示行为与前置范围
-/
def check_463ffca66613_17 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府环境卫生等主管部门", "", "组织对城乡生活垃圾进行清扫、收集、运输和处理", .duty⟩
theorem rule_463ffca66613_17 (e : Evidence) :
    review check_463ffca66613_17 e = outcome check_463ffca66613_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_463ffca66613_17.context = .yes ∧ e.party check_463ffca66613_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_463ffca66613_17.action = .yes ∧ qualification check_463ffca66613_17 e = .yes :=
  review_iff check_463ffca66613_17 e
example : tests check_463ffca66613_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
