import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第二十四条（节选）　违反本条例规定，对已建成的燃煤机组未按照规定淘汰、拆除，或者新建单机容量三十万千瓦以下燃煤机组的，由发展改革主管部门没收相关设施并组织拆除，并处二万元以上二十万元以下罚款。
处罚条件及认定核对
-/
def check_141d49870ee7_24 : Rule :=
  ⟨"违反本条例规定，对已建成的燃煤机组未按照规定淘汰、拆除，或者新建单机容量三十万千瓦以下燃煤机组的", "由发展改革主管部门没收相关设施并组织拆除，并处二万元以上二十万元以下罚款", .impose⟩
theorem rule_141d49870ee7_24 (e : Evidence) :
    inspectCase check_141d49870ee7_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_141d49870ee7_24.situation = .yes ∧ e.responseScope check_141d49870ee7_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_141d49870ee7_24.branch e = .yes ∧
    e.record check_141d49870ee7_24.branch check_141d49870ee7_24.response = .yes :=
  documented_iff check_141d49870ee7_24 e
example : tests check_141d49870ee7_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第三十五条（节选）　违反本条例规定，在文物保护单位建设控制地带内，建设污染文物保护单位及其环境的设施，从事其他破坏文物保护单位历史风貌或者可能影响文物保护单位安全及其环境活动的，由生态环境部门会同文化和旅游部门依照有关法律、法规的规定给予处罚。
处罚条件及认定核对
-/
def check_5ff8c5397f83_35 : Rule :=
  ⟨"违反本条例规定，在文物保护单位建设控制地带内，建设污染文物保护单位及其环境的设施，从事其他破坏文物保护单位历史风貌或者可能影响文物保护单位安全及其环境活动的", "由生态环境部门会同文化和旅游部门依照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_5ff8c5397f83_35 (e : Evidence) :
    inspectCase check_5ff8c5397f83_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ff8c5397f83_35.situation = .yes ∧ e.responseScope check_5ff8c5397f83_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ff8c5397f83_35.branch e = .yes ∧
    e.record check_5ff8c5397f83_35.branch check_5ff8c5397f83_35.response = .yes :=
  documented_iff check_5ff8c5397f83_35 e
example : tests check_5ff8c5397f83_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十九条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
处理依据转引核对
-/
def check_3b38080ff161_59 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .refer⟩
theorem rule_3b38080ff161_59 (e : Evidence) :
    inspectCase check_3b38080ff161_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b38080ff161_59.situation = .yes ∧ e.responseScope check_3b38080ff161_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b38080ff161_59.branch e = .yes ∧
    e.record check_3b38080ff161_59.branch check_3b38080ff161_59.response = .yes :=
  documented_iff check_3b38080ff161_59 e
example : tests check_3b38080ff161_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
