import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第二十六条（节选）　城市管理行政执法部门作出的行政处罚决定书依法通过淮南市公共信息网站公示，并可以根据国家有关规定将当事人违法信息录入信用信息系统，进行失信惩戒。
局部规范选项与范围
-/
def check_d5683fd7101c_26 : Rule :=
  ⟨"城市管理行政执法部门作出的行政处罚决定书依法通过淮南市公共信息网站公示，并", "本分句依上下文确定的适用主体", "", "根据国家有关规定将当事人违法信息录入信用信息系统，进行失信惩戒", .choice⟩
theorem rule_d5683fd7101c_26 (e : Evidence) :
    review check_d5683fd7101c_26 e = outcome check_d5683fd7101c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5683fd7101c_26.context = .yes ∧ e.party check_d5683fd7101c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5683fd7101c_26.action = .yes ∧ qualification check_d5683fd7101c_26 e = .yes :=
  review_iff check_d5683fd7101c_26 e
example : tests check_d5683fd7101c_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
