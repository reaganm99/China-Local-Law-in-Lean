import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第三条（节选）　禁止吸烟的公共场所的管理单位，有条件的可以设立吸烟室（区）。
同一记录可选事项核对
-/
def check_b2e6a5198328_3 : Rule :=
  ⟨"禁止吸烟的公共场所的管理单位，有条件的可以", true, .actCreate, "吸烟室（区）"⟩
theorem rule_b2e6a5198328_3 (e : Evidence) :
    review check_b2e6a5198328_3 e = .matched ↔ backed check_b2e6a5198328_3 e :=
  matched_iff check_b2e6a5198328_3 e
example : tests check_b2e6a5198328_3 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
