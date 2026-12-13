import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第二十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_572b128e372c_23 : Rule :=
  ⟨"违反本条例规定，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_572b128e372c_23 (e : Evidence) :
    inspectCase check_572b128e372c_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_572b128e372c_23.situation = .yes ∧ e.responseScope check_572b128e372c_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_572b128e372c_23.branch e = .yes ∧
    e.record check_572b128e372c_23.branch check_572b128e372c_23.response = .yes :=
  documented_iff check_572b128e372c_23 e
example : tests check_572b128e372c_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
