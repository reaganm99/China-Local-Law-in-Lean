import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《怒江傈僳族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196606570240e02
原文节选
第四条（节选）　自治州人民代表大会及其常务委员会的立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_78147a4f1b2b_4 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会的立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_78147a4f1b2b_4 (e : Evidence) :
    review check_78147a4f1b2b_4 e = .matched ↔ backed check_78147a4f1b2b_4 e :=
  matched_iff check_78147a4f1b2b_4 e
example : tests check_78147a4f1b2b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《怒江傈僳族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196606570240e02
原文节选
第五十六条（节选）　民族和外事华侨委员会或者法制工作委员会应当建立法规档案，
同一记录办理事项核对
-/
def check_78147a4f1b2b_56 : Rule :=
  ⟨"民族和外事华侨委员会或者法制工作委员会应当", false, .actBuild, "法规档案"⟩
theorem rule_78147a4f1b2b_56 (e : Evidence) :
    review check_78147a4f1b2b_56 e = .matched ↔ backed check_78147a4f1b2b_56 e :=
  matched_iff check_78147a4f1b2b_56 e
example : tests check_78147a4f1b2b_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
