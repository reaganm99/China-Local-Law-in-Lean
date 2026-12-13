import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第三十四条（节选）　违反本条例规定，丢弃农药包装物、反光膜等农用生产资料产品废弃物，清洗施药器械，或者使用剧毒、高毒、高残留农药的，由农业农村主管部门依照《中华人民共和国生态环境法典》等有关法律、法规规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_ccbaa8488601_34 : Rule :=
  ⟨"违反本条例规定，丢弃农药包装物、反光膜等农用生产资料产品废弃物，清洗施药器械，或者使用剧毒、高毒、高残留农药的", "由农业农村主管部门依照《中华人民共和国生态环境法典》等有关法律、法规规定予以处罚", .impose⟩
theorem rule_ccbaa8488601_34 (e : Evidence) :
    inspectCase check_ccbaa8488601_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccbaa8488601_34.situation = .yes ∧ e.responseScope check_ccbaa8488601_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccbaa8488601_34.branch e = .yes ∧
    e.record check_ccbaa8488601_34.branch check_ccbaa8488601_34.response = .yes :=
  documented_iff check_ccbaa8488601_34 e
example : tests check_ccbaa8488601_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
