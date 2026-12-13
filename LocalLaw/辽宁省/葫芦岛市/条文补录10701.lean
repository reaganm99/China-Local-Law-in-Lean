import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三十八条（节选）　市、县（市）区精神文明建设工作机构应当对相关部门、机构办理投诉、举报事项的情况实施考评。
主语或事项与履行记录
-/
def check_23b6aaa64ac6_38 : Rule :=
  ⟨"市、县（市）区精神文明建设工作机构", .subject, "应当对相关部门、机构办理投诉、举报事项的情况实施考评"⟩
theorem rule_23b6aaa64ac6_38 (e : Evidence) :
    review check_23b6aaa64ac6_38 e = .supports ↔ e.scope check_23b6aaa64ac6_38.lead = .yes ∧
      e.subject check_23b6aaa64ac6_38.lead = .yes ∧ frameMatches check_23b6aaa64ac6_38 e = .yes ∧ e.excepted = .no ∧
      found check_23b6aaa64ac6_38 e true = true ∧ found check_23b6aaa64ac6_38 e false = false :=
  support_iff check_23b6aaa64ac6_38 e
example : tests check_23b6aaa64ac6_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
