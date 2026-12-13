import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第十五条（节选）　举行婚礼应当文明有序，杜绝低俗闹婚。
主语或事项与履行记录
-/
def check_80f7b6d93112_15 : Rule :=
  ⟨"举行婚礼", .subject, "应当文明有序，杜绝低俗闹婚"⟩
theorem rule_80f7b6d93112_15 (e : Evidence) :
    review check_80f7b6d93112_15 e = .supports ↔ e.scope check_80f7b6d93112_15.lead = .yes ∧
      e.subject check_80f7b6d93112_15.lead = .yes ∧ frameMatches check_80f7b6d93112_15 e = .yes ∧ e.excepted = .no ∧
      found check_80f7b6d93112_15 e true = true ∧ found check_80f7b6d93112_15 e false = false :=
  support_iff check_80f7b6d93112_15 e
example : tests check_80f7b6d93112_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十五条（节选）　村庄污水处理设施已覆盖的区域，应当将生活污水接入污水收集管网进行处理。
主语或事项与履行记录
-/
def check_8935f8495fab_25 : Rule :=
  ⟨"村庄污水处理设施已覆盖的区域，", .subject, "应当将生活污水接入污水收集管网进行处理"⟩
theorem rule_8935f8495fab_25 (e : Evidence) :
    review check_8935f8495fab_25 e = .supports ↔ e.scope check_8935f8495fab_25.lead = .yes ∧
      e.subject check_8935f8495fab_25.lead = .yes ∧ frameMatches check_8935f8495fab_25 e = .yes ∧ e.excepted = .no ∧
      found check_8935f8495fab_25 e true = true ∧ found check_8935f8495fab_25 e false = false :=
  support_iff check_8935f8495fab_25 e
example : tests check_8935f8495fab_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十条（节选）　市、县（区）人民政府实施高标准农田基本建设、生态保护项目以及其他相关工程，应当采取相应措施避免影响农作物种质资源保存的原生境、非原生境和其他相关环境条件，防止因适宜生存环境丧失导致野生种质资源濒临灭绝。
主语或事项与履行记录
-/
def check_edde271e7cee_20 : Rule :=
  ⟨"市、县（区）人民政府实施高标准农田基本建设、生态保护项目以及其他相关工程，", .subject, "应当采取相应措施避免影响农作物种质资源保存的原生境、非原生境和其他相关环境条件，防止因适宜生存环境丧失导致野生种质资源濒临灭绝"⟩
theorem rule_edde271e7cee_20 (e : Evidence) :
    review check_edde271e7cee_20 e = .supports ↔ e.scope check_edde271e7cee_20.lead = .yes ∧
      e.subject check_edde271e7cee_20.lead = .yes ∧ frameMatches check_edde271e7cee_20 e = .yes ∧ e.excepted = .no ∧
      found check_edde271e7cee_20 e true = true ∧ found check_edde271e7cee_20 e false = false :=
  support_iff check_edde271e7cee_20 e
example : tests check_edde271e7cee_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
