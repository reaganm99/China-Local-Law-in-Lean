import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第五条（节选）　常务委员会制定、修改和废止除应当由市人民代表大会制定、修改和废止的地方性法规以外的其他地方性法规；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5754e60f6ea6_5 : Rule :=
  ⟨"常务委员会制定、修改和废止除", "本分句依上下文确定的适用主体", "", "由市人民代表大会制定、修改和废止的地方性法规以外的其他地方性法规", .duty⟩
theorem rule_5754e60f6ea6_5 (e : Evidence) :
    review check_5754e60f6ea6_5 e = outcome check_5754e60f6ea6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5754e60f6ea6_5.context = .yes ∧ e.party check_5754e60f6ea6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5754e60f6ea6_5.action = .yes ∧ qualification check_5754e60f6ea6_5 e = .yes :=
  review_iff check_5754e60f6ea6_5 e
example : tests check_5754e60f6ea6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文节选
第三条（节选）　县（市、区）人民政府应当自本条例施行之日起一年内设立适当规模的犬只收容救助场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb20ec0ccf3c_3 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "自本条例施行之日起一年内设立适当规模的犬只收容救助场所", .duty⟩
theorem rule_eb20ec0ccf3c_3 (e : Evidence) :
    review check_eb20ec0ccf3c_3 e = outcome check_eb20ec0ccf3c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb20ec0ccf3c_3.context = .yes ∧ e.party check_eb20ec0ccf3c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb20ec0ccf3c_3.action = .yes ∧ qualification check_eb20ec0ccf3c_3 e = .yes :=
  review_iff check_eb20ec0ccf3c_3 e
example : tests check_eb20ec0ccf3c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第二十一条（节选）　市、区人民政府（管理委员会）应当组织相关部门，种植或者放养净化水体的生物，清除有害水生生物及其残体，清淤疏浚，构建人工湿地、雨水花园、生态驳岸、调蓄池，增强地表涵水功能，优化水生态系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9be2a5f6bec0_21 : Rule :=
  ⟨"市、区人民政府（管理委员会）", "本分句依上下文确定的适用主体", "", "组织相关部门，种植或者放养净化水体的生物，清除有害水生生物及其残体，清淤疏浚，构建人工湿地、雨水花园、生态驳岸、调蓄池，增强地表涵水功能，优化水生态系统", .duty⟩
theorem rule_9be2a5f6bec0_21 (e : Evidence) :
    review check_9be2a5f6bec0_21 e = outcome check_9be2a5f6bec0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9be2a5f6bec0_21.context = .yes ∧ e.party check_9be2a5f6bec0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9be2a5f6bec0_21.action = .yes ∧ qualification check_9be2a5f6bec0_21 e = .yes :=
  review_iff check_9be2a5f6bec0_21 e
example : tests check_9be2a5f6bec0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
