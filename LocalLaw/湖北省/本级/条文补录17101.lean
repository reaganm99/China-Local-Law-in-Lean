import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四十四条（节选）　依照《土地管理法》第七十三条的规定处以罚款的，罚款额为非法所得的5％以上50％以下。
明列前提下的处罚条件及认定核对
-/
def check_4631bcea6ac5_44 : Rule :=
  ⟨"依照《土地管理法》第七十三条的规定处以罚款的", "罚款额为非法所得的5％以上50％以下", .impose⟩
theorem rule_4631bcea6ac5_44 (e : Evidence) :
    inspectCase check_4631bcea6ac5_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4631bcea6ac5_44.situation = .yes ∧ e.responseScope check_4631bcea6ac5_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4631bcea6ac5_44.branch e = .yes ∧
    e.record check_4631bcea6ac5_44.branch check_4631bcea6ac5_44.response = .yes :=
  documented_iff check_4631bcea6ac5_44 e
example : tests check_4631bcea6ac5_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四十五条（节选）　依照《土地管理法》第七十四条的规定处以罚款的，罚款额为耕地开垦费的1倍以上2倍以下。
明列前提下的处罚条件及认定核对
-/
def check_4631bcea6ac5_45 : Rule :=
  ⟨"依照《土地管理法》第七十四条的规定处以罚款的", "罚款额为耕地开垦费的1倍以上2倍以下", .impose⟩
theorem rule_4631bcea6ac5_45 (e : Evidence) :
    inspectCase check_4631bcea6ac5_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4631bcea6ac5_45.situation = .yes ∧ e.responseScope check_4631bcea6ac5_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4631bcea6ac5_45.branch e = .yes ∧
    e.record check_4631bcea6ac5_45.branch check_4631bcea6ac5_45.response = .yes :=
  documented_iff check_4631bcea6ac5_45 e
example : tests check_4631bcea6ac5_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四十六条（节选）　依照《土地管理法》第七十六条的规定处以罚款的，罚款额为非法占用土地每平方米5元以上30元以下。
明列前提下的处罚条件及认定核对
-/
def check_4631bcea6ac5_46 : Rule :=
  ⟨"依照《土地管理法》第七十六条的规定处以罚款的", "罚款额为非法占用土地每平方米5元以上30元以下", .impose⟩
theorem rule_4631bcea6ac5_46 (e : Evidence) :
    inspectCase check_4631bcea6ac5_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4631bcea6ac5_46.situation = .yes ∧ e.responseScope check_4631bcea6ac5_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4631bcea6ac5_46.branch e = .yes ∧
    e.record check_4631bcea6ac5_46.branch check_4631bcea6ac5_46.response = .yes :=
  documented_iff check_4631bcea6ac5_46 e
example : tests check_4631bcea6ac5_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第二十二条（节选）　授意、指使、强令会计机构、会计人员及其他人员伪造、变造会计凭证、会计账簿，编制虚假财务报告或者隐匿、故意销毁依法应当保存的会计凭证、会计账簿、财务会计报告，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_b2205d435db5_22 : Rule :=
  ⟨"授意、指使、强令会计机构、会计人员及其他人员伪造、变造会计凭证、会计账簿，编制虚假财务报告或者隐匿、故意销毁依法应当保存的会计凭证、会计账簿、财务会计报告，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b2205d435db5_22 (e : Evidence) :
    inspectCase check_b2205d435db5_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2205d435db5_22.situation = .yes ∧ e.responseScope check_b2205d435db5_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2205d435db5_22.branch e = .yes ∧
    e.record check_b2205d435db5_22.branch check_b2205d435db5_22.response = .yes :=
  documented_iff check_b2205d435db5_22 e
example : tests check_b2205d435db5_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
