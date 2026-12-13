import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三十九条（节选）　其他对敦煌莫高窟文物、建筑物、构筑物及其环境风貌造成损毁、破坏或者污染的行为，有关法律、法规已有处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_5c4892e7d977_39 : Rule :=
  ⟨"其他对敦煌莫高窟文物、建筑物、构筑物及其环境风貌造成损毁、破坏或者污染的行为，有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_5c4892e7d977_39 (e : Evidence) :
    inspectCase check_5c4892e7d977_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c4892e7d977_39.situation = .yes ∧ e.responseScope check_5c4892e7d977_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c4892e7d977_39.branch e = .yes ∧
    e.record check_5c4892e7d977_39.branch check_5c4892e7d977_39.response = .yes :=
  documented_iff check_5c4892e7d977_39 e
example : tests check_5c4892e7d977_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第四十条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本条例第二十六条规定及时向公安机关报案，造成严重后果的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_861fa29a8974_40 : Rule :=
  ⟨"学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本条例第二十六条规定及时向公安机关报案，造成严重后果的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_861fa29a8974_40 (e : Evidence) :
    inspectCase check_861fa29a8974_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_861fa29a8974_40.situation = .yes ∧ e.responseScope check_861fa29a8974_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_861fa29a8974_40.branch e = .yes ∧
    e.record check_861fa29a8974_40.branch check_861fa29a8974_40.response = .yes :=
  documented_iff check_861fa29a8974_40 e
example : tests check_861fa29a8974_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第八十一条（节选）　宗教团体、宗教院校、宗教活动场所违反国家有关财务、会计、资产、税收管理规定的，由财政、税务等部门依据相关规定进行处罚；
明示条件分句·处罚条件及认定核对
-/
def check_4bc68c1b298e_81 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所违反国家有关财务、会计、资产、税收管理规定的", "由财政、税务等部门依据相关规定进行处罚", .impose⟩
theorem rule_4bc68c1b298e_81 (e : Evidence) :
    inspectCase check_4bc68c1b298e_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bc68c1b298e_81.situation = .yes ∧ e.responseScope check_4bc68c1b298e_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bc68c1b298e_81.branch e = .yes ∧
    e.record check_4bc68c1b298e_81.branch check_4bc68c1b298e_81.response = .yes :=
  documented_iff check_4bc68c1b298e_81 e
example : tests check_4bc68c1b298e_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第八十七条（节选）　违反本条例规定，宗教教职人员未经审批擅自跨区域主持宗教活动的，由县级以上宗教事务部门给予警告，责令停止活动；
明示条件分句·处罚条件及认定核对
-/
def check_4bc68c1b298e_87 : Rule :=
  ⟨"违反本条例规定，宗教教职人员未经审批擅自跨区域主持宗教活动的", "由县级以上宗教事务部门给予警告，责令停止活动", .impose⟩
theorem rule_4bc68c1b298e_87 (e : Evidence) :
    inspectCase check_4bc68c1b298e_87 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bc68c1b298e_87.situation = .yes ∧ e.responseScope check_4bc68c1b298e_87.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bc68c1b298e_87.branch e = .yes ∧
    e.record check_4bc68c1b298e_87.branch check_4bc68c1b298e_87.response = .yes :=
  documented_iff check_4bc68c1b298e_87 e
example : tests check_4bc68c1b298e_87 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十四条（节选）　侵占和破坏学校场地、房屋和设备，扰乱学校教学秩序的，由当地人民政府或教育行政主管部门责令返还财产，恢复原状，赔偿损失；
明示条件分句·责令事项及前提核对
-/
def check_8ea3a0226edc_44 : Rule :=
  ⟨"侵占和破坏学校场地、房屋和设备，扰乱学校教学秩序的", "由当地人民政府或教育行政主管部门责令返还财产，恢复原状，赔偿损失", .rectify⟩
theorem rule_8ea3a0226edc_44 (e : Evidence) :
    inspectCase check_8ea3a0226edc_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ea3a0226edc_44.situation = .yes ∧ e.responseScope check_8ea3a0226edc_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ea3a0226edc_44.branch e = .yes ∧
    e.record check_8ea3a0226edc_44.branch check_8ea3a0226edc_44.response = .yes :=
  documented_iff check_8ea3a0226edc_44 e
example : tests check_8ea3a0226edc_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第六十五条（节选）　违反本办法规定，侵害森林、林木、林地的所有者或者使用者的合法权益的，依法承担侵权责任。
明示条件分句·追责前提及认定核对
-/
def check_f705b04fed9c_65 : Rule :=
  ⟨"违反本办法规定，侵害森林、林木、林地的所有者或者使用者的合法权益的", "依法承担侵权责任", .liability⟩
theorem rule_f705b04fed9c_65 (e : Evidence) :
    inspectCase check_f705b04fed9c_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f705b04fed9c_65.situation = .yes ∧ e.responseScope check_f705b04fed9c_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f705b04fed9c_65.branch e = .yes ∧
    e.record check_f705b04fed9c_65.branch check_f705b04fed9c_65.response = .yes :=
  documented_iff check_f705b04fed9c_65 e
example : tests check_f705b04fed9c_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第三十三条（节选）　违反本办法第九条规定给予结婚登记的，婚姻登记机关或其上级主管部门应对责任人给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_27584b7c4922_33 : Rule :=
  ⟨"违反本办法第九条规定给予结婚登记的", "婚姻登记机关或其上级主管部门应对责任人给予行政处分", .discipline⟩
theorem rule_27584b7c4922_33 (e : Evidence) :
    inspectCase check_27584b7c4922_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27584b7c4922_33.situation = .yes ∧ e.responseScope check_27584b7c4922_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27584b7c4922_33.branch e = .yes ∧
    e.record check_27584b7c4922_33.branch check_27584b7c4922_33.response = .yes :=
  documented_iff check_27584b7c4922_33 e
example : tests check_27584b7c4922_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十七条（节选）　矿山安全检测、检验机构违反本办法第九条第二款规定的，由省劳动行政主管部门责令限期改正，直至取消检测、检验资格；
明示条件分句·责令事项及前提核对
-/
def check_921601252106_27 : Rule :=
  ⟨"矿山安全检测、检验机构违反本办法第九条第二款规定的", "由省劳动行政主管部门责令限期改正，直至取消检测、检验资格", .rectify⟩
theorem rule_921601252106_27 (e : Evidence) :
    inspectCase check_921601252106_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_921601252106_27.situation = .yes ∧ e.responseScope check_921601252106_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_921601252106_27.branch e = .yes ∧
    e.record check_921601252106_27.branch check_921601252106_27.response = .yes :=
  documented_iff check_921601252106_27 e
example : tests check_921601252106_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第三十六条（节选）　违反本条例规定，依照法律、行政法规除给予单位罚款处罚外，还应当对单位直接负责的主管人员和其他直接责任人员处以罚款的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_87475d177329_36 : Rule :=
  ⟨"违反本条例规定，依照法律、行政法规除给予单位罚款处罚外，还应当对单位直接负责的主管人员和其他直接责任人员处以罚款的", "从其规定", .refer⟩
theorem rule_87475d177329_36 (e : Evidence) :
    inspectCase check_87475d177329_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87475d177329_36.situation = .yes ∧ e.responseScope check_87475d177329_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87475d177329_36.branch e = .yes ∧
    e.record check_87475d177329_36.branch check_87475d177329_36.response = .yes :=
  documented_iff check_87475d177329_36 e
example : tests check_87475d177329_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三十四条（节选）　违反本条例规定的，按照《中华人民共和国种子法》和其他有关法律法规的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_72699bfb0296_34 : Rule :=
  ⟨"违反本条例规定的", "按照《中华人民共和国种子法》和其他有关法律法规的规定予以处罚", .refer⟩
theorem rule_72699bfb0296_34 (e : Evidence) :
    inspectCase check_72699bfb0296_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72699bfb0296_34.situation = .yes ∧ e.responseScope check_72699bfb0296_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72699bfb0296_34.branch e = .yes ∧
    e.record check_72699bfb0296_34.branch check_72699bfb0296_34.response = .yes :=
  documented_iff check_72699bfb0296_34 e
example : tests check_72699bfb0296_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十条（节选）　消费者因购买、使用商品或者接受服务受到人身、财产损害的，享有依法获得赔偿的权利。
明示条件分句·赔偿和致损归属核对
-/
def check_f0d85173c229_10 : Rule :=
  ⟨"消费者因购买、使用商品或者接受服务受到人身、财产损害的", "享有依法获得赔偿的权利", .compensate⟩
theorem rule_f0d85173c229_10 (e : Evidence) :
    inspectCase check_f0d85173c229_10 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0d85173c229_10.situation = .yes ∧ e.responseScope check_f0d85173c229_10.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0d85173c229_10.branch e = .yes ∧
    e.record check_f0d85173c229_10.branch check_f0d85173c229_10.response = .yes :=
  documented_iff check_f0d85173c229_10 e
example : tests check_f0d85173c229_10 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第七十条（节选）　违反本条例第四十八条第二款规定的，由消防救援机构责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_94c68ecf1065_70 : Rule :=
  ⟨"违反本条例第四十八条第二款规定的", "由消防救援机构责令限期改正", .rectify⟩
theorem rule_94c68ecf1065_70 (e : Evidence) :
    inspectCase check_94c68ecf1065_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94c68ecf1065_70.situation = .yes ∧ e.responseScope check_94c68ecf1065_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94c68ecf1065_70.branch e = .yes ∧
    e.record check_94c68ecf1065_70.branch check_94c68ecf1065_70.response = .yes :=
  documented_iff check_94c68ecf1065_70 e
example : tests check_94c68ecf1065_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第二十条（节选）　人口和计划生育行政部门、卫生行政部门和食品药品监督管理部门的工作人员，违反本规定，玩忽职守、滥用职权、徇私舞弊、收受贿赂、出具有关虚假证明的，由所在单位或者主管部门给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_53e39423bf9b_20 : Rule :=
  ⟨"人口和计划生育行政部门、卫生行政部门和食品药品监督管理部门的工作人员，违反本规定，玩忽职守、滥用职权、徇私舞弊、收受贿赂、出具有关虚假证明的", "由所在单位或者主管部门给予行政处分", .discipline⟩
theorem rule_53e39423bf9b_20 (e : Evidence) :
    inspectCase check_53e39423bf9b_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_53e39423bf9b_20.situation = .yes ∧ e.responseScope check_53e39423bf9b_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_53e39423bf9b_20.branch e = .yes ∧
    e.record check_53e39423bf9b_20.branch check_53e39423bf9b_20.response = .yes :=
  documented_iff check_53e39423bf9b_20 e
example : tests check_53e39423bf9b_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第四十四条（节选）　违反本条例规定，利用虚假统计资料骗取荣誉称号、物质利益或者职务晋升的，除对其编造虚假统计资料或者要求他人编造虚假统计资料的行为依法追究法律责任外，由作出有关决定的单位或者其上级单位、监察机关取消其荣誉称号，追缴获得的物质利益，撤销晋升的职务。
明示条件分句·追责前提及认定核对
-/
def check_2072d20e77dd_44 : Rule :=
  ⟨"违反本条例规定，利用虚假统计资料骗取荣誉称号、物质利益或者职务晋升的", "除对其编造虚假统计资料或者要求他人编造虚假统计资料的行为依法追究法律责任外，由作出有关决定的单位或者其上级单位、监察机关取消其荣誉称号，追缴获得的物质利益，撤销晋升的职务", .liability⟩
theorem rule_2072d20e77dd_44 (e : Evidence) :
    inspectCase check_2072d20e77dd_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2072d20e77dd_44.situation = .yes ∧ e.responseScope check_2072d20e77dd_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2072d20e77dd_44.branch e = .yes ∧
    e.record check_2072d20e77dd_44.branch check_2072d20e77dd_44.response = .yes :=
  documented_iff check_2072d20e77dd_44 e
example : tests check_2072d20e77dd_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第三十二条（节选）　违反本条例规定，公共机构未优先采购列入政府采购目录的节能产品、设备，或者采购国家明令淘汰的用能产品、设备的，由政府采购监督管理部门给予警告，可以并处采购金额百分之一的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_458f84237c09_32 : Rule :=
  ⟨"违反本条例规定，公共机构未优先采购列入政府采购目录的节能产品、设备，或者采购国家明令淘汰的用能产品、设备的", "由政府采购监督管理部门给予警告，可以并处采购金额百分之一的罚款", .impose⟩
theorem rule_458f84237c09_32 (e : Evidence) :
    inspectCase check_458f84237c09_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_458f84237c09_32.situation = .yes ∧ e.responseScope check_458f84237c09_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_458f84237c09_32.branch e = .yes ∧
    e.record check_458f84237c09_32.branch check_458f84237c09_32.response = .yes :=
  documented_iff check_458f84237c09_32 e
example : tests check_458f84237c09_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第三十八条（节选）　违反本条例规定，草原使用者或者承包经营者超过核定的载畜量放牧的，由县级以上人民政府草原行政主管部门或者承接草原行政处罚权的乡（镇）人民政府责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_5b8b8f54d7cc_38 : Rule :=
  ⟨"违反本条例规定，草原使用者或者承包经营者超过核定的载畜量放牧的", "由县级以上人民政府草原行政主管部门或者承接草原行政处罚权的乡（镇）人民政府责令限期改正", .impose⟩
theorem rule_5b8b8f54d7cc_38 (e : Evidence) :
    inspectCase check_5b8b8f54d7cc_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5b8b8f54d7cc_38.situation = .yes ∧ e.responseScope check_5b8b8f54d7cc_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5b8b8f54d7cc_38.branch e = .yes ∧
    e.record check_5b8b8f54d7cc_38.branch check_5b8b8f54d7cc_38.response = .yes :=
  documented_iff check_5b8b8f54d7cc_38 e
example : tests check_5b8b8f54d7cc_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九十条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_00d78b626194_90 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_00d78b626194_90 (e : Evidence) :
    inspectCase check_00d78b626194_90 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00d78b626194_90.situation = .yes ∧ e.responseScope check_00d78b626194_90.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00d78b626194_90.branch e = .yes ∧
    e.record check_00d78b626194_90.branch check_00d78b626194_90.response = .yes :=
  documented_iff check_00d78b626194_90 e
example : tests check_00d78b626194_90 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九十一条（节选）　对因交通事故造成人身伤亡的，残疾赔偿金、死亡赔偿金按本省城镇居民上年度人均可支配收入标准计算，其被扶养人的生活费按被扶养人经常居住地所在省（直辖市、自治区）上年度城镇居民人均消费性支出标准或者农村居民人均年生活消费支出标准计算。
明示条件分句·赔偿和致损归属核对
-/
def check_00d78b626194_91 : Rule :=
  ⟨"对因交通事故造成人身伤亡的", "残疾赔偿金、死亡赔偿金按本省城镇居民上年度人均可支配收入标准计算，其被扶养人的生活费按被扶养人经常居住地所在省（直辖市、自治区）上年度城镇居民人均消费性支出标准或者农村居民人均年生活消费支出标准计算", .compensate⟩
theorem rule_00d78b626194_91 (e : Evidence) :
    inspectCase check_00d78b626194_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00d78b626194_91.situation = .yes ∧ e.responseScope check_00d78b626194_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00d78b626194_91.branch e = .yes ∧
    e.record check_00d78b626194_91.branch check_00d78b626194_91.response = .yes :=
  documented_iff check_00d78b626194_91 e
example : tests check_00d78b626194_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百零五条（节选）　行人、乘车人违反道路通行规定的，处警告；
明示条件分句·处罚条件及认定核对
-/
def check_00d78b626194_105 : Rule :=
  ⟨"行人、乘车人违反道路通行规定的", "处警告", .impose⟩
theorem rule_00d78b626194_105 (e : Evidence) :
    inspectCase check_00d78b626194_105 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00d78b626194_105.situation = .yes ∧ e.responseScope check_00d78b626194_105.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00d78b626194_105.branch e = .yes ∧
    e.record check_00d78b626194_105.branch check_00d78b626194_105.response = .yes :=
  documented_iff check_00d78b626194_105 e
example : tests check_00d78b626194_105 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百一十七条（节选）　伪造、变造或者使用伪造、变造的检验合格标志、保险标志的，处二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_00d78b626194_117 : Rule :=
  ⟨"伪造、变造或者使用伪造、变造的检验合格标志、保险标志的", "处二千元罚款", .impose⟩
theorem rule_00d78b626194_117 (e : Evidence) :
    inspectCase check_00d78b626194_117 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00d78b626194_117.situation = .yes ∧ e.responseScope check_00d78b626194_117.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00d78b626194_117.branch e = .yes ∧
    e.record check_00d78b626194_117.branch check_00d78b626194_117.response = .yes :=
  documented_iff check_00d78b626194_117 e
example : tests check_00d78b626194_117 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百二十二条（节选）　机动车所有人、管理人未按照国家规定投保机动车交通事故责任强制保险的，处依照规定投保最低责任限额应缴纳的保险费的二倍罚款。
明示条件分句·处罚条件及认定核对
-/
def check_00d78b626194_122 : Rule :=
  ⟨"机动车所有人、管理人未按照国家规定投保机动车交通事故责任强制保险的", "处依照规定投保最低责任限额应缴纳的保险费的二倍罚款", .impose⟩
theorem rule_00d78b626194_122 (e : Evidence) :
    inspectCase check_00d78b626194_122 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00d78b626194_122.situation = .yes ∧ e.responseScope check_00d78b626194_122.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00d78b626194_122.branch e = .yes ∧
    e.record check_00d78b626194_122.branch check_00d78b626194_122.response = .yes :=
  documented_iff check_00d78b626194_122 e
example : tests check_00d78b626194_122 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第六十五条（节选）　违反本条例第五十三条规定驾驶员未停车休息的，由公安机关交通管理部门依照道路交通安全法律法规的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_1e792596ecdc_65 : Rule :=
  ⟨"违反本条例第五十三条规定驾驶员未停车休息的", "由公安机关交通管理部门依照道路交通安全法律法规的规定予以处罚", .impose⟩
theorem rule_1e792596ecdc_65 (e : Evidence) :
    inspectCase check_1e792596ecdc_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e792596ecdc_65.situation = .yes ∧ e.responseScope check_1e792596ecdc_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e792596ecdc_65.branch e = .yes ∧
    e.record check_1e792596ecdc_65.branch check_1e792596ecdc_65.response = .yes :=
  documented_iff check_1e792596ecdc_65 e
example : tests check_1e792596ecdc_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第三十七条（节选）　进入风景名胜区的车辆，未按照规定行驶或者停放,或者违反道路安全管理规定的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d24f97614274_37 : Rule :=
  ⟨"进入风景名胜区的车辆，未按照规定行驶或者停放,或者违反道路安全管理规定的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_d24f97614274_37 (e : Evidence) :
    inspectCase check_d24f97614274_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d24f97614274_37.situation = .yes ∧ e.responseScope check_d24f97614274_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d24f97614274_37.branch e = .yes ∧
    e.record check_d24f97614274_37.branch check_d24f97614274_37.response = .yes :=
  documented_iff check_d24f97614274_37 e
example : tests check_d24f97614274_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
