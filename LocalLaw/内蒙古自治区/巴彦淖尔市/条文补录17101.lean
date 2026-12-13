import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第二十条（节选）　违反本条例第九条第一款规定，未经登记、年检饲养犬只的，由公安机关责令限期登记、年检；
明列前提下的责令事项及前提核对
-/
def check_dd0c30e2b8cb_20 : Rule :=
  ⟨"违反本条例第九条第一款规定，未经登记、年检饲养犬只的", "由公安机关责令限期登记、年检", .rectify⟩
theorem rule_dd0c30e2b8cb_20 (e : Evidence) :
    inspectCase check_dd0c30e2b8cb_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd0c30e2b8cb_20.situation = .yes ∧ e.responseScope check_dd0c30e2b8cb_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd0c30e2b8cb_20.branch e = .yes ∧
    e.record check_dd0c30e2b8cb_20.branch check_dd0c30e2b8cb_20.response = .yes :=
  documented_iff check_dd0c30e2b8cb_20 e
example : tests check_dd0c30e2b8cb_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
