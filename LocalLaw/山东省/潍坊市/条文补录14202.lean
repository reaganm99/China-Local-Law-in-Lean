import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三十二条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
处理依据转引核对
-/
def check_fd39b590c43e_32 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .refer⟩
theorem rule_fd39b590c43e_32 (e : Evidence) :
    inspectCase check_fd39b590c43e_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd39b590c43e_32.situation = .yes ∧ e.responseScope check_fd39b590c43e_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd39b590c43e_32.branch e = .yes ∧
    e.record check_fd39b590c43e_32.branch check_fd39b590c43e_32.response = .yes :=
  documented_iff check_fd39b590c43e_32 e
example : tests check_fd39b590c43e_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
