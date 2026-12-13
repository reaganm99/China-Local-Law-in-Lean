import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第十八条（节选）　除国家另有规定外，任何单位和个人不得减、缓、免缴水资源费。
另有规定例外核对
-/
def check_a63113e4cea6_18 : Rule :=
  ⟨"除", "国家另有规定", "外，任何单位和个人不得减、缓、免缴水资源费", .state, [], false⟩
theorem rule_a63113e4cea6_18 (e : Evidence) :
    review check_a63113e4cea6_18 e = branch check_a63113e4cea6_18 ↔ matched check_a63113e4cea6_18 e :=
  branch_iff check_a63113e4cea6_18 e
example : tests check_a63113e4cea6_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
