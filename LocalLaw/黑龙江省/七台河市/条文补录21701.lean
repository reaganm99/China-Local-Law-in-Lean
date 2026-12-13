import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第五十八条（节选）　有关专门委员会应对地方性法规草案草稿进行审议，提出审议意见，提请主任会议审议决定列入常务委员会会议议程。
局部规范明示行为与前置范围
-/
def check_d623301e6458_58 : Rule :=
  ⟨"本条适用范围与共同条件", "有关专门委员会", "", "对地方性法规草案草稿进行审议，提出审议意见，提请主任会议审议决定列入常务委员会会议议程", .duty⟩
theorem rule_d623301e6458_58 (e : Evidence) :
    review check_d623301e6458_58 e = outcome check_d623301e6458_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_d623301e6458_58.context = .yes ∧ e.party check_d623301e6458_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d623301e6458_58.action = .yes ∧ qualification check_d623301e6458_58 e = .yes :=
  review_iff check_d623301e6458_58 e
example : tests check_d623301e6458_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
