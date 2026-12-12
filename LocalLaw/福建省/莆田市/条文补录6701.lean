import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第三十一条（节选）　在常务委员会会议第一次审议法规案前，有关专门委员会、常务委员会有关工作机构应当开展调查研究和论证工作，
同一记录办理事项核对
-/
def check_2653133ec44d_31 : Rule :=
  ⟨"在常务委员会会议第一次审议法规案前，有关专门委员会、常务委员会有关工作机构应当", false, .actCarryOut, "调查研究和论证工作"⟩
theorem rule_2653133ec44d_31 (e : Evidence) :
    review check_2653133ec44d_31 e = .matched ↔ backed check_2653133ec44d_31 e :=
  matched_iff check_2653133ec44d_31 e
example : tests check_2653133ec44d_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第六十四条（节选）　法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_2653133ec44d_64 : Rule :=
  ⟨"法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_2653133ec44d_64 (e : Evidence) :
    review check_2653133ec44d_64 e = .matched ↔ backed check_2653133ec44d_64 e :=
  matched_iff check_2653133ec44d_64 e
example : tests check_2653133ec44d_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第二十条（节选）　室外大型活动的举办者应当设置符合规定的垃圾收集设施和移动厕所，
同一记录办理事项核对
-/
def check_eed03bb2e2ef_20 : Rule :=
  ⟨"室外大型活动的举办者应当", false, .actSetUp, "符合规定的垃圾收集设施和移动厕所"⟩
theorem rule_eed03bb2e2ef_20 (e : Evidence) :
    review check_eed03bb2e2ef_20 e = .matched ↔ backed check_eed03bb2e2ef_20 e :=
  matched_iff check_eed03bb2e2ef_20 e
example : tests check_eed03bb2e2ef_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
