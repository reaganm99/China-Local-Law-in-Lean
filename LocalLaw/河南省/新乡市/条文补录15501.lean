import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第四十四条（节选）　对违反本条例规定的公民、法人和其他组织给予行政处罚的，作出行政处罚的单位应当将有关信息记入公共信用信息系统平台。
明示条件分句·处罚条件及认定核对
-/
def check_c7acdcf67786_44 : Rule :=
  ⟨"对违反本条例规定的公民、法人和其他组织给予行政处罚的", "作出行政处罚的单位应当将有关信息记入公共信用信息系统平台", .impose⟩
theorem rule_c7acdcf67786_44 (e : Evidence) :
    inspectCase check_c7acdcf67786_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7acdcf67786_44.situation = .yes ∧ e.responseScope check_c7acdcf67786_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7acdcf67786_44.branch e = .yes ∧
    e.record check_c7acdcf67786_44.branch check_c7acdcf67786_44.response = .yes :=
  documented_iff check_c7acdcf67786_44 e
example : tests check_c7acdcf67786_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
