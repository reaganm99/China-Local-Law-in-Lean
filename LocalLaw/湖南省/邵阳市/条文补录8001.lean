import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第十八条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_d61771679628_18 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_d61771679628_18 (e : Evidence) :
    review check_d61771679628_18 e = branch check_d61771679628_18 ↔ matched check_d61771679628_18 e :=
  branch_iff check_d61771679628_18 e
example : tests check_d61771679628_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第三十四条（节选）　街道办事处所辖城镇规划区以外区域内的村庄规划和村民建房活动，由街道办事处参照本条例对乡镇人民政府的规定，履行相关职责，法律法规另有规定的除外。
另有规定例外核对
-/
def check_d61771679628_34 : Rule :=
  ⟨"街道办事处所辖城镇规划区以外区域内的村庄规划和村民建房活动，由街道办事处参照本条例对乡镇人民政府的规定，履行相关职责，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_d61771679628_34 (e : Evidence) :
    review check_d61771679628_34 e = branch check_d61771679628_34 ↔ matched check_d61771679628_34 e :=
  branch_iff check_d61771679628_34 e
example : tests check_d61771679628_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
