import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第四条（节选）　市人民代表大会及其常务委员会的立法应当遵循《中华人民共和国立法法》确立的基本原则，
同一记录办理事项核对
-/
def check_9585e9b28bbf_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会的立法应当", false, .actFollow, "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_9585e9b28bbf_4 (e : Evidence) :
    review check_9585e9b28bbf_4 e = .matched ↔ backed check_9585e9b28bbf_4 e :=
  matched_iff check_9585e9b28bbf_4 e
example : tests check_9585e9b28bbf_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处应当组织开展村庄整治，
同一记录办理事项核对
-/
def check_2d4b794c1475_36 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当", false, .actOrganizeWork, "村庄整治"⟩
theorem rule_2d4b794c1475_36 (e : Evidence) :
    review check_2d4b794c1475_36 e = .matched ↔ backed check_2d4b794c1475_36 e :=
  matched_iff check_2d4b794c1475_36 e
example : tests check_2d4b794c1475_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第二十一条（节选）　森林防火指挥机构和自然保护区、森林公园、国有林场等管理机构，应当配备森林防火专用车辆和专用应急通讯设备。
同一记录办理事项核对
-/
def check_0fb1064fbee3_21 : Rule :=
  ⟨"森林防火指挥机构和自然保护区、森林公园、国有林场等管理机构，应当", false, .actEquip, "森林防火专用车辆和专用应急通讯设备"⟩
theorem rule_0fb1064fbee3_21 (e : Evidence) :
    review check_0fb1064fbee3_21 e = .matched ↔ backed check_0fb1064fbee3_21 e :=
  matched_iff check_0fb1064fbee3_21 e
example : tests check_0fb1064fbee3_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
