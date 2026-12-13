import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第四条（节选）　公安、交通、住建、生态环境、自然资源等部门应按照各自的职责，配合市政设施行政主管部门，共同做好市政设施监督保护工作。
单字义务词与主语或事项与履行记录
-/
def check_6e6f0c4a01d3_4 : Rule :=
  ⟨"公安、交通、住建、生态环境、自然资源等部门", .subject, "应按照各自的职责，配合市政设施行政主管部门，共同做好市政设施监督保护工作"⟩
theorem rule_6e6f0c4a01d3_4 (e : Evidence) :
    review check_6e6f0c4a01d3_4 e = .supports ↔ e.scope check_6e6f0c4a01d3_4.lead = .yes ∧
      e.subject check_6e6f0c4a01d3_4.lead = .yes ∧ frameMatches check_6e6f0c4a01d3_4 e = .yes ∧ e.excepted = .no ∧
      found check_6e6f0c4a01d3_4 e true = true ∧ found check_6e6f0c4a01d3_4 e false = false :=
  support_iff check_6e6f0c4a01d3_4 e
example : tests check_6e6f0c4a01d3_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
