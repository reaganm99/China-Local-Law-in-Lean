import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第二十六条（节选）　有条件的可以提供临时寄存犬只设施。
同一记录可选事项核对
-/
def check_c6901a439bd2_26 : Rule :=
  ⟨"有条件的可以", true, .actSupply, "临时寄存犬只设施"⟩
theorem rule_c6901a439bd2_26 (e : Evidence) :
    review check_c6901a439bd2_26 e = .matched ↔ backed check_c6901a439bd2_26 e :=
  matched_iff check_c6901a439bd2_26 e
example : tests check_c6901a439bd2_26 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
