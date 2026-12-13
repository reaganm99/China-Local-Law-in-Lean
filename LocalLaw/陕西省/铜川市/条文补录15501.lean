import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第二十九条（节选）　违反本条例第二十三条规定，二次供水设施运行维护管理单位隐瞒、缓报、谎报水质突发事件的，由城市供水主管部门予以警告，并处以三万元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_08fe3243240e_29 : Rule :=
  ⟨"违反本条例第二十三条规定，二次供水设施运行维护管理单位隐瞒、缓报、谎报水质突发事件的", "由城市供水主管部门予以警告，并处以三万元的罚款", .impose⟩
theorem rule_08fe3243240e_29 (e : Evidence) :
    inspectCase check_08fe3243240e_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08fe3243240e_29.situation = .yes ∧ e.responseScope check_08fe3243240e_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08fe3243240e_29.branch e = .yes ∧
    e.record check_08fe3243240e_29.branch check_08fe3243240e_29.response = .yes :=
  documented_iff check_08fe3243240e_29 e
example : tests check_08fe3243240e_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
