import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第三十七条（节选）　违反本条例第十条第三项规定，驾驶机动车不礼让行人的，由公安机关处警告或者一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_33408a3b4faf_37 : Rule :=
  ⟨"违反本条例第十条第三项规定，驾驶机动车不礼让行人的", "由公安机关处警告或者一百元罚款", .impose⟩
theorem rule_33408a3b4faf_37 (e : Evidence) :
    inspectCase check_33408a3b4faf_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_33408a3b4faf_37.situation = .yes ∧ e.responseScope check_33408a3b4faf_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_33408a3b4faf_37.branch e = .yes ∧
    e.record check_33408a3b4faf_37.branch check_33408a3b4faf_37.response = .yes :=
  documented_iff check_33408a3b4faf_37 e
example : tests check_33408a3b4faf_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第三十六条（节选）　违反本条例第十四条规定，驾驶未经登记的电动自行车上道路行驶的，由公安机关交通管理部门责令限期补办，处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_fb02ac69ccf7_36 : Rule :=
  ⟨"违反本条例第十四条规定，驾驶未经登记的电动自行车上道路行驶的", "由公安机关交通管理部门责令限期补办，处警告或者五十元罚款", .impose⟩
theorem rule_fb02ac69ccf7_36 (e : Evidence) :
    inspectCase check_fb02ac69ccf7_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb02ac69ccf7_36.situation = .yes ∧ e.responseScope check_fb02ac69ccf7_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb02ac69ccf7_36.branch e = .yes ∧
    e.record check_fb02ac69ccf7_36.branch check_fb02ac69ccf7_36.response = .yes :=
  documented_iff check_fb02ac69ccf7_36 e
example : tests check_fb02ac69ccf7_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
