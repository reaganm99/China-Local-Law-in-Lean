import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第二十二条（节选）　自治州人民政府有关工作部门负责起草的法规草案稿，在报自治州司法行政主管部门审查前，应当征求省政府有关行政主管部门的意见，
同一记录办理事项核对
-/
def check_e170ceb835b4_22 : Rule :=
  ⟨"自治州人民政府有关工作部门负责起草的法规草案稿，在报自治州司法行政主管部门审查前，应当", false, .actSeek, "省政府有关行政主管部门的意见"⟩
theorem rule_e170ceb835b4_22 (e : Evidence) :
    review check_e170ceb835b4_22 e = .matched ↔ backed check_e170ceb835b4_22 e :=
  matched_iff check_e170ceb835b4_22 e
example : tests check_e170ceb835b4_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
