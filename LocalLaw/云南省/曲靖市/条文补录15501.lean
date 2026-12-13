import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第三十条（节选）　违反本条例第十九条第七项规定的，由公安机关交通管理部门处50元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d9f392250866_30 : Rule :=
  ⟨"违反本条例第十九条第七项规定的", "由公安机关交通管理部门处50元罚款", .impose⟩
theorem rule_d9f392250866_30 (e : Evidence) :
    inspectCase check_d9f392250866_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9f392250866_30.situation = .yes ∧ e.responseScope check_d9f392250866_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9f392250866_30.branch e = .yes ∧
    e.record check_d9f392250866_30.branch check_d9f392250866_30.response = .yes :=
  documented_iff check_d9f392250866_30 e
example : tests check_d9f392250866_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
