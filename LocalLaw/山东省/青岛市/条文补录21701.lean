import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第四条（节选）　个体工商户和私营企业在经营活动中,应当遵守有关法律法规和职业道德,不得损害国家和社会公共利益及他人的合法权益。
局部规范明示行为与前置范围
-/
def check_f5bed2c6b44f_4 : Rule :=
  ⟨"个体工商户和私营企业在经营活动中,", "本分句依上下文确定的适用主体", "", "遵守有关法律法规和职业道德", .duty⟩
theorem rule_f5bed2c6b44f_4 (e : Evidence) :
    review check_f5bed2c6b44f_4 e = outcome check_f5bed2c6b44f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bed2c6b44f_4.context = .yes ∧ e.party check_f5bed2c6b44f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bed2c6b44f_4.action = .yes ∧ qualification check_f5bed2c6b44f_4 e = .yes :=
  review_iff check_f5bed2c6b44f_4 e
example : tests check_f5bed2c6b44f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第十八条（节选）　客运经营者取得的城市公共汽车客运线路经营权不得出租,不得以承包、挂靠等方式进行经营。
局部禁止事项与适用对象
-/
def check_aad1d9883f2f_18 : Rule :=
  ⟨"客运经营者取得的城市公共汽车客运线路经营权", "本分句依上下文确定的适用主体", "", "出租", .ban⟩
theorem rule_aad1d9883f2f_18 (e : Evidence) :
    review check_aad1d9883f2f_18 e = outcome check_aad1d9883f2f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_aad1d9883f2f_18.context = .yes ∧ e.party check_aad1d9883f2f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aad1d9883f2f_18.action = .yes ∧ qualification check_aad1d9883f2f_18 e = .yes :=
  review_iff check_aad1d9883f2f_18 e
example : tests check_aad1d9883f2f_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
