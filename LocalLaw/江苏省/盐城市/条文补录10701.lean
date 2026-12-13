import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第三十三条（节选）　新建、扩建、改建、翻建的建筑物与其他有日照要求的建筑物的间距，应当符合日照标准要求。
主语或事项与履行记录
-/
def check_28c886dec12c_33 : Rule :=
  ⟨"新建、扩建、改建、翻建的建筑物与其他有日照要求的建筑物的间距，", .subject, "应当符合日照标准要求"⟩
theorem rule_28c886dec12c_33 (e : Evidence) :
    review check_28c886dec12c_33 e = .supports ↔ e.scope check_28c886dec12c_33.lead = .yes ∧
      e.subject check_28c886dec12c_33.lead = .yes ∧ frameMatches check_28c886dec12c_33 e = .yes ∧ e.excepted = .no ∧
      found check_28c886dec12c_33 e true = true ∧ found check_28c886dec12c_33 e false = false :=
  support_iff check_28c886dec12c_33 e
example : tests check_28c886dec12c_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三条（节选）　促进旅游业发展，应当坚持保护优先、合理开发，突出地方特色，遵循政府引导、市场运作、社会参与、行业自律的原则，实现社会效益、经济效益和生态效益相统一。
主语或事项与履行记录
-/
def check_823df23ae0bf_3 : Rule :=
  ⟨"促进旅游业发展，", .subject, "应当坚持保护优先、合理开发，突出地方特色，遵循政府引导、市场运作、社会参与、行业自律的原则，实现社会效益、经济效益和生态效益相统一"⟩
theorem rule_823df23ae0bf_3 (e : Evidence) :
    review check_823df23ae0bf_3 e = .supports ↔ e.scope check_823df23ae0bf_3.lead = .yes ∧
      e.subject check_823df23ae0bf_3.lead = .yes ∧ frameMatches check_823df23ae0bf_3 e = .yes ∧ e.excepted = .no ∧
      found check_823df23ae0bf_3 e true = true ∧ found check_823df23ae0bf_3 e false = false :=
  support_iff check_823df23ae0bf_3 e
example : tests check_823df23ae0bf_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第五十一条（节选）　市、县（市、区）人民政府残疾人工作联席会议应当建立由人大代表、政协委员以及残疾人、老年人、媒体代表等参与的无障碍监督员队伍，对无障碍设施建设以及使用情况进行监督。
主语或事项与履行记录
-/
def check_2b8fd40a3316_51 : Rule :=
  ⟨"市、县（市、区）人民政府残疾人工作联席会议", .subject, "应当建立由人大代表、政协委员以及残疾人、老年人、媒体代表等参与的无障碍监督员队伍，对无障碍设施建设以及使用情况进行监督"⟩
theorem rule_2b8fd40a3316_51 (e : Evidence) :
    review check_2b8fd40a3316_51 e = .supports ↔ e.scope check_2b8fd40a3316_51.lead = .yes ∧
      e.subject check_2b8fd40a3316_51.lead = .yes ∧ frameMatches check_2b8fd40a3316_51 e = .yes ∧ e.excepted = .no ∧
      found check_2b8fd40a3316_51 e true = true ∧ found check_2b8fd40a3316_51 e false = false :=
  support_iff check_2b8fd40a3316_51 e
example : tests check_2b8fd40a3316_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二十一条（节选）　市、沿海县（市、区）人民政府应当根据本地海洋文化资源，培育海洋文化创意产业，推动海盐文化、海洋生态文化、海洋旅游文化等特色海洋文化资源开发利用，促进海洋文化与产业深度融合。
主语或事项与履行记录
-/
def check_a50627bafb6b_21 : Rule :=
  ⟨"市、沿海县（市、区）人民政府", .subject, "应当根据本地海洋文化资源，培育海洋文化创意产业，推动海盐文化、海洋生态文化、海洋旅游文化等特色海洋文化资源开发利用，促进海洋文化与产业深度融合"⟩
theorem rule_a50627bafb6b_21 (e : Evidence) :
    review check_a50627bafb6b_21 e = .supports ↔ e.scope check_a50627bafb6b_21.lead = .yes ∧
      e.subject check_a50627bafb6b_21.lead = .yes ∧ frameMatches check_a50627bafb6b_21 e = .yes ∧ e.excepted = .no ∧
      found check_a50627bafb6b_21 e true = true ∧ found check_a50627bafb6b_21 e false = false :=
  support_iff check_a50627bafb6b_21 e
example : tests check_a50627bafb6b_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第三十条（节选）　在工程建设或者生产经营活动中发现革命遗址和纪念设施，相关组织或者个人应当保护现场，立即报告所在地的县（市、区）人民政府文物主管部门或者烈士褒扬主管部门。
主语或事项与履行记录
-/
def check_5af94f86c7f5_30 : Rule :=
  ⟨"在工程建设或者生产经营活动中发现革命遗址和纪念设施，相关组织或者个人", .subject, "应当保护现场，立即报告所在地的县（市、区）人民政府文物主管部门或者烈士褒扬主管部门"⟩
theorem rule_5af94f86c7f5_30 (e : Evidence) :
    review check_5af94f86c7f5_30 e = .supports ↔ e.scope check_5af94f86c7f5_30.lead = .yes ∧
      e.subject check_5af94f86c7f5_30.lead = .yes ∧ frameMatches check_5af94f86c7f5_30 e = .yes ∧ e.excepted = .no ∧
      found check_5af94f86c7f5_30 e true = true ∧ found check_5af94f86c7f5_30 e false = false :=
  support_iff check_5af94f86c7f5_30 e
example : tests check_5af94f86c7f5_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
