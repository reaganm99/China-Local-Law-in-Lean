import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第八条（节选）　消防设施维护保养检测、消防安全评估等消防技术服务机构应当具备国家规定的从业条件，制定管理制度和服务质量规范，按照国家标准、行业标准、地方标准和本市规定接受委托提供消防技术服务，并对服务质量负责。
同一事项的主体范围与履行义务
-/
def check_95551916b0be_8 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "消防设施维护保养检测、消防安全评估等消防技术服务机构", "", "具备国家规定的从业条件，制定管理制度和服务质量规范，按照国家标准、行业标准、地方标准和本市规定接受委托提供消防技术服务，并对服务质量负责", .duty⟩
theorem rule_95551916b0be_8 (e : Evidence) :
    review check_95551916b0be_8 e = outcome check_95551916b0be_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_95551916b0be_8.context = .yes ∧ e.party check_95551916b0be_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95551916b0be_8.action = .yes ∧ qualification check_95551916b0be_8 e = .yes :=
  review_iff check_95551916b0be_8 e
example : tests check_95551916b0be_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第二十条（节选）　福利院、老年人照料、产后母婴照料、校外培训、托育等服务场所，应当按照国家和省有关规定配置消防设施、器材；
同一事项的主体范围与履行义务
-/
def check_95551916b0be_20 : Rule :=
  ⟨"福利院、老年人照料、产后母婴照料、校外培训、托育等服务场所", "依原条核实的行为主体或事项", "", "按照国家和省有关规定配置消防设施、器材", .duty⟩
theorem rule_95551916b0be_20 (e : Evidence) :
    review check_95551916b0be_20 e = outcome check_95551916b0be_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_95551916b0be_20.context = .yes ∧ e.party check_95551916b0be_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95551916b0be_20.action = .yes ∧ qualification check_95551916b0be_20 e = .yes :=
  review_iff check_95551916b0be_20 e
example : tests check_95551916b0be_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第十六条（节选）　（五）开展传承有经济困难的，可以向市或者县（市、区）人民政府及其文化主管部门申请资助；
同一事项的主体范围与选择办理
-/
def check_d3e36e1a80fc_16 : Rule :=
  ⟨"（五）开展传承有经济困难的", "依原条核实的行为主体或事项", "", "向市或者县（市、区）人民政府及其文化主管部门申请资助", .choice⟩
theorem rule_d3e36e1a80fc_16 (e : Evidence) :
    review check_d3e36e1a80fc_16 e = outcome check_d3e36e1a80fc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3e36e1a80fc_16.context = .yes ∧ e.party check_d3e36e1a80fc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3e36e1a80fc_16.action = .yes ∧ qualification check_d3e36e1a80fc_16 e = .yes :=
  review_iff check_d3e36e1a80fc_16 e
example : tests check_d3e36e1a80fc_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第二十四条（节选）　利用黄海湿地资源从事生态旅游、科普教育以及维护黄海湿地生态平衡的农业生产活动的组织或者个人，应当在从事的活动终止后，及时清除在黄海湿地修建的建筑物、构筑物等设施。
同一事项的主体范围与履行义务
-/
def check_621d53efe274_24 : Rule :=
  ⟨"利用黄海湿地资源从事生态旅游、科普教育以及维护黄海湿地生态平衡的农业生产活动的组织或者个人", "依原条核实的行为主体或事项", "", "在从事的活动终止后，及时清除在黄海湿地修建的建筑物、构筑物等设施", .duty⟩
theorem rule_621d53efe274_24 (e : Evidence) :
    review check_621d53efe274_24 e = outcome check_621d53efe274_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_621d53efe274_24.context = .yes ∧ e.party check_621d53efe274_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_621d53efe274_24.action = .yes ∧ qualification check_621d53efe274_24 e = .yes :=
  review_iff check_621d53efe274_24 e
example : tests check_621d53efe274_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
