import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_7b9186209e1a_46 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_7b9186209e1a_46 (e : Evidence) :
    review check_7b9186209e1a_46 e = branch check_7b9186209e1a_46 ↔ matched check_7b9186209e1a_46 e :=
  branch_iff check_7b9186209e1a_46 e
example : tests check_7b9186209e1a_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，依照其规定执行。
另有规定援引核对
-/
def check_37668a2b39dc_36 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有法律责任规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_37668a2b39dc_36 (e : Evidence) :
    review check_37668a2b39dc_36 e = branch check_37668a2b39dc_36 ↔ matched check_37668a2b39dc_36 e :=
  branch_iff check_37668a2b39dc_36 e
example : tests check_37668a2b39dc_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
