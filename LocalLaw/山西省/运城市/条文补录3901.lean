import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第二十四条（节选）　向市人民代表大会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_5da7cfe53458_24 : Rule := ⟨"市人民代表大会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_5da7cfe53458_24 (e : Evidence) :
    review check_5da7cfe53458_24 e = .missingStep ↔ gap check_5da7cfe53458_24 e :=
  gap_iff check_5da7cfe53458_24 e
example : tests check_5da7cfe53458_24 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三十七条（节选）　向常务委员会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_5da7cfe53458_37 : Rule := ⟨"常务委员会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_5da7cfe53458_37 (e : Evidence) :
    review check_5da7cfe53458_37 e = .missingStep ↔ gap check_5da7cfe53458_37 e :=
  gap_iff check_5da7cfe53458_37 e
example : tests check_5da7cfe53458_37 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

end LocalLaw.Supplement
