import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三十七条（节选）　违反本条例第二十六条第四项、第六项、第七项规定的，对违法行为人依照《中华人民共和国大气污染防治法》《中华人民共和国固体废物污染环境防治法》等有关规定处罚。
处罚条件及认定核对
-/
def check_74345f4028a3_37 : Rule :=
  ⟨"违反本条例第二十六条第四项、第六项、第七项规定的", "对违法行为人依照《中华人民共和国大气污染防治法》《中华人民共和国固体废物污染环境防治法》等有关规定处罚", .impose⟩
theorem rule_74345f4028a3_37 (e : Evidence) :
    inspectCase check_74345f4028a3_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74345f4028a3_37.situation = .yes ∧ e.responseScope check_74345f4028a3_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74345f4028a3_37.branch e = .yes ∧
    e.record check_74345f4028a3_37.branch check_74345f4028a3_37.response = .yes :=
  documented_iff check_74345f4028a3_37 e
example : tests check_74345f4028a3_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三十八条（节选）　违反本条例第二十六条第八项规定的，对违法行为人依照《中华人民共和国水污染防治法》《四川省城市排水管理条例》有关规定处罚。
处罚条件及认定核对
-/
def check_74345f4028a3_38 : Rule :=
  ⟨"违反本条例第二十六条第八项规定的", "对违法行为人依照《中华人民共和国水污染防治法》《四川省城市排水管理条例》有关规定处罚", .impose⟩
theorem rule_74345f4028a3_38 (e : Evidence) :
    inspectCase check_74345f4028a3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74345f4028a3_38.situation = .yes ∧ e.responseScope check_74345f4028a3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74345f4028a3_38.branch e = .yes ∧
    e.record check_74345f4028a3_38.branch check_74345f4028a3_38.response = .yes :=
  documented_iff check_74345f4028a3_38 e
example : tests check_74345f4028a3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三十九条（节选）　对于违反本条例规定的不文明行为，相关法律法规已经有行政处罚规定的，由有关执法机关依法处罚。
处罚条件及认定核对
-/
def check_f7999c9f8478_39 : Rule :=
  ⟨"对于违反本条例规定的不文明行为，相关法律法规已经有行政处罚规定的", "由有关执法机关依法处罚", .impose⟩
theorem rule_f7999c9f8478_39 (e : Evidence) :
    inspectCase check_f7999c9f8478_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7999c9f8478_39.situation = .yes ∧ e.responseScope check_f7999c9f8478_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7999c9f8478_39.branch e = .yes ∧
    e.record check_f7999c9f8478_39.branch check_f7999c9f8478_39.response = .yes :=
  documented_iff check_f7999c9f8478_39 e
example : tests check_f7999c9f8478_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
