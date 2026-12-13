import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十二条（节选）　公民、法人和其他组织收藏安化黑茶可移动文物，应当依法取得、合法流转、妥善保管，防止损毁、灭失。
主语或事项与履行记录
-/
def check_7b9782f5cf34_12 : Rule :=
  ⟨"公民、法人和其他组织收藏安化黑茶可移动文物，", .subject, "应当依法取得、合法流转、妥善保管，防止损毁、灭失"⟩
theorem rule_7b9782f5cf34_12 (e : Evidence) :
    review check_7b9782f5cf34_12 e = .supports ↔ e.scope check_7b9782f5cf34_12.lead = .yes ∧
      e.subject check_7b9782f5cf34_12.lead = .yes ∧ frameMatches check_7b9782f5cf34_12 e = .yes ∧ e.excepted = .no ∧
      found check_7b9782f5cf34_12 e true = true ∧ found check_7b9782f5cf34_12 e false = false :=
  support_iff check_7b9782f5cf34_12 e
example : tests check_7b9782f5cf34_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
