import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十条（节选）　历史风貌建（构）筑物的传统格局、整体风貌不得破坏，未经批准不得迁移、拆除和改建。
局部禁止事项与适用对象
-/
def check_0425870c453e_20 : Rule :=
  ⟨"历史风貌建（构）筑物的传统格局、整体风貌", "本分句依上下文确定的适用主体", "", "破坏", .ban⟩
theorem rule_0425870c453e_20 (e : Evidence) :
    review check_0425870c453e_20 e = outcome check_0425870c453e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0425870c453e_20.context = .yes ∧ e.party check_0425870c453e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0425870c453e_20.action = .yes ∧ qualification check_0425870c453e_20 e = .yes :=
  review_iff check_0425870c453e_20 e
example : tests check_0425870c453e_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
