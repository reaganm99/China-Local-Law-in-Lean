import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第二条（节选）　法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_65ffe5cd980a_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_65ffe5cd980a_2 (e : Evidence) :
    review check_65ffe5cd980a_2 e = branch check_65ffe5cd980a_2 ↔ matched check_65ffe5cd980a_2 e :=
  branch_iff check_65ffe5cd980a_2 e
example : tests check_65ffe5cd980a_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第三十八条（节选）　有关法律、法规对行政处罚的决定机关另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_65ffe5cd980a_38 : Rule :=
  ⟨"", "有关法律、法规对行政处罚的决定机关另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_65ffe5cd980a_38 (e : Evidence) :
    review check_65ffe5cd980a_38 e = branch check_65ffe5cd980a_38 ↔ matched check_65ffe5cd980a_38 e :=
  branch_iff check_65ffe5cd980a_38 e
example : tests check_65ffe5cd980a_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第五十一条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_8e4aec44149c_51 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_8e4aec44149c_51 (e : Evidence) :
    review check_8e4aec44149c_51 e = branch check_8e4aec44149c_51 ↔ matched check_8e4aec44149c_51 e :=
  branch_iff check_8e4aec44149c_51 e
example : tests check_8e4aec44149c_51 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
