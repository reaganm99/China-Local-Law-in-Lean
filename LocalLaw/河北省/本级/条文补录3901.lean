import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十五条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_e331197abdc3_35 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_e331197abdc3_35 (e : Evidence) :
    review check_e331197abdc3_35 e = .missingStep ↔ gap check_e331197abdc3_35 e :=
  gap_iff check_e331197abdc3_35 e
example : tests check_e331197abdc3_35 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十六条（节选）　列入省人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_acb76ce5812d_76 : Rule := ⟨"省人民代表大会", "法规案", .listed, .reasons, true,
    some "主席团", some "大会"⟩
theorem rule_acb76ce5812d_76 (e : Evidence) :
    review check_acb76ce5812d_76 e = .missingStep ↔ gap check_acb76ce5812d_76 e :=
  gap_iff check_acb76ce5812d_76 e
example : tests check_acb76ce5812d_76 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
