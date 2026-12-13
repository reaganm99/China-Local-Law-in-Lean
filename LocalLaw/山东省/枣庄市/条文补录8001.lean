import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第七条（节选）　国家和省对企业投资项目核准、备案另有规定的，从其规定。
另有规定援引核对
-/
def check_0d83127593f6_7 : Rule :=
  ⟨"", "国家和省对企业投资项目核准、备案另有规定", "的，从其规定", .stateProvince, [], true⟩
theorem rule_0d83127593f6_7 (e : Evidence) :
    review check_0d83127593f6_7 e = branch check_0d83127593f6_7 ↔ matched check_0d83127593f6_7 e :=
  branch_iff check_0d83127593f6_7 e
example : tests check_0d83127593f6_7 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第九条（节选）　有关部门、单位应当依托已划分的网格开展工作，不得另行划分网格，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_6cfade724379_9 : Rule :=
  ⟨"有关部门、单位应当依托已划分的网格开展工作，不得另行划分网格，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_6cfade724379_9 (e : Evidence) :
    review check_6cfade724379_9 e = branch check_6cfade724379_9 ↔ matched check_6cfade724379_9 e :=
  branch_iff check_6cfade724379_9 e
example : tests check_6cfade724379_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
