import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第二十条（节选）　改变历史名称的街巷，应当在显著位置对街巷历史脉络进行展示。
主语或事项与履行记录
-/
def check_afa446c5bbe6_20 : Rule :=
  ⟨"改变历史名称的街巷，", .subject, "应当在显著位置对街巷历史脉络进行展示"⟩
theorem rule_afa446c5bbe6_20 (e : Evidence) :
    review check_afa446c5bbe6_20 e = .supports ↔ e.scope check_afa446c5bbe6_20.lead = .yes ∧
      e.subject check_afa446c5bbe6_20.lead = .yes ∧ frameMatches check_afa446c5bbe6_20 e = .yes ∧ e.excepted = .no ∧
      found check_afa446c5bbe6_20 e true = true ∧ found check_afa446c5bbe6_20 e false = false :=
  support_iff check_afa446c5bbe6_20 e
example : tests check_afa446c5bbe6_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第六条（节选）　市、县（市、区）人民政府及开发区管委会应当分级制定生活垃圾治理目标，制定推进生活垃圾减量化、资源化、无害化的政策和措施，统筹生活垃圾处置设施规划布局和建设，建立健全协调联动机制，加强全程监管，保障生活垃圾治理的资金投入。
主语或事项与履行记录
-/
def check_c79171b821f6_6 : Rule :=
  ⟨"市、县（市、区）人民政府及开发区管委会", .subject, "应当分级制定生活垃圾治理目标，制定推进生活垃圾减量化、资源化、无害化的政策和措施，统筹生活垃圾处置设施规划布局和建设，建立健全协调联动机制，加强全程监管，保障生活垃圾治理的资金投入"⟩
theorem rule_c79171b821f6_6 (e : Evidence) :
    review check_c79171b821f6_6 e = .supports ↔ e.scope check_c79171b821f6_6.lead = .yes ∧
      e.subject check_c79171b821f6_6.lead = .yes ∧ frameMatches check_c79171b821f6_6 e = .yes ∧ e.excepted = .no ∧
      found check_c79171b821f6_6 e true = true ∧ found check_c79171b821f6_6 e false = false :=
  support_iff check_c79171b821f6_6 e
example : tests check_c79171b821f6_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第九条（节选）　编制或者修改城市道路、绿地、水系、排水防涝等相关专项规划以及控制性详细规划，应当与海绵城市专项规划相衔接。
主语或事项与履行记录
-/
def check_bc82e1c760da_9 : Rule :=
  ⟨"编制或者修改城市道路、绿地、水系、排水防涝等相关专项规划以及控制性详细规划，", .subject, "应当与海绵城市专项规划相衔接"⟩
theorem rule_bc82e1c760da_9 (e : Evidence) :
    review check_bc82e1c760da_9 e = .supports ↔ e.scope check_bc82e1c760da_9.lead = .yes ∧
      e.subject check_bc82e1c760da_9.lead = .yes ∧ frameMatches check_bc82e1c760da_9 e = .yes ∧ e.excepted = .no ∧
      found check_bc82e1c760da_9 e true = true ∧ found check_bc82e1c760da_9 e false = false :=
  support_iff check_bc82e1c760da_9 e
example : tests check_bc82e1c760da_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
