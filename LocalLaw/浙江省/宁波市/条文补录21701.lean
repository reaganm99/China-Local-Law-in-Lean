import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第十三条（节选）　有关部门和单位因履行职责需要使用其他有关部门和单位采集的地理信息数据的，应当通过本级政务信息资源平台，按照国家、省有关政务信息资源共享管理规定的条件、程序和方式获取、使用地理信息数据，不得用于或者变相用于其他目的。
局部规范明示行为与前置范围
-/
def check_e85c6ecd56fb_13 : Rule :=
  ⟨"有关部门和单位因履行职责需要使用其他有关部门和单位采集的地理信息数据的，", "本分句依上下文确定的适用主体", "", "通过本级政务信息资源平台，按照国家、省有关政务信息资源共享管理规定的条件、程序和方式获取、使用地理信息数据", .duty⟩
theorem rule_e85c6ecd56fb_13 (e : Evidence) :
    review check_e85c6ecd56fb_13 e = outcome check_e85c6ecd56fb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e85c6ecd56fb_13.context = .yes ∧ e.party check_e85c6ecd56fb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e85c6ecd56fb_13.action = .yes ∧ qualification check_e85c6ecd56fb_13 e = .yes :=
  review_iff check_e85c6ecd56fb_13 e
example : tests check_e85c6ecd56fb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
