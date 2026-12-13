import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第五十四条（节选）　违反本条例规定，采购人、采购代理机构、招标人以不合理条件限制或者排斥潜在供应商、投标人的，由财政、发展改革、工业和信息化、住房城乡建设、交通运输、水务、商务等部门按照各自职责，依照政府采购、招标投标法律法规规定给予处罚；对直接负责的主管人员和其他直接责任人员，由其行政主管部门或者有关机关给予处分。
处罚条件及认定核对
-/
def check_b9ee649dd88f_54 : Rule :=
  ⟨"违反本条例规定，采购人、采购代理机构、招标人以不合理条件限制或者排斥潜在供应商、投标人的", "由财政、发展改革、工业和信息化、住房城乡建设、交通运输、水务、商务等部门按照各自职责，依照政府采购、招标投标法律法规规定给予处罚", .impose⟩
theorem rule_b9ee649dd88f_54 (e : Evidence) :
    inspectCase check_b9ee649dd88f_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9ee649dd88f_54.situation = .yes ∧ e.responseScope check_b9ee649dd88f_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9ee649dd88f_54.branch e = .yes ∧
    e.record check_b9ee649dd88f_54.branch check_b9ee649dd88f_54.response = .yes :=
  documented_iff check_b9ee649dd88f_54 e
example : tests check_b9ee649dd88f_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第五十条（节选）　本章规定的行政处罚，按照相对集中行政处罚权的有关规定，由综合执法部门实施的，从其规定。
处理依据转引核对
-/
def check_be1e75f810e4_50 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权的有关规定，由综合执法部门实施的", "从其规定", .refer⟩
theorem rule_be1e75f810e4_50 (e : Evidence) :
    inspectCase check_be1e75f810e4_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_be1e75f810e4_50.situation = .yes ∧ e.responseScope check_be1e75f810e4_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_be1e75f810e4_50.branch e = .yes ∧
    e.record check_be1e75f810e4_50.branch check_be1e75f810e4_50.response = .yes :=
  documented_iff check_be1e75f810e4_50 e
example : tests check_be1e75f810e4_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第四十八条（节选）　违反本条例有关规定的行为以及被审计单位违反规定的财政收支、财务收支行为，法律法规已有处理、处罚规定的，从其规定。
处理依据转引核对
-/
def check_f4da8b1917eb_48 : Rule :=
  ⟨"违反本条例有关规定的行为以及被审计单位违反规定的财政收支、财务收支行为，法律法规已有处理、处罚规定的", "从其规定", .refer⟩
theorem rule_f4da8b1917eb_48 (e : Evidence) :
    inspectCase check_f4da8b1917eb_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4da8b1917eb_48.situation = .yes ∧ e.responseScope check_f4da8b1917eb_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4da8b1917eb_48.branch e = .yes ∧
    e.record check_f4da8b1917eb_48.branch check_f4da8b1917eb_48.response = .yes :=
  documented_iff check_f4da8b1917eb_48 e
example : tests check_f4da8b1917eb_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第六十三条（节选）　本章规定的行政处罚，按照相对集中行政处罚权的有关规定由其他行政部门实施的，依照其规定。
处理依据转引核对
-/
def check_2825c2053589_63 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权的有关规定由其他行政部门实施的", "依照其规定", .refer⟩
theorem rule_2825c2053589_63 (e : Evidence) :
    inspectCase check_2825c2053589_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2825c2053589_63.situation = .yes ∧ e.responseScope check_2825c2053589_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2825c2053589_63.branch e = .yes ∧
    e.record check_2825c2053589_63.branch check_2825c2053589_63.response = .yes :=
  documented_iff check_2825c2053589_63 e
example : tests check_2825c2053589_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第四十七条（节选）　经营者违反本条例价格管理有关规定的，由价格主管部门依法处罚。
处罚条件及认定核对
-/
def check_9b9ed1827e16_47 : Rule :=
  ⟨"经营者违反本条例价格管理有关规定的", "由价格主管部门依法处罚", .impose⟩
theorem rule_9b9ed1827e16_47 (e : Evidence) :
    inspectCase check_9b9ed1827e16_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b9ed1827e16_47.situation = .yes ∧ e.responseScope check_9b9ed1827e16_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b9ed1827e16_47.branch e = .yes ∧
    e.record check_9b9ed1827e16_47.branch check_9b9ed1827e16_47.response = .yes :=
  documented_iff check_9b9ed1827e16_47 e
example : tests check_9b9ed1827e16_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第五十四条（节选）　本章规定的行政处罚，按照相对集中行政处罚权的有关规定由其他行政部门实施的，依照其规定执行。
处理依据转引核对
-/
def check_802428894222_54 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权的有关规定由其他行政部门实施的", "依照其规定执行", .refer⟩
theorem rule_802428894222_54 (e : Evidence) :
    inspectCase check_802428894222_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_802428894222_54.situation = .yes ∧ e.responseScope check_802428894222_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_802428894222_54.branch e = .yes ∧
    e.record check_802428894222_54.branch check_802428894222_54.response = .yes :=
  documented_iff check_802428894222_54 e
example : tests check_802428894222_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第九十条（节选）　本章规定的行政处罚，按照相对集中行政处罚权的有关规定由综合执法部门实施的，依照其规定。
处理依据转引核对
-/
def check_8eaa158c8689_90 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权的有关规定由综合执法部门实施的", "依照其规定", .refer⟩
theorem rule_8eaa158c8689_90 (e : Evidence) :
    inspectCase check_8eaa158c8689_90 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8eaa158c8689_90.situation = .yes ∧ e.responseScope check_8eaa158c8689_90.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8eaa158c8689_90.branch e = .yes ∧
    e.record check_8eaa158c8689_90.branch check_8eaa158c8689_90.response = .yes :=
  documented_iff check_8eaa158c8689_90 e
example : tests check_8eaa158c8689_90 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
原文节选
第十四条（节选）　本规定所规定的行政处罚，依照相对集中行政处罚权或者综合行政执法的有关规定，由综合执法部门处罚的，从其规定。
处理依据转引核对
-/
def check_927fb20ea6c5_14 : Rule :=
  ⟨"本规定所规定的行政处罚，依照相对集中行政处罚权或者综合行政执法的有关规定，由综合执法部门处罚的", "从其规定", .refer⟩
theorem rule_927fb20ea6c5_14 (e : Evidence) :
    inspectCase check_927fb20ea6c5_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_927fb20ea6c5_14.situation = .yes ∧ e.responseScope check_927fb20ea6c5_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_927fb20ea6c5_14.branch e = .yes ∧
    e.record check_927fb20ea6c5_14.branch check_927fb20ea6c5_14.response = .yes :=
  documented_iff check_927fb20ea6c5_14 e
example : tests check_927fb20ea6c5_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第二十二条（节选）　对违反《中华人民共和国集会游行示威法》、《山东省实施〈中华人民共和国集会游行示威法〉办法》和本规定的，依法追究其法律责任。
追责前提及认定核对
-/
def check_17611a428358_22 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》、《山东省实施〈中华人民共和国集会游行示威法〉办法》和本规定的", "依法追究其法律责任", .liability⟩
theorem rule_17611a428358_22 (e : Evidence) :
    inspectCase check_17611a428358_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_17611a428358_22.situation = .yes ∧ e.responseScope check_17611a428358_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_17611a428358_22.branch e = .yes ∧
    e.record check_17611a428358_22.branch check_17611a428358_22.response = .yes :=
  documented_iff check_17611a428358_22 e
example : tests check_17611a428358_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第四十五条（节选）　本章规定的行政处罚，按照相对集中行政处罚权有关规定由综合执法部门实施的，从其规定。
处理依据转引核对
-/
def check_018cd44129b4_45 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权有关规定由综合执法部门实施的", "从其规定", .refer⟩
theorem rule_018cd44129b4_45 (e : Evidence) :
    inspectCase check_018cd44129b4_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_018cd44129b4_45.situation = .yes ∧ e.responseScope check_018cd44129b4_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_018cd44129b4_45.branch e = .yes ∧
    e.record check_018cd44129b4_45.branch check_018cd44129b4_45.response = .yes :=
  documented_iff check_018cd44129b4_45 e
example : tests check_018cd44129b4_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
