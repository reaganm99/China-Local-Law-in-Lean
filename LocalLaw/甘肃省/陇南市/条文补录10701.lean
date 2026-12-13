import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第五条（节选）　留守儿童关爱保护工作，应当坚持家庭尽责、依法监护，政府主导、部门联动，社会参与、全民关爱，制度保障、标本兼治的原则。
主语或事项与履行记录
-/
def check_6181c52bb955_5 : Rule :=
  ⟨"留守儿童关爱保护工作，", .subject, "应当坚持家庭尽责、依法监护，政府主导、部门联动，社会参与、全民关爱，制度保障、标本兼治的原则"⟩
theorem rule_6181c52bb955_5 (e : Evidence) :
    review check_6181c52bb955_5 e = .supports ↔ e.scope check_6181c52bb955_5.lead = .yes ∧
      e.subject check_6181c52bb955_5.lead = .yes ∧ frameMatches check_6181c52bb955_5 e = .yes ∧ e.excepted = .no ∧
      found check_6181c52bb955_5 e true = true ∧ found check_6181c52bb955_5 e false = false :=
  support_iff check_6181c52bb955_5 e
example : tests check_6181c52bb955_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第八条（节选）　市、县（区）、乡（镇）人民政府及其有关部门应当创造条件，支持鼓励留守儿童监护人就近就地就业和返乡创业。
主语或事项与履行记录
-/
def check_6181c52bb955_8 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府及其有关部门", .subject, "应当创造条件，支持鼓励留守儿童监护人就近就地就业和返乡创业"⟩
theorem rule_6181c52bb955_8 (e : Evidence) :
    review check_6181c52bb955_8 e = .supports ↔ e.scope check_6181c52bb955_8.lead = .yes ∧
      e.subject check_6181c52bb955_8.lead = .yes ∧ frameMatches check_6181c52bb955_8 e = .yes ∧ e.excepted = .no ∧
      found check_6181c52bb955_8 e true = true ∧ found check_6181c52bb955_8 e false = false :=
  support_iff check_6181c52bb955_8 e
example : tests check_6181c52bb955_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第七条（节选）　各类机动车停车场管理服务信息应当逐步接入全市大数据管理平台，实现停车信息互联互通、资源高效利用。
主语或事项与履行记录
-/
def check_0eab1c420efe_7 : Rule :=
  ⟨"各类机动车停车场管理服务信息", .subject, "应当逐步接入全市大数据管理平台，实现停车信息互联互通、资源高效利用"⟩
theorem rule_0eab1c420efe_7 (e : Evidence) :
    review check_0eab1c420efe_7 e = .supports ↔ e.scope check_0eab1c420efe_7.lead = .yes ∧
      e.subject check_0eab1c420efe_7.lead = .yes ∧ frameMatches check_0eab1c420efe_7 e = .yes ∧ e.excepted = .no ∧
      found check_0eab1c420efe_7 e true = true ∧ found check_0eab1c420efe_7 e false = false :=
  support_iff check_0eab1c420efe_7 e
example : tests check_0eab1c420efe_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第十八条（节选）　南北两山绿化应当合理布局城乡绿环绿廊绿道，依托自然景观与陇南历史、民俗、非遗等文化资源，科学规划建设具有地方特色的生态游憩步道、观景平台和文化景观节点等设施，挖掘乡土树种的文化内涵，推动文化资源与生态旅游、文化创意等深度融合，提升文旅吸引力，创建具有特色地标的文化旅游带。
主语或事项与履行记录
-/
def check_2147d27e730c_18 : Rule :=
  ⟨"南北两山绿化", .subject, "应当合理布局城乡绿环绿廊绿道，依托自然景观与陇南历史、民俗、非遗等文化资源，科学规划建设具有地方特色的生态游憩步道、观景平台和文化景观节点等设施，挖掘乡土树种的文化内涵，推动文化资源与生态旅游、文化创意等深度融合，提升文旅吸引力，创建具有特色地标的文化旅游带"⟩
theorem rule_2147d27e730c_18 (e : Evidence) :
    review check_2147d27e730c_18 e = .supports ↔ e.scope check_2147d27e730c_18.lead = .yes ∧
      e.subject check_2147d27e730c_18.lead = .yes ∧ frameMatches check_2147d27e730c_18 e = .yes ∧ e.excepted = .no ∧
      found check_2147d27e730c_18 e true = true ∧ found check_2147d27e730c_18 e false = false :=
  support_iff check_2147d27e730c_18 e
set_option maxRecDepth 4096 in
example : tests check_2147d27e730c_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
