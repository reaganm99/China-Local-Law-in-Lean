import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_b7eb3b047e78_48 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b7eb3b047e78_48 (e : Evidence) :
    review check_b7eb3b047e78_48 e = branch check_b7eb3b047e78_48 ↔ matched check_b7eb3b047e78_48 e :=
  branch_iff check_b7eb3b047e78_48 e
example : tests check_b7eb3b047e78_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
