import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第四十八条（节选）　违反本条例第十五条第三款规定，故意损毁公厕设备和设施，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理。
明示条件分句·处罚条件及认定核对
-/
def check_574d7433afa3_48 : Rule :=
  ⟨"违反本条例第十五条第三款规定，故意损毁公厕设备和设施，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定处理", .impose⟩
theorem rule_574d7433afa3_48 (e : Evidence) :
    inspectCase check_574d7433afa3_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_574d7433afa3_48.situation = .yes ∧ e.responseScope check_574d7433afa3_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_574d7433afa3_48.branch e = .yes ∧
    e.record check_574d7433afa3_48.branch check_574d7433afa3_48.response = .yes :=
  documented_iff check_574d7433afa3_48 e
example : tests check_574d7433afa3_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第五十条（节选）　违反本条例第十九条第二项、第三项规定的，由公安机关依照《中华人民共和国消防法》、《中华人民共和国道路交通安全法》等法律法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_574d7433afa3_50 : Rule :=
  ⟨"违反本条例第十九条第二项、第三项规定的", "由公安机关依照《中华人民共和国消防法》、《中华人民共和国道路交通安全法》等法律法规的规定处理", .refer⟩
theorem rule_574d7433afa3_50 (e : Evidence) :
    inspectCase check_574d7433afa3_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_574d7433afa3_50.situation = .yes ∧ e.responseScope check_574d7433afa3_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_574d7433afa3_50.branch e = .yes ∧
    e.record check_574d7433afa3_50.branch check_574d7433afa3_50.response = .yes :=
  documented_iff check_574d7433afa3_50 e
example : tests check_574d7433afa3_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第四十条（节选）　违反本条例第三十条规定，帮助游客逃票，以强行拦车、驾车尾随、拉客等方式强制游客消费的，由公安部门依法处罚；
明示条件分句·处罚条件及认定核对
-/
def check_1477b432ceba_40 : Rule :=
  ⟨"违反本条例第三十条规定，帮助游客逃票，以强行拦车、驾车尾随、拉客等方式强制游客消费的", "由公安部门依法处罚", .impose⟩
theorem rule_1477b432ceba_40 (e : Evidence) :
    inspectCase check_1477b432ceba_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1477b432ceba_40.situation = .yes ∧ e.responseScope check_1477b432ceba_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1477b432ceba_40.branch e = .yes ∧
    e.record check_1477b432ceba_40.branch check_1477b432ceba_40.response = .yes :=
  documented_iff check_1477b432ceba_40 e
example : tests check_1477b432ceba_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第二十六条（节选）　违反本条例第十六条第二款规定，经监督抽测不合格的机动车，未按要求改正又上道路行驶的，由公安机关交通管理部门对机动车所有人或使用人处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_610e69c3c7a6_26 : Rule :=
  ⟨"违反本条例第十六条第二款规定，经监督抽测不合格的机动车，未按要求改正又上道路行驶的", "由公安机关交通管理部门对机动车所有人或使用人处二百元罚款", .impose⟩
theorem rule_610e69c3c7a6_26 (e : Evidence) :
    inspectCase check_610e69c3c7a6_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_610e69c3c7a6_26.situation = .yes ∧ e.responseScope check_610e69c3c7a6_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_610e69c3c7a6_26.branch e = .yes ∧
    e.record check_610e69c3c7a6_26.branch check_610e69c3c7a6_26.response = .yes :=
  documented_iff check_610e69c3c7a6_26 e
example : tests check_610e69c3c7a6_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
