import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第四条（节选）　机关、医院的办公服务区，学校、幼儿园的教学区、学生宿舍区，单位的集体宿舍区，禁止养犬。
局部禁止事项与适用对象
-/
def check_7856588b0f28_4 : Rule :=
  ⟨"机关、医院的办公服务区，学校、幼儿园的教学区、学生宿舍区，单位的集体宿舍区，", "本分句依上下文确定的适用主体", "", "养犬", .ban⟩
theorem rule_7856588b0f28_4 (e : Evidence) :
    review check_7856588b0f28_4 e = outcome check_7856588b0f28_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7856588b0f28_4.context = .yes ∧ e.party check_7856588b0f28_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7856588b0f28_4.action = .yes ∧ qualification check_7856588b0f28_4 e = .yes :=
  review_iff check_7856588b0f28_4 e
example : tests check_7856588b0f28_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
