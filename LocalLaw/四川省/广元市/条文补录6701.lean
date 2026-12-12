import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十一条（节选）　常务委员会法制工作委员会应当召开论证会，
同一记录办理事项核对
-/
def check_b6c931c2d55c_11 : Rule :=
  ⟨"常务委员会法制工作委员会应当", false, .actConvene, "论证会"⟩
theorem rule_b6c931c2d55c_11 (e : Evidence) :
    review check_b6c931c2d55c_11 e = .matched ↔ backed check_b6c931c2d55c_11 e :=
  matched_iff check_b6c931c2d55c_11 e
example : tests check_b6c931c2d55c_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第八条（节选）　县（区）人民政府应当建立剑门蜀道保护行政首长负责制，
同一记录办理事项核对
-/
def check_d683bfa29475_8 : Rule :=
  ⟨"县（区）人民政府应当", false, .actBuild, "剑门蜀道保护行政首长负责制"⟩
theorem rule_d683bfa29475_8 (e : Evidence) :
    review check_d683bfa29475_8 e = .matched ↔ backed check_d683bfa29475_8 e :=
  matched_iff check_d683bfa29475_8 e
example : tests check_d683bfa29475_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立城市古树名木行政首长负责制，
同一记录办理事项核对
-/
def check_861956b7227f_31 : Rule :=
  ⟨"市、县（区）人民政府应当", false, .actBuild, "城市古树名木行政首长负责制"⟩
theorem rule_861956b7227f_31 (e : Evidence) :
    review check_861956b7227f_31 e = .matched ↔ backed check_861956b7227f_31 e :=
  matched_iff check_861956b7227f_31 e
example : tests check_861956b7227f_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十条（节选）　城市新建区域海绵城市建设应当落实优先保护自然生态、合理控制开发强度，
同一记录办理事项核对
-/
def check_f0810309e45a_10 : Rule :=
  ⟨"城市新建区域海绵城市建设应当", false, .actImplement, "优先保护自然生态、合理控制开发强度"⟩
theorem rule_f0810309e45a_10 (e : Evidence) :
    review check_f0810309e45a_10 e = .matched ↔ backed check_f0810309e45a_10 e :=
  matched_iff check_f0810309e45a_10 e
example : tests check_f0810309e45a_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
