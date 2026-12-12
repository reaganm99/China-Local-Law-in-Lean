import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十一条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_4ed353778875_31 : Rule := ⟨"常务委员会", "议案", .listed, .none, false,
    some "主任会议", none⟩
theorem rule_4ed353778875_31 (e : Evidence) :
    review check_4ed353778875_31 e = .missingStep ↔ gap check_4ed353778875_31 e :=
  gap_iff check_4ed353778875_31 e
example : tests check_4ed353778875_31 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三十三条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_294b2a91c307_33 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_294b2a91c307_33 (e : Evidence) :
    review check_294b2a91c307_33 e = .missingStep ↔ gap check_294b2a91c307_33 e :=
  gap_iff check_294b2a91c307_33 e
example : tests check_294b2a91c307_33 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第二十二条（节选）　向省人民代表大会及其常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_b6c8d2f959a6_22 : Rule := ⟨"省人民代表大会及其常务委员会", "地方性法规案", .early, .none, false,
    none, none⟩
theorem rule_b6c8d2f959a6_22 (e : Evidence) :
    review check_b6c8d2f959a6_22 e = .missingStep ↔ gap check_b6c8d2f959a6_22 e :=
  gap_iff check_b6c8d2f959a6_22 e
example : tests check_b6c8d2f959a6_22 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第三十三条（节选）　列入省人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_b6c8d2f959a6_33 : Rule := ⟨"省人民代表大会", "地方性法规案", .listed, .reasons, true,
    some "主席团", some "大会"⟩
theorem rule_b6c8d2f959a6_33 (e : Evidence) :
    review check_b6c8d2f959a6_33 e = .missingStep ↔ gap check_b6c8d2f959a6_33 e :=
  gap_iff check_b6c8d2f959a6_33 e
example : tests check_b6c8d2f959a6_33 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第五十四条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主任会议同意，并向常务委员会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_b6c8d2f959a6_54 : Rule := ⟨"常务委员会", "地方性法规案", .listed, .reasons, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_b6c8d2f959a6_54 (e : Evidence) :
    review check_b6c8d2f959a6_54 e = .missingStep ↔ gap check_b6c8d2f959a6_54 e :=
  gap_iff check_b6c8d2f959a6_54 e
example : tests check_b6c8d2f959a6_54 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
