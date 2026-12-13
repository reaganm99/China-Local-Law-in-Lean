import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第四十四条（节选）　违反本条例第十一条第一项规定，未经批准张挂、张贴宣传品的，依照《东莞市户外广告设施和招牌设置管理条例》的有关规定处罚。
处理依据转引核对
-/
def check_c6ed0a405891_44 : Rule :=
  ⟨"违反本条例第十一条第一项规定，未经批准张挂、张贴宣传品的", "依照《东莞市户外广告设施和招牌设置管理条例》的有关规定处罚", .refer⟩
theorem rule_c6ed0a405891_44 (e : Evidence) :
    inspectCase check_c6ed0a405891_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6ed0a405891_44.situation = .yes ∧ e.responseScope check_c6ed0a405891_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6ed0a405891_44.branch e = .yes ∧
    e.record check_c6ed0a405891_44.branch check_c6ed0a405891_44.response = .yes :=
  documented_iff check_c6ed0a405891_44 e
example : tests check_c6ed0a405891_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第四十五条（节选）　违反本条例第十二条第一款第四项规定，驾驶电动自行车时逆向行驶或者未按规定佩戴安全头盔或者违规载人的，依照《东莞市电动自行车管理条例》的有关规定处罚。
处理依据转引核对
-/
def check_c6ed0a405891_45 : Rule :=
  ⟨"违反本条例第十二条第一款第四项规定，驾驶电动自行车时逆向行驶或者未按规定佩戴安全头盔或者违规载人的", "依照《东莞市电动自行车管理条例》的有关规定处罚", .refer⟩
theorem rule_c6ed0a405891_45 (e : Evidence) :
    inspectCase check_c6ed0a405891_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6ed0a405891_45.situation = .yes ∧ e.responseScope check_c6ed0a405891_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6ed0a405891_45.branch e = .yes ∧
    e.record check_c6ed0a405891_45.branch check_c6ed0a405891_45.response = .yes :=
  documented_iff check_c6ed0a405891_45 e
example : tests check_c6ed0a405891_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
