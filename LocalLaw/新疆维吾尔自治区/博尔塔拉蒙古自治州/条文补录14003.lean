import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十五条（节选）　根据需要，可以召开联组会议。
同一记录可选事项核对
-/
def check_f49b044c4245_15 : Rule :=
  ⟨"根据需要，可以", true, .actConvene, "联组会议"⟩
theorem rule_f49b044c4245_15 (e : Evidence) :
    review check_f49b044c4245_15 e = .matched ↔ backed check_f49b044c4245_15 e :=
  matched_iff check_f49b044c4245_15 e
example : tests check_f49b044c4245_15 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
