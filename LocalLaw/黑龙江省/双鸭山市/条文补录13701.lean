import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第二十五条（节选）　对在人行道上违反本条例第二十二条第一项至第五项规定的行为，由城市管理综合执法部门依照本条例第二十四条规定处罚。
处罚条件及认定核对
-/
def check_f8e95ad0b481_25 : Rule :=
  ⟨"对在人行道上违反本条例第二十二条第一项至第五项规定的行为", "由城市管理综合执法部门依照本条例第二十四条规定处罚", .impose⟩
theorem rule_f8e95ad0b481_25 (e : Evidence) :
    inspectCase check_f8e95ad0b481_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8e95ad0b481_25.situation = .yes ∧ e.responseScope check_f8e95ad0b481_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8e95ad0b481_25.branch e = .yes ∧
    e.record check_f8e95ad0b481_25.branch check_f8e95ad0b481_25.response = .yes :=
  documented_iff check_f8e95ad0b481_25 e
example : tests check_f8e95ad0b481_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
