import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第四十六条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_6debdb6cee23_46 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_6debdb6cee23_46 (e : Evidence) :
    review check_6debdb6cee23_46 e = .matched ↔ backed check_6debdb6cee23_46 e :=
  matched_iff check_6debdb6cee23_46 e
example : tests check_6debdb6cee23_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第六十四条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_6debdb6cee23_64 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_6debdb6cee23_64 (e : Evidence) :
    review check_6debdb6cee23_64 e = .matched ↔ backed check_6debdb6cee23_64 e :=
  matched_iff check_6debdb6cee23_64 e
example : tests check_6debdb6cee23_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第十一条（节选）　编制机动车停车设施专项规划应当遵循以建筑物配建停车场为主、城镇公共停车场为辅、道路临时停车泊位为补充的原则，
同一记录办理事项核对
-/
def check_2cebf5a3fb07_11 : Rule :=
  ⟨"编制机动车停车设施专项规划应当", false, .actFollow, "以建筑物配建停车场为主、城镇公共停车场为辅、道路临时停车泊位为补充的原则"⟩
theorem rule_2cebf5a3fb07_11 (e : Evidence) :
    review check_2cebf5a3fb07_11 e = .matched ↔ backed check_2cebf5a3fb07_11 e :=
  matched_iff check_2cebf5a3fb07_11 e
example : tests check_2cebf5a3fb07_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
