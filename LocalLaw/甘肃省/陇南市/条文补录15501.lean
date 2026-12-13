import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第四十四条（节选）　违反本条例第二十二条第二款和第二十七条第二、三项、第二十八条第四、七项规定的，由公安机关依照《中华人民共和国治安管理处罚法》《中华人民共和国行政处罚法》予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_e400bf82e349_44 : Rule :=
  ⟨"违反本条例第二十二条第二款和第二十七条第二、三项、第二十八条第四、七项规定的", "由公安机关依照《中华人民共和国治安管理处罚法》《中华人民共和国行政处罚法》予以处罚", .impose⟩
theorem rule_e400bf82e349_44 (e : Evidence) :
    inspectCase check_e400bf82e349_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e400bf82e349_44.situation = .yes ∧ e.responseScope check_e400bf82e349_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e400bf82e349_44.branch e = .yes ∧
    e.record check_e400bf82e349_44.branch check_e400bf82e349_44.response = .yes :=
  documented_iff check_e400bf82e349_44 e
example : tests check_e400bf82e349_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
