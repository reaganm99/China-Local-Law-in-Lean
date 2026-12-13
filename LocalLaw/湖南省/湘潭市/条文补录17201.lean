import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十九条（节选）　韶灌局应当创新管理新业态，在供配水调度、工程运行、科学灌溉、应急处置、便民服务等方面实行智能化处理，促进灌区现代化发展。
明确要求的主语或事项与履行记录
-/
def check_21aae30947d7_19 : Rule :=
  ⟨"韶灌局", .subject, "应当创新管理新业态，在供配水调度、工程运行、科学灌溉、应急处置、便民服务等方面实行智能化处理，促进灌区现代化发展"⟩
theorem rule_21aae30947d7_19 (e : Evidence) :
    review check_21aae30947d7_19 e = .supports ↔ e.scope check_21aae30947d7_19.lead = .yes ∧
      e.subject check_21aae30947d7_19.lead = .yes ∧ frameMatches check_21aae30947d7_19 e = .yes ∧ e.excepted = .no ∧
      found check_21aae30947d7_19 e true = true ∧ found check_21aae30947d7_19 e false = false :=
  support_iff check_21aae30947d7_19 e
example : tests check_21aae30947d7_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
