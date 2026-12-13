import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第四十三条（节选）　辅警在履行职责过程中，侵犯公民、法人或者非法人组织合法权益造成其损害的，由所在公安机关按照国家规定予以赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_27ae4f0e088d_43 : Rule :=
  ⟨"辅警在履行职责过程中，侵犯公民、法人或者非法人组织合法权益造成其损害的", "由所在公安机关按照国家规定予以赔偿", .compensate⟩
theorem rule_27ae4f0e088d_43 (e : Evidence) :
    inspectCase check_27ae4f0e088d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27ae4f0e088d_43.situation = .yes ∧ e.responseScope check_27ae4f0e088d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27ae4f0e088d_43.branch e = .yes ∧
    e.record check_27ae4f0e088d_43.branch check_27ae4f0e088d_43.response = .yes :=
  documented_iff check_27ae4f0e088d_43 e
example : tests check_27ae4f0e088d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第二十七条（节选）　国家机关及其工作人员、有履行军人军属权益保障工作职责和义务的单位，不按照本条例规定履行职责和义务的，由有权机关对直接负责的主管人员和其他直接责任人员依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_bf0e4d708f81_27 : Rule :=
  ⟨"国家机关及其工作人员、有履行军人军属权益保障工作职责和义务的单位，不按照本条例规定履行职责和义务的", "由有权机关对直接负责的主管人员和其他直接责任人员依法追究法律责任", .liability⟩
theorem rule_bf0e4d708f81_27 (e : Evidence) :
    inspectCase check_bf0e4d708f81_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf0e4d708f81_27.situation = .yes ∧ e.responseScope check_bf0e4d708f81_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf0e4d708f81_27.branch e = .yes ∧
    e.record check_bf0e4d708f81_27.branch check_bf0e4d708f81_27.response = .yes :=
  documented_iff check_bf0e4d708f81_27 e
example : tests check_bf0e4d708f81_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第十六条（节选）　违反本规定第九条第一款规定，经营单位或者个人从事无合法来源证明进口货物经营行为的，由行政执法部门没收违法所得、违法经营的进口货物和专门用于违法活动的运输工具、设备，并处货值金额一倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c5e39e511937_16 : Rule :=
  ⟨"违反本规定第九条第一款规定，经营单位或者个人从事无合法来源证明进口货物经营行为的", "由行政执法部门没收违法所得、违法经营的进口货物和专门用于违法活动的运输工具、设备，并处货值金额一倍以下的罚款", .impose⟩
theorem rule_c5e39e511937_16 (e : Evidence) :
    inspectCase check_c5e39e511937_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c5e39e511937_16.situation = .yes ∧ e.responseScope check_c5e39e511937_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c5e39e511937_16.branch e = .yes ∧
    e.record check_c5e39e511937_16.branch check_c5e39e511937_16.response = .yes :=
  documented_iff check_c5e39e511937_16 e
example : tests check_c5e39e511937_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第七十四条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由设区的市、县（市、区）自然资源主管部门责令停止建设；
明示条件分句·责令事项及前提核对
-/
def check_60cad60d0f0b_74 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "由设区的市、县（市、区）自然资源主管部门责令停止建设", .rectify⟩
theorem rule_60cad60d0f0b_74 (e : Evidence) :
    inspectCase check_60cad60d0f0b_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60cad60d0f0b_74.situation = .yes ∧ e.responseScope check_60cad60d0f0b_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60cad60d0f0b_74.branch e = .yes ∧
    e.record check_60cad60d0f0b_74.branch check_60cad60d0f0b_74.response = .yes :=
  documented_iff check_60cad60d0f0b_74 e
example : tests check_60cad60d0f0b_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第四十五条（节选）　阻碍市容环境卫生主管部门和其他有关主管部门工作人员依法执行职务，或者侮辱、殴打市容环境卫生作业人员，构成违反治安管理行为的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_6d2c6d399ac6_45 : Rule :=
  ⟨"阻碍市容环境卫生主管部门和其他有关主管部门工作人员依法执行职务，或者侮辱、殴打市容环境卫生作业人员，构成违反治安管理行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_6d2c6d399ac6_45 (e : Evidence) :
    inspectCase check_6d2c6d399ac6_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d2c6d399ac6_45.situation = .yes ∧ e.responseScope check_6d2c6d399ac6_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d2c6d399ac6_45.branch e = .yes ∧
    e.record check_6d2c6d399ac6_45.branch check_6d2c6d399ac6_45.response = .yes :=
  documented_iff check_6d2c6d399ac6_45 e
example : tests check_6d2c6d399ac6_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第六十二条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_8466f6c8c5a3_62 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_8466f6c8c5a3_62 (e : Evidence) :
    inspectCase check_8466f6c8c5a3_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8466f6c8c5a3_62.situation = .yes ∧ e.responseScope check_8466f6c8c5a3_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8466f6c8c5a3_62.branch e = .yes ∧
    e.record check_8466f6c8c5a3_62.branch check_8466f6c8c5a3_62.response = .yes :=
  documented_iff check_8466f6c8c5a3_62 e
example : tests check_8466f6c8c5a3_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第七十条（节选）　公安机关交通管理部门发现交通违法行为处理或者交通事故认定确有错误的，应当及时纠正，上级公安机关交通管理部门也可以责令其限期纠正。
明示条件分句·责令事项及前提核对
-/
def check_8466f6c8c5a3_70 : Rule :=
  ⟨"公安机关交通管理部门发现交通违法行为处理或者交通事故认定确有错误的", "应当及时纠正，上级公安机关交通管理部门也可以责令其限期纠正", .rectify⟩
theorem rule_8466f6c8c5a3_70 (e : Evidence) :
    inspectCase check_8466f6c8c5a3_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8466f6c8c5a3_70.situation = .yes ∧ e.responseScope check_8466f6c8c5a3_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8466f6c8c5a3_70.branch e = .yes ∧
    e.record check_8466f6c8c5a3_70.branch check_8466f6c8c5a3_70.response = .yes :=
  documented_iff check_8466f6c8c5a3_70 e
example : tests check_8466f6c8c5a3_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第八十二条（节选）　超过规定时速百分之五十，造成交通事故的，处二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_8466f6c8c5a3_82 : Rule :=
  ⟨"超过规定时速百分之五十，造成交通事故的", "处二千元罚款", .impose⟩
theorem rule_8466f6c8c5a3_82 (e : Evidence) :
    inspectCase check_8466f6c8c5a3_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8466f6c8c5a3_82.situation = .yes ∧ e.responseScope check_8466f6c8c5a3_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8466f6c8c5a3_82.branch e = .yes ∧
    e.record check_8466f6c8c5a3_82.branch check_8466f6c8c5a3_82.response = .yes :=
  documented_iff check_8466f6c8c5a3_82 e
example : tests check_8466f6c8c5a3_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第四十三条（节选）　违反本条例，构成违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_572cf33c114c_43 : Rule :=
  ⟨"违反本条例，构成违反治安管理的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚", .impose⟩
theorem rule_572cf33c114c_43 (e : Evidence) :
    inspectCase check_572cf33c114c_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_572cf33c114c_43.situation = .yes ∧ e.responseScope check_572cf33c114c_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_572cf33c114c_43.branch e = .yes ∧
    e.record check_572cf33c114c_43.branch check_572cf33c114c_43.response = .yes :=
  documented_iff check_572cf33c114c_43 e
example : tests check_572cf33c114c_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第四十六条（节选）　建设工程竣工验收合格后，业主未在规定时间内办理结算或支付工程价款的，应承担相应的违约责任。
明示条件分句·追责前提及认定核对
-/
def check_f1f575bc8621_46 : Rule :=
  ⟨"建设工程竣工验收合格后，业主未在规定时间内办理结算或支付工程价款的", "应承担相应的违约责任", .liability⟩
theorem rule_f1f575bc8621_46 (e : Evidence) :
    inspectCase check_f1f575bc8621_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1f575bc8621_46.situation = .yes ∧ e.responseScope check_f1f575bc8621_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1f575bc8621_46.branch e = .yes ∧
    e.record check_f1f575bc8621_46.branch check_f1f575bc8621_46.response = .yes :=
  documented_iff check_f1f575bc8621_46 e
example : tests check_f1f575bc8621_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第五十四条（节选）　在林区非法收购无合法来源证明的木材或者采挖的树木的，没收非法收购的木材或者采挖的树木和违法所得，可以并处木材、树木价值一至三倍的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_1c112990b7c6_54 : Rule :=
  ⟨"在林区非法收购无合法来源证明的木材或者采挖的树木的", "没收非法收购的木材或者采挖的树木和违法所得，可以并处木材、树木价值一至三倍的罚款", .impose⟩
theorem rule_1c112990b7c6_54 (e : Evidence) :
    inspectCase check_1c112990b7c6_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c112990b7c6_54.situation = .yes ∧ e.responseScope check_1c112990b7c6_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c112990b7c6_54.branch e = .yes ∧
    e.record check_1c112990b7c6_54.branch check_1c112990b7c6_54.response = .yes :=
  documented_iff check_1c112990b7c6_54 e
example : tests check_1c112990b7c6_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第五十七条（节选）　未按规定或者越权批准林木采伐许可证的，批准文件无效，除责令赔偿损失外，对审批单位主管人员和直接责任人员，按管理权限由有关部门给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_1c112990b7c6_57 : Rule :=
  ⟨"未按规定或者越权批准林木采伐许可证的", "批准文件无效，除责令赔偿损失外，对审批单位主管人员和直接责任人员，按管理权限由有关部门给予行政处分", .discipline⟩
theorem rule_1c112990b7c6_57 (e : Evidence) :
    inspectCase check_1c112990b7c6_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c112990b7c6_57.situation = .yes ∧ e.responseScope check_1c112990b7c6_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c112990b7c6_57.branch e = .yes ∧
    e.record check_1c112990b7c6_57.branch check_1c112990b7c6_57.response = .yes :=
  documented_iff check_1c112990b7c6_57 e
example : tests check_1c112990b7c6_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第五十九条（节选）　拒绝、阻碍护林员、木材检查人员和其他林业行政执法人员依法执行公务的，按照《中华人民共和国治安管理处罚法》的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_1c112990b7c6_59 : Rule :=
  ⟨"拒绝、阻碍护林员、木材检查人员和其他林业行政执法人员依法执行公务的", "按照《中华人民共和国治安管理处罚法》的规定处罚", .refer⟩
theorem rule_1c112990b7c6_59 (e : Evidence) :
    inspectCase check_1c112990b7c6_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c112990b7c6_59.situation = .yes ∧ e.responseScope check_1c112990b7c6_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c112990b7c6_59.branch e = .yes ∧
    e.record check_1c112990b7c6_59.branch check_1c112990b7c6_59.response = .yes :=
  documented_iff check_1c112990b7c6_59 e
example : tests check_1c112990b7c6_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第四十五条（节选）　国家工作人员、事业单位和国有企业单位职工违反本条例规定，影响恶劣的，除根据本条例给予处罚外，有关部门或者单位应当给予行政处分。
明示条件分句·处罚条件及认定核对
-/
def check_a5d48e7916ba_45 : Rule :=
  ⟨"国家工作人员、事业单位和国有企业单位职工违反本条例规定，影响恶劣的", "除根据本条例给予处罚外，有关部门或者单位应当给予行政处分", .impose⟩
theorem rule_a5d48e7916ba_45 (e : Evidence) :
    inspectCase check_a5d48e7916ba_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5d48e7916ba_45.situation = .yes ∧ e.responseScope check_a5d48e7916ba_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5d48e7916ba_45.branch e = .yes ∧
    e.record check_a5d48e7916ba_45.branch check_a5d48e7916ba_45.response = .yes :=
  documented_iff check_a5d48e7916ba_45 e
example : tests check_a5d48e7916ba_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第四十四条（节选）　从事雷电灾害防护装置设计、施工、检测的单位和个人，违反有关规范和标准的，按照国家和省规定处罚；
明示条件分句·处理依据转引核对
-/
def check_7934e130489a_44 : Rule :=
  ⟨"从事雷电灾害防护装置设计、施工、检测的单位和个人，违反有关规范和标准的", "按照国家和省规定处罚", .refer⟩
theorem rule_7934e130489a_44 (e : Evidence) :
    inspectCase check_7934e130489a_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7934e130489a_44.situation = .yes ∧ e.responseScope check_7934e130489a_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7934e130489a_44.branch e = .yes ∧
    e.record check_7934e130489a_44.branch check_7934e130489a_44.response = .yes :=
  documented_iff check_7934e130489a_44 e
example : tests check_7934e130489a_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第五十四条（节选）　拒绝、阻扰、妨碍环境监督管理人员依法执行职务，违反治安管理规定的，依照《中华人民共和国治安管理处罚法》的规定处理。
明示条件分句·处理依据转引核对
-/
def check_f995474ca4e9_54 : Rule :=
  ⟨"拒绝、阻扰、妨碍环境监督管理人员依法执行职务，违反治安管理规定的", "依照《中华人民共和国治安管理处罚法》的规定处理", .refer⟩
theorem rule_f995474ca4e9_54 (e : Evidence) :
    inspectCase check_f995474ca4e9_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f995474ca4e9_54.situation = .yes ∧ e.responseScope check_f995474ca4e9_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f995474ca4e9_54.branch e = .yes ∧
    e.record check_f995474ca4e9_54.branch check_f995474ca4e9_54.response = .yes :=
  documented_iff check_f995474ca4e9_54 e
example : tests check_f995474ca4e9_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第二十九条（节选）　有关单位为申请法律援助的当事人出具虚假的经济困难证明的，由法律援助机构建议该单位或者其上级主管部门、监察部门对负有直接责任的主管人员和其他直接责任人员给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_8bd008931384_29 : Rule :=
  ⟨"有关单位为申请法律援助的当事人出具虚假的经济困难证明的", "由法律援助机构建议该单位或者其上级主管部门、监察部门对负有直接责任的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_8bd008931384_29 (e : Evidence) :
    inspectCase check_8bd008931384_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8bd008931384_29.situation = .yes ∧ e.responseScope check_8bd008931384_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8bd008931384_29.branch e = .yes ∧
    e.record check_8bd008931384_29.branch check_8bd008931384_29.response = .yes :=
  documented_iff check_8bd008931384_29 e
example : tests check_8bd008931384_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第三十四条（节选）　有关单位和个人违反本条例第八条至第十一条规定，未按时报送或者告知相关信息的，由公安机关责令限期改正，可以按照未报送或者告知人数每人一百元的数额处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_cd41d87a21bb_34 : Rule :=
  ⟨"有关单位和个人违反本条例第八条至第十一条规定，未按时报送或者告知相关信息的", "由公安机关责令限期改正，可以按照未报送或者告知人数每人一百元的数额处以罚款", .impose⟩
theorem rule_cd41d87a21bb_34 (e : Evidence) :
    inspectCase check_cd41d87a21bb_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd41d87a21bb_34.situation = .yes ∧ e.responseScope check_cd41d87a21bb_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd41d87a21bb_34.branch e = .yes ∧
    e.record check_cd41d87a21bb_34.branch check_cd41d87a21bb_34.response = .yes :=
  documented_iff check_cd41d87a21bb_34 e
example : tests check_cd41d87a21bb_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第三十五条（节选）　有关单位和个人违反本条例第十二条第二款规定，未报送相关信息的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_cd41d87a21bb_35 : Rule :=
  ⟨"有关单位和个人违反本条例第十二条第二款规定，未报送相关信息的", "由公安机关责令限期改正", .rectify⟩
theorem rule_cd41d87a21bb_35 (e : Evidence) :
    inspectCase check_cd41d87a21bb_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd41d87a21bb_35.situation = .yes ∧ e.responseScope check_cd41d87a21bb_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd41d87a21bb_35.branch e = .yes ∧
    e.record check_cd41d87a21bb_35.branch check_cd41d87a21bb_35.response = .yes :=
  documented_iff check_cd41d87a21bb_35 e
example : tests check_cd41d87a21bb_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第五十七条（节选）　违反本条例第三十八条第一款规定，养殖、销售未经国家或者省批准的外来水生物种的，没收非法养殖、销售的水产品和违法所得，处三万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_1ff1733f35b3_57 : Rule :=
  ⟨"违反本条例第三十八条第一款规定，养殖、销售未经国家或者省批准的外来水生物种的", "没收非法养殖、销售的水产品和违法所得，处三万元以下罚款", .impose⟩
theorem rule_1ff1733f35b3_57 (e : Evidence) :
    inspectCase check_1ff1733f35b3_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ff1733f35b3_57.situation = .yes ∧ e.responseScope check_1ff1733f35b3_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ff1733f35b3_57.branch e = .yes ∧
    e.record check_1ff1733f35b3_57.branch check_1ff1733f35b3_57.response = .yes :=
  documented_iff check_1ff1733f35b3_57 e
example : tests check_1ff1733f35b3_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第六十一条（节选）　对违反水生野生动物保护法律、法规，出售、收购、运输、携带国家重点保护或者地方重点保护的水生野生动物或者其产品的，市场监督管理部门或者渔业行政主管部门应当依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_1ff1733f35b3_61 : Rule :=
  ⟨"对违反水生野生动物保护法律、法规，出售、收购、运输、携带国家重点保护或者地方重点保护的水生野生动物或者其产品的", "市场监督管理部门或者渔业行政主管部门应当依法予以处罚", .impose⟩
theorem rule_1ff1733f35b3_61 (e : Evidence) :
    inspectCase check_1ff1733f35b3_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ff1733f35b3_61.situation = .yes ∧ e.responseScope check_1ff1733f35b3_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ff1733f35b3_61.branch e = .yes ∧
    e.record check_1ff1733f35b3_61.branch check_1ff1733f35b3_61.response = .yes :=
  documented_iff check_1ff1733f35b3_61 e
example : tests check_1ff1733f35b3_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第四十三条（节选）　渔业船舶未核定船名号、未登记船籍港或者未取得渔业船舶检验证书、渔业船舶国籍证书，擅自下水航行、作业的，由渔业行政主管部门予以没收。
明示条件分句·处罚条件及认定核对
-/
def check_2b02537c1054_43 : Rule :=
  ⟨"渔业船舶未核定船名号、未登记船籍港或者未取得渔业船舶检验证书、渔业船舶国籍证书，擅自下水航行、作业的", "由渔业行政主管部门予以没收", .impose⟩
theorem rule_2b02537c1054_43 (e : Evidence) :
    inspectCase check_2b02537c1054_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b02537c1054_43.situation = .yes ∧ e.responseScope check_2b02537c1054_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b02537c1054_43.branch e = .yes ∧
    e.record check_2b02537c1054_43.branch check_2b02537c1054_43.response = .yes :=
  documented_iff check_2b02537c1054_43 e
example : tests check_2b02537c1054_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第七十六条（节选）　违反本条例第四十九条规定，转供电主体收取除电费和损耗费用外的其他费用的，由市场监督管理部门给予警告，责令返还违法收取的费用，可以并处违法收取费用五倍以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_db3c70e51283_76 : Rule :=
  ⟨"违反本条例第四十九条规定，转供电主体收取除电费和损耗费用外的其他费用的", "由市场监督管理部门给予警告，责令返还违法收取的费用，可以并处违法收取费用五倍以下罚款", .impose⟩
theorem rule_db3c70e51283_76 (e : Evidence) :
    inspectCase check_db3c70e51283_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db3c70e51283_76.situation = .yes ∧ e.responseScope check_db3c70e51283_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db3c70e51283_76.branch e = .yes ∧
    e.record check_db3c70e51283_76.branch check_db3c70e51283_76.response = .yes :=
  documented_iff check_db3c70e51283_76 e
example : tests check_db3c70e51283_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第四十八条（节选）　县级以上人民政府发展改革（能源）主管部门、公安机关依照本条例的规定作出责令限期拆除的决定后，当事人逾期不拆除的，由作出责令限期拆除决定的部门报请本级人民政府责成有关部门依法强制拆除。
明示条件分句·责令事项及前提核对
-/
def check_2076f8be197a_48 : Rule :=
  ⟨"县级以上人民政府发展改革（能源）主管部门、公安机关依照本条例的规定作出责令限期拆除的决定后，当事人逾期不拆除的", "由作出责令限期拆除决定的部门报请本级人民政府责成有关部门依法强制拆除", .rectify⟩
theorem rule_2076f8be197a_48 (e : Evidence) :
    inspectCase check_2076f8be197a_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2076f8be197a_48.situation = .yes ∧ e.responseScope check_2076f8be197a_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2076f8be197a_48.branch e = .yes ∧
    e.record check_2076f8be197a_48.branch check_2076f8be197a_48.response = .yes :=
  documented_iff check_2076f8be197a_48 e
example : tests check_2076f8be197a_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第六十一条（节选）　采取虚报、隐瞒、伪造等手段，骗取社会救助资金、物资或者服务的，除依法追究相应法律责任外，还应当将有关信息记入个人征信系统。
明示条件分句·追责前提及认定核对
-/
def check_f99aa438d81a_61 : Rule :=
  ⟨"采取虚报、隐瞒、伪造等手段，骗取社会救助资金、物资或者服务的", "除依法追究相应法律责任外，还应当将有关信息记入个人征信系统", .liability⟩
theorem rule_f99aa438d81a_61 (e : Evidence) :
    inspectCase check_f99aa438d81a_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f99aa438d81a_61.situation = .yes ∧ e.responseScope check_f99aa438d81a_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f99aa438d81a_61.branch e = .yes ∧
    e.record check_f99aa438d81a_61.branch check_f99aa438d81a_61.response = .yes :=
  documented_iff check_f99aa438d81a_61 e
example : tests check_f99aa438d81a_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第五十一条（节选）　违反本条例规定，污损、侵占、破坏或者歪曲、丑化、亵渎、否定红色资源的，由有关部门按照职责责令改正；
明示条件分句·责令事项及前提核对
-/
def check_a0a93f3d2fce_51 : Rule :=
  ⟨"违反本条例规定，污损、侵占、破坏或者歪曲、丑化、亵渎、否定红色资源的", "由有关部门按照职责责令改正", .rectify⟩
theorem rule_a0a93f3d2fce_51 (e : Evidence) :
    inspectCase check_a0a93f3d2fce_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0a93f3d2fce_51.situation = .yes ∧ e.responseScope check_a0a93f3d2fce_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0a93f3d2fce_51.branch e = .yes ∧
    e.record check_a0a93f3d2fce_51.branch check_a0a93f3d2fce_51.response = .yes :=
  documented_iff check_a0a93f3d2fce_51 e
example : tests check_a0a93f3d2fce_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第五十五条（节选）　违反本条例第三十六条第二款规定，由未经省人民政府卫生健康主管部门培训合格的医务人员履行告知义务或者依法履行告知义务的医务人员不按规定履行告知义务的，由县级以上人民政府卫生健康主管部门责令改正，通报批评；
明示条件分句·责令事项及前提核对
-/
def check_c27d52a2c860_55 : Rule :=
  ⟨"违反本条例第三十六条第二款规定，由未经省人民政府卫生健康主管部门培训合格的医务人员履行告知义务或者依法履行告知义务的医务人员不按规定履行告知义务的", "由县级以上人民政府卫生健康主管部门责令改正，通报批评", .rectify⟩
theorem rule_c27d52a2c860_55 (e : Evidence) :
    inspectCase check_c27d52a2c860_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c27d52a2c860_55.situation = .yes ∧ e.responseScope check_c27d52a2c860_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c27d52a2c860_55.branch e = .yes ∧
    e.record check_c27d52a2c860_55.branch check_c27d52a2c860_55.response = .yes :=
  documented_iff check_c27d52a2c860_55 e
example : tests check_c27d52a2c860_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第四十三条（节选）　违反本条例第十四条规定，用人单位对依法履行集体协商职责的协商代表给予不公正待遇，进行打击报复，未经协商代表本人同意调动其工作岗位、变更或者解除劳动合同的，由人力资源和社会保障主管部门或者其他有关部门责令用人单位限期改正；
明示条件分句·责令事项及前提核对
-/
def check_b368bf21137f_43 : Rule :=
  ⟨"违反本条例第十四条规定，用人单位对依法履行集体协商职责的协商代表给予不公正待遇，进行打击报复，未经协商代表本人同意调动其工作岗位、变更或者解除劳动合同的", "由人力资源和社会保障主管部门或者其他有关部门责令用人单位限期改正", .rectify⟩
theorem rule_b368bf21137f_43 (e : Evidence) :
    inspectCase check_b368bf21137f_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b368bf21137f_43.situation = .yes ∧ e.responseScope check_b368bf21137f_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b368bf21137f_43.branch e = .yes ∧
    e.record check_b368bf21137f_43.branch check_b368bf21137f_43.response = .yes :=
  documented_iff check_b368bf21137f_43 e
example : tests check_b368bf21137f_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第二十五条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩违反城市管理、环境保护、消防、安全生产等法律、法规的，依照有关法律、法规予以处罚。
明示条件分句·处理依据转引核对
-/
def check_e8f2963ffbec_25 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩违反城市管理、环境保护、消防、安全生产等法律、法规的", "依照有关法律、法规予以处罚", .refer⟩
theorem rule_e8f2963ffbec_25 (e : Evidence) :
    inspectCase check_e8f2963ffbec_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8f2963ffbec_25.situation = .yes ∧ e.responseScope check_e8f2963ffbec_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8f2963ffbec_25.branch e = .yes ∧
    e.record check_e8f2963ffbec_25.branch check_e8f2963ffbec_25.response = .yes :=
  documented_iff check_e8f2963ffbec_25 e
example : tests check_e8f2963ffbec_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
