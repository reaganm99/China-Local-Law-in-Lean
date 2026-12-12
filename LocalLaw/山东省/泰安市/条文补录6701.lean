import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十七条（节选）　利用人防工程设置停车设施，应当遵守人防工程管理的法律法规，
同一记录办理事项核对
-/
def check_7604100afbcc_17 : Rule :=
  ⟨"利用人防工程设置停车设施，应当", false, .actObserve, "人防工程管理的法律法规"⟩
theorem rule_7604100afbcc_17 (e : Evidence) :
    review check_7604100afbcc_17 e = .matched ↔ backed check_7604100afbcc_17 e :=
  matched_iff check_7604100afbcc_17 e
example : tests check_7604100afbcc_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第三十九条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_deea71102baa_39 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_deea71102baa_39 (e : Evidence) :
    review check_deea71102baa_39 e = .matched ↔ backed check_deea71102baa_39 e :=
  matched_iff check_deea71102baa_39 e
example : tests check_deea71102baa_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第三条（节选）　居家和社区养老服务应当遵循政府主导、家庭尽责、社会参与、保障基本、市场运作、适度普惠的原则，
同一记录办理事项核对
-/
def check_640fdb30557a_3 : Rule :=
  ⟨"居家和社区养老服务应当", false, .actFollow, "政府主导、家庭尽责、社会参与、保障基本、市场运作、适度普惠的原则"⟩
theorem rule_640fdb30557a_3 (e : Evidence) :
    review check_640fdb30557a_3 e = .matched ↔ backed check_640fdb30557a_3 e :=
  matched_iff check_640fdb30557a_3 e
example : tests check_640fdb30557a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第十二条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，开展党的活动，志愿服务组织应当提供必要条件。
同一记录办理事项核对
-/
def check_bac16612ad55_12 : Rule :=
  ⟨"在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，开展党的活动，志愿服务组织应当", false, .actSupply, "必要条件"⟩
theorem rule_bac16612ad55_12 (e : Evidence) :
    review check_bac16612ad55_12 e = .matched ↔ backed check_bac16612ad55_12 e :=
  matched_iff check_bac16612ad55_12 e
example : tests check_bac16612ad55_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十一条（节选）　赡（扶）养人应当履行对被赡（扶）养人经济上供（扶）养、生活上照料和精神上慰藉等义务。
同一记录办理事项核对
-/
def check_b547e52de0d2_21 : Rule :=
  ⟨"赡（扶）养人应当", false, .actFulfill, "对被赡（扶）养人经济上供（扶）养、生活上照料和精神上慰藉等义务"⟩
theorem rule_b547e52de0d2_21 (e : Evidence) :
    review check_b547e52de0d2_21 e = .matched ↔ backed check_b547e52de0d2_21 e :=
  matched_iff check_b547e52de0d2_21 e
example : tests check_b547e52de0d2_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当划定城市内涝点、山洪灾害易发区、地质灾害隐患点和存在致灾风险的河道、桥梁、水库、塘坝、低洼积水路段等重点区域，
同一记录办理事项核对
-/
def check_64e73dee8304_24 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actDemarcate, "城市内涝点、山洪灾害易发区、地质灾害隐患点和存在致灾风险的河道、桥梁、水库、塘坝、低洼积水路段等重点区域"⟩
theorem rule_64e73dee8304_24 (e : Evidence) :
    review check_64e73dee8304_24 e = .matched ↔ backed check_64e73dee8304_24 e :=
  matched_iff check_64e73dee8304_24 e
example : tests check_64e73dee8304_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
