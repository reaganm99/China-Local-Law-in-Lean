import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十五条（节选）　居家养老服务用房用于设置老年人食堂，从事餐饮服务的，不得设置在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内。
条件与规范方向核对
-/
def check_e7d352b9b692_15 : Rule :=
  ⟨"居家养老服务用房用于设置老年人食堂，从事餐饮服务", .condition, "", .ban, "设置在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内"⟩
theorem rule_e7d352b9b692_15 (e : Evidence) :
    (review check_e7d352b9b692_15 e = .missing ∨ review check_e7d352b9b692_15 e = .prohibited) ↔
    conflict check_e7d352b9b692_15 e := conflict_iff check_e7d352b9b692_15 e
example : tests check_e7d352b9b692_15 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
