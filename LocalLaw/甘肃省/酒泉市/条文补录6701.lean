import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十条（节选）　常务委员会会议审议法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_c3732a083d8c_30 : Rule :=
  ⟨"常务委员会会议审议法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_c3732a083d8c_30 (e : Evidence) :
    review check_c3732a083d8c_30 e = .matched ↔ backed check_c3732a083d8c_30 e :=
  matched_iff check_c3732a083d8c_30 e
example : tests check_c3732a083d8c_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十五条（节选）　专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_c3732a083d8c_35 : Rule :=
  ⟨"专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_c3732a083d8c_35 (e : Evidence) :
    review check_c3732a083d8c_35 e = .matched ↔ backed check_c3732a083d8c_35 e :=
  matched_iff check_c3732a083d8c_35 e
example : tests check_c3732a083d8c_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第四条（节选）　电动车的管理应当遵循协同共治、综合施策、保障安全、方便群众、教育与处罚相结合的原则。
同一记录办理事项核对
-/
def check_dd769864939c_4 : Rule :=
  ⟨"电动车的管理应当", false, .actFollow, "协同共治、综合施策、保障安全、方便群众、教育与处罚相结合的原则"⟩
theorem rule_dd769864939c_4 (e : Evidence) :
    review check_dd769864939c_4 e = .matched ↔ backed check_dd769864939c_4 e :=
  matched_iff check_dd769864939c_4 e
example : tests check_dd769864939c_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第四十条（节选）　电动车充电场所管理者、充电设施服务经营者应当建立保障用电安全的制度和措施，
同一记录办理事项核对
-/
def check_dd769864939c_40 : Rule :=
  ⟨"电动车充电场所管理者、充电设施服务经营者应当", false, .actBuild, "保障用电安全的制度和措施"⟩
theorem rule_dd769864939c_40 (e : Evidence) :
    review check_dd769864939c_40 e = .matched ↔ backed check_dd769864939c_40 e :=
  matched_iff check_dd769864939c_40 e
example : tests check_dd769864939c_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
