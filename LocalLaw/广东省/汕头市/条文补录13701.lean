import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第二十一条（节选）　逾期不办理批准手续的，按违法挖掘城市道路处理。
处理依据转引核对
-/
def check_cd6c3d1270a5_21 : Rule :=
  ⟨"逾期不办理批准手续的", "按违法挖掘城市道路处理", .refer⟩
theorem rule_cd6c3d1270a5_21 (e : Evidence) :
    inspectCase check_cd6c3d1270a5_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd6c3d1270a5_21.situation = .yes ∧ e.responseScope check_cd6c3d1270a5_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd6c3d1270a5_21.branch e = .yes ∧
    e.record check_cd6c3d1270a5_21.branch check_cd6c3d1270a5_21.response = .yes :=
  documented_iff check_cd6c3d1270a5_21 e
example : tests check_cd6c3d1270a5_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
