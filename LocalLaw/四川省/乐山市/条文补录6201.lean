import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第三十九条（节选）　有权执法机关应当及时将处理情况通报乐山大佛保护管理机构。
履行时间限定核对
-/
def check_97f6520b1cbd_39 : Rule :=
  ⟨"有权执法机关应当", "将处理情况通报乐山大佛保护管理机构", .timely, none⟩
theorem rule_97f6520b1cbd_39 (e : Evidence) :
    review check_97f6520b1cbd_39 e = .met ↔ fulfilled check_97f6520b1cbd_39 e :=
  met_iff check_97f6520b1cbd_39 e
example : tests check_97f6520b1cbd_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第四十六条（节选）　有权执法机关应当及时将处理情况通报峨眉山保护管理机构。
履行时间限定核对
-/
def check_6ddf28d3f5e0_46 : Rule :=
  ⟨"有权执法机关应当", "将处理情况通报峨眉山保护管理机构", .timely, none⟩
theorem rule_6ddf28d3f5e0_46 (e : Evidence) :
    review check_6ddf28d3f5e0_46 e = .met ↔ fulfilled check_6ddf28d3f5e0_46 e :=
  met_iff check_6ddf28d3f5e0_46 e
example : tests check_6ddf28d3f5e0_46 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
