import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第十条（节选）　市、县（市）、镇人民政府和街道办事处应当开展北流河流域综合治理，
同一记录办理事项核对
-/
def check_2494185dbe1c_10 : Rule :=
  ⟨"市、县（市）、镇人民政府和街道办事处应当", false, .actCarryOut, "北流河流域综合治理"⟩
theorem rule_2494185dbe1c_10 (e : Evidence) :
    review check_2494185dbe1c_10 e = .matched ↔ backed check_2494185dbe1c_10 e :=
  matched_iff check_2494185dbe1c_10 e
example : tests check_2494185dbe1c_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第二十条（节选）　原有的畜禽养殖场、养殖小区和畜禽养殖专业户应当实施生态化、标准化技术改造，
同一记录办理事项核对
-/
def check_2494185dbe1c_20 : Rule :=
  ⟨"原有的畜禽养殖场、养殖小区和畜禽养殖专业户应当", false, .actApply, "生态化、标准化技术改造"⟩
theorem rule_2494185dbe1c_20 (e : Evidence) :
    review check_2494185dbe1c_20 e = .matched ↔ backed check_2494185dbe1c_20 e :=
  matched_iff check_2494185dbe1c_20 e
example : tests check_2494185dbe1c_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十九条（节选）　原有的畜禽养殖场、养殖小区和畜禽养殖专业户应当实施生态化、标准化技术改造，
同一记录办理事项核对
-/
def check_1a77aa2fed82_29 : Rule :=
  ⟨"原有的畜禽养殖场、养殖小区和畜禽养殖专业户应当", false, .actApply, "生态化、标准化技术改造"⟩
theorem rule_1a77aa2fed82_29 (e : Evidence) :
    review check_1a77aa2fed82_29 e = .matched ↔ backed check_1a77aa2fed82_29 e :=
  matched_iff check_1a77aa2fed82_29 e
example : tests check_1a77aa2fed82_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第十四条（节选）　编制立法规划和立法计划，应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_ff8c0b74d175_14 : Rule :=
  ⟨"编制立法规划和立法计划，应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_ff8c0b74d175_14 (e : Evidence) :
    review check_ff8c0b74d175_14 e = .matched ↔ backed check_ff8c0b74d175_14 e :=
  matched_iff check_ff8c0b74d175_14 e
example : tests check_ff8c0b74d175_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
