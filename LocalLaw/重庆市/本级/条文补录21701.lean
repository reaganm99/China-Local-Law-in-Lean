import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二十五条（节选）　各级审计部门应对农业技术推广专项资金的安排、使用情况实行定期审计，并将审计结果报告同级人民政府。
局部规范明示行为与前置范围
-/
def check_103868b70616_25 : Rule :=
  ⟨"本条适用范围与共同条件", "各级审计部门", "", "对农业技术推广专项资金的安排、使用情况实行定期审计", .duty⟩
theorem rule_103868b70616_25 (e : Evidence) :
    review check_103868b70616_25 e = outcome check_103868b70616_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_103868b70616_25.context = .yes ∧ e.party check_103868b70616_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_103868b70616_25.action = .yes ∧ qualification check_103868b70616_25 e = .yes :=
  review_iff check_103868b70616_25 e
example : tests check_103868b70616_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十一条（节选）　归侨、侨眷对其私有房屋，依法享有占有、使用、收益、处分的权利，任何组织和个人不得侵犯。
局部禁止事项与适用对象
-/
def check_9c2f813d52fd_11 : Rule :=
  ⟨"归侨、侨眷对其私有房屋，依法享有占有、使用、收益、处分的权利", "任何组织和个人", "", "侵犯", .ban⟩
theorem rule_9c2f813d52fd_11 (e : Evidence) :
    review check_9c2f813d52fd_11 e = outcome check_9c2f813d52fd_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2f813d52fd_11.context = .yes ∧ e.party check_9c2f813d52fd_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2f813d52fd_11.action = .yes ∧ qualification check_9c2f813d52fd_11 e = .yes :=
  review_iff check_9c2f813d52fd_11 e
example : tests check_9c2f813d52fd_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第十八条（节选）　对涉及面广或较大程度增加被收费对象负担的收费应举行专家论证会或听证会。
局部规范明示行为与前置范围
-/
def check_c7cd60342733_18 : Rule :=
  ⟨"本条适用范围与共同条件", "对涉及面广或较大程度增加被收费对象负担的收费", "", "举行专家论证会或听证会", .duty⟩
theorem rule_c7cd60342733_18 (e : Evidence) :
    review check_c7cd60342733_18 e = outcome check_c7cd60342733_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7cd60342733_18.context = .yes ∧ e.party check_c7cd60342733_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7cd60342733_18.action = .yes ∧ qualification check_c7cd60342733_18 e = .yes :=
  review_iff check_c7cd60342733_18 e
example : tests check_c7cd60342733_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
