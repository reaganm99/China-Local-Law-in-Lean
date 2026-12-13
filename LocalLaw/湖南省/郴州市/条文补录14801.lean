import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第十六条（节选）　第一款规定以外的其他场所，管理者或者经营者可以设置明显标识，
同一记录可选事项核对
-/
def check_72061826798d_16 : Rule :=
  ⟨"第一款规定以外的其他场所，管理者或者经营者可以", true, .actSetUp, "明显标识"⟩
theorem rule_72061826798d_16 (e : Evidence) :
    review check_72061826798d_16 e = .matched ↔ backed check_72061826798d_16 e :=
  matched_iff check_72061826798d_16 e
example : tests check_72061826798d_16 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
