import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第二十二条（节选）　向市人民代表大会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_7ec086671e9d_22 : Rule := ⟨"市人民代表大会", "地方性法规案", .early, .none, false,
    none, none⟩
theorem rule_7ec086671e9d_22 (e : Evidence) :
    review check_7ec086671e9d_22 e = .missingStep ↔ gap check_7ec086671e9d_22 e :=
  gap_iff check_7ec086671e9d_22 e
example : tests check_7ec086671e9d_22 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十二条（节选）　向常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_7ec086671e9d_32 : Rule := ⟨"常务委员会", "地方性法规案", .early, .none, false,
    none, none⟩
theorem rule_7ec086671e9d_32 (e : Evidence) :
    review check_7ec086671e9d_32 e = .missingStep ↔ gap check_7ec086671e9d_32 e :=
  gap_iff check_7ec086671e9d_32 e
example : tests check_7ec086671e9d_32 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

end LocalLaw.Supplement
