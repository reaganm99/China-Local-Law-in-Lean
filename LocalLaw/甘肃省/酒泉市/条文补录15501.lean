import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第三十九条（节选）　违反本条例第三十四条第三款规定，挪用专项维修资金的，由县级以上人民政府住房和城乡建设部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_a0ee6a018fa7_39 : Rule :=
  ⟨"违反本条例第三十四条第三款规定，挪用专项维修资金的", "由县级以上人民政府住房和城乡建设部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款", .impose⟩
theorem rule_a0ee6a018fa7_39 (e : Evidence) :
    inspectCase check_a0ee6a018fa7_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0ee6a018fa7_39.situation = .yes ∧ e.responseScope check_a0ee6a018fa7_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0ee6a018fa7_39.branch e = .yes ∧
    e.record check_a0ee6a018fa7_39.branch check_a0ee6a018fa7_39.response = .yes :=
  documented_iff check_a0ee6a018fa7_39 e
example : tests check_a0ee6a018fa7_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第二十四条（节选）　违反本条例规定，造成文物灭失、损毁的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_a9636c9b0856_24 : Rule :=
  ⟨"违反本条例规定，造成文物灭失、损毁的", "依法承担民事责任", .liability⟩
theorem rule_a9636c9b0856_24 (e : Evidence) :
    inspectCase check_a9636c9b0856_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a9636c9b0856_24.situation = .yes ∧ e.responseScope check_a9636c9b0856_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a9636c9b0856_24.branch e = .yes ∧
    e.record check_a9636c9b0856_24.branch check_a9636c9b0856_24.response = .yes :=
  documented_iff check_a9636c9b0856_24 e
example : tests check_a9636c9b0856_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
