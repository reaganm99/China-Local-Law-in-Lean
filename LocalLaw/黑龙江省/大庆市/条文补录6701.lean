import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第三十条（节选）　提案人组织起草地方性法规草案，应当邀请市人民代表大会有关的专门委员会、常务委员会工作机构提前参与。
同一记录办理事项核对
-/
def check_11d725c005da_30 : Rule :=
  ⟨"提案人组织起草地方性法规草案，应当", false, .actInvite, "市人民代表大会有关的专门委员会、常务委员会工作机构提前参与"⟩
theorem rule_11d725c005da_30 (e : Evidence) :
    review check_11d725c005da_30 e = .matched ↔ backed check_11d725c005da_30 e :=
  matched_iff check_11d725c005da_30 e
example : tests check_11d725c005da_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十四条（节选）　市人民代表大会常务委员会应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_11d725c005da_94 : Rule :=
  ⟨"市人民代表大会常务委员会应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_11d725c005da_94 (e : Evidence) :
    review check_11d725c005da_94 e = .matched ↔ backed check_11d725c005da_94 e :=
  matched_iff check_11d725c005da_94 e
example : tests check_11d725c005da_94 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
