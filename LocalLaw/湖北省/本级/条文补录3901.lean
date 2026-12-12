import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十九条（节选）　列入省人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当提出书面报告，说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_52bf21deac90_29 : Rule := ⟨"省人民代表大会", "法规案", .listed, .report, true,
    some "主席团", some "大会"⟩
theorem rule_52bf21deac90_29 (e : Evidence) :
    review check_52bf21deac90_29 e = .missingStep ↔ gap check_52bf21deac90_29 e :=
  gap_iff check_52bf21deac90_29 e
example : tests check_52bf21deac90_29 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当提出书面报告，说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
表决前撤回程序核对
-/
def check_52bf21deac90_47 : Rule := ⟨"常务委员会", "法规案", .listed, .report, true,
    some "主任会议", some "常务委员会"⟩
theorem rule_52bf21deac90_47 (e : Evidence) :
    review check_52bf21deac90_47 e = .missingStep ↔ gap check_52bf21deac90_47 e :=
  gap_iff check_52bf21deac90_47 e
example : tests check_52bf21deac90_47 =
    [.wrongPhase, .terminationSteps, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.missingStep,.missingStep,.missingStep, .pending, .outside] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七十一条（节选）　向省人民代表大会及其常务委员会提出的法规案，在列入会议议程前，提案人有权撤回，但应当以书面形式提出。
议程前撤回权核对
-/
def check_52bf21deac90_71 : Rule := ⟨"省人民代表大会及其常务委员会", "法规案", .early, .request, false,
    none, none⟩
theorem rule_52bf21deac90_71 (e : Evidence) :
    review check_52bf21deac90_71 e = .missingStep ↔ gap check_52bf21deac90_71 e :=
  gap_iff check_52bf21deac90_71 e
example : tests check_52bf21deac90_71 =
    [.rightExercised, .wrongPhase, .wrongPhase, .pending, .wrongProposer, .missingStep,
     .missingStep,.rightExercised,.rightExercised,.rightExercised, .pending, .outside] := by rfl

end LocalLaw.Supplement
