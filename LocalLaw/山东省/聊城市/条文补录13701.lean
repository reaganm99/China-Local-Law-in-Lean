import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第二十三条（节选）　违反本条例规定的，依照有关法律法规追究法律责任。
处理依据转引核对
-/
def check_2933b2590f2b_23 : Rule :=
  ⟨"违反本条例规定的", "依照有关法律法规追究法律责任", .refer⟩
theorem rule_2933b2590f2b_23 (e : Evidence) :
    inspectCase check_2933b2590f2b_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2933b2590f2b_23.situation = .yes ∧ e.responseScope check_2933b2590f2b_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2933b2590f2b_23.branch e = .yes ∧
    e.record check_2933b2590f2b_23.branch check_2933b2590f2b_23.response = .yes :=
  documented_iff check_2933b2590f2b_23 e
example : tests check_2933b2590f2b_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第三十八条（节选）　违反本条例第十五条第一款、第十六条规定，未遵守规定设置户外广告设施或者在禁止设置的载体、区域设置户外广告设施的，依照相关法律、法规规定予以处罚；法律、法规未作规定的，依照本条例第三十九条的规定予以处罚。
处理依据转引核对
-/
def check_6686af0e959d_38 : Rule :=
  ⟨"违反本条例第十五条第一款、第十六条规定，未遵守规定设置户外广告设施或者在禁止设置的载体、区域设置户外广告设施的", "依照相关法律、法规规定予以处罚", .refer⟩
theorem rule_6686af0e959d_38 (e : Evidence) :
    inspectCase check_6686af0e959d_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6686af0e959d_38.situation = .yes ∧ e.responseScope check_6686af0e959d_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6686af0e959d_38.branch e = .yes ∧
    e.record check_6686af0e959d_38.branch check_6686af0e959d_38.response = .yes :=
  documented_iff check_6686af0e959d_38 e
example : tests check_6686af0e959d_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第四十条（节选）　违反本条例第十九条第一款规定，设置人未按照许可证载明的事项设置户外广告设施的，由城市管理（综合行政执法）部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_6686af0e959d_40 : Rule :=
  ⟨"违反本条例第十九条第一款规定，设置人未按照许可证载明的事项设置户外广告设施的", "由城市管理（综合行政执法）部门责令限期改正", .rectify⟩
theorem rule_6686af0e959d_40 (e : Evidence) :
    inspectCase check_6686af0e959d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6686af0e959d_40.situation = .yes ∧ e.responseScope check_6686af0e959d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6686af0e959d_40.branch e = .yes ∧
    e.record check_6686af0e959d_40.branch check_6686af0e959d_40.response = .yes :=
  documented_iff check_6686af0e959d_40 e
example : tests check_6686af0e959d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六十六条（节选）　违反本条例第十二条第三款规定的，处二百元罚款；违反本条例第十二条第四款规定的，处一百元罚款。
处罚条件及认定核对
-/
def check_c558358b5288_66 : Rule :=
  ⟨"违反本条例第十二条第三款规定的", "处二百元罚款", .impose⟩
theorem rule_c558358b5288_66 (e : Evidence) :
    inspectCase check_c558358b5288_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_66.situation = .yes ∧ e.responseScope check_c558358b5288_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_66.branch e = .yes ∧
    e.record check_c558358b5288_66.branch check_c558358b5288_66.response = .yes :=
  documented_iff check_c558358b5288_66 e
example : tests check_c558358b5288_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第七十条（节选）　供电企业违反本条例第二十五条规定的，由电力主管部门追究责任。
追责前提及认定核对
-/
def check_c558358b5288_70 : Rule :=
  ⟨"供电企业违反本条例第二十五条规定的", "由电力主管部门追究责任", .liability⟩
theorem rule_c558358b5288_70 (e : Evidence) :
    inspectCase check_c558358b5288_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_70.situation = .yes ∧ e.responseScope check_c558358b5288_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_70.branch e = .yes ∧
    e.record check_c558358b5288_70.branch check_c558358b5288_70.response = .yes :=
  documented_iff check_c558358b5288_70 e
example : tests check_c558358b5288_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第七十四条（节选）　违反本条例第三十四条，第三十五条第一项、第二项、第四项、第八项、第九项、第十一项和第三十六条规定的，处一百元罚款。
处罚条件及认定核对
-/
def check_c558358b5288_74 : Rule :=
  ⟨"违反本条例第三十四条，第三十五条第一项、第二项、第四项、第八项、第九项、第十一项和第三十六条规定的", "处一百元罚款", .impose⟩
theorem rule_c558358b5288_74 (e : Evidence) :
    inspectCase check_c558358b5288_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_74.situation = .yes ∧ e.responseScope check_c558358b5288_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_74.branch e = .yes ∧
    e.record check_c558358b5288_74.branch check_c558358b5288_74.response = .yes :=
  documented_iff check_c558358b5288_74 e
example : tests check_c558358b5288_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第七十五条（节选）　违反本条例第三十七条、第三十九条规定的，处二百元罚款。
处罚条件及认定核对
-/
def check_c558358b5288_75 : Rule :=
  ⟨"违反本条例第三十七条、第三十九条规定的", "处二百元罚款", .impose⟩
theorem rule_c558358b5288_75 (e : Evidence) :
    inspectCase check_c558358b5288_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_75.situation = .yes ∧ e.responseScope check_c558358b5288_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_75.branch e = .yes ∧
    e.record check_c558358b5288_75.branch check_c558358b5288_75.response = .yes :=
  documented_iff check_c558358b5288_75 e
example : tests check_c558358b5288_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
