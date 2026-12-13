import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第三条（节选）　开展平安建设，应当坚持安全第一，预防为主，坚持属地管理、谁主管谁负责，坚持系统治理、依法治理、综合治理、源头治理、专项治理。
主语或事项与履行记录
-/
def check_27be0a16f300_3 : Rule :=
  ⟨"开展平安建设，", .subject, "应当坚持安全第一，预防为主，坚持属地管理、谁主管谁负责，坚持系统治理、依法治理、综合治理、源头治理、专项治理"⟩
theorem rule_27be0a16f300_3 (e : Evidence) :
    review check_27be0a16f300_3 e = .supports ↔ e.scope check_27be0a16f300_3.lead = .yes ∧
      e.subject check_27be0a16f300_3.lead = .yes ∧ frameMatches check_27be0a16f300_3 e = .yes ∧ e.excepted = .no ∧
      found check_27be0a16f300_3 e true = true ∧ found check_27be0a16f300_3 e false = false :=
  support_iff check_27be0a16f300_3 e
example : tests check_27be0a16f300_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二十条（节选）　渡船载运超重、超长、超高、超宽的物品，应当在装船前二十四小时报海事管理机构核定拟渡运的线路、时间，并采取必要的安全措施，保障渡运安全。
主语或事项与履行记录
-/
def check_d7b5c707d80f_20 : Rule :=
  ⟨"渡船载运超重、超长、超高、超宽的物品，", .subject, "应当在装船前二十四小时报海事管理机构核定拟渡运的线路、时间，并采取必要的安全措施，保障渡运安全"⟩
theorem rule_d7b5c707d80f_20 (e : Evidence) :
    review check_d7b5c707d80f_20 e = .supports ↔ e.scope check_d7b5c707d80f_20.lead = .yes ∧
      e.subject check_d7b5c707d80f_20.lead = .yes ∧ frameMatches check_d7b5c707d80f_20 e = .yes ∧ e.excepted = .no ∧
      found check_d7b5c707d80f_20 e true = true ∧ found check_d7b5c707d80f_20 e false = false :=
  support_iff check_d7b5c707d80f_20 e
example : tests check_d7b5c707d80f_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
