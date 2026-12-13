import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第二十五条（节选）　劳动和社会保险监察人员滥用职权、徇私舞弊、玩忽职守，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_2b221d147d5a_25 : Rule :=
  ⟨"劳动和社会保险监察人员滥用职权、徇私舞弊、玩忽职守，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2b221d147d5a_25 (e : Evidence) :
    inspectCase check_2b221d147d5a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b221d147d5a_25.situation = .yes ∧ e.responseScope check_2b221d147d5a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b221d147d5a_25.branch e = .yes ∧
    e.record check_2b221d147d5a_25.branch check_2b221d147d5a_25.response = .yes :=
  documented_iff check_2b221d147d5a_25 e
example : tests check_2b221d147d5a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十二条（节选）　违反本条例，当事人未按规定及时缴纳市政设施管理有关费用的，城市市政设施管理机构可责令限期缴纳。
责令事项及前提核对
-/
def check_ab2ca66d99b5_52 : Rule :=
  ⟨"违反本条例，当事人未按规定及时缴纳市政设施管理有关费用的", "城市市政设施管理机构可责令限期缴纳", .rectify⟩
theorem rule_ab2ca66d99b5_52 (e : Evidence) :
    inspectCase check_ab2ca66d99b5_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab2ca66d99b5_52.situation = .yes ∧ e.responseScope check_ab2ca66d99b5_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab2ca66d99b5_52.branch e = .yes ∧
    e.record check_ab2ca66d99b5_52.branch check_ab2ca66d99b5_52.response = .yes :=
  documented_iff check_ab2ca66d99b5_52 e
example : tests check_ab2ca66d99b5_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十三条（节选）　违反本条例的行为，涉及其他部门管理权限的，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_ab2ca66d99b5_53 : Rule :=
  ⟨"违反本条例的行为，涉及其他部门管理权限的", "由有关部门依法予以处罚", .impose⟩
theorem rule_ab2ca66d99b5_53 (e : Evidence) :
    inspectCase check_ab2ca66d99b5_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab2ca66d99b5_53.situation = .yes ∧ e.responseScope check_ab2ca66d99b5_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab2ca66d99b5_53.branch e = .yes ∧
    e.record check_ab2ca66d99b5_53.branch check_ab2ca66d99b5_53.response = .yes :=
  documented_iff check_ab2ca66d99b5_53 e
example : tests check_ab2ca66d99b5_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第十四条（节选）　违反第七条第二款、第十一条规定，依照有关法律、法规规定予以处罚。
处理依据转引核对
-/
def check_f432d589e71f_14 : Rule :=
  ⟨"违反第七条第二款、第十一条规定", "依照有关法律、法规规定予以处罚", .refer⟩
theorem rule_f432d589e71f_14 (e : Evidence) :
    inspectCase check_f432d589e71f_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f432d589e71f_14.situation = .yes ∧ e.responseScope check_f432d589e71f_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f432d589e71f_14.branch e = .yes ∧
    e.record check_f432d589e71f_14.branch check_f432d589e71f_14.response = .yes :=
  documented_iff check_f432d589e71f_14 e
example : tests check_f432d589e71f_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五十四条（节选）　客运经营者违反本条例第三十三条第二款规定的，由道路运输主管部门依照《道路旅客运输及客运站管理规定》第一百条规定予以处罚。
处罚条件及认定核对
-/
def check_fbac4d2b03b2_54 : Rule :=
  ⟨"客运经营者违反本条例第三十三条第二款规定的", "由道路运输主管部门依照《道路旅客运输及客运站管理规定》第一百条规定予以处罚", .impose⟩
theorem rule_fbac4d2b03b2_54 (e : Evidence) :
    inspectCase check_fbac4d2b03b2_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbac4d2b03b2_54.situation = .yes ∧ e.responseScope check_fbac4d2b03b2_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbac4d2b03b2_54.branch e = .yes ∧
    e.record check_fbac4d2b03b2_54.branch check_fbac4d2b03b2_54.response = .yes :=
  documented_iff check_fbac4d2b03b2_54 e
example : tests check_fbac4d2b03b2_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五十七条（节选）　违反本条例第三十七条规定，景区经营者未标明门票价格的，由价格主管部门依照《中华人民共和国价格法》第四十二条规定予以处罚；实行政府定价、政府指导价的景区经营者强行出售联票、套票或者将门票与配套服务捆绑销售的，由价格主管部门依照《价格违法行为行政处罚规定》第九条规定予以处罚。
处罚条件及认定核对
-/
def check_fbac4d2b03b2_57 : Rule :=
  ⟨"违反本条例第三十七条规定，景区经营者未标明门票价格的", "由价格主管部门依照《中华人民共和国价格法》第四十二条规定予以处罚", .impose⟩
theorem rule_fbac4d2b03b2_57 (e : Evidence) :
    inspectCase check_fbac4d2b03b2_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbac4d2b03b2_57.situation = .yes ∧ e.responseScope check_fbac4d2b03b2_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbac4d2b03b2_57.branch e = .yes ∧
    e.record check_fbac4d2b03b2_57.branch check_fbac4d2b03b2_57.response = .yes :=
  documented_iff check_fbac4d2b03b2_57 e
example : tests check_fbac4d2b03b2_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五十九条（节选）　旅行社违反本条例第四十一条规定的，由旅游主管部门依照《旅行社条例》第五十条规定处罚。
处罚条件及认定核对
-/
def check_fbac4d2b03b2_59 : Rule :=
  ⟨"旅行社违反本条例第四十一条规定的", "由旅游主管部门依照《旅行社条例》第五十条规定处罚", .impose⟩
theorem rule_fbac4d2b03b2_59 (e : Evidence) :
    inspectCase check_fbac4d2b03b2_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbac4d2b03b2_59.situation = .yes ∧ e.responseScope check_fbac4d2b03b2_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbac4d2b03b2_59.branch e = .yes ∧
    e.record check_fbac4d2b03b2_59.branch check_fbac4d2b03b2_59.response = .yes :=
  documented_iff check_fbac4d2b03b2_59 e
example : tests check_fbac4d2b03b2_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第六十条（节选）　旅游经营者违反本条例第四十三条第一款、第三款规定的，由有关主管部门依照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_fbac4d2b03b2_60 : Rule :=
  ⟨"旅游经营者违反本条例第四十三条第一款、第三款规定的", "由有关主管部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_fbac4d2b03b2_60 (e : Evidence) :
    inspectCase check_fbac4d2b03b2_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbac4d2b03b2_60.situation = .yes ∧ e.responseScope check_fbac4d2b03b2_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbac4d2b03b2_60.branch e = .yes ∧
    e.record check_fbac4d2b03b2_60.branch check_fbac4d2b03b2_60.response = .yes :=
  documented_iff check_fbac4d2b03b2_60 e
example : tests check_fbac4d2b03b2_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第六十一条（节选）　旅游主管部门及有关部门工作人员在监督管理工作中，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_fbac4d2b03b2_61 : Rule :=
  ⟨"旅游主管部门及有关部门工作人员在监督管理工作中，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_fbac4d2b03b2_61 (e : Evidence) :
    inspectCase check_fbac4d2b03b2_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbac4d2b03b2_61.situation = .yes ∧ e.responseScope check_fbac4d2b03b2_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbac4d2b03b2_61.branch e = .yes ∧
    e.record check_fbac4d2b03b2_61.branch check_fbac4d2b03b2_61.response = .yes :=
  documented_iff check_fbac4d2b03b2_61 e
example : tests check_fbac4d2b03b2_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第五十六条（节选）　行使海洋环境保护监督管理职责的部门、机构及其他有关机关的工作人员玩忽职守、滥用职权、徇私舞弊，造成海洋环境污染损害尚未构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_5dad91f0e2d5_56 : Rule :=
  ⟨"行使海洋环境保护监督管理职责的部门、机构及其他有关机关的工作人员玩忽职守、滥用职权、徇私舞弊，造成海洋环境污染损害尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_5dad91f0e2d5_56 (e : Evidence) :
    inspectCase check_5dad91f0e2d5_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5dad91f0e2d5_56.situation = .yes ∧ e.responseScope check_5dad91f0e2d5_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5dad91f0e2d5_56.branch e = .yes ∧
    e.record check_5dad91f0e2d5_56.branch check_5dad91f0e2d5_56.response = .yes :=
  documented_iff check_5dad91f0e2d5_56 e
example : tests check_5dad91f0e2d5_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律、法规另有规定的，依照法律、法规的规定处罚。
处理依据转引核对
-/
def check_f8dcfaf8042b_45 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规另有规定的", "依照法律、法规的规定处罚", .refer⟩
theorem rule_f8dcfaf8042b_45 (e : Evidence) :
    inspectCase check_f8dcfaf8042b_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8dcfaf8042b_45.situation = .yes ∧ e.responseScope check_f8dcfaf8042b_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8dcfaf8042b_45.branch e = .yes ∧
    e.record check_f8dcfaf8042b_45.branch check_f8dcfaf8042b_45.response = .yes :=
  documented_iff check_f8dcfaf8042b_45 e
example : tests check_f8dcfaf8042b_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第二十二条（节选）　违反本条例第十八条规定，造成增养殖海域污染的，由海洋渔业行政主管部门按照渔业水域污染的有关规定处罚。
处罚条件及认定核对
-/
def check_dd30426d3c99_22 : Rule :=
  ⟨"违反本条例第十八条规定，造成增养殖海域污染的", "由海洋渔业行政主管部门按照渔业水域污染的有关规定处罚", .impose⟩
theorem rule_dd30426d3c99_22 (e : Evidence) :
    inspectCase check_dd30426d3c99_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd30426d3c99_22.situation = .yes ∧ e.responseScope check_dd30426d3c99_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd30426d3c99_22.branch e = .yes ∧
    e.record check_dd30426d3c99_22.branch check_dd30426d3c99_22.response = .yes :=
  documented_iff check_dd30426d3c99_22 e
example : tests check_dd30426d3c99_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第七十四条（节选）　生态环境主管部门和其他负有环境保护监督管理职责的部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，由本级人民政府、上级人民政府主管部门依据职权责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_320925f3caed_74 : Rule :=
  ⟨"生态环境主管部门和其他负有环境保护监督管理职责的部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", "由本级人民政府、上级人民政府主管部门依据职权责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_320925f3caed_74 (e : Evidence) :
    inspectCase check_320925f3caed_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_320925f3caed_74.situation = .yes ∧ e.responseScope check_320925f3caed_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_320925f3caed_74.branch e = .yes ∧
    e.record check_320925f3caed_74.branch check_320925f3caed_74.response = .yes :=
  documented_iff check_320925f3caed_74 e
example : tests check_320925f3caed_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
