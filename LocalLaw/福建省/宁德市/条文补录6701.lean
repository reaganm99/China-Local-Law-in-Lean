import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十一条（节选）　使用空调器、冷却塔、水泵、油烟净化器、风机、发电机、变压器、锅炉、装卸设备等可能产生社会生活噪声污染的设备、设施的企业事业单位和其他经营管理者等，应当采取优化布局、集中排放等措施，
同一记录办理事项核对
-/
def check_b1ed619d3fc4_21 : Rule :=
  ⟨"使用空调器、冷却塔、水泵、油烟净化器、风机、发电机、变压器、锅炉、装卸设备等可能产生社会生活噪声污染的设备、设施的企业事业单位和其他经营管理者等，应当", false, .actTake, "优化布局、集中排放等措施"⟩
theorem rule_b1ed619d3fc4_21 (e : Evidence) :
    review check_b1ed619d3fc4_21 e = .matched ↔ backed check_b1ed619d3fc4_21 e :=
  matched_iff check_b1ed619d3fc4_21 e
example : tests check_b1ed619d3fc4_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第四十一条（节选）　城市管理主管部门以及相关执法部门应当建立市容和环境卫生投诉、举报受理制度，
同一记录办理事项核对
-/
def check_1afae8ff2aa6_41 : Rule :=
  ⟨"城市管理主管部门以及相关执法部门应当", false, .actBuild, "市容和环境卫生投诉、举报受理制度"⟩
theorem rule_1afae8ff2aa6_41 (e : Evidence) :
    review check_1afae8ff2aa6_41 e = .matched ↔ backed check_1afae8ff2aa6_41 e :=
  matched_iff check_1afae8ff2aa6_41 e
example : tests check_1afae8ff2aa6_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
