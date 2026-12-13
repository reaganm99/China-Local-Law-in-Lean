import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第三十四条（节选）　犬只交易应当在县（区）人民政府设立的犬只交易市场内进行。
主语或事项与履行记录
-/
def check_2f4a81e183ee_34 : Rule :=
  ⟨"犬只交易", .subject, "应当在县（区）人民政府设立的犬只交易市场内进行"⟩
theorem rule_2f4a81e183ee_34 (e : Evidence) :
    review check_2f4a81e183ee_34 e = .supports ↔ e.scope check_2f4a81e183ee_34.lead = .yes ∧
      e.subject check_2f4a81e183ee_34.lead = .yes ∧ frameMatches check_2f4a81e183ee_34 e = .yes ∧ e.excepted = .no ∧
      found check_2f4a81e183ee_34 e true = true ∧ found check_2f4a81e183ee_34 e false = false :=
  support_iff check_2f4a81e183ee_34 e
example : tests check_2f4a81e183ee_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第二十条（节选）　施工现场应当文明施工，加强管理，保障施工安全。
主语或事项与履行记录
-/
def check_50a9c0b106b1_20 : Rule :=
  ⟨"施工现场", .subject, "应当文明施工，加强管理，保障施工安全"⟩
theorem rule_50a9c0b106b1_20 (e : Evidence) :
    review check_50a9c0b106b1_20 e = .supports ↔ e.scope check_50a9c0b106b1_20.lead = .yes ∧
      e.subject check_50a9c0b106b1_20.lead = .yes ∧ frameMatches check_50a9c0b106b1_20 e = .yes ∧ e.excepted = .no ∧
      found check_50a9c0b106b1_20 e true = true ∧ found check_50a9c0b106b1_20 e false = false :=
  support_iff check_50a9c0b106b1_20 e
example : tests check_50a9c0b106b1_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
