import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第三十五条（节选）　违反本条例第二十三条第四项规定，由相关部门依照《中华人民共和国英雄烈士保护法》规定追究责任。
追责前提及认定核对
-/
def check_df932d460ccb_35 : Rule :=
  ⟨"违反本条例第二十三条第四项规定", "由相关部门依照《中华人民共和国英雄烈士保护法》规定追究责任", .liability⟩
theorem rule_df932d460ccb_35 (e : Evidence) :
    inspectCase check_df932d460ccb_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df932d460ccb_35.situation = .yes ∧ e.responseScope check_df932d460ccb_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df932d460ccb_35.branch e = .yes ∧
    e.record check_df932d460ccb_35.branch check_df932d460ccb_35.response = .yes :=
  documented_iff check_df932d460ccb_35 e
example : tests check_df932d460ccb_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第二十三条（节选）　违反本条例规定的行为，依照法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_2147d27e730c_23 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定予以处罚", .refer⟩
theorem rule_2147d27e730c_23 (e : Evidence) :
    inspectCase check_2147d27e730c_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2147d27e730c_23.situation = .yes ∧ e.responseScope check_2147d27e730c_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2147d27e730c_23.branch e = .yes ∧
    e.record check_2147d27e730c_23.branch check_2147d27e730c_23.response = .yes :=
  documented_iff check_2147d27e730c_23 e
example : tests check_2147d27e730c_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
