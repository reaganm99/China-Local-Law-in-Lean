import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十一条（节选）　防火检查和巡查的情况应当作出记录，
同一记录办理事项核对
-/
def check_ca9dd422bfcd_31 : Rule :=
  ⟨"防火检查和巡查的情况应当", false, .actRender, "记录"⟩
theorem rule_ca9dd422bfcd_31 (e : Evidence) :
    review check_ca9dd422bfcd_31 e = .matched ↔ backed check_ca9dd422bfcd_31 e :=
  matched_iff check_ca9dd422bfcd_31 e
example : tests check_ca9dd422bfcd_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
