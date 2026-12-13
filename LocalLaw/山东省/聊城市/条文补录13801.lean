import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文节选
第九条（节选）　生态环境主管部门应当建立重点风险监管单位清单，并实行动态调整。
适用语境与履行义务
-/
def check_3bbf19720111_9 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "", "建立重点风险监管单位清单，并实行动态调整", .duty⟩
theorem rule_3bbf19720111_9 (e : Evidence) :
    review check_3bbf19720111_9 e = outcome check_3bbf19720111_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bbf19720111_9.context = .yes ∧ e.party check_3bbf19720111_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bbf19720111_9.action = .yes ∧ qualification check_3bbf19720111_9 e = .yes :=
  review_iff check_3bbf19720111_9 e
example : tests check_3bbf19720111_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文物保护所需经费列入本级财政预算，并根据经济发展和文物保护管理工作需要，建立文物保护经费动态增长机制。
适用语境与履行义务
-/
def check_306def16cd77_6 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "将文物保护所需经费列入本级财政预算，并根据经济发展和文物保护管理工作需要，建立文物保护经费动态增长机制", .duty⟩
theorem rule_306def16cd77_6 (e : Evidence) :
    review check_306def16cd77_6 e = outcome check_306def16cd77_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_306def16cd77_6.context = .yes ∧ e.party check_306def16cd77_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_306def16cd77_6.action = .yes ∧ qualification check_306def16cd77_6 e = .yes :=
  review_iff check_306def16cd77_6 e
example : tests check_306def16cd77_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十五条（节选）　古代建筑管理、使用单位应当根据建筑结构荷载要求，采取合理的游客分流限流措施。
适用语境与履行义务
-/
def check_306def16cd77_25 : Rule :=
  ⟨"古代建筑管理、使用单位", "古代建筑管理、使用单位", "", "根据建筑结构荷载要求，采取合理的游客分流限流措施", .duty⟩
theorem rule_306def16cd77_25 (e : Evidence) :
    review check_306def16cd77_25 e = outcome check_306def16cd77_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_306def16cd77_25.context = .yes ∧ e.party check_306def16cd77_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_306def16cd77_25.action = .yes ∧ qualification check_306def16cd77_25 e = .yes :=
  review_iff check_306def16cd77_25 e
example : tests check_306def16cd77_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市献血办法》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f
原文节选
第八条（节选）　公民参加献血的，其所在单位应当给予支持，并提供便利条件。
适用语境与履行义务
-/
def check_420836ea8bfc_8 : Rule :=
  ⟨"公民参加献血的", "其所在单位", "", "给予支持，并提供便利条件", .duty⟩
theorem rule_420836ea8bfc_8 (e : Evidence) :
    review check_420836ea8bfc_8 e = outcome check_420836ea8bfc_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_420836ea8bfc_8.context = .yes ∧ e.party check_420836ea8bfc_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_420836ea8bfc_8.action = .yes ∧ qualification check_420836ea8bfc_8 e = .yes :=
  review_iff check_420836ea8bfc_8 e
example : tests check_420836ea8bfc_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文节选
第十二条（节选）　居民、村民和业主应当遵守公约。
适用语境与履行义务
-/
def check_b47d31019182_12 : Rule :=
  ⟨"居民、村民和业主", "居民、村民和业主", "", "遵守公约", .duty⟩
theorem rule_b47d31019182_12 (e : Evidence) :
    review check_b47d31019182_12 e = outcome check_b47d31019182_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b47d31019182_12.context = .yes ∧ e.party check_b47d31019182_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b47d31019182_12.action = .yes ∧ qualification check_b47d31019182_12 e = .yes :=
  review_iff check_b47d31019182_12 e
example : tests check_b47d31019182_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第四十九条（节选）　清障单位应当将清障收费标准向社会公开，接受社会监督。
适用语境与履行义务
-/
def check_c558358b5288_49 : Rule :=
  ⟨"清障单位", "清障单位", "", "将清障收费标准向社会公开，接受社会监督", .duty⟩
theorem rule_c558358b5288_49 (e : Evidence) :
    review check_c558358b5288_49 e = outcome check_c558358b5288_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_c558358b5288_49.context = .yes ∧ e.party check_c558358b5288_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c558358b5288_49.action = .yes ∧ qualification check_c558358b5288_49 e = .yes :=
  review_iff check_c558358b5288_49 e
example : tests check_c558358b5288_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六十二条（节选）　任何单位和个人有权劝阻、举报道路交通安全违法行为，提供破案线索。
适用语境与行使权利
-/
def check_c558358b5288_62 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "劝阻、举报道路交通安全违法行为，提供破案线索", .right⟩
theorem rule_c558358b5288_62 (e : Evidence) :
    review check_c558358b5288_62 e = outcome check_c558358b5288_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_c558358b5288_62.context = .yes ∧ e.party check_c558358b5288_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c558358b5288_62.action = .yes ∧ qualification check_c558358b5288_62 e = .yes :=
  review_iff check_c558358b5288_62 e
example : tests check_c558358b5288_62 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
