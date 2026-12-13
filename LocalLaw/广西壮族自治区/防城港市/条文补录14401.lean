import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第三十三条（节选）　单位和个人违反本条例第十八条第一款规定的，依照《广西壮族自治区乡村清洁条例》《防城港市城市市容和环境卫生管理条例》的规定予以处罚。
处理依据转引核对
-/
def check_dde4cba85065_33 : Rule :=
  ⟨"单位和个人违反本条例第十八条第一款规定的", "依照《广西壮族自治区乡村清洁条例》《防城港市城市市容和环境卫生管理条例》的规定予以处罚", .refer⟩
theorem rule_dde4cba85065_33 (e : Evidence) :
    inspectCase check_dde4cba85065_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dde4cba85065_33.situation = .yes ∧ e.responseScope check_dde4cba85065_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dde4cba85065_33.branch e = .yes ∧
    e.record check_dde4cba85065_33.branch check_dde4cba85065_33.response = .yes :=
  documented_iff check_dde4cba85065_33 e
example : tests check_dde4cba85065_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
