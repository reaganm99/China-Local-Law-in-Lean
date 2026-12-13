import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第三十二条（节选）　法律、法规对红色遗址遗迹中涉及文物、历史建筑和烈士纪念设施的保护已有规定的，从其规定。
另有规定援引核对
-/
def check_810167d00c5b_32 : Rule :=
  ⟨"", "法律、法规对红色遗址遗迹中涉及文物、历史建筑和烈士纪念设施的保护已有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_810167d00c5b_32 (e : Evidence) :
    review check_810167d00c5b_32 e = branch check_810167d00c5b_32 ↔ matched check_810167d00c5b_32 e :=
  branch_iff check_810167d00c5b_32 e
example : tests check_810167d00c5b_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
