import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第四条（节选）　市人民代表大会及其常务委员会立法应当遵循《中华人民共和国立法法》确立的基本原则，
同一记录办理事项核对
-/
def check_d7c735d0cee7_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会立法应当", false, .actFollow, "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_d7c735d0cee7_4 (e : Evidence) :
    review check_d7c735d0cee7_4 e = .matched ↔ backed check_d7c735d0cee7_4 e :=
  matched_iff check_d7c735d0cee7_4 e
example : tests check_d7c735d0cee7_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十五条（节选）　市、县（区）人民政府或者有关部门应当组织制定市民公约，
同一记录办理事项核对
-/
def check_0e8aec98c0c4_25 : Rule :=
  ⟨"市、县（区）人民政府或者有关部门应当", false, .actOrganize, "制定市民公约"⟩
theorem rule_0e8aec98c0c4_25 (e : Evidence) :
    review check_0e8aec98c0c4_25 e = .matched ↔ backed check_0e8aec98c0c4_25 e :=
  matched_iff check_0e8aec98c0c4_25 e
example : tests check_0e8aec98c0c4_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第三十四条（节选）　新闻媒体应当设立不文明行为曝光平台，
同一记录办理事项核对
-/
def check_0e8aec98c0c4_34 : Rule :=
  ⟨"新闻媒体应当", false, .actCreate, "不文明行为曝光平台"⟩
theorem rule_0e8aec98c0c4_34 (e : Evidence) :
    review check_0e8aec98c0c4_34 e = .matched ↔ backed check_0e8aec98c0c4_34 e :=
  matched_iff check_0e8aec98c0c4_34 e
example : tests check_0e8aec98c0c4_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十五条（节选）　业主、物业使用人对物业的使用和维护，应当遵守法律、法规以及管理规约。
同一记录办理事项核对
-/
def check_445492ab2ce7_35 : Rule :=
  ⟨"业主、物业使用人对物业的使用和维护，应当", false, .actObserve, "法律、法规以及管理规约"⟩
theorem rule_445492ab2ce7_35 (e : Evidence) :
    review check_445492ab2ce7_35 e = .matched ↔ backed check_445492ab2ce7_35 e :=
  matched_iff check_445492ab2ce7_35 e
example : tests check_445492ab2ce7_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
