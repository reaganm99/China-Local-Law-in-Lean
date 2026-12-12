import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第五十七条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_a86f31bf00d7_57 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_a86f31bf00d7_57 (e : Evidence) :
    review check_a86f31bf00d7_57 e = .matched ↔ backed check_a86f31bf00d7_57 e :=
  matched_iff check_a86f31bf00d7_57 e
example : tests check_a86f31bf00d7_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_5e4999fb96d6_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_5e4999fb96d6_3 (e : Evidence) :
    review check_5e4999fb96d6_3 e = .matched ↔ backed check_5e4999fb96d6_3 e :=
  matched_iff check_5e4999fb96d6_3 e
example : tests check_5e4999fb96d6_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第二十五条（节选）　集中式供水设施（含二次供水设施）竣工后，建设单位应当组织水行政、住房和城乡建设、卫生计生等职能部门联合验收，
同一记录办理事项核对
-/
def check_6d672fd32cbf_25 : Rule :=
  ⟨"集中式供水设施（含二次供水设施）竣工后，建设单位应当", false, .actOrganize, "水行政、住房和城乡建设、卫生计生等职能部门联合验收"⟩
theorem rule_6d672fd32cbf_25 (e : Evidence) :
    review check_6d672fd32cbf_25 e = .matched ↔ backed check_6d672fd32cbf_25 e :=
  matched_iff check_6d672fd32cbf_25 e
example : tests check_6d672fd32cbf_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
