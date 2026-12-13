import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三十四条（节选）　服务业的经营者知道或者应当知道属于本条例第八条规定的产品而将其用于经营性服务的，按照违法使用的产品（包括已使用和尚未使用的产品）的货值金额，依照本条例第二十七条至第三十条对销售者的处罚规定处罚。
明列前提下的处理依据转引核对
-/
def check_1987789056d3_34 : Rule :=
  ⟨"服务业的经营者知道或者应当知道属于本条例第八条规定的产品而将其用于经营性服务的", "按照违法使用的产品（包括已使用和尚未使用的产品）的货值金额，依照本条例第二十七条至第三十条对销售者的处罚规定处罚", .refer⟩
theorem rule_1987789056d3_34 (e : Evidence) :
    inspectCase check_1987789056d3_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1987789056d3_34.situation = .yes ∧ e.responseScope check_1987789056d3_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1987789056d3_34.branch e = .yes ∧
    e.record check_1987789056d3_34.branch check_1987789056d3_34.response = .yes :=
  documented_iff check_1987789056d3_34 e
example : tests check_1987789056d3_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三十八条（节选）　隐匿、转移、变卖、损毁被依法查封、扣押物品的，处被隐匿、转移、变卖、损毁物品货值金额等值以上三倍以下的罚款；
明列前提下的处罚条件及认定核对
-/
def check_1987789056d3_38 : Rule :=
  ⟨"隐匿、转移、变卖、损毁被依法查封、扣押物品的", "处被隐匿、转移、变卖、损毁物品货值金额等值以上三倍以下的罚款", .impose⟩
theorem rule_1987789056d3_38 (e : Evidence) :
    inspectCase check_1987789056d3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1987789056d3_38.situation = .yes ∧ e.responseScope check_1987789056d3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1987789056d3_38.branch e = .yes ∧
    e.record check_1987789056d3_38.branch check_1987789056d3_38.response = .yes :=
  documented_iff check_1987789056d3_38 e
example : tests check_1987789056d3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第四十五条（节选）　矿山企业违反《矿山安全法》和本办法规定，造成职工急性中毒事故或者伤亡事故的，依照《中华人民共和国劳动法》等法律、法规有关规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_faaa796157c7_45 : Rule :=
  ⟨"矿山企业违反《矿山安全法》和本办法规定，造成职工急性中毒事故或者伤亡事故的", "依照《中华人民共和国劳动法》等法律、法规有关规定予以处罚", .impose⟩
theorem rule_faaa796157c7_45 (e : Evidence) :
    inspectCase check_faaa796157c7_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_faaa796157c7_45.situation = .yes ∧ e.responseScope check_faaa796157c7_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_faaa796157c7_45.branch e = .yes ∧
    e.record check_faaa796157c7_45.branch check_faaa796157c7_45.response = .yes :=
  documented_iff check_faaa796157c7_45 e
example : tests check_faaa796157c7_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第四十六条（节选）　矿山企业主管人员违章指挥，强令工人冒险作业，或者对矿山事故隐患不采取措施，因而发生重大伤亡事故的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_faaa796157c7_46 : Rule :=
  ⟨"矿山企业主管人员违章指挥，强令工人冒险作业，或者对矿山事故隐患不采取措施，因而发生重大伤亡事故的", "依法追究刑事责任", .liability⟩
theorem rule_faaa796157c7_46 (e : Evidence) :
    inspectCase check_faaa796157c7_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_faaa796157c7_46.situation = .yes ∧ e.responseScope check_faaa796157c7_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_faaa796157c7_46.branch e = .yes ∧
    e.record check_faaa796157c7_46.branch check_faaa796157c7_46.response = .yes :=
  documented_iff check_faaa796157c7_46 e
example : tests check_faaa796157c7_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第十三条（节选）　上级文物行政部门应当加强对下级文物行政部门执法活动的指导、监督，发现下级文物行政部门查处的案件有错误的，应当责令及时纠正，必要时可以依法直接处理。
明列前提下的责令事项及前提核对
-/
def check_50e39c7537f2_13 : Rule :=
  ⟨"上级文物行政部门应当加强对下级文物行政部门执法活动的指导、监督，发现下级文物行政部门查处的案件有错误的", "应当责令及时纠正，必要时可以依法直接处理", .rectify⟩
theorem rule_50e39c7537f2_13 (e : Evidence) :
    inspectCase check_50e39c7537f2_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50e39c7537f2_13.situation = .yes ∧ e.responseScope check_50e39c7537f2_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50e39c7537f2_13.branch e = .yes ∧
    e.record check_50e39c7537f2_13.branch check_50e39c7537f2_13.response = .yes :=
  documented_iff check_50e39c7537f2_13 e
example : tests check_50e39c7537f2_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第十八条（节选）　违反本条例规定，造成重大水污染事故，致使公私财产遭受重大损失或者人身伤亡的严重后果的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_d16b582efcd8_18 : Rule :=
  ⟨"违反本条例规定，造成重大水污染事故，致使公私财产遭受重大损失或者人身伤亡的严重后果的", "依法追究刑事责任", .liability⟩
theorem rule_d16b582efcd8_18 (e : Evidence) :
    inspectCase check_d16b582efcd8_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d16b582efcd8_18.situation = .yes ∧ e.responseScope check_d16b582efcd8_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d16b582efcd8_18.branch e = .yes ∧
    e.record check_d16b582efcd8_18.branch check_d16b582efcd8_18.response = .yes :=
  documented_iff check_d16b582efcd8_18 e
example : tests check_d16b582efcd8_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
