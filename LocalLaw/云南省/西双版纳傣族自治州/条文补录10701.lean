import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文节选
第九条（节选）　自治州、县（市）其他相关部门和有关乡（镇）人民政府，应当按照各自职责做好自然保护区的建设和管理工作。
主语或事项与履行记录
-/
def check_345e838f8ecd_9 : Rule :=
  ⟨"自治州、县（市）其他相关部门和有关乡（镇）人民政府，", .subject, "应当按照各自职责做好自然保护区的建设和管理工作"⟩
theorem rule_345e838f8ecd_9 (e : Evidence) :
    review check_345e838f8ecd_9 e = .supports ↔ e.scope check_345e838f8ecd_9.lead = .yes ∧
      e.subject check_345e838f8ecd_9.lead = .yes ∧ frameMatches check_345e838f8ecd_9 e = .yes ∧ e.excepted = .no ∧
      found check_345e838f8ecd_9 e true = true ∧ found check_345e838f8ecd_9 e false = false :=
  support_iff check_345e838f8ecd_9 e
example : tests check_345e838f8ecd_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
