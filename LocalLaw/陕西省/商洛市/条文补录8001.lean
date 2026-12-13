import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第八十四条（节选）　违反本条例规定的其他行为，法律法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_fce4f4cb8ec2_84 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_fce4f4cb8ec2_84 (e : Evidence) :
    review check_fce4f4cb8ec2_84 e = branch check_fce4f4cb8ec2_84 ↔ matched check_fce4f4cb8ec2_84 e :=
  branch_iff check_fce4f4cb8ec2_84 e
example : tests check_fce4f4cb8ec2_84 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第十七条（节选）　引入社会资本建设运营的城市排水设施在项目特许经营期满或者项目终止后，应当参照本条例规定办理资产移交手续，合同双方另有约定的除外。
另有约定例外核对
-/
def check_25738959af5e_17 : Rule :=
  ⟨"引入社会资本建设运营的城市排水设施在项目特许经营期满或者项目终止后，应当参照本条例规定办理资产移交手续，", "合同双方另有约定", "的除外", .agreement, [], false⟩
theorem rule_25738959af5e_17 (e : Evidence) :
    review check_25738959af5e_17 e = branch check_25738959af5e_17 ↔ matched check_25738959af5e_17 e :=
  branch_iff check_25738959af5e_17 e
example : tests check_25738959af5e_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
