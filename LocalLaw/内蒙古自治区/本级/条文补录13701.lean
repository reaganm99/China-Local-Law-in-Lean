import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第十六条（节选）　违反本条例规定的，依照《中华人民共和国价格法》和国家有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_b691a735d832_16 : Rule :=
  ⟨"违反本条例规定的", "依照《中华人民共和国价格法》和国家有关法律、法规的规定予以处罚", .refer⟩
theorem rule_b691a735d832_16 (e : Evidence) :
    inspectCase check_b691a735d832_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b691a735d832_16.situation = .yes ∧ e.responseScope check_b691a735d832_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b691a735d832_16.branch e = .yes ∧
    e.record check_b691a735d832_16.branch check_b691a735d832_16.response = .yes :=
  documented_iff check_b691a735d832_16 e
example : tests check_b691a735d832_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第五十一条（节选）　违反本条例规定，未经批准或者未按批准的绿化工程设计方案进行施工的，责令停止施工，限期改正或者采取其他补救措施。
责令事项及前提核对
-/
def check_06852a159302_51 : Rule :=
  ⟨"违反本条例规定，未经批准或者未按批准的绿化工程设计方案进行施工的", "责令停止施工，限期改正或者采取其他补救措施", .rectify⟩
theorem rule_06852a159302_51 (e : Evidence) :
    inspectCase check_06852a159302_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06852a159302_51.situation = .yes ∧ e.responseScope check_06852a159302_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06852a159302_51.branch e = .yes ∧
    e.record check_06852a159302_51.branch check_06852a159302_51.response = .yes :=
  documented_iff check_06852a159302_51 e
example : tests check_06852a159302_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第五十三条（节选）　违反本办法规定，未经旗县级以上人民政府林业和草原主管部门审核同意，擅自改变林地用途的，由旗县级以上人民政府林业和草原主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
责令事项及前提核对
-/
def check_b5fc6387a56f_53 : Rule :=
  ⟨"违反本办法规定，未经旗县级以上人民政府林业和草原主管部门审核同意，擅自改变林地用途的", "由旗县级以上人民政府林业和草原主管部门责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款", .rectify⟩
theorem rule_b5fc6387a56f_53 (e : Evidence) :
    inspectCase check_b5fc6387a56f_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5fc6387a56f_53.situation = .yes ∧ e.responseScope check_b5fc6387a56f_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5fc6387a56f_53.branch e = .yes ∧
    e.record check_b5fc6387a56f_53.branch check_b5fc6387a56f_53.response = .yes :=
  documented_iff check_b5fc6387a56f_53 e
example : tests check_b5fc6387a56f_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第五十三条（节选）　违反本办法规定，未按照国家和自治区有关规定评定、核发《中华人民共和国残疾人证》的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_19b0aed66228_53 : Rule :=
  ⟨"违反本办法规定，未按照国家和自治区有关规定评定、核发《中华人民共和国残疾人证》的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_19b0aed66228_53 (e : Evidence) :
    inspectCase check_19b0aed66228_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19b0aed66228_53.situation = .yes ∧ e.responseScope check_19b0aed66228_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19b0aed66228_53.branch e = .yes ∧
    e.record check_19b0aed66228_53.branch check_19b0aed66228_53.response = .yes :=
  documented_iff check_19b0aed66228_53 e
example : tests check_19b0aed66228_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第四十条（节选）　违反本办法第十四条、第十八条、第十九条规定的，按照防洪法的有关规定追究法律责任。
处理依据转引核对
-/
def check_0f110ce352aa_40 : Rule :=
  ⟨"违反本办法第十四条、第十八条、第十九条规定的", "按照防洪法的有关规定追究法律责任", .refer⟩
theorem rule_0f110ce352aa_40 (e : Evidence) :
    inspectCase check_0f110ce352aa_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f110ce352aa_40.situation = .yes ∧ e.responseScope check_0f110ce352aa_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f110ce352aa_40.branch e = .yes ∧
    e.record check_0f110ce352aa_40.branch check_0f110ce352aa_40.response = .yes :=
  documented_iff check_0f110ce352aa_40 e
example : tests check_0f110ce352aa_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第二十四条（节选）　违反《集会游行示威法》和本办法举行集会、游行、示威的，依照《集会游行示威法》的规定追究法律责任。
处理依据转引核对
-/
def check_c1c170cfee18_24 : Rule :=
  ⟨"违反《集会游行示威法》和本办法举行集会、游行、示威的", "依照《集会游行示威法》的规定追究法律责任", .refer⟩
theorem rule_c1c170cfee18_24 (e : Evidence) :
    inspectCase check_c1c170cfee18_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c1c170cfee18_24.situation = .yes ∧ e.responseScope check_c1c170cfee18_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c1c170cfee18_24.branch e = .yes ∧
    e.record check_c1c170cfee18_24.branch check_c1c170cfee18_24.response = .yes :=
  documented_iff check_c1c170cfee18_24 e
example : tests check_c1c170cfee18_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第七十二条（节选）　违反本条例规定的行为，《中华人民共和国未成年人保护法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_061993441a02_72 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国未成年人保护法》和国家有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_061993441a02_72 (e : Evidence) :
    inspectCase check_061993441a02_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_061993441a02_72.situation = .yes ∧ e.responseScope check_061993441a02_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_061993441a02_72.branch e = .yes ∧
    e.record check_061993441a02_72.branch check_061993441a02_72.response = .yes :=
  documented_iff check_061993441a02_72 e
example : tests check_061993441a02_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第七十九条（节选）　旗县级人民政府物业行政主管部门行使的处罚权，按照国家和自治区有关规定由城市管理综合执法部门或者街道办事处、苏木乡镇人民政府相对集中行使行政处罚权进行综合执法的，按照有关规定执行。
处理依据转引核对
-/
def check_3a4804a65aff_79 : Rule :=
  ⟨"旗县级人民政府物业行政主管部门行使的处罚权，按照国家和自治区有关规定由城市管理综合执法部门或者街道办事处、苏木乡镇人民政府相对集中行使行政处罚权进行综合执法的", "按照有关规定执行", .refer⟩
theorem rule_3a4804a65aff_79 (e : Evidence) :
    inspectCase check_3a4804a65aff_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a4804a65aff_79.situation = .yes ∧ e.responseScope check_3a4804a65aff_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a4804a65aff_79.branch e = .yes ∧
    e.record check_3a4804a65aff_79.branch check_3a4804a65aff_79.response = .yes :=
  documented_iff check_3a4804a65aff_79 e
example : tests check_3a4804a65aff_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第六十一条（节选）　旗县级人民政府相关部门行使的处罚权，按照国家和自治区有关规定由城市管理综合执法部门或者街道办事处、苏木乡镇人民政府相对集中行使行政处罚权进行综合执法的，按照有关规定执行。
处理依据转引核对
-/
def check_ebdd3694c9a4_61 : Rule :=
  ⟨"旗县级人民政府相关部门行使的处罚权，按照国家和自治区有关规定由城市管理综合执法部门或者街道办事处、苏木乡镇人民政府相对集中行使行政处罚权进行综合执法的", "按照有关规定执行", .refer⟩
theorem rule_ebdd3694c9a4_61 (e : Evidence) :
    inspectCase check_ebdd3694c9a4_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ebdd3694c9a4_61.situation = .yes ∧ e.responseScope check_ebdd3694c9a4_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ebdd3694c9a4_61.branch e = .yes ∧
    e.record check_ebdd3694c9a4_61.branch check_ebdd3694c9a4_61.response = .yes :=
  documented_iff check_ebdd3694c9a4_61 e
example : tests check_ebdd3694c9a4_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第三十三条（节选）　对违反国家统计法律、法规和本条例构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_1ff5b670963e_33 : Rule :=
  ⟨"对违反国家统计法律、法规和本条例构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_1ff5b670963e_33 (e : Evidence) :
    inspectCase check_1ff5b670963e_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ff5b670963e_33.situation = .yes ∧ e.responseScope check_1ff5b670963e_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ff5b670963e_33.branch e = .yes ∧
    e.record check_1ff5b670963e_33.branch check_1ff5b670963e_33.response = .yes :=
  documented_iff check_1ff5b670963e_33 e
example : tests check_1ff5b670963e_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
