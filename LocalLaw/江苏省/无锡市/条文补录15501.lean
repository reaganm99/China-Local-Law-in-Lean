import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第八十六条（节选）　公用企事业单位、中介服务机构和行业协会商会违反本条例规定损害营商环境的，除依照有关法律、法规承担法律责任外，有关部门应当按照国家和省有关规定将违法情况纳入信用信息公示系统和信用信息共享平台。
明示条件分句·追责前提及认定核对
-/
def check_fdb5285a6d90_86 : Rule :=
  ⟨"公用企事业单位、中介服务机构和行业协会商会违反本条例规定损害营商环境的", "除依照有关法律、法规承担法律责任外，有关部门应当按照国家和省有关规定将违法情况纳入信用信息公示系统和信用信息共享平台", .liability⟩
theorem rule_fdb5285a6d90_86 (e : Evidence) :
    inspectCase check_fdb5285a6d90_86 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fdb5285a6d90_86.situation = .yes ∧ e.responseScope check_fdb5285a6d90_86.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fdb5285a6d90_86.branch e = .yes ∧
    e.record check_fdb5285a6d90_86.branch check_fdb5285a6d90_86.response = .yes :=
  documented_iff check_fdb5285a6d90_86 e
example : tests check_fdb5285a6d90_86 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第六十四条（节选）　违反本条例第五十五条第一款规定，车辆超限超载使用汽车渡船或者在公路上擅自超限超载行驶的，由交通运输主管部门、公安机关按照国家和省有关规定依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_583625fa1c80_64 : Rule :=
  ⟨"违反本条例第五十五条第一款规定，车辆超限超载使用汽车渡船或者在公路上擅自超限超载行驶的", "由交通运输主管部门、公安机关按照国家和省有关规定依法给予处罚", .impose⟩
theorem rule_583625fa1c80_64 (e : Evidence) :
    inspectCase check_583625fa1c80_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_583625fa1c80_64.situation = .yes ∧ e.responseScope check_583625fa1c80_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_583625fa1c80_64.branch e = .yes ∧
    e.record check_583625fa1c80_64.branch check_583625fa1c80_64.response = .yes :=
  documented_iff check_583625fa1c80_64 e
example : tests check_583625fa1c80_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第四十四条（节选）　违反本条例规定，属于其他行政管理部门职责范围的，分别由有关部门依照有关法律、法规给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_75b813b18933_44 : Rule :=
  ⟨"违反本条例规定，属于其他行政管理部门职责范围的", "分别由有关部门依照有关法律、法规给予处罚", .impose⟩
theorem rule_75b813b18933_44 (e : Evidence) :
    inspectCase check_75b813b18933_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75b813b18933_44.situation = .yes ∧ e.responseScope check_75b813b18933_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75b813b18933_44.branch e = .yes ∧
    e.record check_75b813b18933_44.branch check_75b813b18933_44.response = .yes :=
  documented_iff check_75b813b18933_44 e
example : tests check_75b813b18933_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十五条（节选）　违反本条例第三十二条第三项、第四项规定，擅自设置临时停车泊位或者擅自摆摊设点的，由城市管理部门按照省、市市容和环境卫生相关规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_411d801f030f_45 : Rule :=
  ⟨"违反本条例第三十二条第三项、第四项规定，擅自设置临时停车泊位或者擅自摆摊设点的", "由城市管理部门按照省、市市容和环境卫生相关规定进行处罚", .impose⟩
theorem rule_411d801f030f_45 (e : Evidence) :
    inspectCase check_411d801f030f_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411d801f030f_45.situation = .yes ∧ e.responseScope check_411d801f030f_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411d801f030f_45.branch e = .yes ∧
    e.record check_411d801f030f_45.branch check_411d801f030f_45.response = .yes :=
  documented_iff check_411d801f030f_45 e
example : tests check_411d801f030f_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十三条（节选）　违反本条例规定，未告知见义勇为行为人或者其近亲属享有申报确认见义勇为人员的权利，或者不及时确认见义勇为人员的，由上级公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_58f8394d5e5b_53 : Rule :=
  ⟨"违反本条例规定，未告知见义勇为行为人或者其近亲属享有申报确认见义勇为人员的权利，或者不及时确认见义勇为人员的", "由上级公安机关责令限期改正", .rectify⟩
theorem rule_58f8394d5e5b_53 (e : Evidence) :
    inspectCase check_58f8394d5e5b_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_58f8394d5e5b_53.situation = .yes ∧ e.responseScope check_58f8394d5e5b_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_58f8394d5e5b_53.branch e = .yes ∧
    e.record check_58f8394d5e5b_53.branch check_58f8394d5e5b_53.response = .yes :=
  documented_iff check_58f8394d5e5b_53 e
example : tests check_58f8394d5e5b_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十四条（节选）　违反本条例规定，见义勇为受益人、知情人和有关单位拒绝提供或者未如实提供见义勇为证明材料的，公安机关可以给予训诫或者责令赔礼道歉，依法追究其法律责任。
明示条件分句·追责前提及认定核对
-/
def check_58f8394d5e5b_54 : Rule :=
  ⟨"违反本条例规定，见义勇为受益人、知情人和有关单位拒绝提供或者未如实提供见义勇为证明材料的", "公安机关可以给予训诫或者责令赔礼道歉，依法追究其法律责任", .liability⟩
theorem rule_58f8394d5e5b_54 (e : Evidence) :
    inspectCase check_58f8394d5e5b_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_58f8394d5e5b_54.situation = .yes ∧ e.responseScope check_58f8394d5e5b_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_58f8394d5e5b_54.branch e = .yes ∧
    e.record check_58f8394d5e5b_54.branch check_58f8394d5e5b_54.response = .yes :=
  documented_iff check_58f8394d5e5b_54 e
example : tests check_58f8394d5e5b_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第五十条（节选）　违反本条例第二十五条第二款规定，施工单位允许他人以本单位的名义承揽工程的，由住房城乡建设部门按照有关法律、法规的规定对施工单位和使用该单位名义的单位或者个人予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_ba9e1a2068c9_50 : Rule :=
  ⟨"违反本条例第二十五条第二款规定，施工单位允许他人以本单位的名义承揽工程的", "由住房城乡建设部门按照有关法律、法规的规定对施工单位和使用该单位名义的单位或者个人予以处罚", .impose⟩
theorem rule_ba9e1a2068c9_50 (e : Evidence) :
    inspectCase check_ba9e1a2068c9_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba9e1a2068c9_50.situation = .yes ∧ e.responseScope check_ba9e1a2068c9_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba9e1a2068c9_50.branch e = .yes ∧
    e.record check_ba9e1a2068c9_50.branch check_ba9e1a2068c9_50.response = .yes :=
  documented_iff check_ba9e1a2068c9_50 e
example : tests check_ba9e1a2068c9_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第六十九条（节选）　违反本条例第四十九条第一款规定，给他人造成损害的，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_0ff0fc08b1af_69 : Rule :=
  ⟨"违反本条例第四十九条第一款规定，给他人造成损害的", "依法承担民事责任", .liability⟩
theorem rule_0ff0fc08b1af_69 (e : Evidence) :
    inspectCase check_0ff0fc08b1af_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ff0fc08b1af_69.situation = .yes ∧ e.responseScope check_0ff0fc08b1af_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ff0fc08b1af_69.branch e = .yes ∧
    e.record check_0ff0fc08b1af_69.branch check_0ff0fc08b1af_69.response = .yes :=
  documented_iff check_0ff0fc08b1af_69 e
example : tests check_0ff0fc08b1af_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
