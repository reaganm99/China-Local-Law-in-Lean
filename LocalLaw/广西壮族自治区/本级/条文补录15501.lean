import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第四十二条（节选）　违反本条例第二十二条第一款规定，规模化畜禽养殖场、养殖小区未配套建设粪便、污水处置设施并正常运转的，依照《畜禽规模养殖污染防治条例》的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_72bb4eca39cd_42 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，规模化畜禽养殖场、养殖小区未配套建设粪便、污水处置设施并正常运转的", "依照《畜禽规模养殖污染防治条例》的规定予以处罚", .refer⟩
theorem rule_72bb4eca39cd_42 (e : Evidence) :
    inspectCase check_72bb4eca39cd_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72bb4eca39cd_42.situation = .yes ∧ e.responseScope check_72bb4eca39cd_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72bb4eca39cd_42.branch e = .yes ∧
    e.record check_72bb4eca39cd_42.branch check_72bb4eca39cd_42.response = .yes :=
  documented_iff check_72bb4eca39cd_42 e
example : tests check_72bb4eca39cd_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第四十三条（节选）　违反本条例第二十四条第二款规定，在乡村饮用水水源保护区内修建畜禽养殖场、养殖小区等可能危害水源水质卫生的设施以及从事影响水源水质卫生的活动的，依照《中华人民共和国水污染防治法》《畜禽规模养殖污染防治条例》的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_72bb4eca39cd_43 : Rule :=
  ⟨"违反本条例第二十四条第二款规定，在乡村饮用水水源保护区内修建畜禽养殖场、养殖小区等可能危害水源水质卫生的设施以及从事影响水源水质卫生的活动的", "依照《中华人民共和国水污染防治法》《畜禽规模养殖污染防治条例》的规定予以处罚", .refer⟩
theorem rule_72bb4eca39cd_43 (e : Evidence) :
    inspectCase check_72bb4eca39cd_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72bb4eca39cd_43.situation = .yes ∧ e.responseScope check_72bb4eca39cd_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72bb4eca39cd_43.branch e = .yes ∧
    e.record check_72bb4eca39cd_43.branch check_72bb4eca39cd_43.response = .yes :=
  documented_iff check_72bb4eca39cd_43 e
example : tests check_72bb4eca39cd_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十八条（节选）　违反本条例第二十四条第二款规定，出厂、销售应当予以销毁或者采取其他方式处理的产品的，由市场监督管理部门按照职权责令停止出厂、销售，没收违法出厂、销售的产品，并处没收违法出厂、销售的产品货值金额等值以上三倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_b689571f0aea_28 : Rule :=
  ⟨"违反本条例第二十四条第二款规定，出厂、销售应当予以销毁或者采取其他方式处理的产品的", "由市场监督管理部门按照职权责令停止出厂、销售，没收违法出厂、销售的产品，并处没收违法出厂、销售的产品货值金额等值以上三倍以下的罚款", .impose⟩
theorem rule_b689571f0aea_28 (e : Evidence) :
    inspectCase check_b689571f0aea_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b689571f0aea_28.situation = .yes ∧ e.responseScope check_b689571f0aea_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b689571f0aea_28.branch e = .yes ∧
    e.record check_b689571f0aea_28.branch check_b689571f0aea_28.response = .yes :=
  documented_iff check_b689571f0aea_28 e
example : tests check_b689571f0aea_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第五十一条（节选）　违反本条例第二十六条第二款规定，通过不实承诺取得人力资源服务许可的，由登记地的设区的市或者县级人民政府人力资源社会保障行政部门依法撤销其人力资源服务许可证，予以关闭或者责令停止从事职业中介活动；
明示条件分句·责令事项及前提核对
-/
def check_9384ca51bc0b_51 : Rule :=
  ⟨"违反本条例第二十六条第二款规定，通过不实承诺取得人力资源服务许可的", "由登记地的设区的市或者县级人民政府人力资源社会保障行政部门依法撤销其人力资源服务许可证，予以关闭或者责令停止从事职业中介活动", .rectify⟩
theorem rule_9384ca51bc0b_51 (e : Evidence) :
    inspectCase check_9384ca51bc0b_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9384ca51bc0b_51.situation = .yes ∧ e.responseScope check_9384ca51bc0b_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9384ca51bc0b_51.branch e = .yes ∧
    e.record check_9384ca51bc0b_51.branch check_9384ca51bc0b_51.response = .yes :=
  documented_iff check_9384ca51bc0b_51 e
example : tests check_9384ca51bc0b_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十七条（节选）　对拒绝、阻碍代表依法进行视察活动以及对提出批评和反映问题的代表进行威胁或者打击报复的，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定处理。
明示条件分句·处理依据转引核对
-/
def check_617d30719cef_17 : Rule :=
  ⟨"对拒绝、阻碍代表依法进行视察活动以及对提出批评和反映问题的代表进行威胁或者打击报复的", "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定处理", .refer⟩
theorem rule_617d30719cef_17 (e : Evidence) :
    inspectCase check_617d30719cef_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_617d30719cef_17.situation = .yes ∧ e.responseScope check_617d30719cef_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_617d30719cef_17.branch e = .yes ∧
    e.record check_617d30719cef_17.branch check_617d30719cef_17.response = .yes :=
  documented_iff check_617d30719cef_17 e
example : tests check_617d30719cef_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十三条（节选）　协商代表或者其他人员违反本条例第十七条、第二十八条规定，泄露企业商业秘密，给企业造成损失的，依法承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_666f3d3ea3ae_53 : Rule :=
  ⟨"协商代表或者其他人员违反本条例第十七条、第二十八条规定，泄露企业商业秘密，给企业造成损失的", "依法承担相应的法律责任", .liability⟩
theorem rule_666f3d3ea3ae_53 (e : Evidence) :
    inspectCase check_666f3d3ea3ae_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_666f3d3ea3ae_53.situation = .yes ∧ e.responseScope check_666f3d3ea3ae_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_666f3d3ea3ae_53.branch e = .yes ∧
    e.record check_666f3d3ea3ae_53.branch check_666f3d3ea3ae_53.response = .yes :=
  documented_iff check_666f3d3ea3ae_53 e
example : tests check_666f3d3ea3ae_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第七十三条（节选）　中介机构、行业协会商会、公用企事业单位等违反本条例规定、损害营商环境的，除依照有关法律、法规给予行政处罚外，应当将违法情况记入信用记录，并依法采取重点监管、失信曝光等惩戒措施。
明示条件分句·处罚条件及认定核对
-/
def check_07de1756cc35_73 : Rule :=
  ⟨"中介机构、行业协会商会、公用企事业单位等违反本条例规定、损害营商环境的", "除依照有关法律、法规给予行政处罚外，应当将违法情况记入信用记录，并依法采取重点监管、失信曝光等惩戒措施", .impose⟩
theorem rule_07de1756cc35_73 (e : Evidence) :
    inspectCase check_07de1756cc35_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07de1756cc35_73.situation = .yes ∧ e.responseScope check_07de1756cc35_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07de1756cc35_73.branch e = .yes ∧
    e.record check_07de1756cc35_73.branch check_07de1756cc35_73.response = .yes :=
  documented_iff check_07de1756cc35_73 e
example : tests check_07de1756cc35_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第二十条（节选）　经营者违反本条例第十三条规定，聘用未取得资格证书的人员担任体育教练、裁判或者救护人员的，由体育行政部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_97341722720b_20 : Rule :=
  ⟨"经营者违反本条例第十三条规定，聘用未取得资格证书的人员担任体育教练、裁判或者救护人员的", "由体育行政部门责令改正", .rectify⟩
theorem rule_97341722720b_20 (e : Evidence) :
    inspectCase check_97341722720b_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97341722720b_20.situation = .yes ∧ e.responseScope check_97341722720b_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97341722720b_20.branch e = .yes ∧
    e.record check_97341722720b_20.branch check_97341722720b_20.response = .yes :=
  documented_iff check_97341722720b_20 e
example : tests check_97341722720b_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第二十二条（节选）　经营者违反本条例第十四条第二款规定，对可能危及消费者安全的体育项目，未向消费者做出真实说明和明确警示或者在危害事件发生时未及时救助，造成消费者人身伤害的，应当承担法律责任。
明示条件分句·追责前提及认定核对
-/
def check_97341722720b_22 : Rule :=
  ⟨"经营者违反本条例第十四条第二款规定，对可能危及消费者安全的体育项目，未向消费者做出真实说明和明确警示或者在危害事件发生时未及时救助，造成消费者人身伤害的", "应当承担法律责任", .liability⟩
theorem rule_97341722720b_22 (e : Evidence) :
    inspectCase check_97341722720b_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97341722720b_22.situation = .yes ∧ e.responseScope check_97341722720b_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97341722720b_22.branch e = .yes ∧
    e.record check_97341722720b_22.branch check_97341722720b_22.response = .yes :=
  documented_iff check_97341722720b_22 e
example : tests check_97341722720b_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十六条（节选）　逾期不接受处理的，县级人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构可以根据有关检测记录资料对违法超限超载货物运输行为实施处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b794883fe0ab_46 : Rule :=
  ⟨"逾期不接受处理的", "县级人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构可以根据有关检测记录资料对违法超限超载货物运输行为实施处罚", .impose⟩
theorem rule_b794883fe0ab_46 (e : Evidence) :
    inspectCase check_b794883fe0ab_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b794883fe0ab_46.situation = .yes ∧ e.responseScope check_b794883fe0ab_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b794883fe0ab_46.branch e = .yes ∧
    e.record check_b794883fe0ab_46.branch check_b794883fe0ab_46.response = .yes :=
  documented_iff check_b794883fe0ab_46 e
example : tests check_b794883fe0ab_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_3e6731c08208_38 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_3e6731c08208_38 (e : Evidence) :
    inspectCase check_3e6731c08208_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e6731c08208_38.situation = .yes ∧ e.responseScope check_3e6731c08208_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e6731c08208_38.branch e = .yes ∧
    e.record check_3e6731c08208_38.branch check_3e6731c08208_38.response = .yes :=
  documented_iff check_3e6731c08208_38 e
example : tests check_3e6731c08208_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十五条（节选）　违反本条例第二十五条第四项规定，在北海银滩保护范围内开垦、挖沙挖土、修坟、倾倒废弃物的，由县级以上人民政府林业、环境保护或者市容环境卫生行政主管部门按照管理权限责令停止违法行为，采取补救措施，处二千元以上五万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a758dd9a3a8e_35 : Rule :=
  ⟨"违反本条例第二十五条第四项规定，在北海银滩保护范围内开垦、挖沙挖土、修坟、倾倒废弃物的", "由县级以上人民政府林业、环境保护或者市容环境卫生行政主管部门按照管理权限责令停止违法行为，采取补救措施，处二千元以上五万元以下罚款", .impose⟩
theorem rule_a758dd9a3a8e_35 (e : Evidence) :
    inspectCase check_a758dd9a3a8e_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a758dd9a3a8e_35.situation = .yes ∧ e.responseScope check_a758dd9a3a8e_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a758dd9a3a8e_35.branch e = .yes ∧
    e.record check_a758dd9a3a8e_35.branch check_a758dd9a3a8e_35.response = .yes :=
  documented_iff check_a758dd9a3a8e_35 e
example : tests check_a758dd9a3a8e_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十七条（节选）　违反本条例第三十条第二款规定，在北海银滩新建船舶修造厂或者船舶拆解厂的，由县级以上人民政府城乡规划行政主管部门责令停止违法行为，采取补救措施，对单位处二十万元以上五十万元以下罚款，对个人处五万元以上十万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a758dd9a3a8e_37 : Rule :=
  ⟨"违反本条例第三十条第二款规定，在北海银滩新建船舶修造厂或者船舶拆解厂的", "由县级以上人民政府城乡规划行政主管部门责令停止违法行为，采取补救措施，对单位处二十万元以上五十万元以下罚款，对个人处五万元以上十万元以下罚款", .impose⟩
theorem rule_a758dd9a3a8e_37 (e : Evidence) :
    inspectCase check_a758dd9a3a8e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a758dd9a3a8e_37.situation = .yes ∧ e.responseScope check_a758dd9a3a8e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a758dd9a3a8e_37.branch e = .yes ∧
    e.record check_a758dd9a3a8e_37.branch check_a758dd9a3a8e_37.response = .yes :=
  documented_iff check_a758dd9a3a8e_37 e
example : tests check_a758dd9a3a8e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第四十条（节选）　违反本条例第三十二条第一款规定，建设单位未采取避让措施、未按要求报告有关情况或者未采取必要的工程措施的，由古树名木主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_84cb87b14cc1_40 : Rule :=
  ⟨"违反本条例第三十二条第一款规定，建设单位未采取避让措施、未按要求报告有关情况或者未采取必要的工程措施的", "由古树名木主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得", .impose⟩
theorem rule_84cb87b14cc1_40 (e : Evidence) :
    inspectCase check_84cb87b14cc1_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84cb87b14cc1_40.situation = .yes ∧ e.responseScope check_84cb87b14cc1_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84cb87b14cc1_40.branch e = .yes ∧
    e.record check_84cb87b14cc1_40.branch check_84cb87b14cc1_40.response = .yes :=
  documented_iff check_84cb87b14cc1_40 e
example : tests check_84cb87b14cc1_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第二十三条（节选）　非法买卖重点保护古生物化石和擅自发掘古生物化石的，按照《古生物化石保护条例》的规定进行处罚。
明示条件分句·处理依据转引核对
-/
def check_092116ffa523_23 : Rule :=
  ⟨"非法买卖重点保护古生物化石和擅自发掘古生物化石的", "按照《古生物化石保护条例》的规定进行处罚", .refer⟩
theorem rule_092116ffa523_23 (e : Evidence) :
    inspectCase check_092116ffa523_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_092116ffa523_23.situation = .yes ∧ e.responseScope check_092116ffa523_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_092116ffa523_23.branch e = .yes ∧
    e.record check_092116ffa523_23.branch check_092116ffa523_23.response = .yes :=
  documented_iff check_092116ffa523_23 e
example : tests check_092116ffa523_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第六十条（节选）　违反本条例第三十三条第一款规定，生产经营单位隐瞒出租、发包的场所、设备存在事故隐患的，由负有安全生产监督管理职责的部门责令限期改正，并处一万元以上五万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_5a84430c13b4_60 : Rule :=
  ⟨"违反本条例第三十三条第一款规定，生产经营单位隐瞒出租、发包的场所、设备存在事故隐患的", "由负有安全生产监督管理职责的部门责令限期改正，并处一万元以上五万元以下罚款", .impose⟩
theorem rule_5a84430c13b4_60 (e : Evidence) :
    inspectCase check_5a84430c13b4_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a84430c13b4_60.situation = .yes ∧ e.responseScope check_5a84430c13b4_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a84430c13b4_60.branch e = .yes ∧
    e.record check_5a84430c13b4_60.branch check_5a84430c13b4_60.response = .yes :=
  documented_iff check_5a84430c13b4_60 e
example : tests check_5a84430c13b4_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二十七条（节选）　国家机关及其工作人员行使职权时，有《中华人民共和国国家赔偿法》规定的侵犯财产权情形，造成台湾同胞投资者经济损失的，台湾同胞投资者有取得赔偿的权利。
明示条件分句·赔偿和致损归属核对
-/
def check_60290c8d1d1c_27 : Rule :=
  ⟨"国家机关及其工作人员行使职权时，有《中华人民共和国国家赔偿法》规定的侵犯财产权情形，造成台湾同胞投资者经济损失的", "台湾同胞投资者有取得赔偿的权利", .compensate⟩
theorem rule_60290c8d1d1c_27 (e : Evidence) :
    inspectCase check_60290c8d1d1c_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60290c8d1d1c_27.situation = .yes ∧ e.responseScope check_60290c8d1d1c_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60290c8d1d1c_27.branch e = .yes ∧
    e.record check_60290c8d1d1c_27.branch check_60290c8d1d1c_27.response = .yes :=
  documented_iff check_60290c8d1d1c_27 e
example : tests check_60290c8d1d1c_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六十四条（节选）　公告期间届满，仍无法确定建设单位、所有人、管理人或者建设单位、所有人、管理人拒不接受处理的，报经县级以上人民政府批准后强制拆除或者没收。
明示条件分句·处罚条件及认定核对
-/
def check_eb01f3285929_64 : Rule :=
  ⟨"公告期间届满，仍无法确定建设单位、所有人、管理人或者建设单位、所有人、管理人拒不接受处理的", "报经县级以上人民政府批准后强制拆除或者没收", .impose⟩
theorem rule_eb01f3285929_64 (e : Evidence) :
    inspectCase check_eb01f3285929_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb01f3285929_64.situation = .yes ∧ e.responseScope check_eb01f3285929_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb01f3285929_64.branch e = .yes ∧
    e.record check_eb01f3285929_64.branch check_eb01f3285929_64.response = .yes :=
  documented_iff check_eb01f3285929_64 e
example : tests check_eb01f3285929_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五十五条（节选）　网络信息服务提供者违反本办法第三十七条规定，未按照国家有关规定和标准，提供网络信息服务及进行浏览前提示的，由有关主管部门依据职责责令改正；
明示条件分句·责令事项及前提核对
-/
def check_8874921c0d76_55 : Rule :=
  ⟨"网络信息服务提供者违反本办法第三十七条规定，未按照国家有关规定和标准，提供网络信息服务及进行浏览前提示的", "由有关主管部门依据职责责令改正", .rectify⟩
theorem rule_8874921c0d76_55 (e : Evidence) :
    inspectCase check_8874921c0d76_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8874921c0d76_55.situation = .yes ∧ e.responseScope check_8874921c0d76_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8874921c0d76_55.branch e = .yes ∧
    e.record check_8874921c0d76_55.branch check_8874921c0d76_55.response = .yes :=
  documented_iff check_8874921c0d76_55 e
example : tests check_8874921c0d76_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六十七条（节选）　违反本办法第四十一条第三款规定的，由县级以上人民政府消防救援机构责令改正，并对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c72ecc48ed37_67 : Rule :=
  ⟨"违反本办法第四十一条第三款规定的", "由县级以上人民政府消防救援机构责令改正，并对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款", .impose⟩
theorem rule_c72ecc48ed37_67 (e : Evidence) :
    inspectCase check_c72ecc48ed37_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c72ecc48ed37_67.situation = .yes ∧ e.responseScope check_c72ecc48ed37_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c72ecc48ed37_67.branch e = .yes ∧
    e.record check_c72ecc48ed37_67.branch check_c72ecc48ed37_67.response = .yes :=
  documented_iff check_c72ecc48ed37_67 e
example : tests check_c72ecc48ed37_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十六条（节选）　使用全民所有的水域、滩涂从事养殖生产，无正当理由使水域、滩涂荒芜满一年的，由核发养殖证的机关责令限期开发利用；
明示条件分句·责令事项及前提核对
-/
def check_c58b2087891c_36 : Rule :=
  ⟨"使用全民所有的水域、滩涂从事养殖生产，无正当理由使水域、滩涂荒芜满一年的", "由核发养殖证的机关责令限期开发利用", .rectify⟩
theorem rule_c58b2087891c_36 (e : Evidence) :
    inspectCase check_c58b2087891c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c58b2087891c_36.situation = .yes ∧ e.responseScope check_c58b2087891c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c58b2087891c_36.branch e = .yes ∧
    e.record check_c58b2087891c_36.branch check_c58b2087891c_36.response = .yes :=
  documented_iff check_c58b2087891c_36 e
example : tests check_c58b2087891c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十八条（节选）　造成他人损失的，依法承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_c58b2087891c_38 : Rule :=
  ⟨"造成他人损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_c58b2087891c_38 (e : Evidence) :
    inspectCase check_c58b2087891c_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c58b2087891c_38.situation = .yes ∧ e.responseScope check_c58b2087891c_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c58b2087891c_38.branch e = .yes ∧
    e.record check_c58b2087891c_38.branch check_c58b2087891c_38.response = .yes :=
  documented_iff check_c58b2087891c_38 e
example : tests check_c58b2087891c_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第四十五条（节选）　情节严重的，没收渔具，吊销捕捞许可证；
明示条件分句·处罚条件及认定核对
-/
def check_c58b2087891c_45 : Rule :=
  ⟨"情节严重的", "没收渔具，吊销捕捞许可证", .impose⟩
theorem rule_c58b2087891c_45 (e : Evidence) :
    inspectCase check_c58b2087891c_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c58b2087891c_45.situation = .yes ∧ e.responseScope check_c58b2087891c_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c58b2087891c_45.branch e = .yes ∧
    e.record check_c58b2087891c_45.branch check_c58b2087891c_45.response = .yes :=
  documented_iff check_c58b2087891c_45 e
example : tests check_c58b2087891c_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第五十二条（节选）　违反本办法的行为，《中华人民共和国突发事件应对法》以及其他法律、行政法规已经规定法律责任的，依照法律、行政法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_1f21668d2bba_52 : Rule :=
  ⟨"违反本办法的行为，《中华人民共和国突发事件应对法》以及其他法律、行政法规已经规定法律责任的", "依照法律、行政法规的规定处理", .refer⟩
theorem rule_1f21668d2bba_52 (e : Evidence) :
    inspectCase check_1f21668d2bba_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1f21668d2bba_52.situation = .yes ∧ e.responseScope check_1f21668d2bba_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1f21668d2bba_52.branch e = .yes ∧
    e.record check_1f21668d2bba_52.branch check_1f21668d2bba_52.response = .yes :=
  documented_iff check_1f21668d2bba_52 e
example : tests check_1f21668d2bba_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第三十三条（节选）　固定资产投资项目建设单位开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的，由县级以上人民政府有关节能监督管理部门责令停止建设或者停止生产、使用，限期改造；
明示条件分句·责令事项及前提核对
-/
def check_42a2ead5104d_33 : Rule :=
  ⟨"固定资产投资项目建设单位开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的", "由县级以上人民政府有关节能监督管理部门责令停止建设或者停止生产、使用，限期改造", .rectify⟩
theorem rule_42a2ead5104d_33 (e : Evidence) :
    inspectCase check_42a2ead5104d_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42a2ead5104d_33.situation = .yes ∧ e.responseScope check_42a2ead5104d_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42a2ead5104d_33.branch e = .yes ∧
    e.record check_42a2ead5104d_33.branch check_42a2ead5104d_33.response = .yes :=
  documented_iff check_42a2ead5104d_33 e
example : tests check_42a2ead5104d_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十六条（节选）　违反本条例第三十四条第二款规定，在巴马盘阳河流域地下河捕捞水生动物的，由县级人民政府渔业行政主管部门责令停止违法行为，没收捕捞的水生动物，并处二千元以上一万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_43f787d9297f_66 : Rule :=
  ⟨"违反本条例第三十四条第二款规定，在巴马盘阳河流域地下河捕捞水生动物的", "由县级人民政府渔业行政主管部门责令停止违法行为，没收捕捞的水生动物，并处二千元以上一万元以下罚款", .impose⟩
theorem rule_43f787d9297f_66 (e : Evidence) :
    inspectCase check_43f787d9297f_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_66.situation = .yes ∧ e.responseScope check_43f787d9297f_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_66.branch e = .yes ∧
    e.record check_43f787d9297f_66.branch check_43f787d9297f_66.response = .yes :=
  documented_iff check_43f787d9297f_66 e
example : tests check_43f787d9297f_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第七十条（节选）　违反本条例第五十五条第一款规定，在巴马盘阳河流域生态环境保护范围内新建、改建、扩建化学制浆造纸、制革、化工、印染、电镀、酿造、冶炼等污染严重的建设项目的，由县级人民政府环境保护行政主管部门责令停止建设或者报请本级人民政府决定关闭，并依照有关法律法规处罚。
明示条件分句·处罚条件及认定核对
-/
def check_43f787d9297f_70 : Rule :=
  ⟨"违反本条例第五十五条第一款规定，在巴马盘阳河流域生态环境保护范围内新建、改建、扩建化学制浆造纸、制革、化工、印染、电镀、酿造、冶炼等污染严重的建设项目的", "由县级人民政府环境保护行政主管部门责令停止建设或者报请本级人民政府决定关闭，并依照有关法律法规处罚", .impose⟩
theorem rule_43f787d9297f_70 (e : Evidence) :
    inspectCase check_43f787d9297f_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f787d9297f_70.situation = .yes ∧ e.responseScope check_43f787d9297f_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f787d9297f_70.branch e = .yes ∧
    e.record check_43f787d9297f_70.branch check_43f787d9297f_70.response = .yes :=
  documented_iff check_43f787d9297f_70 e
example : tests check_43f787d9297f_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十八条（节选）　违反本条例第二十二条第一款规定，伪造志愿服务记录的，由县级以上人民政府民政部门予以警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_36cb7aec25a5_48 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，伪造志愿服务记录的", "由县级以上人民政府民政部门予以警告，责令限期改正", .impose⟩
theorem rule_36cb7aec25a5_48 (e : Evidence) :
    inspectCase check_36cb7aec25a5_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36cb7aec25a5_48.situation = .yes ∧ e.responseScope check_36cb7aec25a5_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36cb7aec25a5_48.branch e = .yes ∧
    e.record check_36cb7aec25a5_48.branch check_36cb7aec25a5_48.response = .yes :=
  documented_iff check_36cb7aec25a5_48 e
example : tests check_36cb7aec25a5_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十九条（节选）　技术贸易当事人违反本条例第十二条规定，侵犯他人技术秘密的，由市场监督管理部门依照《中华人民共和国反不正当竞争法》的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_c787f8783220_39 : Rule :=
  ⟨"技术贸易当事人违反本条例第十二条规定，侵犯他人技术秘密的", "由市场监督管理部门依照《中华人民共和国反不正当竞争法》的有关规定处理", .refer⟩
theorem rule_c787f8783220_39 (e : Evidence) :
    inspectCase check_c787f8783220_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c787f8783220_39.situation = .yes ∧ e.responseScope check_c787f8783220_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c787f8783220_39.branch e = .yes ∧
    e.record check_c787f8783220_39.branch check_c787f8783220_39.response = .yes :=
  documented_iff check_c787f8783220_39 e
example : tests check_c787f8783220_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第四十二条（节选）　虚报、瞒报、拒报或者伪造、篡改技术贸易统计资料的，由统计部门依照国家和自治区有关规定给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c787f8783220_42 : Rule :=
  ⟨"虚报、瞒报、拒报或者伪造、篡改技术贸易统计资料的", "由统计部门依照国家和自治区有关规定给予处罚", .impose⟩
theorem rule_c787f8783220_42 (e : Evidence) :
    inspectCase check_c787f8783220_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c787f8783220_42.situation = .yes ∧ e.responseScope check_c787f8783220_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c787f8783220_42.branch e = .yes ∧
    e.record check_c787f8783220_42.branch check_c787f8783220_42.response = .yes :=
  documented_iff check_c787f8783220_42 e
example : tests check_c787f8783220_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十六条（节选）　伪造、私刻收据专用章或者私自印制、伪造、变造、买卖收据的，由县级以上财政部门予以收缴，没收违法所得，并处违法所得五倍以上、十倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a4b86dedb239_26 : Rule :=
  ⟨"伪造、私刻收据专用章或者私自印制、伪造、变造、买卖收据的", "由县级以上财政部门予以收缴，没收违法所得，并处违法所得五倍以上、十倍以下的罚款", .impose⟩
theorem rule_a4b86dedb239_26 (e : Evidence) :
    inspectCase check_a4b86dedb239_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a4b86dedb239_26.situation = .yes ∧ e.responseScope check_a4b86dedb239_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a4b86dedb239_26.branch e = .yes ∧
    e.record check_a4b86dedb239_26.branch check_a4b86dedb239_26.response = .yes :=
  documented_iff check_a4b86dedb239_26 e
example : tests check_a4b86dedb239_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十八条（节选）　违反本办法第二十五条、第二十六条、第二十七条规定的，除按以上各条规定处理外，对属于国家机关、社会团体、事业单位的直接负责的主管人员和其他直接责任人员依照国务院《违反行政事业性收费和罚没收入收支两条线管理规定行政处分暂行规定》的有关规定进行处理。
明示条件分句·处罚条件及认定核对
-/
def check_a4b86dedb239_28 : Rule :=
  ⟨"违反本办法第二十五条、第二十六条、第二十七条规定的", "除按以上各条规定处理外，对属于国家机关、社会团体、事业单位的直接负责的主管人员和其他直接责任人员依照国务院《违反行政事业性收费和罚没收入收支两条线管理规定行政处分暂行规定》的有关规定进行处理", .impose⟩
theorem rule_a4b86dedb239_28 (e : Evidence) :
    inspectCase check_a4b86dedb239_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a4b86dedb239_28.situation = .yes ∧ e.responseScope check_a4b86dedb239_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a4b86dedb239_28.branch e = .yes ∧
    e.record check_a4b86dedb239_28.branch check_a4b86dedb239_28.response = .yes :=
  documented_iff check_a4b86dedb239_28 e
example : tests check_a4b86dedb239_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十五条（节选）　违反本条例，有以下行为之一的，由县级以上人民政府财政部门或者有关部门责令改正，补收应当收取的政府非税收入；
明示条件分句·责令事项及前提核对
-/
def check_875437753adb_25 : Rule :=
  ⟨"违反本条例，有以下行为之一的", "由县级以上人民政府财政部门或者有关部门责令改正，补收应当收取的政府非税收入", .rectify⟩
theorem rule_875437753adb_25 (e : Evidence) :
    inspectCase check_875437753adb_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_875437753adb_25.situation = .yes ∧ e.responseScope check_875437753adb_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_875437753adb_25.branch e = .yes ∧
    e.record check_875437753adb_25.branch check_875437753adb_25.response = .yes :=
  documented_iff check_875437753adb_25 e
example : tests check_875437753adb_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十七条（节选）　违反本条例第十六条第二款规定，利用无线电接收设备截取涉及国家安全、国家秘密、公共安全的信息以及单位和个人的其他信息的，由无线电主管部门责令限期改正，没收违法所得，可以并处五千元以上三万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_1b91ffc9bf2c_27 : Rule :=
  ⟨"违反本条例第十六条第二款规定，利用无线电接收设备截取涉及国家安全、国家秘密、公共安全的信息以及单位和个人的其他信息的", "由无线电主管部门责令限期改正，没收违法所得，可以并处五千元以上三万元以下罚款", .impose⟩
theorem rule_1b91ffc9bf2c_27 (e : Evidence) :
    inspectCase check_1b91ffc9bf2c_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b91ffc9bf2c_27.situation = .yes ∧ e.responseScope check_1b91ffc9bf2c_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b91ffc9bf2c_27.branch e = .yes ∧
    e.record check_1b91ffc9bf2c_27.branch check_1b91ffc9bf2c_27.response = .yes :=
  documented_iff check_1b91ffc9bf2c_27 e
example : tests check_1b91ffc9bf2c_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十五条（节选）　违反本条例第二十二条规定，销售未经检验或者检验不合格的林木种苗的，由县级以上人民政府林业主管部门责令改正，没收林木种苗和违法所得，并处二千元以上二万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a1748d8fa2ae_45 : Rule :=
  ⟨"违反本条例第二十二条规定，销售未经检验或者检验不合格的林木种苗的", "由县级以上人民政府林业主管部门责令改正，没收林木种苗和违法所得，并处二千元以上二万元以下罚款", .impose⟩
theorem rule_a1748d8fa2ae_45 (e : Evidence) :
    inspectCase check_a1748d8fa2ae_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1748d8fa2ae_45.situation = .yes ∧ e.responseScope check_a1748d8fa2ae_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1748d8fa2ae_45.branch e = .yes ∧
    e.record check_a1748d8fa2ae_45.branch check_a1748d8fa2ae_45.response = .yes :=
  documented_iff check_a1748d8fa2ae_45 e
example : tests check_a1748d8fa2ae_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二十三条（节选）　造成使用者经济损失的，依法赔偿损失；
明示条件分句·赔偿和致损归属核对
-/
def check_869e5ca53212_23 : Rule :=
  ⟨"造成使用者经济损失的", "依法赔偿损失", .compensate⟩
theorem rule_869e5ca53212_23 (e : Evidence) :
    inspectCase check_869e5ca53212_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_869e5ca53212_23.situation = .yes ∧ e.responseScope check_869e5ca53212_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_869e5ca53212_23.branch e = .yes ∧
    e.record check_869e5ca53212_23.branch check_869e5ca53212_23.response = .yes :=
  documented_iff check_869e5ca53212_23 e
example : tests check_869e5ca53212_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二十四条（节选）　柑橘和黄皮、九里香等柑橘木虱等媒介寄主植物种植者违反本规定第十七条第二款、第三款规定，未及时对种植范围内的柑橘木虱等媒介开展防治的，由县级以上人民政府农业农村主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_869e5ca53212_24 : Rule :=
  ⟨"柑橘和黄皮、九里香等柑橘木虱等媒介寄主植物种植者违反本规定第十七条第二款、第三款规定，未及时对种植范围内的柑橘木虱等媒介开展防治的", "由县级以上人民政府农业农村主管部门责令限期改正", .rectify⟩
theorem rule_869e5ca53212_24 (e : Evidence) :
    inspectCase check_869e5ca53212_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_869e5ca53212_24.situation = .yes ∧ e.responseScope check_869e5ca53212_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_869e5ca53212_24.branch e = .yes ∧
    e.record check_869e5ca53212_24.branch check_869e5ca53212_24.response = .yes :=
  documented_iff check_869e5ca53212_24 e
example : tests check_869e5ca53212_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二十六条（节选）　柑橘产区各级人民政府和有关部门、街道办事处及其工作人员未依照本规定履行职责，违法行为情节轻微的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_869e5ca53212_26 : Rule :=
  ⟨"柑橘产区各级人民政府和有关部门、街道办事处及其工作人员未依照本规定履行职责，违法行为情节轻微的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_869e5ca53212_26 (e : Evidence) :
    inspectCase check_869e5ca53212_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_869e5ca53212_26.situation = .yes ∧ e.responseScope check_869e5ca53212_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_869e5ca53212_26.branch e = .yes ∧
    e.record check_869e5ca53212_26.branch check_869e5ca53212_26.response = .yes :=
  documented_iff check_869e5ca53212_26 e
example : tests check_869e5ca53212_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二十七条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_869e5ca53212_27 : Rule :=
  ⟨"违反本规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_869e5ca53212_27 (e : Evidence) :
    inspectCase check_869e5ca53212_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_869e5ca53212_27.situation = .yes ∧ e.responseScope check_869e5ca53212_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_869e5ca53212_27.branch e = .yes ∧
    e.record check_869e5ca53212_27.branch check_869e5ca53212_27.response = .yes :=
  documented_iff check_869e5ca53212_27 e
example : tests check_869e5ca53212_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第三十三条（节选）　违反本条例规定，不按规定安装防雷装置的，由有关气象主管机构给予警告，责令改正。
明示条件分句·处罚条件及认定核对
-/
def check_9444dac13ef7_33 : Rule :=
  ⟨"违反本条例规定，不按规定安装防雷装置的", "由有关气象主管机构给予警告，责令改正", .impose⟩
theorem rule_9444dac13ef7_33 (e : Evidence) :
    inspectCase check_9444dac13ef7_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9444dac13ef7_33.situation = .yes ∧ e.responseScope check_9444dac13ef7_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9444dac13ef7_33.branch e = .yes ∧
    e.record check_9444dac13ef7_33.branch check_9444dac13ef7_33.response = .yes :=
  documented_iff check_9444dac13ef7_33 e
example : tests check_9444dac13ef7_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第三十四条（节选）　违反本条例规定，具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时，使用不符合国家气象技术标准的气象资料的，由有关气象主管机构按照权限责令改正，给予警告，可以并处五千元以上二万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9444dac13ef7_34 : Rule :=
  ⟨"违反本条例规定，具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时，使用不符合国家气象技术标准的气象资料的", "由有关气象主管机构按照权限责令改正，给予警告，可以并处五千元以上二万元以下的罚款", .impose⟩
theorem rule_9444dac13ef7_34 (e : Evidence) :
    inspectCase check_9444dac13ef7_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9444dac13ef7_34.situation = .yes ∧ e.responseScope check_9444dac13ef7_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9444dac13ef7_34.branch e = .yes ∧
    e.record check_9444dac13ef7_34.branch check_9444dac13ef7_34.response = .yes :=
  documented_iff check_9444dac13ef7_34 e
example : tests check_9444dac13ef7_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第八十五条（节选）　对造成一般或者较大水污染事故的，按照水污染事故造成的直接损失的百分之二十计算罚款；
明示条件分句·处罚条件及认定核对
-/
def check_3d2ad24e5d8b_85 : Rule :=
  ⟨"对造成一般或者较大水污染事故的", "按照水污染事故造成的直接损失的百分之二十计算罚款", .impose⟩
theorem rule_3d2ad24e5d8b_85 (e : Evidence) :
    inspectCase check_3d2ad24e5d8b_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d2ad24e5d8b_85.situation = .yes ∧ e.responseScope check_3d2ad24e5d8b_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d2ad24e5d8b_85.branch e = .yes ∧
    e.record check_3d2ad24e5d8b_85.branch check_3d2ad24e5d8b_85.response = .yes :=
  documented_iff check_3d2ad24e5d8b_85 e
example : tests check_3d2ad24e5d8b_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第三十二条（节选）　违反本条例第二十二条第一款规定，擅自向社会发布或者散布海上搜寻救助信息造成不良影响的，由自治区海上搜寻救助机构责令其消除影响；
明示条件分句·责令事项及前提核对
-/
def check_2042e8c3318b_32 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，擅自向社会发布或者散布海上搜寻救助信息造成不良影响的", "由自治区海上搜寻救助机构责令其消除影响", .rectify⟩
theorem rule_2042e8c3318b_32 (e : Evidence) :
    inspectCase check_2042e8c3318b_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2042e8c3318b_32.situation = .yes ∧ e.responseScope check_2042e8c3318b_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2042e8c3318b_32.branch e = .yes ∧
    e.record check_2042e8c3318b_32.branch check_2042e8c3318b_32.response = .yes :=
  documented_iff check_2042e8c3318b_32 e
example : tests check_2042e8c3318b_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第四十条（节选）　违反本条例第二十二条第一款规定，不在批准机关指定的区域对引进的海洋动植物物种进行可控性实验的，由县级以上人民政府海洋行政主管部门责令限期改正和采取补救措施，处一万元以上十万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_14f0bb271a82_40 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，不在批准机关指定的区域对引进的海洋动植物物种进行可控性实验的", "由县级以上人民政府海洋行政主管部门责令限期改正和采取补救措施，处一万元以上十万元以下罚款", .impose⟩
theorem rule_14f0bb271a82_40 (e : Evidence) :
    inspectCase check_14f0bb271a82_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14f0bb271a82_40.situation = .yes ∧ e.responseScope check_14f0bb271a82_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14f0bb271a82_40.branch e = .yes ∧
    e.record check_14f0bb271a82_40.branch check_14f0bb271a82_40.response = .yes :=
  documented_iff check_14f0bb271a82_40 e
example : tests check_14f0bb271a82_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三十三条（节选）　未取得有效渔业船舶检验证书、有效渔业船舶登记证书从事渔业生产的，责令停止作业，没收渔获物和违法所得，可以并处1000元以上10000元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ea0fab5e7bb2_33 : Rule :=
  ⟨"未取得有效渔业船舶检验证书、有效渔业船舶登记证书从事渔业生产的", "责令停止作业，没收渔获物和违法所得，可以并处1000元以上10000元以下的罚款", .impose⟩
theorem rule_ea0fab5e7bb2_33 (e : Evidence) :
    inspectCase check_ea0fab5e7bb2_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea0fab5e7bb2_33.situation = .yes ∧ e.responseScope check_ea0fab5e7bb2_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea0fab5e7bb2_33.branch e = .yes ∧
    e.record check_ea0fab5e7bb2_33.branch check_ea0fab5e7bb2_33.response = .yes :=
  documented_iff check_ea0fab5e7bb2_33 e
example : tests check_ea0fab5e7bb2_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十三条（节选）　违反本条例第三十六条规定，在当地人民政府划定的重点保护河段河堤、河滩、洲岛经营餐饮的，由县级以上食品药品监督或者工商行政管理部门按照管理权限，责令停止违法行为，采取补救措施，没收违法所得，并处二千元以上一万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7f50d9566151_73 : Rule :=
  ⟨"违反本条例第三十六条规定，在当地人民政府划定的重点保护河段河堤、河滩、洲岛经营餐饮的", "由县级以上食品药品监督或者工商行政管理部门按照管理权限，责令停止违法行为，采取补救措施，没收违法所得，并处二千元以上一万元以下罚款", .impose⟩
theorem rule_7f50d9566151_73 (e : Evidence) :
    inspectCase check_7f50d9566151_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_73.situation = .yes ∧ e.responseScope check_7f50d9566151_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_73.branch e = .yes ∧
    e.record check_7f50d9566151_73.branch check_7f50d9566151_73.response = .yes :=
  documented_iff check_7f50d9566151_73 e
example : tests check_7f50d9566151_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第八十条（节选）　违反本条例第五十八条规定，随意丢弃废弃物污染环境的，由风景名胜区、自然保护区管理机构或者县级以上环境保护主管部门按照管理权限责令采取补救措施，处一百元以上五百元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_7f50d9566151_80 : Rule :=
  ⟨"违反本条例第五十八条规定，随意丢弃废弃物污染环境的", "由风景名胜区、自然保护区管理机构或者县级以上环境保护主管部门按照管理权限责令采取补救措施，处一百元以上五百元以下罚款", .impose⟩
theorem rule_7f50d9566151_80 (e : Evidence) :
    inspectCase check_7f50d9566151_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_80.situation = .yes ∧ e.responseScope check_7f50d9566151_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_80.branch e = .yes ∧
    e.record check_7f50d9566151_80.branch check_7f50d9566151_80.response = .yes :=
  documented_iff check_7f50d9566151_80 e
example : tests check_7f50d9566151_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三十条（节选）　违反本条例第十条、第十一条第一款、第四款规定，未向公安机关备案从事特种行业经营的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_a57812cb04a6_30 : Rule :=
  ⟨"违反本条例第十条、第十一条第一款、第四款规定，未向公安机关备案从事特种行业经营的", "由公安机关责令限期改正", .rectify⟩
theorem rule_a57812cb04a6_30 (e : Evidence) :
    inspectCase check_a57812cb04a6_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a57812cb04a6_30.situation = .yes ∧ e.responseScope check_a57812cb04a6_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a57812cb04a6_30.branch e = .yes ∧
    e.record check_a57812cb04a6_30.branch check_a57812cb04a6_30.response = .yes :=
  documented_iff check_a57812cb04a6_30 e
example : tests check_a57812cb04a6_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三十三条（节选）　违反本条例第十九条第三项规定，委托其他单位和个人刻制公章的，由公安机关处二千元以上一万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a57812cb04a6_33 : Rule :=
  ⟨"违反本条例第十九条第三项规定，委托其他单位和个人刻制公章的", "由公安机关处二千元以上一万元以下罚款", .impose⟩
theorem rule_a57812cb04a6_33 (e : Evidence) :
    inspectCase check_a57812cb04a6_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a57812cb04a6_33.situation = .yes ∧ e.responseScope check_a57812cb04a6_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a57812cb04a6_33.branch e = .yes ∧
    e.record check_a57812cb04a6_33.branch check_a57812cb04a6_33.response = .yes :=
  documented_iff check_a57812cb04a6_33 e
example : tests check_a57812cb04a6_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十二条（节选）　违反本条例第三十七条规定，产生社会生活噪声干扰他人正常生活的，由所在地公安机关给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_bb557d6e4999_62 : Rule :=
  ⟨"违反本条例第三十七条规定，产生社会生活噪声干扰他人正常生活的", "由所在地公安机关给予警告", .impose⟩
theorem rule_bb557d6e4999_62 (e : Evidence) :
    inspectCase check_bb557d6e4999_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_62.situation = .yes ∧ e.responseScope check_bb557d6e4999_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_62.branch e = .yes ∧
    e.record check_bb557d6e4999_62.branch check_bb557d6e4999_62.response = .yes :=
  documented_iff check_bb557d6e4999_62 e
example : tests check_bb557d6e4999_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第五十一条（节选）　落实领导干部生态环境损害责任终身追究制度，对违背科学发展要求、造成生态环境和资源严重破坏的，终身追究相关责任人责任。
明示条件分句·追责前提及认定核对
-/
def check_d8d4949f1a9a_51 : Rule :=
  ⟨"落实领导干部生态环境损害责任终身追究制度，对违背科学发展要求、造成生态环境和资源严重破坏的", "终身追究相关责任人责任", .liability⟩
theorem rule_d8d4949f1a9a_51 (e : Evidence) :
    inspectCase check_d8d4949f1a9a_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8d4949f1a9a_51.situation = .yes ∧ e.responseScope check_d8d4949f1a9a_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8d4949f1a9a_51.branch e = .yes ∧
    e.record check_d8d4949f1a9a_51.branch check_d8d4949f1a9a_51.response = .yes :=
  documented_iff check_d8d4949f1a9a_51 e
example : tests check_d8d4949f1a9a_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十六条（节选）　违反本条例第二十二条第二款规定，电梯使用管理单位变更维护保养单位，未在规定期限内到电梯检验机构变更使用标志的，由特种设备安全监督管理部门责令改正，处一千元以上五千元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_aa9480b84d91_46 : Rule :=
  ⟨"违反本条例第二十二条第二款规定，电梯使用管理单位变更维护保养单位，未在规定期限内到电梯检验机构变更使用标志的", "由特种设备安全监督管理部门责令改正，处一千元以上五千元以下罚款", .impose⟩
theorem rule_aa9480b84d91_46 (e : Evidence) :
    inspectCase check_aa9480b84d91_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa9480b84d91_46.situation = .yes ∧ e.responseScope check_aa9480b84d91_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa9480b84d91_46.branch e = .yes ∧
    e.record check_aa9480b84d91_46.branch check_aa9480b84d91_46.response = .yes :=
  documented_iff check_aa9480b84d91_46 e
example : tests check_aa9480b84d91_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十八条（节选）　对违反矿产资源法律、法规的行为，依法应当给予行政处罚，而有关地质矿产主管部门不给予行政处罚的，上级地质矿产主管部门有权责令有关地质矿产主管部门作出行政处罚决定或者直接给予行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_965f39e06827_38 : Rule :=
  ⟨"对违反矿产资源法律、法规的行为，依法应当给予行政处罚，而有关地质矿产主管部门不给予行政处罚的", "上级地质矿产主管部门有权责令有关地质矿产主管部门作出行政处罚决定或者直接给予行政处罚", .impose⟩
theorem rule_965f39e06827_38 (e : Evidence) :
    inspectCase check_965f39e06827_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_965f39e06827_38.situation = .yes ∧ e.responseScope check_965f39e06827_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_965f39e06827_38.branch e = .yes ∧
    e.record check_965f39e06827_38.branch check_965f39e06827_38.response = .yes :=
  documented_iff check_965f39e06827_38 e
example : tests check_965f39e06827_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十一条（节选）　违反本规定第六条第一款规定，单位或者个人利用超声技术和其他技术手段进行非医学需要鉴定胎儿性别或者选择性别的人工终止妊娠的，由县级以上人民政府卫生行政部门或者人口和计划生育行政部门依据职权责令改正，给予警告，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_ff5086ee6d4a_21 : Rule :=
  ⟨"违反本规定第六条第一款规定，单位或者个人利用超声技术和其他技术手段进行非医学需要鉴定胎儿性别或者选择性别的人工终止妊娠的", "由县级以上人民政府卫生行政部门或者人口和计划生育行政部门依据职权责令改正，给予警告，没收违法所得", .impose⟩
theorem rule_ff5086ee6d4a_21 (e : Evidence) :
    inspectCase check_ff5086ee6d4a_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff5086ee6d4a_21.situation = .yes ∧ e.responseScope check_ff5086ee6d4a_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff5086ee6d4a_21.branch e = .yes ∧
    e.record check_ff5086ee6d4a_21.branch check_ff5086ee6d4a_21.response = .yes :=
  documented_iff check_ff5086ee6d4a_21 e
example : tests check_ff5086ee6d4a_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十四条（节选）　违反本规定第十二条规定，单位或者个人伪造施行人工终止妊娠手术需要的证明文件的，由县级以上人民政府公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ff5086ee6d4a_24 : Rule :=
  ⟨"违反本规定第十二条规定，单位或者个人伪造施行人工终止妊娠手术需要的证明文件的", "由县级以上人民政府公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚", .impose⟩
theorem rule_ff5086ee6d4a_24 (e : Evidence) :
    inspectCase check_ff5086ee6d4a_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff5086ee6d4a_24.situation = .yes ∧ e.responseScope check_ff5086ee6d4a_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff5086ee6d4a_24.branch e = .yes ∧
    e.record check_ff5086ee6d4a_24.branch check_ff5086ee6d4a_24.response = .yes :=
  documented_iff check_ff5086ee6d4a_24 e
example : tests check_ff5086ee6d4a_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十七条（节选）　违反本规定第十八条第一款规定，组织、介绍妊娠妇女进行非医学需要鉴定胎儿性别或者选择性别的人工终止妊娠的，由县级人民政府人口和计划生育行政部门没收违法所得，并处组织、介绍每人次五千元的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_ff5086ee6d4a_27 : Rule :=
  ⟨"违反本规定第十八条第一款规定，组织、介绍妊娠妇女进行非医学需要鉴定胎儿性别或者选择性别的人工终止妊娠的", "由县级人民政府人口和计划生育行政部门没收违法所得，并处组织、介绍每人次五千元的罚款", .impose⟩
theorem rule_ff5086ee6d4a_27 (e : Evidence) :
    inspectCase check_ff5086ee6d4a_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff5086ee6d4a_27.situation = .yes ∧ e.responseScope check_ff5086ee6d4a_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff5086ee6d4a_27.branch e = .yes ∧
    e.record check_ff5086ee6d4a_27.branch check_ff5086ee6d4a_27.response = .yes :=
  documented_iff check_ff5086ee6d4a_27 e
example : tests check_ff5086ee6d4a_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十八条（节选）　人口和计划生育、卫生、食品药品监督管理和工商等行政部门的工作人员在禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠工作中玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_ff5086ee6d4a_28 : Rule :=
  ⟨"人口和计划生育、卫生、食品药品监督管理和工商等行政部门的工作人员在禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_ff5086ee6d4a_28 (e : Evidence) :
    inspectCase check_ff5086ee6d4a_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff5086ee6d4a_28.situation = .yes ∧ e.responseScope check_ff5086ee6d4a_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff5086ee6d4a_28.branch e = .yes ∧
    e.record check_ff5086ee6d4a_28.branch check_ff5086ee6d4a_28.response = .yes :=
  documented_iff check_ff5086ee6d4a_28 e
example : tests check_ff5086ee6d4a_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第四十一条（节选）　违反本条例第三十条第二款规定，精神卫生医疗机构未按照规定报告严重精神障碍患者信息的，由县级以上人民政府卫生健康部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_84890e31113d_41 : Rule :=
  ⟨"违反本条例第三十条第二款规定，精神卫生医疗机构未按照规定报告严重精神障碍患者信息的", "由县级以上人民政府卫生健康部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_84890e31113d_41 (e : Evidence) :
    inspectCase check_84890e31113d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84890e31113d_41.situation = .yes ∧ e.responseScope check_84890e31113d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84890e31113d_41.branch e = .yes ∧
    e.record check_84890e31113d_41.branch check_84890e31113d_41.response = .yes :=
  documented_iff check_84890e31113d_41 e
example : tests check_84890e31113d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第四十二条（节选）　违反本条例第三十一条第一款规定，乡镇卫生院、社区卫生服务中心、社区卫生服务站、村卫生室未按照规定为严重精神障碍患者建立健康档案、进行定期随访的，由县级以上人民政府卫生健康部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_84890e31113d_42 : Rule :=
  ⟨"违反本条例第三十一条第一款规定，乡镇卫生院、社区卫生服务中心、社区卫生服务站、村卫生室未按照规定为严重精神障碍患者建立健康档案、进行定期随访的", "由县级以上人民政府卫生健康部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_84890e31113d_42 (e : Evidence) :
    inspectCase check_84890e31113d_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84890e31113d_42.situation = .yes ∧ e.responseScope check_84890e31113d_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84890e31113d_42.branch e = .yes ∧
    e.record check_84890e31113d_42.branch check_84890e31113d_42.response = .yes :=
  documented_iff check_84890e31113d_42 e
example : tests check_84890e31113d_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十六条（节选）　违反本条例规定，擅自设置、移动、涂污、损毁红色资源保护标志或者纪念标志的，由县级以上文化和旅游、文物、退役军人等有关主管部门责令改正、赔偿损失，处二百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0e52eec342f2_56 : Rule :=
  ⟨"违反本条例规定，擅自设置、移动、涂污、损毁红色资源保护标志或者纪念标志的", "由县级以上文化和旅游、文物、退役军人等有关主管部门责令改正、赔偿损失，处二百元以下罚款", .impose⟩
theorem rule_0e52eec342f2_56 (e : Evidence) :
    inspectCase check_0e52eec342f2_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e52eec342f2_56.situation = .yes ∧ e.responseScope check_0e52eec342f2_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e52eec342f2_56.branch e = .yes ∧
    e.record check_0e52eec342f2_56.branch check_0e52eec342f2_56.response = .yes :=
  documented_iff check_0e52eec342f2_56 e
example : tests check_0e52eec342f2_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十八条（节选）　违反本条例规定，擅自改建、扩建、迁移、拆除不可移动红色资源，或者擅自新建、原址重建纪念设施或者场所，或者从事有损红色资源安全或者风貌的行为的，由县级以上文化和旅游、文物、退役军人等有关主管部门责令限期改正，恢复原状；
明示条件分句·责令事项及前提核对
-/
def check_0e52eec342f2_58 : Rule :=
  ⟨"违反本条例规定，擅自改建、扩建、迁移、拆除不可移动红色资源，或者擅自新建、原址重建纪念设施或者场所，或者从事有损红色资源安全或者风貌的行为的", "由县级以上文化和旅游、文物、退役军人等有关主管部门责令限期改正，恢复原状", .rectify⟩
theorem rule_0e52eec342f2_58 (e : Evidence) :
    inspectCase check_0e52eec342f2_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e52eec342f2_58.situation = .yes ∧ e.responseScope check_0e52eec342f2_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e52eec342f2_58.branch e = .yes ∧
    e.record check_0e52eec342f2_58.branch check_0e52eec342f2_58.response = .yes :=
  documented_iff check_0e52eec342f2_58 e
example : tests check_0e52eec342f2_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第二十二条（节选）　逾期不缴纳的，每日按罚款数额的百分之三加处罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a95482820f0a_22 : Rule :=
  ⟨"逾期不缴纳的", "每日按罚款数额的百分之三加处罚款", .impose⟩
theorem rule_a95482820f0a_22 (e : Evidence) :
    inspectCase check_a95482820f0a_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a95482820f0a_22.situation = .yes ∧ e.responseScope check_a95482820f0a_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a95482820f0a_22.branch e = .yes ∧
    e.record check_a95482820f0a_22.branch check_a95482820f0a_22.response = .yes :=
  documented_iff check_a95482820f0a_22 e
example : tests check_a95482820f0a_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第二十五条（节选）　违反统计资料保密规定的，按照法律、法规和国家有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_a95482820f0a_25 : Rule :=
  ⟨"违反统计资料保密规定的", "按照法律、法规和国家有关规定处理", .refer⟩
theorem rule_a95482820f0a_25 (e : Evidence) :
    inspectCase check_a95482820f0a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a95482820f0a_25.situation = .yes ∧ e.responseScope check_a95482820f0a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a95482820f0a_25.branch e = .yes ∧
    e.record check_a95482820f0a_25.branch check_a95482820f0a_25.response = .yes :=
  documented_iff check_a95482820f0a_25 e
example : tests check_a95482820f0a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第四十条（节选）　违反本条例规定，依照法律、法规应当追究法律责任的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_389391b7d573_40 : Rule :=
  ⟨"违反本条例规定，依照法律、法规应当追究法律责任的", "从其规定", .refer⟩
theorem rule_389391b7d573_40 (e : Evidence) :
    inspectCase check_389391b7d573_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_389391b7d573_40.situation = .yes ∧ e.responseScope check_389391b7d573_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_389391b7d573_40.branch e = .yes ∧
    e.record check_389391b7d573_40.branch check_389391b7d573_40.response = .yes :=
  documented_iff check_389391b7d573_40 e
example : tests check_389391b7d573_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第四十七条（节选）　违反本条例第二十一条规定采集或者使用人体器官或者人体组织的，由县级以上人民政府卫生健康行政部门责令改正，通报批评，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_6bd0c9510954_47 : Rule :=
  ⟨"违反本条例第二十一条规定采集或者使用人体器官或者人体组织的", "由县级以上人民政府卫生健康行政部门责令改正，通报批评，给予警告", .impose⟩
theorem rule_6bd0c9510954_47 (e : Evidence) :
    inspectCase check_6bd0c9510954_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bd0c9510954_47.situation = .yes ∧ e.responseScope check_6bd0c9510954_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bd0c9510954_47.branch e = .yes ∧
    e.record check_6bd0c9510954_47.branch check_6bd0c9510954_47.response = .yes :=
  documented_iff check_6bd0c9510954_47 e
example : tests check_6bd0c9510954_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十八条（节选）　违反本条例第十五条规定，未按规定进行合同登记或者备案的，著作权行政管理部门应当责令其限期改正；
明示条件分句·责令事项及前提核对
-/
def check_efda952372af_28 : Rule :=
  ⟨"违反本条例第十五条规定，未按规定进行合同登记或者备案的", "著作权行政管理部门应当责令其限期改正", .rectify⟩
theorem rule_efda952372af_28 (e : Evidence) :
    inspectCase check_efda952372af_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_efda952372af_28.situation = .yes ∧ e.responseScope check_efda952372af_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_efda952372af_28.branch e = .yes ∧
    e.record check_efda952372af_28.branch check_efda952372af_28.response = .yes :=
  documented_iff check_efda952372af_28 e
example : tests check_efda952372af_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十九条（节选）　伪造、涂改或者转借预防接种证的，由县级以上卫生行政部门处以50元以上500元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_bb4dc76cee02_19 : Rule :=
  ⟨"伪造、涂改或者转借预防接种证的", "由县级以上卫生行政部门处以50元以上500元以下罚款", .impose⟩
theorem rule_bb4dc76cee02_19 (e : Evidence) :
    inspectCase check_bb4dc76cee02_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb4dc76cee02_19.situation = .yes ∧ e.responseScope check_bb4dc76cee02_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb4dc76cee02_19.branch e = .yes ∧
    e.record check_bb4dc76cee02_19.branch check_bb4dc76cee02_19.response = .yes :=
  documented_iff check_bb4dc76cee02_19 e
example : tests check_bb4dc76cee02_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十八条（节选）　机动车与非机动车驾驶人、行人发生交通事故造成人身伤亡、财产损失，超过机动车交通事故责任强制保险责任限额的部分，非机动车驾驶人、行人没有过错的，由机动车一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_2ae4e0e4396f_48 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人发生交通事故造成人身伤亡、财产损失，超过机动车交通事故责任强制保险责任限额的部分，非机动车驾驶人、行人没有过错的", "由机动车一方承担赔偿责任", .compensate⟩
theorem rule_2ae4e0e4396f_48 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_48.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_48.branch e = .yes ∧
    e.record check_2ae4e0e4396f_48.branch check_2ae4e0e4396f_48.response = .yes :=
  documented_iff check_2ae4e0e4396f_48 e
example : tests check_2ae4e0e4396f_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十九条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_2ae4e0e4396f_49 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_2ae4e0e4396f_49 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_49.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_49.branch e = .yes ∧
    e.record check_2ae4e0e4396f_49.branch check_2ae4e0e4396f_49.response = .yes :=
  documented_iff check_2ae4e0e4396f_49 e
example : tests check_2ae4e0e4396f_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十四条（节选）　行人、乘车人、非机动车驾驶人有道路交通安全违法行为，情节轻微经警告不改的，处5元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_2ae4e0e4396f_54 : Rule :=
  ⟨"行人、乘车人、非机动车驾驶人有道路交通安全违法行为，情节轻微经警告不改的", "处5元罚款", .impose⟩
theorem rule_2ae4e0e4396f_54 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_54.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_54.branch e = .yes ∧
    e.record check_2ae4e0e4396f_54.branch check_2ae4e0e4396f_54.response = .yes :=
  documented_iff check_2ae4e0e4396f_54 e
example : tests check_2ae4e0e4396f_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十一条（节选）　机动车驾驶人有道路交通安全违法行为，情节轻微经警告不改的，处20元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_2ae4e0e4396f_61 : Rule :=
  ⟨"机动车驾驶人有道路交通安全违法行为，情节轻微经警告不改的", "处20元罚款", .impose⟩
theorem rule_2ae4e0e4396f_61 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_61.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_61.branch e = .yes ∧
    e.record check_2ae4e0e4396f_61.branch check_2ae4e0e4396f_61.response = .yes :=
  documented_iff check_2ae4e0e4396f_61 e
example : tests check_2ae4e0e4396f_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十一条（节选）　伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，处4000元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_2ae4e0e4396f_71 : Rule :=
  ⟨"伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的", "处4000元罚款", .impose⟩
theorem rule_2ae4e0e4396f_71 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_71.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_71.branch e = .yes ∧
    e.record check_2ae4e0e4396f_71.branch check_2ae4e0e4396f_71.response = .yes :=
  documented_iff check_2ae4e0e4396f_71 e
example : tests check_2ae4e0e4396f_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十七条（节选）　违反本条例第十五条第二款规定，实施损坏钟乳石行为的，由县级以上自然资源主管部门给予警告，责令停止损坏行为；
明示条件分句·处罚条件及认定核对
-/
def check_411729dea105_27 : Rule :=
  ⟨"违反本条例第十五条第二款规定，实施损坏钟乳石行为的", "由县级以上自然资源主管部门给予警告，责令停止损坏行为", .impose⟩
theorem rule_411729dea105_27 (e : Evidence) :
    inspectCase check_411729dea105_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411729dea105_27.situation = .yes ∧ e.responseScope check_411729dea105_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411729dea105_27.branch e = .yes ∧
    e.record check_411729dea105_27.branch check_411729dea105_27.response = .yes :=
  documented_iff check_411729dea105_27 e
example : tests check_411729dea105_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五十三条（节选）　违反本条例第二十一条第二款规定，向社会散布地震预测意见、地震预报意见及其评审结果，或者制造、散布地震虚假信息，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_1bc0869c33b6_53 : Rule :=
  ⟨"违反本条例第二十一条第二款规定，向社会散布地震预测意见、地震预报意见及其评审结果，或者制造、散布地震虚假信息，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_1bc0869c33b6_53 (e : Evidence) :
    inspectCase check_1bc0869c33b6_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bc0869c33b6_53.situation = .yes ∧ e.responseScope check_1bc0869c33b6_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bc0869c33b6_53.branch e = .yes ∧
    e.record check_1bc0869c33b6_53.branch check_1bc0869c33b6_53.response = .yes :=
  documented_iff check_1bc0869c33b6_53 e
example : tests check_1bc0869c33b6_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十九条（节选）　违反本条例第二十四条第三款规定，学校工作人员发现学生欺凌行为不及时制止、报告的，由公安机关、教育行政部门按照职责分工责令改正；
明示条件分句·责令事项及前提核对
-/
def check_7fb4ee274020_49 : Rule :=
  ⟨"违反本条例第二十四条第三款规定，学校工作人员发现学生欺凌行为不及时制止、报告的", "由公安机关、教育行政部门按照职责分工责令改正", .rectify⟩
theorem rule_7fb4ee274020_49 (e : Evidence) :
    inspectCase check_7fb4ee274020_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fb4ee274020_49.situation = .yes ∧ e.responseScope check_7fb4ee274020_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fb4ee274020_49.branch e = .yes ∧
    e.record check_7fb4ee274020_49.branch check_7fb4ee274020_49.response = .yes :=
  documented_iff check_7fb4ee274020_49 e
example : tests check_7fb4ee274020_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十二条（节选）　违反本条例第二十五条规定，由于建设活动导致风景名胜区内自然景观和人文景观的原有风貌以及周围植被、水体、地形地貌受到破坏的，由风景名胜区行政主管部门责令限期改正，恢复原状；
明示条件分句·责令事项及前提核对
-/
def check_ad85c9b891b0_42 : Rule :=
  ⟨"违反本条例第二十五条规定，由于建设活动导致风景名胜区内自然景观和人文景观的原有风貌以及周围植被、水体、地形地貌受到破坏的", "由风景名胜区行政主管部门责令限期改正，恢复原状", .rectify⟩
theorem rule_ad85c9b891b0_42 (e : Evidence) :
    inspectCase check_ad85c9b891b0_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad85c9b891b0_42.situation = .yes ∧ e.responseScope check_ad85c9b891b0_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad85c9b891b0_42.branch e = .yes ∧
    e.record check_ad85c9b891b0_42.branch check_ad85c9b891b0_42.response = .yes :=
  documented_iff check_ad85c9b891b0_42 e
example : tests check_ad85c9b891b0_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十四条（节选）　情节严重的，可并处200元以上500元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ad85c9b891b0_44 : Rule :=
  ⟨"情节严重的", "可并处200元以上500元以下罚款", .impose⟩
theorem rule_ad85c9b891b0_44 (e : Evidence) :
    inspectCase check_ad85c9b891b0_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad85c9b891b0_44.situation = .yes ∧ e.responseScope check_ad85c9b891b0_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad85c9b891b0_44.branch e = .yes ∧
    e.record check_ad85c9b891b0_44.branch check_ad85c9b891b0_44.response = .yes :=
  documented_iff check_ad85c9b891b0_44 e
example : tests check_ad85c9b891b0_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十七条（节选）　违反本条例第九条第二款、第十七条第二款规定，未取得食品小作坊登记证、小餐饮登记证从事食品生产经营活动的，由市场监督管理部门予以警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_a5651f64cedf_37 : Rule :=
  ⟨"违反本条例第九条第二款、第十七条第二款规定，未取得食品小作坊登记证、小餐饮登记证从事食品生产经营活动的", "由市场监督管理部门予以警告，责令限期改正", .impose⟩
theorem rule_a5651f64cedf_37 (e : Evidence) :
    inspectCase check_a5651f64cedf_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5651f64cedf_37.situation = .yes ∧ e.responseScope check_a5651f64cedf_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5651f64cedf_37.branch e = .yes ∧
    e.record check_a5651f64cedf_37.branch check_a5651f64cedf_37.response = .yes :=
  documented_iff check_a5651f64cedf_37 e
example : tests check_a5651f64cedf_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十三条（节选）　违反本条例第十九条第二款规定，高速公路经营者未向高速公路管理机构、公安机关交通管理部门报告或者未及时向社会公告，擅自关闭高速公路服务区、停车区的，由交通运输综合行政执法机构责令改正，处五万元以上十万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_a940fc36abe8_43 : Rule :=
  ⟨"违反本条例第十九条第二款规定，高速公路经营者未向高速公路管理机构、公安机关交通管理部门报告或者未及时向社会公告，擅自关闭高速公路服务区、停车区的", "由交通运输综合行政执法机构责令改正，处五万元以上十万元以下罚款", .impose⟩
theorem rule_a940fc36abe8_43 (e : Evidence) :
    inspectCase check_a940fc36abe8_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a940fc36abe8_43.situation = .yes ∧ e.responseScope check_a940fc36abe8_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a940fc36abe8_43.branch e = .yes ∧
    e.record check_a940fc36abe8_43.branch check_a940fc36abe8_43.response = .yes :=
  documented_iff check_a940fc36abe8_43 e
example : tests check_a940fc36abe8_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十五条（节选）　违反本条例第三十三条第一款规定，以跳磅、冲磅、垫磅、绕磅等方式妨碍检测、检查的，由交通运输综合行政执法机构责令改正，处一千元以上一万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_a940fc36abe8_45 : Rule :=
  ⟨"违反本条例第三十三条第一款规定，以跳磅、冲磅、垫磅、绕磅等方式妨碍检测、检查的", "由交通运输综合行政执法机构责令改正，处一千元以上一万元以下罚款", .impose⟩
theorem rule_a940fc36abe8_45 (e : Evidence) :
    inspectCase check_a940fc36abe8_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a940fc36abe8_45.situation = .yes ∧ e.responseScope check_a940fc36abe8_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a940fc36abe8_45.branch e = .yes ∧
    e.record check_a940fc36abe8_45.branch check_a940fc36abe8_45.response = .yes :=
  documented_iff check_a940fc36abe8_45 e
example : tests check_a940fc36abe8_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十六条（节选）　违反本条例第三十三条第二款规定，高速公路经营者经检测、检查，发现货运车辆违法超限超载运输，放行其驶入高速公路的，由交通运输综合行政执法机构没收高速公路经营者对放行车辆收取的全部通行费，并按照放行车辆数每辆处二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a940fc36abe8_46 : Rule :=
  ⟨"违反本条例第三十三条第二款规定，高速公路经营者经检测、检查，发现货运车辆违法超限超载运输，放行其驶入高速公路的", "由交通运输综合行政执法机构没收高速公路经营者对放行车辆收取的全部通行费，并按照放行车辆数每辆处二千元罚款", .impose⟩
theorem rule_a940fc36abe8_46 (e : Evidence) :
    inspectCase check_a940fc36abe8_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a940fc36abe8_46.situation = .yes ∧ e.responseScope check_a940fc36abe8_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a940fc36abe8_46.branch e = .yes ∧
    e.record check_a940fc36abe8_46.branch check_a940fc36abe8_46.response = .yes :=
  documented_iff check_a940fc36abe8_46 e
example : tests check_a940fc36abe8_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十七条（节选）　违反本条例第三十七条第一款规定，破坏或者开启高速公路防护栏的，由交通运输综合行政执法机构责令违法行为人停止违法行为并承担修复责任、赔偿损失，处一千元以上五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_a940fc36abe8_47 : Rule :=
  ⟨"违反本条例第三十七条第一款规定，破坏或者开启高速公路防护栏的", "由交通运输综合行政执法机构责令违法行为人停止违法行为并承担修复责任、赔偿损失，处一千元以上五千元以下罚款", .impose⟩
theorem rule_a940fc36abe8_47 (e : Evidence) :
    inspectCase check_a940fc36abe8_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a940fc36abe8_47.situation = .yes ∧ e.responseScope check_a940fc36abe8_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a940fc36abe8_47.branch e = .yes ∧
    e.record check_a940fc36abe8_47.branch check_a940fc36abe8_47.response = .yes :=
  documented_iff check_a940fc36abe8_47 e
example : tests check_a940fc36abe8_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
