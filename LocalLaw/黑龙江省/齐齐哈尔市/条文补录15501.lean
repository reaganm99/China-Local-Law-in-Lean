import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第三十条（节选）　违反本条例规定，涉及到公安、城市管理、市场监督管理、发展改革、生态环境等部门处罚权限的，由其依照相关法律、法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e06515dc428c_30 : Rule :=
  ⟨"违反本条例规定，涉及到公安、城市管理、市场监督管理、发展改革、生态环境等部门处罚权限的", "由其依照相关法律、法规予以处罚", .impose⟩
theorem rule_e06515dc428c_30 (e : Evidence) :
    inspectCase check_e06515dc428c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e06515dc428c_30.situation = .yes ∧ e.responseScope check_e06515dc428c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e06515dc428c_30.branch e = .yes ∧
    e.record check_e06515dc428c_30.branch check_e06515dc428c_30.response = .yes :=
  documented_iff check_e06515dc428c_30 e
example : tests check_e06515dc428c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
