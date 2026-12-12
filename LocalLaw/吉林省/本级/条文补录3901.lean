import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十五条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_f38deb8c9401_25 : Rule := ⟨"常务委员会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_f38deb8c9401_25 (e : Evidence) :
    review check_f38deb8c9401_25 e = .missingStep ↔ gap check_f38deb8c9401_25 e :=
  gap_iff check_f38deb8c9401_25 e
example : tests check_f38deb8c9401_25 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十八条（节选）　列入会议议程的议案，在交付大会全体会议表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_d63fdf5fb53d_28 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_d63fdf5fb53d_28 (e : Evidence) :
    review check_d63fdf5fb53d_28 e = .missingStep ↔ gap check_d63fdf5fb53d_28 e :=
  gap_iff check_d63fdf5fb53d_28 e
example : tests check_d63fdf5fb53d_28 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二十二条（节选）　列入省人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_cd18224d19e5_22 : Rule := ⟨"省人民代表大会", "法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_cd18224d19e5_22 (e : Evidence) :
    review check_cd18224d19e5_22 e = .missingStep ↔ gap check_cd18224d19e5_22 e :=
  gap_iff check_cd18224d19e5_22 e
example : tests check_cd18224d19e5_22 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
