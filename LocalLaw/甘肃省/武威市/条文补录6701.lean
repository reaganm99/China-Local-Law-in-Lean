import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第三十六条（节选）　常务委员会会议审议法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_2655412843ea_36 : Rule :=
  ⟨"常务委员会会议审议法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_2655412843ea_36 (e : Evidence) :
    review check_2655412843ea_36 e = .matched ↔ backed check_2655412843ea_36 e :=
  matched_iff check_2655412843ea_36 e
example : tests check_2655412843ea_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第四十一条（节选）　专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_2655412843ea_41 : Rule :=
  ⟨"专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_2655412843ea_41 (e : Evidence) :
    review check_2655412843ea_41 e = .matched ↔ backed check_2655412843ea_41 e :=
  matched_iff check_2655412843ea_41 e
example : tests check_2655412843ea_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第六条（节选）　市、县（区）人民政府应当建立健全大气污染防治议事协调机制，
同一记录办理事项核对
-/
def check_ded606e038a1_6 : Rule :=
  ⟨"市、县（区）人民政府应当", false, .actBuildAndImprove, "大气污染防治议事协调机制"⟩
theorem rule_ded606e038a1_6 (e : Evidence) :
    review check_ded606e038a1_6 e = .matched ↔ backed check_ded606e038a1_6 e :=
  matched_iff check_ded606e038a1_6 e
example : tests check_ded606e038a1_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门、乡（镇）人民政府和街道办事处应当开展大气污染防治法律法规、科普知识宣传教育，
同一记录办理事项核对
-/
def check_ded606e038a1_8 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门、乡（镇）人民政府和街道办事处应当", false, .actCarryOut, "大气污染防治法律法规、科普知识宣传教育"⟩
theorem rule_ded606e038a1_8 (e : Evidence) :
    review check_ded606e038a1_8 e = .matched ↔ backed check_ded606e038a1_8 e :=
  matched_iff check_ded606e038a1_8 e
example : tests check_ded606e038a1_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
