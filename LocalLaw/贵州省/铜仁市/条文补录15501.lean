import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第二十四条（节选）　不按照交通标志、交通标线通行的，处以警告；
明示条件分句·处罚条件及认定核对
-/
def check_a1ac5bac45f4_24 : Rule :=
  ⟨"不按照交通标志、交通标线通行的", "处以警告", .impose⟩
theorem rule_a1ac5bac45f4_24 (e : Evidence) :
    inspectCase check_a1ac5bac45f4_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1ac5bac45f4_24.situation = .yes ∧ e.responseScope check_a1ac5bac45f4_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1ac5bac45f4_24.branch e = .yes ∧
    e.record check_a1ac5bac45f4_24.branch check_a1ac5bac45f4_24.response = .yes :=
  documented_iff check_a1ac5bac45f4_24 e
example : tests check_a1ac5bac45f4_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
