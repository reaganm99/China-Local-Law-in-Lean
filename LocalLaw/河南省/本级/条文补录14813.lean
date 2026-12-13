import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第三十一条（节选）　法律、行政法规对产品质量违法行为有处罚规定的，按照法律、行政法规的有关规定执行。
处理依据转引核对
-/
def check_b58a1ca4ad30_31 : Rule :=
  ⟨"法律、行政法规对产品质量违法行为有处罚规定的", "按照法律、行政法规的有关规定执行", .refer⟩
theorem rule_b58a1ca4ad30_31 (e : Evidence) :
    inspectCase check_b58a1ca4ad30_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b58a1ca4ad30_31.situation = .yes ∧ e.responseScope check_b58a1ca4ad30_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b58a1ca4ad30_31.branch e = .yes ∧
    e.record check_b58a1ca4ad30_31.branch check_b58a1ca4ad30_31.response = .yes :=
  documented_iff check_b58a1ca4ad30_31 e
example : tests check_b58a1ca4ad30_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第四十条（节选）　违反本条例的行为，法律、行政法规已有法律责任规定的，适用其规定。
处理依据转引核对
-/
def check_88c8522c2377_40 : Rule :=
  ⟨"违反本条例的行为，法律、行政法规已有法律责任规定的", "适用其规定", .refer⟩
theorem rule_88c8522c2377_40 (e : Evidence) :
    inspectCase check_88c8522c2377_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88c8522c2377_40.situation = .yes ∧ e.responseScope check_88c8522c2377_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88c8522c2377_40.branch e = .yes ∧
    e.record check_88c8522c2377_40.branch check_88c8522c2377_40.response = .yes :=
  documented_iff check_88c8522c2377_40 e
example : tests check_88c8522c2377_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第四十一条（节选）　地方铁路运输企业违反本条例规定，多收运费、票款或者旅客、货物运输杂费的，按《铁路法》第六十九条规定处理。
处理依据转引核对
-/
def check_0a94fb1f6351_41 : Rule :=
  ⟨"地方铁路运输企业违反本条例规定，多收运费、票款或者旅客、货物运输杂费的", "按《铁路法》第六十九条规定处理", .refer⟩
theorem rule_0a94fb1f6351_41 (e : Evidence) :
    inspectCase check_0a94fb1f6351_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a94fb1f6351_41.situation = .yes ∧ e.responseScope check_0a94fb1f6351_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a94fb1f6351_41.branch e = .yes ∧
    e.record check_0a94fb1f6351_41.branch check_0a94fb1f6351_41.response = .yes :=
  documented_iff check_0a94fb1f6351_41 e
example : tests check_0a94fb1f6351_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四十六条（节选）　违反本办法第十九条规定，开垦二十五度以下、五度以上的荒坡地面积在一万平方米以上，未将开垦方案中的水土保持措施报水行政主管部门备案的，由县级以上人民政府水行政主管部门责令限期改正；逾期不改正的，按照开垦面积，对个人处每平方米一元的罚款，对单位处每平方米五元的罚款。
责令事项及前提核对
-/
def check_2b68b592b27e_46 : Rule :=
  ⟨"违反本办法第十九条规定，开垦二十五度以下、五度以上的荒坡地面积在一万平方米以上，未将开垦方案中的水土保持措施报水行政主管部门备案的", "由县级以上人民政府水行政主管部门责令限期改正", .rectify⟩
theorem rule_2b68b592b27e_46 (e : Evidence) :
    inspectCase check_2b68b592b27e_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b68b592b27e_46.situation = .yes ∧ e.responseScope check_2b68b592b27e_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b68b592b27e_46.branch e = .yes ∧
    e.record check_2b68b592b27e_46.branch check_2b68b592b27e_46.response = .yes :=
  documented_iff check_2b68b592b27e_46 e
example : tests check_2b68b592b27e_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第一百零一条（节选）　县级以上人民政府文化和旅游主管部门或者其他有关部门的工作人员，在旅游管理工作中，违反规定审批、利用职权非法谋取利益、不履行法定职责或者有其他违法行为的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3a12a0ee0679_101 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门或者其他有关部门的工作人员，在旅游管理工作中，违反规定审批、利用职权非法谋取利益、不履行法定职责或者有其他违法行为的", "依法给予处分", .discipline⟩
theorem rule_3a12a0ee0679_101 (e : Evidence) :
    inspectCase check_3a12a0ee0679_101 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a12a0ee0679_101.situation = .yes ∧ e.responseScope check_3a12a0ee0679_101.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a12a0ee0679_101.branch e = .yes ∧
    e.record check_3a12a0ee0679_101.branch check_3a12a0ee0679_101.response = .yes :=
  documented_iff check_3a12a0ee0679_101 e
example : tests check_3a12a0ee0679_101 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_fdb00678f43a_63 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_fdb00678f43a_63 (e : Evidence) :
    inspectCase check_fdb00678f43a_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fdb00678f43a_63.situation = .yes ∧ e.responseScope check_fdb00678f43a_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fdb00678f43a_63.branch e = .yes ∧
    e.record check_fdb00678f43a_63.branch check_fdb00678f43a_63.response = .yes :=
  documented_iff check_fdb00678f43a_63 e
example : tests check_fdb00678f43a_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第三十二条（节选）　违反气象法律、行政法规和本条例的行为，气象法律、行政法规有处罚规定的，由有关气象主管机构或者法律、行政法规规定的部门依法予以处罚。
处罚条件及认定核对
-/
def check_62eec632d8a4_32 : Rule :=
  ⟨"违反气象法律、行政法规和本条例的行为，气象法律、行政法规有处罚规定的", "由有关气象主管机构或者法律、行政法规规定的部门依法予以处罚", .impose⟩
theorem rule_62eec632d8a4_32 (e : Evidence) :
    inspectCase check_62eec632d8a4_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62eec632d8a4_32.situation = .yes ∧ e.responseScope check_62eec632d8a4_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62eec632d8a4_32.branch e = .yes ∧
    e.record check_62eec632d8a4_32.branch check_62eec632d8a4_32.response = .yes :=
  documented_iff check_62eec632d8a4_32 e
example : tests check_62eec632d8a4_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第四十二条（节选）　县级以上人民政府人力资源社会保障等部门及其工作人员违反本条例规定，在职业培训工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_04015588d653_42 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障等部门及其工作人员违反本条例规定，在职业培训工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_04015588d653_42 (e : Evidence) :
    inspectCase check_04015588d653_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04015588d653_42.situation = .yes ∧ e.responseScope check_04015588d653_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04015588d653_42.branch e = .yes ∧
    e.record check_04015588d653_42.branch check_04015588d653_42.response = .yes :=
  documented_iff check_04015588d653_42 e
example : tests check_04015588d653_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十六条（节选）　行政执法机关在行政执法过程中，发现违法行为涉嫌构成犯罪的，应当按照国家有关规定及时将案件移送司法机关处理。
处理依据转引核对
-/
def check_65b80b004d44_36 : Rule :=
  ⟨"行政执法机关在行政执法过程中，发现违法行为涉嫌构成犯罪的", "应当按照国家有关规定及时将案件移送司法机关处理", .refer⟩
theorem rule_65b80b004d44_36 (e : Evidence) :
    inspectCase check_65b80b004d44_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65b80b004d44_36.situation = .yes ∧ e.responseScope check_65b80b004d44_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65b80b004d44_36.branch e = .yes ∧
    e.record check_65b80b004d44_36.branch check_65b80b004d44_36.response = .yes :=
  documented_iff check_65b80b004d44_36 e
example : tests check_65b80b004d44_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第四十二条（节选）　为社会提供服务的计量检定机构出具错误数据，给当事人造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_12406aee531a_42 : Rule :=
  ⟨"为社会提供服务的计量检定机构出具错误数据，给当事人造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_12406aee531a_42 (e : Evidence) :
    inspectCase check_12406aee531a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12406aee531a_42.situation = .yes ∧ e.responseScope check_12406aee531a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12406aee531a_42.branch e = .yes ∧
    e.record check_12406aee531a_42.branch check_12406aee531a_42.response = .yes :=
  documented_iff check_12406aee531a_42 e
example : tests check_12406aee531a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_79fafb9e3bc0_40 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_79fafb9e3bc0_40 (e : Evidence) :
    inspectCase check_79fafb9e3bc0_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79fafb9e3bc0_40.situation = .yes ∧ e.responseScope check_79fafb9e3bc0_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79fafb9e3bc0_40.branch e = .yes ∧
    e.record check_79fafb9e3bc0_40.branch check_79fafb9e3bc0_40.response = .yes :=
  documented_iff check_79fafb9e3bc0_40 e
example : tests check_79fafb9e3bc0_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
