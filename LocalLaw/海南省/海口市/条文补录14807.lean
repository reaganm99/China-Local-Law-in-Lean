import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十二条（节选）　城市供水、排水、节约用水工程设施的勘察、设计、施工、监理，应当由具有相应资质证书的单位承担。
主语或事项与履行记录
-/
def check_e7d249ff2f7c_12 : Rule :=
  ⟨"城市供水、排水、节约用水工程设施的勘察、设计、施工、监理，", .subject, "应当由具有相应资质证书的单位承担"⟩
theorem rule_e7d249ff2f7c_12 (e : Evidence) :
    review check_e7d249ff2f7c_12 e = .supports ↔ e.scope check_e7d249ff2f7c_12.lead = .yes ∧
      e.subject check_e7d249ff2f7c_12.lead = .yes ∧ frameMatches check_e7d249ff2f7c_12 e = .yes ∧ e.excepted = .no ∧
      found check_e7d249ff2f7c_12 e true = true ∧ found check_e7d249ff2f7c_12 e false = false :=
  support_iff check_e7d249ff2f7c_12 e
example : tests check_e7d249ff2f7c_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第五十三条（节选）　直接或者间接向城市排水与污水处理设施排放污水的单位和个人，应当按照规定缴纳污水处理费。
主语或事项与履行记录
-/
def check_e7d249ff2f7c_53 : Rule :=
  ⟨"直接或者间接向城市排水与污水处理设施排放污水的单位和个人，", .subject, "应当按照规定缴纳污水处理费"⟩
theorem rule_e7d249ff2f7c_53 (e : Evidence) :
    review check_e7d249ff2f7c_53 e = .supports ↔ e.scope check_e7d249ff2f7c_53.lead = .yes ∧
      e.subject check_e7d249ff2f7c_53.lead = .yes ∧ frameMatches check_e7d249ff2f7c_53 e = .yes ∧ e.excepted = .no ∧
      found check_e7d249ff2f7c_53 e true = true ∧ found check_e7d249ff2f7c_53 e false = false :=
  support_iff check_e7d249ff2f7c_53 e
example : tests check_e7d249ff2f7c_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第六十七条（节选）　新建、改建、扩建的公共、民用建筑，应当使用符合节水标准的用水器具。
主语或事项与履行记录
-/
def check_e7d249ff2f7c_67 : Rule :=
  ⟨"新建、改建、扩建的公共、民用建筑，", .subject, "应当使用符合节水标准的用水器具"⟩
theorem rule_e7d249ff2f7c_67 (e : Evidence) :
    review check_e7d249ff2f7c_67 e = .supports ↔ e.scope check_e7d249ff2f7c_67.lead = .yes ∧
      e.subject check_e7d249ff2f7c_67.lead = .yes ∧ frameMatches check_e7d249ff2f7c_67 e = .yes ∧ e.excepted = .no ∧
      found check_e7d249ff2f7c_67 e true = true ∧ found check_e7d249ff2f7c_67 e false = false :=
  support_iff check_e7d249ff2f7c_67 e
example : tests check_e7d249ff2f7c_67 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
