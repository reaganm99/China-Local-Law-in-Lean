import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第二十一条（节选）　货运车辆运输的液体、散装货物，应当密封、包扎、覆盖，避免泄漏、遗撒。
主语或事项与履行记录
-/
def check_1efbe0267573_21 : Rule :=
  ⟨"货运车辆运输的液体、散装货物，", .subject, "应当密封、包扎、覆盖，避免泄漏、遗撒"⟩
theorem rule_1efbe0267573_21 (e : Evidence) :
    review check_1efbe0267573_21 e = .supports ↔ e.scope check_1efbe0267573_21.lead = .yes ∧
      e.subject check_1efbe0267573_21.lead = .yes ∧ frameMatches check_1efbe0267573_21 e = .yes ∧ e.excepted = .no ∧
      found check_1efbe0267573_21 e true = true ∧ found check_1efbe0267573_21 e false = false :=
  support_iff check_1efbe0267573_21 e
example : tests check_1efbe0267573_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
