import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第四十六条（节选）　县级以上人民代表大会常务委员会对本级人民政府报告国有资产管理情况内容不全面、数据不清楚，或者未按照规定将国有资产管理情况数据信息与本级人民代表大会常务委员会预算与国有资产联网监督系统连通等严重问题，应当责令整改并向本级人大代表通报。
局部规范明示行为与前置范围
-/
def check_b507347d699a_46 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对本级人民政府报告国有资产管理情况内容不全面、数据不清楚，或者未按照规定将国有资产管理情况数据信息与本级人民代表大会常务委员会预算与国有资产联网监督系统连通等严重问题，", "本分句依上下文确定的适用主体", "", "责令整改并向本级人大代表通报", .duty⟩
theorem rule_b507347d699a_46 (e : Evidence) :
    review check_b507347d699a_46 e = outcome check_b507347d699a_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_b507347d699a_46.context = .yes ∧ e.party check_b507347d699a_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b507347d699a_46.action = .yes ∧ qualification check_b507347d699a_46 e = .yes :=
  review_iff check_b507347d699a_46 e
example : tests check_b507347d699a_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二条（节选）　省人民政府卫生健康主管部门，可以根据情况，增加或减少本省地方病病种，经省人民政府同意，予以公布。
局部规范选项与范围
-/
def check_b07df037f05a_2 : Rule :=
  ⟨"省人民政府卫生健康主管部门，", "本分句依上下文确定的适用主体", "", "根据情况，增加或减少本省地方病病种，经省人民政府同意，予以公布", .choice⟩
theorem rule_b07df037f05a_2 (e : Evidence) :
    review check_b07df037f05a_2 e = outcome check_b07df037f05a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b07df037f05a_2.context = .yes ∧ e.party check_b07df037f05a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b07df037f05a_2.action = .yes ∧ qualification check_b07df037f05a_2 e = .yes :=
  review_iff check_b07df037f05a_2 e
example : tests check_b07df037f05a_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
