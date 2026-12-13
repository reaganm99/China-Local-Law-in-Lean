import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二十二条（节选）　有不良行为或者严重不良行为的未成年人，专门学校的学生或者从专门学校毕业的未成年人以及依法免予刑事处罚、判处非监禁刑罚、判处刑罚宣告缓刑、假释或者刑罚执行完毕的未成年人，在升学或者复学、就业等方面与其他未成年人享有同等权利，任何单位和个人不得歧视。
局部禁止事项与适用对象
-/
def check_edab4d55ca21_22 : Rule :=
  ⟨"有不良行为或者严重不良行为的未成年人，专门学校的学生或者从专门学校毕业的未成年人以及依法免予刑事处罚、判处非监禁刑罚、判处刑罚宣告缓刑、假释或者刑罚执行完毕的未成年人，在升学或者复学、就业等方面与其他未成年人享有同等权利", "任何单位和个人", "", "歧视", .ban⟩
theorem rule_edab4d55ca21_22 (e : Evidence) :
    review check_edab4d55ca21_22 e = outcome check_edab4d55ca21_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_edab4d55ca21_22.context = .yes ∧ e.party check_edab4d55ca21_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edab4d55ca21_22.action = .yes ∧ qualification check_edab4d55ca21_22 e = .yes :=
  review_iff check_edab4d55ca21_22 e
example : tests check_edab4d55ca21_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
