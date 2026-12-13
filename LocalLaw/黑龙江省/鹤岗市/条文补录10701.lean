import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第六条（节选）　制定地方性法规应当从本市实际需要出发，适应经济社会发展和深化改革的要求，突出地方特色。
主语或事项与履行记录
-/
def check_b2cfa1cf6481_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从本市实际需要出发，适应经济社会发展和深化改革的要求，突出地方特色"⟩
theorem rule_b2cfa1cf6481_6 (e : Evidence) :
    review check_b2cfa1cf6481_6 e = .supports ↔ e.scope check_b2cfa1cf6481_6.lead = .yes ∧
      e.subject check_b2cfa1cf6481_6.lead = .yes ∧ frameMatches check_b2cfa1cf6481_6 e = .yes ∧ e.excepted = .no ∧
      found check_b2cfa1cf6481_6 e true = true ∧ found check_b2cfa1cf6481_6 e false = false :=
  support_iff check_b2cfa1cf6481_6 e
example : tests check_b2cfa1cf6481_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十六条（节选）　新建、改建、扩建道路、桥梁、隧道等市政工程和敷设相关管线，应当同步规划、同步审批、同步实施、同步验收。
主语或事项与履行记录
-/
def check_f83da281729f_26 : Rule :=
  ⟨"新建、改建、扩建道路、桥梁、隧道等市政工程和敷设相关管线，", .subject, "应当同步规划、同步审批、同步实施、同步验收"⟩
theorem rule_f83da281729f_26 (e : Evidence) :
    review check_f83da281729f_26 e = .supports ↔ e.scope check_f83da281729f_26.lead = .yes ∧
      e.subject check_f83da281729f_26.lead = .yes ∧ frameMatches check_f83da281729f_26 e = .yes ∧ e.excepted = .no ∧
      found check_f83da281729f_26 e true = true ∧ found check_f83da281729f_26 e false = false :=
  support_iff check_f83da281729f_26 e
example : tests check_f83da281729f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第五十三条（节选）　分期建设的住宅项目，应当合理划分并优先安排配套设施和绿地建设。
主语或事项与履行记录
-/
def check_f83da281729f_53 : Rule :=
  ⟨"分期建设的住宅项目，", .subject, "应当合理划分并优先安排配套设施和绿地建设"⟩
theorem rule_f83da281729f_53 (e : Evidence) :
    review check_f83da281729f_53 e = .supports ↔ e.scope check_f83da281729f_53.lead = .yes ∧
      e.subject check_f83da281729f_53.lead = .yes ∧ frameMatches check_f83da281729f_53 e = .yes ∧ e.excepted = .no ∧
      found check_f83da281729f_53 e true = true ∧ found check_f83da281729f_53 e false = false :=
  support_iff check_f83da281729f_53 e
example : tests check_f83da281729f_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
