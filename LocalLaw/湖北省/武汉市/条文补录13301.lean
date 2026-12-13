import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三条（节选）　城市更新应当坚持以人民为中心，统筹发展和安全，实行政府引导、市场运作、多元参与、共建共享，遵循规划引领、民生优先、科技赋能、绿色低碳的原则，注重城市体检先行、“留改拆建控”并举。
同一义务下的连续要求记录
-/
def check_88e8154fb0b1_3 : Rule :=
  ⟨"城市更新", ["坚持以人民为中心", "统筹发展和安全", "实行政府引导、市场运作、多元参与、共建共享", "遵循规划引领、民生优先、科技赋能、绿色低碳的原则", "注重城市体检先行、“留改拆建控”并举"]⟩
theorem rule_88e8154fb0b1_3 (e : Evidence) :
    complete check_88e8154fb0b1_3 e = true ↔ e.sameCase = true ∧ e.context check_88e8154fb0b1_3.subject = .yes ∧
      (∃ a ∈ check_88e8154fb0b1_3.actions, documented check_88e8154fb0b1_3 e a = true) ∧
      ∀ a ∈ check_88e8154fb0b1_3.actions, e.applicable a = .no ∨ documented check_88e8154fb0b1_3 e a = true :=
  complete_iff check_88e8154fb0b1_3 e
set_option maxRecDepth 4096 in
example : tests check_88e8154fb0b1_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第四十一条（节选）　共产主义青年团应当反映未成年人的合理诉求，维护其合法权益，并根据未成年人的特点，开展各种有益活动，促进未成年人健康成长。
同一义务下的连续要求记录
-/
def check_486b456528a5_41 : Rule :=
  ⟨"共产主义青年团", ["反映未成年人的合理诉求", "维护其合法权益", "并根据未成年人的特点", "开展各种有益活动", "促进未成年人健康成长"]⟩
theorem rule_486b456528a5_41 (e : Evidence) :
    complete check_486b456528a5_41 e = true ↔ e.sameCase = true ∧ e.context check_486b456528a5_41.subject = .yes ∧
      (∃ a ∈ check_486b456528a5_41.actions, documented check_486b456528a5_41 e a = true) ∧
      ∀ a ∈ check_486b456528a5_41.actions, e.applicable a = .no ∨ documented check_486b456528a5_41 e a = true :=
  complete_iff check_486b456528a5_41 e
set_option maxRecDepth 4096 in
example : tests check_486b456528a5_41 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第十四条（节选）　湖泊的开发利用应当按照湖泊保护规划和湖泊利用功能，遵循保护优先的原则，确保湖泊生态环境不受破坏。
同一义务下的连续要求记录
-/
def check_5f86a9b1f830_14 : Rule :=
  ⟨"湖泊的开发利用", ["按照湖泊保护规划和湖泊利用功能", "遵循保护优先的原则", "确保湖泊生态环境不受破坏"]⟩
theorem rule_5f86a9b1f830_14 (e : Evidence) :
    complete check_5f86a9b1f830_14 e = true ↔ e.sameCase = true ∧ e.context check_5f86a9b1f830_14.subject = .yes ∧
      (∃ a ∈ check_5f86a9b1f830_14.actions, documented check_5f86a9b1f830_14 e a = true) ∧
      ∀ a ∈ check_5f86a9b1f830_14.actions, e.applicable a = .no ∨ documented check_5f86a9b1f830_14 e a = true :=
  complete_iff check_5f86a9b1f830_14 e
set_option maxRecDepth 4096 in
example : tests check_5f86a9b1f830_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第十五条（节选）　司法建议、检察建议、监察建议、审计建议应当采用书面形式送达被建议单位，同时抄送其主管单位。
同一义务下的连续要求记录
-/
def check_2017ff9a155f_15 : Rule :=
  ⟨"司法建议、检察建议、监察建议、审计建议", ["采用书面形式送达被建议单位", "同时抄送其主管单位"]⟩
theorem rule_2017ff9a155f_15 (e : Evidence) :
    complete check_2017ff9a155f_15 e = true ↔ e.sameCase = true ∧ e.context check_2017ff9a155f_15.subject = .yes ∧
      (∃ a ∈ check_2017ff9a155f_15.actions, documented check_2017ff9a155f_15 e a = true) ∧
      ∀ a ∈ check_2017ff9a155f_15.actions, e.applicable a = .no ∨ documented check_2017ff9a155f_15 e a = true :=
  complete_iff check_2017ff9a155f_15 e
set_option maxRecDepth 4096 in
example : tests check_2017ff9a155f_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
