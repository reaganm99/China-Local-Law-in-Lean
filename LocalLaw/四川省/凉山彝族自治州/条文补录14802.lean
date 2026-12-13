import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三十一条（节选）　对磷矿、磷肥生产集中的干支流，安宁河流域县级以上地方人民政府应当根据总磷排放管控要求，有效控制总磷排放总量。
主语或事项与履行记录
-/
def check_25d18bb74d44_31 : Rule :=
  ⟨"对磷矿、磷肥生产集中的干支流，安宁河流域县级以上地方人民政府", .subject, "应当根据总磷排放管控要求，有效控制总磷排放总量"⟩
theorem rule_25d18bb74d44_31 (e : Evidence) :
    review check_25d18bb74d44_31 e = .supports ↔ e.scope check_25d18bb74d44_31.lead = .yes ∧
      e.subject check_25d18bb74d44_31.lead = .yes ∧ frameMatches check_25d18bb74d44_31 e = .yes ∧ e.excepted = .no ∧
      found check_25d18bb74d44_31 e true = true ∧ found check_25d18bb74d44_31 e false = false :=
  support_iff check_25d18bb74d44_31 e
example : tests check_25d18bb74d44_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
