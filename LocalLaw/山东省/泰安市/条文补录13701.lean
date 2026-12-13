import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第三十一条（节选）　违反本条例第十一条规定，在禁止设置的区域或位置设置户外广告设施的，依照相关法律、法规规定予以处罚；法律、法规未规定的，依照本条例第三十二条的规定予以处罚。
处理依据转引核对
-/
def check_95b86cd61084_31 : Rule :=
  ⟨"违反本条例第十一条规定，在禁止设置的区域或位置设置户外广告设施的", "依照相关法律、法规规定予以处罚", .refer⟩
theorem rule_95b86cd61084_31 (e : Evidence) :
    inspectCase check_95b86cd61084_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95b86cd61084_31.situation = .yes ∧ e.responseScope check_95b86cd61084_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95b86cd61084_31.branch e = .yes ∧
    e.record check_95b86cd61084_31.branch check_95b86cd61084_31.response = .yes :=
  documented_iff check_95b86cd61084_31 e
example : tests check_95b86cd61084_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第三十三条（节选）　违反本条例第十七条第一款规定，设置人未按许可证载明事项设置大型户外广告设施或临时大型户外广告设施的，由城市管理行政主管部门或综合行政执法部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
责令事项及前提核对
-/
def check_95b86cd61084_33 : Rule :=
  ⟨"违反本条例第十七条第一款规定，设置人未按许可证载明事项设置大型户外广告设施或临时大型户外广告设施的", "由城市管理行政主管部门或综合行政执法部门责令限期改正", .rectify⟩
theorem rule_95b86cd61084_33 (e : Evidence) :
    inspectCase check_95b86cd61084_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95b86cd61084_33.situation = .yes ∧ e.responseScope check_95b86cd61084_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95b86cd61084_33.branch e = .yes ∧
    e.record check_95b86cd61084_33.branch check_95b86cd61084_33.response = .yes :=
  documented_iff check_95b86cd61084_33 e
example : tests check_95b86cd61084_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
