import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第五十六条（节选）　市人民代表大会代表在市人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_7867c84ff0fc_56 : Rule :=
  ⟨"市人民代表大会代表在市人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_7867c84ff0fc_56 (e : Evidence) :
    review check_7867c84ff0fc_56 e = .supports ↔ e.scope check_7867c84ff0fc_56.lead = .yes ∧
      e.subject check_7867c84ff0fc_56.lead = .yes ∧ frameMatches check_7867c84ff0fc_56 e = .yes ∧ e.excepted = .no ∧
      found check_7867c84ff0fc_56 e true = true ∧ found check_7867c84ff0fc_56 e false = false :=
  support_iff check_7867c84ff0fc_56 e
example : tests check_7867c84ff0fc_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第二条（节选）　人大街道工委应当铸牢中华民族共同体意识，践行全过程人民民主，推进基层民主法治建设。
主语或事项与履行记录
-/
def check_896356ca6346_2 : Rule :=
  ⟨"人大街道工委", .subject, "应当铸牢中华民族共同体意识，践行全过程人民民主，推进基层民主法治建设"⟩
theorem rule_896356ca6346_2 (e : Evidence) :
    review check_896356ca6346_2 e = .supports ↔ e.scope check_896356ca6346_2.lead = .yes ∧
      e.subject check_896356ca6346_2.lead = .yes ∧ frameMatches check_896356ca6346_2 e = .yes ∧ e.excepted = .no ∧
      found check_896356ca6346_2 e true = true ∧ found check_896356ca6346_2 e false = false :=
  support_iff check_896356ca6346_2 e
example : tests check_896356ca6346_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
