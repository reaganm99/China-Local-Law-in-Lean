import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十四条（节选）　列入自治区人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_da16ed88b4cb_24 : Rule := ⟨"自治区人民代表大会", "地方性法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_da16ed88b4cb_24 (e : Evidence) :
    review check_da16ed88b4cb_24 e = .missingStep ↔ gap check_da16ed88b4cb_24 e :=
  gap_iff check_da16ed88b4cb_24 e
example : tests check_da16ed88b4cb_24 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第四十五条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_da16ed88b4cb_45 : Rule := ⟨"常务委员会", "地方性法规案", .listed, .none, true,
    some "常务委员会主任会议", some "常务委员会"⟩
theorem rule_da16ed88b4cb_45 (e : Evidence) :
    review check_da16ed88b4cb_45 e = .missingStep ↔ gap check_da16ed88b4cb_45 e :=
  gap_iff check_da16ed88b4cb_45 e
example : tests check_da16ed88b4cb_45 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第七十二条（节选）　向自治区人民代表大会及其常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_da16ed88b4cb_72 : Rule := ⟨"自治区人民代表大会及其常务委员会", "地方性法规案", .early, .none, false,
    none, none⟩
theorem rule_da16ed88b4cb_72 (e : Evidence) :
    review check_da16ed88b4cb_72 e = .missingStep ↔ gap check_da16ed88b4cb_72 e :=
  gap_iff check_da16ed88b4cb_72 e
example : tests check_da16ed88b4cb_72 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

end LocalLaw.Supplement
