import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第二十六条（节选）　沿海县级以上人民政府应当建立健全近岸海域管控协调机制和联合执法制度，加强对沿海船舶和相关人员、物品的监督检查，依法处置安全隐患，维护近岸海域安全和国家海洋权益。
明示主体的整句履行义务
-/
def check_64f30e7d3c81_26 : Rule :=
  ⟨"沿海县级以上人民政府", "沿海县级以上人民政府", "", "建立健全近岸海域管控协调机制和联合执法制度，加强对沿海船舶和相关人员、物品的监督检查，依法处置安全隐患，维护近岸海域安全和国家海洋权益", .duty⟩
theorem rule_64f30e7d3c81_26 (e : Evidence) :
    review check_64f30e7d3c81_26 e = outcome check_64f30e7d3c81_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_64f30e7d3c81_26.context = .yes ∧ e.party check_64f30e7d3c81_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64f30e7d3c81_26.action = .yes ∧ qualification check_64f30e7d3c81_26 e = .yes :=
  review_iff check_64f30e7d3c81_26 e
example : tests check_64f30e7d3c81_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第四十八条（节选）　自然保护区管理机构应当推进智慧管理系统建设，建立健全监测网络体系，发挥监测站点和卫星遥感等作用，加强监测数据集成分析和综合应用，全面掌握自然保护区自然资源和生态环境的变化情况，及时评估和预警生态风险。
明示主体的整句履行义务
-/
def check_98953e5f8e97_48 : Rule :=
  ⟨"自然保护区管理机构", "自然保护区管理机构", "", "推进智慧管理系统建设，建立健全监测网络体系，发挥监测站点和卫星遥感等作用，加强监测数据集成分析和综合应用，全面掌握自然保护区自然资源和生态环境的变化情况，及时评估和预警生态风险", .duty⟩
theorem rule_98953e5f8e97_48 (e : Evidence) :
    review check_98953e5f8e97_48 e = outcome check_98953e5f8e97_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_98953e5f8e97_48.context = .yes ∧ e.party check_98953e5f8e97_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98953e5f8e97_48.action = .yes ∧ qualification check_98953e5f8e97_48 e = .yes :=
  review_iff check_98953e5f8e97_48 e
example : tests check_98953e5f8e97_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
