import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第十条（节选）　市、县（市、区）人民政府自然资源规划主管部门在供应城市建设用地时，应当会同住房城乡建设主管部门依据详细规划将海绵城市建设主要指标纳入规划条件。
办理场合与履行记录
-/
def check_d9e259300634_10 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源规划主管部门在供应城市建设用地时，", .event, "应当会同住房城乡建设主管部门依据详细规划将海绵城市建设主要指标纳入规划条件"⟩
theorem rule_d9e259300634_10 (e : Evidence) :
    review check_d9e259300634_10 e = .supports ↔ e.scope check_d9e259300634_10.lead = .yes ∧
      e.subject check_d9e259300634_10.lead = .yes ∧ frameMatches check_d9e259300634_10 e = .yes ∧ e.excepted = .no ∧
      found check_d9e259300634_10 e true = true ∧ found check_d9e259300634_10 e false = false :=
  support_iff check_d9e259300634_10 e
example : tests check_d9e259300634_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
