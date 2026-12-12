import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第三十七条（节选）　法制委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_d40e41838301_37 : Rule :=
  ⟨"法制委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_d40e41838301_37 (e : Evidence) :
    review check_d40e41838301_37 e = .matched ↔ backed check_d40e41838301_37 e :=
  matched_iff check_d40e41838301_37 e
example : tests check_d40e41838301_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第四十二条（节选）　城市客运交通运输监督检查专用车辆应当设置统一的执法标志。
同一记录办理事项核对
-/
def check_b15b544c0e05_42 : Rule :=
  ⟨"城市客运交通运输监督检查专用车辆应当", false, .actSetUp, "统一的执法标志"⟩
theorem rule_b15b544c0e05_42 (e : Evidence) :
    review check_b15b544c0e05_42 e = .matched ↔ backed check_b15b544c0e05_42 e :=
  matched_iff check_b15b544c0e05_42 e
example : tests check_b15b544c0e05_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第二十二条（节选）　从事车辆清洗和维修的单位或者个人应当设置污水排放池，
同一记录办理事项核对
-/
def check_08783636acd4_22 : Rule :=
  ⟨"从事车辆清洗和维修的单位或者个人应当", false, .actSetUp, "污水排放池"⟩
theorem rule_08783636acd4_22 (e : Evidence) :
    review check_08783636acd4_22 e = .matched ↔ backed check_08783636acd4_22 e :=
  matched_iff check_08783636acd4_22 e
example : tests check_08783636acd4_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
