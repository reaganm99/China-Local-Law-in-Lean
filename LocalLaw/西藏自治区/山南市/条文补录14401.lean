import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第三十五条（节选）　违反本条例第八条、第十二条规定，未取得砂石料采矿许可证或者砂石料采矿许可证到期后未办理延续登记手续擅自开采砂石料的，责令停止开采、赔偿损失，没收采出的砂石料和违法所得，可以并处违法所得百分之五十以下的罚款。
责令事项及前提核对
-/
def check_ad216f7c397d_35 : Rule :=
  ⟨"违反本条例第八条、第十二条规定，未取得砂石料采矿许可证或者砂石料采矿许可证到期后未办理延续登记手续擅自开采砂石料的", "责令停止开采、赔偿损失，没收采出的砂石料和违法所得，可以并处违法所得百分之五十以下的罚款", .rectify⟩
theorem rule_ad216f7c397d_35 (e : Evidence) :
    inspectCase check_ad216f7c397d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad216f7c397d_35.situation = .yes ∧ e.responseScope check_ad216f7c397d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad216f7c397d_35.branch e = .yes ∧
    e.record check_ad216f7c397d_35.branch check_ad216f7c397d_35.response = .yes :=
  documented_iff check_ad216f7c397d_35 e
example : tests check_ad216f7c397d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第三十六条（节选）　违反本条例第十四条规定，在禁采区范围内开采砂石料矿产资源的，按照有关法律、法规规定进行处罚；拒不停止违法违规行为，造成矿产资源、环境破坏或者国家财产重大损失，构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_ad216f7c397d_36 : Rule :=
  ⟨"违反本条例第十四条规定，在禁采区范围内开采砂石料矿产资源的", "按照有关法律、法规规定进行处罚", .refer⟩
theorem rule_ad216f7c397d_36 (e : Evidence) :
    inspectCase check_ad216f7c397d_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad216f7c397d_36.situation = .yes ∧ e.responseScope check_ad216f7c397d_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad216f7c397d_36.branch e = .yes ∧
    e.record check_ad216f7c397d_36.branch check_ad216f7c397d_36.response = .yes :=
  documented_iff check_ad216f7c397d_36 e
example : tests check_ad216f7c397d_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
