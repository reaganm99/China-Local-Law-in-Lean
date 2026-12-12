import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第六十八条（节选）　市人民代表大会常务委员会法制工作机构应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_d463517bf8b4_68 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_d463517bf8b4_68 (e : Evidence) :
    review check_d463517bf8b4_68 e = .matched ↔ backed check_d463517bf8b4_68 e :=
  matched_iff check_d463517bf8b4_68 e
example : tests check_d463517bf8b4_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十条（节选）　市、县（市、区）人民政府应当设立传统地方戏剧发展专项基金，
同一记录办理事项核对
-/
def check_4b4f180cab7f_20 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actCreate, "传统地方戏剧发展专项基金"⟩
theorem rule_4b4f180cab7f_20 (e : Evidence) :
    review check_4b4f180cab7f_20 e = .matched ↔ backed check_4b4f180cab7f_20 e :=
  matched_iff check_4b4f180cab7f_20 e
example : tests check_4b4f180cab7f_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十五条（节选）　未产生业主委员会的，涉及业主共同决定事项，经专有部分面积占比百分之二十以上的业主或者人数占比百分之二十以上的业主向街道办事处（乡、镇人民政府）提出请求，街道办事处（乡、镇人民政府）应当组织业主共同决定。
同一记录办理事项核对
-/
def check_9f4dbcbcf9e2_15 : Rule :=
  ⟨"未产生业主委员会的，涉及业主共同决定事项，经专有部分面积占比百分之二十以上的业主或者人数占比百分之二十以上的业主向街道办事处（乡、镇人民政府）提出请求，街道办事处（乡、镇人民政府）应当", false, .actOrganize, "业主共同决定"⟩
theorem rule_9f4dbcbcf9e2_15 (e : Evidence) :
    review check_9f4dbcbcf9e2_15 e = .matched ↔ backed check_9f4dbcbcf9e2_15 e :=
  matched_iff check_9f4dbcbcf9e2_15 e
example : tests check_9f4dbcbcf9e2_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
