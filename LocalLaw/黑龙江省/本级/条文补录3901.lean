import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三十条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_7e6495edd671_30 : Rule := ⟨"常务委员会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_7e6495edd671_30 (e : Evidence) :
    review check_7e6495edd671_30 e = .missingStep ↔ gap check_7e6495edd671_30 e :=
  gap_iff check_7e6495edd671_30 e
example : tests check_7e6495edd671_30 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十七条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_812790524f39_37 : Rule := ⟨"", "议案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_812790524f39_37 (e : Evidence) :
    review check_812790524f39_37 e = .missingStep ↔ gap check_812790524f39_37 e :=
  gap_iff check_812790524f39_37 e
example : tests check_812790524f39_37 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
