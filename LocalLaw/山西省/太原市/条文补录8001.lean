import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第五条（节选）　但是法律另有规定的除外。
另有规定例外核对
-/
def check_946038493011_5 : Rule :=
  ⟨"但是", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_946038493011_5 (e : Evidence) :
    review check_946038493011_5 e = branch check_946038493011_5 ↔ matched check_946038493011_5 e :=
  branch_iff check_946038493011_5 e
example : tests check_946038493011_5 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二条（节选）　法律法规对农村自建房另有规定的，从其规定。
另有规定援引核对
-/
def check_76cfd516c917_2 : Rule :=
  ⟨"", "法律法规对农村自建房另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_76cfd516c917_2 (e : Evidence) :
    review check_76cfd516c917_2 e = branch check_76cfd516c917_2 ↔ matched check_76cfd516c917_2 e :=
  branch_iff check_76cfd516c917_2 e
example : tests check_76cfd516c917_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第六十一条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_76cfd516c917_61 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_76cfd516c917_61 (e : Evidence) :
    review check_76cfd516c917_61 e = branch check_76cfd516c917_61 ↔ matched check_76cfd516c917_61 e :=
  branch_iff check_76cfd516c917_61 e
example : tests check_76cfd516c917_61 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
