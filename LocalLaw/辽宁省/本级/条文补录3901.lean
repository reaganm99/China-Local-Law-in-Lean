import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十条（节选）　列入省人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_98337048664b_20 : Rule := ⟨"省人民代表大会", "地方性法规案", .listed, .reasons, true,
    some "主席团", some "大会"⟩
theorem rule_98337048664b_20 (e : Evidence) :
    review check_98337048664b_20 e = .missingStep ↔ gap check_98337048664b_20 e :=
  gap_iff check_98337048664b_20 e
example : tests check_98337048664b_20 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四十四条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主任会议同意，并向常务委员会报告，对该地方性法规案的审议即行终止。
表决前撤回程序核对
-/
def check_98337048664b_44 : Rule := ⟨"常务委员会", "地方性法规案", .listed, .reasons, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_98337048664b_44 (e : Evidence) :
    review check_98337048664b_44 e = .missingStep ↔ gap check_98337048664b_44 e :=
  gap_iff check_98337048664b_44 e
example : tests check_98337048664b_44 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第八十三条（节选）　向省人民代表大会及其常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_98337048664b_83 : Rule := ⟨"省人民代表大会及其常务委员会", "地方性法规案", .early, .none, false,
    none, none⟩
theorem rule_98337048664b_83 (e : Evidence) :
    review check_98337048664b_83 e = .missingStep ↔ gap check_98337048664b_83 e :=
  gap_iff check_98337048664b_83 e
example : tests check_98337048664b_83 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十一条（节选）　列入会议议程的议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_43e1d2b81e64_31 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_43e1d2b81e64_31 (e : Evidence) :
    review check_43e1d2b81e64_31 e = .missingStep ↔ gap check_43e1d2b81e64_31 e :=
  gap_iff check_43e1d2b81e64_31 e
example : tests check_43e1d2b81e64_31 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

end LocalLaw.Supplement
