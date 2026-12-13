import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十八条（节选）　禁止在宗教院校以外的学校及其他教育、培训机构传教，举行宗教活动，成立宗教组织，设立宗教活动场所。
局部禁止事项与适用对象
-/
def check_4bc68c1b298e_58 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在宗教院校以外的学校及其他教育、培训机构传教，举行宗教活动，成立宗教组织，设立宗教活动场所", .ban⟩
theorem rule_4bc68c1b298e_58 (e : Evidence) :
    review check_4bc68c1b298e_58 e = outcome check_4bc68c1b298e_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bc68c1b298e_58.context = .yes ∧ e.party check_4bc68c1b298e_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bc68c1b298e_58.action = .yes ∧ qualification check_4bc68c1b298e_58 e = .yes :=
  review_iff check_4bc68c1b298e_58 e
example : tests check_4bc68c1b298e_58 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
