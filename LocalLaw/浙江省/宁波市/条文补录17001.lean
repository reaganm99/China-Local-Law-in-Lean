import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第二十四条（节选）　监狱、看守所、戒毒场所和社区矫正机构应当根据全民阅读基础书目和分类推荐书目，结合各自条件和实际情况，为服刑人员、羁押人员、戒毒人员和社区矫正对象制定阅读计划，提供阅读资源，组织开展阅读活动，并提供指导。
同一主体整组行为的履行义务
-/
def check_5d7c07634606_24 : Rule :=
  ⟨"本条适用范围与共同条件", "监狱、看守所、戒毒场所和社区矫正机构", "", "根据全民阅读基础书目和分类推荐书目，结合各自条件和实际情况，为服刑人员、羁押人员、戒毒人员和社区矫正对象制定阅读计划，提供阅读资源，组织开展阅读活动，并提供指导", .duty⟩
theorem rule_5d7c07634606_24 (e : Evidence) :
    review check_5d7c07634606_24 e = outcome check_5d7c07634606_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d7c07634606_24.context = .yes ∧ e.party check_5d7c07634606_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d7c07634606_24.action = .yes ∧ qualification check_5d7c07634606_24 e = .yes :=
  review_iff check_5d7c07634606_24 e
example : tests check_5d7c07634606_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第二十条（节选）　养犬人按期办理犬只狂犬病免疫接种并符合本条例第十四条、第十六条规定的其他条件的，公安机关应当将养犬登记证予以续期。
同一主体整组行为的履行义务
-/
def check_7b35da58f37a_20 : Rule :=
  ⟨"养犬人按期办理犬只狂犬病免疫接种并符合本条例第十四条、第十六条规定的其他条件的", "公安机关", "", "将养犬登记证予以续期", .duty⟩
theorem rule_7b35da58f37a_20 (e : Evidence) :
    review check_7b35da58f37a_20 e = outcome check_7b35da58f37a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b35da58f37a_20.context = .yes ∧ e.party check_7b35da58f37a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b35da58f37a_20.action = .yes ∧ qualification check_7b35da58f37a_20 e = .yes :=
  review_iff check_7b35da58f37a_20 e
example : tests check_7b35da58f37a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第七条（节选）　房屋等建筑物（构筑物）的所有权人、土地使用权人、承担城市公共空间和设施建设管理责任的单位等物业权利人，有权提出城市更新需求和建议，依法自行或者委托实施相关更新活动，并配合有关单位开展现状调查、意愿征询等工作。
同一主体整组行为的行使权利
-/
def check_f29068d5e79f_7 : Rule :=
  ⟨"本条适用范围与共同条件", "房屋等建筑物（构筑物）的所有权人、土地使用权人、承担城市公共空间和设施建设管理责任的单位等物业权利人", "", "提出城市更新需求和建议，依法自行或者委托实施相关更新活动，并配合有关单位开展现状调查、意愿征询等工作", .right⟩
theorem rule_f29068d5e79f_7 (e : Evidence) :
    review check_f29068d5e79f_7 e = outcome check_f29068d5e79f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f29068d5e79f_7.context = .yes ∧ e.party check_f29068d5e79f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f29068d5e79f_7.action = .yes ∧ qualification check_f29068d5e79f_7 e = .yes :=
  review_iff check_f29068d5e79f_7 e
example : tests check_f29068d5e79f_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
