import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第三十四条（节选）　违反本条例第二十五条第二款、第二十六条规定的，依照《农药管理条例》等相关法律法规予以处罚。
明示条件分句·处理依据转引核对
-/
def check_6b0da92686d8_34 : Rule :=
  ⟨"违反本条例第二十五条第二款、第二十六条规定的", "依照《农药管理条例》等相关法律法规予以处罚", .refer⟩
theorem rule_6b0da92686d8_34 (e : Evidence) :
    inspectCase check_6b0da92686d8_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b0da92686d8_34.situation = .yes ∧ e.responseScope check_6b0da92686d8_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b0da92686d8_34.branch e = .yes ∧
    e.record check_6b0da92686d8_34.branch check_6b0da92686d8_34.response = .yes :=
  documented_iff check_6b0da92686d8_34 e
example : tests check_6b0da92686d8_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
