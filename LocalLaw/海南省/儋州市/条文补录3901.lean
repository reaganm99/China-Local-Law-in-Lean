import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_739ad2d3b121_27 : Rule := ⟨"市人民代表大会", "地方性法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_739ad2d3b121_27 (e : Evidence) :
    review check_739ad2d3b121_27 e = .missingStep ↔ gap check_739ad2d3b121_27 e :=
  gap_iff check_739ad2d3b121_27 e
example : tests check_739ad2d3b121_27 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第四十四条（节选）　列入市人大常委会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，经主任会议同意，并向市人大常委会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_739ad2d3b121_44 : Rule := ⟨"市人大常委会", "地方性法规案", .listed, .none, false,
    some "主任会议", some "市人大常委会"⟩
theorem rule_739ad2d3b121_44 (e : Evidence) :
    review check_739ad2d3b121_44 e = .missingStep ↔ gap check_739ad2d3b121_44 e :=
  gap_iff check_739ad2d3b121_44 e
example : tests check_739ad2d3b121_44 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
