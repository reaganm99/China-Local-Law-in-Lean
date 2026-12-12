import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十一条（节选）　列入会议议程的议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_f0f6c9e5c15a_31 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_f0f6c9e5c15a_31 (e : Evidence) :
    review check_f0f6c9e5c15a_31 e = .missingStep ↔ gap check_f0f6c9e5c15a_31 e :=
  gap_iff check_f0f6c9e5c15a_31 e
example : tests check_f0f6c9e5c15a_31 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第二十二条（节选）　向市人民代表大会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_b2672f70f034_22 : Rule := ⟨"市人民代表大会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_b2672f70f034_22 (e : Evidence) :
    review check_b2672f70f034_22 e = .missingStep ↔ gap check_b2672f70f034_22 e :=
  gap_iff check_b2672f70f034_22 e
example : tests check_b2672f70f034_22 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_b2672f70f034_27 : Rule := ⟨"市人民代表大会", "法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_b2672f70f034_27 (e : Evidence) :
    review check_b2672f70f034_27 e = .missingStep ↔ gap check_b2672f70f034_27 e :=
  gap_iff check_b2672f70f034_27 e
example : tests check_b2672f70f034_27 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十三条（节选）　向常务委员会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_b2672f70f034_33 : Rule := ⟨"常务委员会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_b2672f70f034_33 (e : Evidence) :
    review check_b2672f70f034_33 e = .missingStep ↔ gap check_b2672f70f034_33 e :=
  gap_iff check_b2672f70f034_33 e
example : tests check_b2672f70f034_33 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十五条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_b2672f70f034_45 : Rule := ⟨"常务委员会", "法规案", .listed, .none, true,
    some "常务委员会主任会议", some "常务委员会"⟩
theorem rule_b2672f70f034_45 (e : Evidence) :
    review check_b2672f70f034_45 e = .missingStep ↔ gap check_b2672f70f034_45 e :=
  gap_iff check_b2672f70f034_45 e
example : tests check_b2672f70f034_45 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

end LocalLaw.Supplement
