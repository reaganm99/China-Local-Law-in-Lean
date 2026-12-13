import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第五十条（节选）　被监督检查的单位和个人应当接受依法实施的监督检查，
同一记录办理事项核对
-/
def check_b5f79c8eeb78_50 : Rule :=
  ⟨"被监督检查的单位和个人应当", false, .actUndergo, "依法实施的监督检查"⟩
theorem rule_b5f79c8eeb78_50 (e : Evidence) :
    review check_b5f79c8eeb78_50 e = .matched ↔ backed check_b5f79c8eeb78_50 e :=
  matched_iff check_b5f79c8eeb78_50 e
example : tests check_b5f79c8eeb78_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
