import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第三十四条（节选）　对违反本条例规定的行为，由城市管理部门予以处罚。
处罚条件及认定核对
-/
def check_2d6f0502d85c_34 : Rule :=
  ⟨"对违反本条例规定的行为", "由城市管理部门予以处罚", .impose⟩
theorem rule_2d6f0502d85c_34 (e : Evidence) :
    inspectCase check_2d6f0502d85c_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d6f0502d85c_34.situation = .yes ∧ e.responseScope check_2d6f0502d85c_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d6f0502d85c_34.branch e = .yes ∧
    e.record check_2d6f0502d85c_34.branch check_2d6f0502d85c_34.response = .yes :=
  documented_iff check_2d6f0502d85c_34 e
example : tests check_2d6f0502d85c_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
