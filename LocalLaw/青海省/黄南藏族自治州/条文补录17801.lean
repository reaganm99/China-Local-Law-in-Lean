import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十六条（节选）　司法行政、公安、民政、卫生健康等部门，应当加强社区矫正对象和刑满释放、吸毒、流浪乞讨人员及严重精神障碍患者服务管理工作，落实教育矫正、安置帮教、职业培训、就业指导、困难帮扶、医疗救助、心理疏导等措施，预防和减少违法犯罪的发生。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f6c8d4063a37_36 : Rule :=
  ⟨"司法行政、公安、民政、卫生健康等部门，", "本分句依上下文确定的适用主体", "", "加强社区矫正对象和刑满释放、吸毒、流浪乞讨人员及严重精神障碍患者服务管理工作，落实教育矫正、安置帮教、职业培训、就业指导、困难帮扶、医疗救助、心理疏导等措施，预防和减少违法犯罪的发生", .duty⟩
theorem rule_f6c8d4063a37_36 (e : Evidence) :
    review check_f6c8d4063a37_36 e = outcome check_f6c8d4063a37_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_36.context = .yes ∧ e.party check_f6c8d4063a37_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_36.action = .yes ∧ qualification check_f6c8d4063a37_36 e = .yes :=
  review_iff check_f6c8d4063a37_36 e
example : tests check_f6c8d4063a37_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
