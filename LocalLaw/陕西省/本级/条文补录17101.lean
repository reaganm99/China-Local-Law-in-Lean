import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十六条（节选）　机动车驾驶学员在驾驶技能考试过程中发生交通事故的，由考试员承担事故责任。
明列前提下的追责前提及认定核对
-/
def check_d4eb0b0ee6bd_66 : Rule :=
  ⟨"机动车驾驶学员在驾驶技能考试过程中发生交通事故的", "由考试员承担事故责任", .liability⟩
theorem rule_d4eb0b0ee6bd_66 (e : Evidence) :
    inspectCase check_d4eb0b0ee6bd_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4eb0b0ee6bd_66.situation = .yes ∧ e.responseScope check_d4eb0b0ee6bd_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4eb0b0ee6bd_66.branch e = .yes ∧
    e.record check_d4eb0b0ee6bd_66.branch check_d4eb0b0ee6bd_66.response = .yes :=
  documented_iff check_d4eb0b0ee6bd_66 e
example : tests check_d4eb0b0ee6bd_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第五十九条（节选）　依照本条例规定应当给予行政处罚而不给予行政处罚的，上级自然资源行政主管部门有权责令改正或者直接给予行政处罚。
明列前提下的责令事项及前提核对
-/
def check_eca64a133a9b_59 : Rule :=
  ⟨"依照本条例规定应当给予行政处罚而不给予行政处罚的", "上级自然资源行政主管部门有权责令改正或者直接给予行政处罚", .rectify⟩
theorem rule_eca64a133a9b_59 (e : Evidence) :
    inspectCase check_eca64a133a9b_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eca64a133a9b_59.situation = .yes ∧ e.responseScope check_eca64a133a9b_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eca64a133a9b_59.branch e = .yes ∧
    e.record check_eca64a133a9b_59.branch check_eca64a133a9b_59.response = .yes :=
  documented_iff check_eca64a133a9b_59 e
example : tests check_eca64a133a9b_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
