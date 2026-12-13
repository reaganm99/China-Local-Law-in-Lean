import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第三十三条（节选）　违反本条例第二十五条第一款规定，在禁养区建设畜禽规模养殖场或者养殖小区的，按照《畜禽规模养殖污染防治条例》第三十七条的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_d15d64d8fec7_33 : Rule :=
  ⟨"违反本条例第二十五条第一款规定，在禁养区建设畜禽规模养殖场或者养殖小区的", "按照《畜禽规模养殖污染防治条例》第三十七条的规定予以处罚", .refer⟩
theorem rule_d15d64d8fec7_33 (e : Evidence) :
    inspectCase check_d15d64d8fec7_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d15d64d8fec7_33.situation = .yes ∧ e.responseScope check_d15d64d8fec7_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d15d64d8fec7_33.branch e = .yes ∧
    e.record check_d15d64d8fec7_33.branch check_d15d64d8fec7_33.response = .yes :=
  documented_iff check_d15d64d8fec7_33 e
example : tests check_d15d64d8fec7_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
