import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十五条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
表决前撤回程序核对
-/
def check_39dd36ea59f5_25 : Rule := ⟨"", "议案", .listed, .none, false,
    some "主席团", none⟩
theorem rule_39dd36ea59f5_25 (e : Evidence) :
    review check_39dd36ea59f5_25 e = .missingStep ↔ gap check_39dd36ea59f5_25 e :=
  gap_iff check_39dd36ea59f5_25 e
example : tests check_39dd36ea59f5_25 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.terminationSteps,.missingStep,.terminationSteps, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十九条（节选）　列入省人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_83bf6fcfef56_19 : Rule := ⟨"省人民代表大会", "法规案", .listed, .none, true,
    some "主席团", some "大会"⟩
theorem rule_83bf6fcfef56_19 (e : Evidence) :
    review check_83bf6fcfef56_19 e = .missingStep ↔ gap check_83bf6fcfef56_19 e :=
  gap_iff check_83bf6fcfef56_19 e
example : tests check_83bf6fcfef56_19 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_83bf6fcfef56_37 : Rule := ⟨"常务委员会", "法规案", .listed, .none, true,
    some "常务委员会主任会议", some "常务委员会"⟩
theorem rule_83bf6fcfef56_37 (e : Evidence) :
    review check_83bf6fcfef56_37 e = .missingStep ↔ gap check_83bf6fcfef56_37 e :=
  gap_iff check_83bf6fcfef56_37 e
example : tests check_83bf6fcfef56_37 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .terminationSteps,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五十四条（节选）　向省人民代表大会及其常务委员会提出的法规案，在列入会议议程前，提案人有权撤回。
议程前撤回权核对
-/
def check_83bf6fcfef56_54 : Rule := ⟨"省人民代表大会及其常务委员会", "法规案", .early, .none, false,
    none, none⟩
theorem rule_83bf6fcfef56_54 (e : Evidence) :
    review check_83bf6fcfef56_54 e = .missingStep ↔ gap check_83bf6fcfef56_54 e :=
  gap_iff check_83bf6fcfef56_54 e
example : tests check_83bf6fcfef56_54 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .rightExercised,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

end LocalLaw.Supplement
