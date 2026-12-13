import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第七十五条（节选）　违反本条例第四十五条第五款、第四十七条第三款、第四十七条第五款规定的，依照《中华人民共和国生态环境法典》的有关规定予以处罚。
处理依据转引核对
-/
def check_7b314c82ae9d_75 : Rule :=
  ⟨"违反本条例第四十五条第五款、第四十七条第三款、第四十七条第五款规定的", "依照《中华人民共和国生态环境法典》的有关规定予以处罚", .refer⟩
theorem rule_7b314c82ae9d_75 (e : Evidence) :
    inspectCase check_7b314c82ae9d_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b314c82ae9d_75.situation = .yes ∧ e.responseScope check_7b314c82ae9d_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b314c82ae9d_75.branch e = .yes ∧
    e.record check_7b314c82ae9d_75.branch check_7b314c82ae9d_75.response = .yes :=
  documented_iff check_7b314c82ae9d_75 e
example : tests check_7b314c82ae9d_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第四十八条（节选）　违反本条例第二十七条规定，擅自在生态公园好心湖捕捞、养殖的，由农业农村主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_1bec510dfbeb_48 : Rule :=
  ⟨"违反本条例第二十七条规定，擅自在生态公园好心湖捕捞、养殖的", "由农业农村主管部门依法予以处罚", .impose⟩
theorem rule_1bec510dfbeb_48 (e : Evidence) :
    inspectCase check_1bec510dfbeb_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bec510dfbeb_48.situation = .yes ∧ e.responseScope check_1bec510dfbeb_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bec510dfbeb_48.branch e = .yes ∧
    e.record check_1bec510dfbeb_48.branch check_1bec510dfbeb_48.response = .yes :=
  documented_iff check_1bec510dfbeb_48 e
example : tests check_1bec510dfbeb_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
