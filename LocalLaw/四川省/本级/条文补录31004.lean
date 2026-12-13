import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第二十一条（节选）　在汛期，堤防、闸坝、水库等工程管理单位应加强巡查，及时报告并处置险情。
局部规范明示行为与前置范围
-/
def check_45377f78dd0a_21 : Rule :=
  ⟨"在汛期", "堤防、闸坝、水库等工程管理单位", "", "加强巡查，及时报告并处置险情", .duty⟩
theorem rule_45377f78dd0a_21 (e : Evidence) :
    review check_45377f78dd0a_21 e = outcome check_45377f78dd0a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_45377f78dd0a_21.context = .yes ∧ e.party check_45377f78dd0a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45377f78dd0a_21.action = .yes ∧ qualification check_45377f78dd0a_21 e = .yes :=
  review_iff check_45377f78dd0a_21 e
example : tests check_45377f78dd0a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
