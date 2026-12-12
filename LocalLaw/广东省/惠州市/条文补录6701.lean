import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二十四条（节选）　城乡规划主管部门在作出规划许可前，应当征求文物等相关主管部门书面意见和公众意见，
同一记录办理事项核对
-/
def check_635bac02ae35_24 : Rule :=
  ⟨"城乡规划主管部门在作出规划许可前，应当", false, .actSeek, "文物等相关主管部门书面意见和公众意见"⟩
theorem rule_635bac02ae35_24 (e : Evidence) :
    review check_635bac02ae35_24 e = .matched ↔ backed check_635bac02ae35_24 e :=
  matched_iff check_635bac02ae35_24 e
example : tests check_635bac02ae35_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
