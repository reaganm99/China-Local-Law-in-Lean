import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第二条（节选）　公路（含高速公路）建筑控制区、铁路安全保护区以及河道管理范围内的户外广告设施和招牌设置及其监督管理，法律法规另有规定的，从其规定。
另有规定援引核对
-/
def check_67704c2485db_2 : Rule :=
  ⟨"公路（含高速公路）建筑控制区、铁路安全保护区以及河道管理范围内的户外广告设施和招牌设置及其监督管理，", "法律法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_67704c2485db_2 (e : Evidence) :
    review check_67704c2485db_2 e = branch check_67704c2485db_2 ↔ matched check_67704c2485db_2 e :=
  branch_iff check_67704c2485db_2 e
example : tests check_67704c2485db_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
