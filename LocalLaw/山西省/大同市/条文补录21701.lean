import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十五条（节选）　受主席团委托，大会秘书处可以根据各代表团的审议意见和专题审议的情况，提出关于常务委员会、市人民政府、市中级人民法院和市人民检察院工作报告的决议草案，经主席团会议通过后提交各代表团审议，并提请代表大会全体会议表决。
局部规范选项与范围
-/
def check_c1021ec9d121_35 : Rule :=
  ⟨"受主席团委托，大会秘书处", "本分句依上下文确定的适用主体", "", "根据各代表团的审议意见和专题审议的情况，提出关于常务委员会、市人民政府、市中级人民法院和市人民检察院工作报告的决议草案，经主席团会议通过后提交各代表团审议，并提请代表大会全体会议表决", .choice⟩
theorem rule_c1021ec9d121_35 (e : Evidence) :
    review check_c1021ec9d121_35 e = outcome check_c1021ec9d121_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1021ec9d121_35.context = .yes ∧ e.party check_c1021ec9d121_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1021ec9d121_35.action = .yes ∧ qualification check_c1021ec9d121_35 e = .yes :=
  review_iff check_c1021ec9d121_35 e
example : tests check_c1021ec9d121_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
