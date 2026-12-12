import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十七条（节选）　列入省人大常委会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_eeb93629a5ec_27 : Rule := ⟨"省人大常委会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_eeb93629a5ec_27 (e : Evidence) :
    review check_eeb93629a5ec_27 e = .missingStep ↔ gap check_eeb93629a5ec_27 e :=
  gap_iff check_eeb93629a5ec_27 e
example : tests check_eeb93629a5ec_27 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十五条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_f58f26040028_35 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_f58f26040028_35 (e : Evidence) :
    review check_f58f26040028_35 e = .missingStep ↔ gap check_f58f26040028_35 e :=
  gap_iff check_f58f26040028_35 e
example : tests check_f58f26040028_35 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十五条（节选）　向省人民代表大会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_8f72b9c1c125_25 : Rule := ⟨"省人民代表大会", "地方性法规案", .early, .none, false,
    none, none⟩
theorem rule_8f72b9c1c125_25 (e : Evidence) :
    review check_8f72b9c1c125_25 e = .missingStep ↔ gap check_8f72b9c1c125_25 e :=
  gap_iff check_8f72b9c1c125_25 e
example : tests check_8f72b9c1c125_25 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十二条（节选）　列入省人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_8f72b9c1c125_32 : Rule := ⟨"省人民代表大会", "地方性法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_8f72b9c1c125_32 (e : Evidence) :
    review check_8f72b9c1c125_32 e = .missingStep ↔ gap check_8f72b9c1c125_32 e :=
  gap_iff check_8f72b9c1c125_32 e
example : tests check_8f72b9c1c125_32 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十八条（节选）　向常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_8f72b9c1c125_38 : Rule := ⟨"常务委员会", "地方性法规案", .early, .none, false,
    none, none⟩
theorem rule_8f72b9c1c125_38 (e : Evidence) :
    review check_8f72b9c1c125_38 e = .missingStep ↔ gap check_8f72b9c1c125_38 e :=
  gap_iff check_8f72b9c1c125_38 e
example : tests check_8f72b9c1c125_38 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十一条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_8f72b9c1c125_51 : Rule := ⟨"常务委员会", "地方性法规案", .listed, .none, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_8f72b9c1c125_51 (e : Evidence) :
    review check_8f72b9c1c125_51 e = .missingStep ↔ gap check_8f72b9c1c125_51 e :=
  gap_iff check_8f72b9c1c125_51 e
example : tests check_8f72b9c1c125_51 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
