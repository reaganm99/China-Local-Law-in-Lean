import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百零五条（节选）　不动产登记机构工作人员因故意或者重大过失导致登记错误，给他人造成损害的，不动产登记机构承担赔偿责任后，可以向工作人员追偿。
明示条件分句·赔偿和致损归属核对
-/
def check_4b6702646b86_105 : Rule :=
  ⟨"不动产登记机构工作人员因故意或者重大过失导致登记错误，给他人造成损害的", "不动产登记机构承担赔偿责任后，可以向工作人员追偿", .compensate⟩
theorem rule_4b6702646b86_105 (e : Evidence) :
    inspectCase check_4b6702646b86_105 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b6702646b86_105.situation = .yes ∧ e.responseScope check_4b6702646b86_105.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b6702646b86_105.branch e = .yes ∧
    e.record check_4b6702646b86_105.branch check_4b6702646b86_105.response = .yes :=
  documented_iff check_4b6702646b86_105 e
example : tests check_4b6702646b86_105 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第七十二条（节选）　违反本条例第十一条第一款规定，举办中医诊所应当备案而未备案的，由所在地县级人民政府中医药主管部门责令改正，没收违法所得，并处一万元以上三万元以下罚款，向社会公告相关信息；
明示条件分句·处罚条件及认定核对
-/
def check_ce5961234a58_72 : Rule :=
  ⟨"违反本条例第十一条第一款规定，举办中医诊所应当备案而未备案的", "由所在地县级人民政府中医药主管部门责令改正，没收违法所得，并处一万元以上三万元以下罚款，向社会公告相关信息", .impose⟩
theorem rule_ce5961234a58_72 (e : Evidence) :
    inspectCase check_ce5961234a58_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce5961234a58_72.situation = .yes ∧ e.responseScope check_ce5961234a58_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce5961234a58_72.branch e = .yes ∧
    e.record check_ce5961234a58_72.branch check_ce5961234a58_72.response = .yes :=
  documented_iff check_ce5961234a58_72 e
example : tests check_ce5961234a58_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第三十六条（节选）　未及时处理本单位存在的可能引发治安突发事件的问题，导致矛盾激化和事态扩大，或者未按规定报告治安突发事件情况，并开展现场处置工作的，按照突发事件应对法律、法规予以处罚。
明示条件分句·处理依据转引核对
-/
def check_dfb792b14ae0_36 : Rule :=
  ⟨"未及时处理本单位存在的可能引发治安突发事件的问题，导致矛盾激化和事态扩大，或者未按规定报告治安突发事件情况，并开展现场处置工作的", "按照突发事件应对法律、法规予以处罚", .refer⟩
theorem rule_dfb792b14ae0_36 (e : Evidence) :
    inspectCase check_dfb792b14ae0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dfb792b14ae0_36.situation = .yes ∧ e.responseScope check_dfb792b14ae0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dfb792b14ae0_36.branch e = .yes ∧
    e.record check_dfb792b14ae0_36.branch check_dfb792b14ae0_36.response = .yes :=
  documented_iff check_dfb792b14ae0_36 e
example : tests check_dfb792b14ae0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第八十一条（节选）　公用企事业单位、中介机构和行业协会商会违反本条例规定损害营商环境的，除依照有关法律、法规承担法律责任外，有关部门应当按照国家和省有关规定将违法情况纳入信用信息公示系统和信用信息共享平台。
明示条件分句·追责前提及认定核对
-/
def check_db1269d466ad_81 : Rule :=
  ⟨"公用企事业单位、中介机构和行业协会商会违反本条例规定损害营商环境的", "除依照有关法律、法规承担法律责任外，有关部门应当按照国家和省有关规定将违法情况纳入信用信息公示系统和信用信息共享平台", .liability⟩
theorem rule_db1269d466ad_81 (e : Evidence) :
    inspectCase check_db1269d466ad_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db1269d466ad_81.situation = .yes ∧ e.responseScope check_db1269d466ad_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db1269d466ad_81.branch e = .yes ∧
    e.record check_db1269d466ad_81.branch check_db1269d466ad_81.response = .yes :=
  documented_iff check_db1269d466ad_81 e
example : tests check_db1269d466ad_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第三十一条（节选）　国家机关工作人员损害华侨投资者合法权益的，侨务主管部门和侨联可以向其所在机关或者上级主管部门提出追究其责任的意见和建议，所在机关或者上级主管部门应当及时研究处理并告知结果。
明示条件分句·追责前提及认定核对
-/
def check_1787c6279cac_31 : Rule :=
  ⟨"国家机关工作人员损害华侨投资者合法权益的", "侨务主管部门和侨联可以向其所在机关或者上级主管部门提出追究其责任的意见和建议，所在机关或者上级主管部门应当及时研究处理并告知结果", .liability⟩
theorem rule_1787c6279cac_31 (e : Evidence) :
    inspectCase check_1787c6279cac_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1787c6279cac_31.situation = .yes ∧ e.responseScope check_1787c6279cac_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1787c6279cac_31.branch e = .yes ∧
    e.record check_1787c6279cac_31.branch check_1787c6279cac_31.response = .yes :=
  documented_iff check_1787c6279cac_31 e
example : tests check_1787c6279cac_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第二十七条（节选）　公安机关的人民警察违反本条例第二十条规定，或者在公共场所治安管理中玩忽职守、滥用职权、徇私枉法的，依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_7932f6c1a851_27 : Rule :=
  ⟨"公安机关的人民警察违反本条例第二十条规定，或者在公共场所治安管理中玩忽职守、滥用职权、徇私枉法的", "依法给予处分", .discipline⟩
theorem rule_7932f6c1a851_27 (e : Evidence) :
    inspectCase check_7932f6c1a851_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7932f6c1a851_27.situation = .yes ∧ e.responseScope check_7932f6c1a851_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7932f6c1a851_27.branch e = .yes ∧
    e.record check_7932f6c1a851_27.branch check_7932f6c1a851_27.response = .yes :=
  documented_iff check_7932f6c1a851_27 e
example : tests check_7932f6c1a851_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第四十一条（节选）　违反本条例第二十三条第一款规定，省外动物未经指定通道进入本省的，由农业农村主管部门对承运人处五千元以上一万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_1328765c49c7_41 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，省外动物未经指定通道进入本省的", "由农业农村主管部门对承运人处五千元以上一万元以下罚款", .impose⟩
theorem rule_1328765c49c7_41 (e : Evidence) :
    inspectCase check_1328765c49c7_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1328765c49c7_41.situation = .yes ∧ e.responseScope check_1328765c49c7_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1328765c49c7_41.branch e = .yes ∧
    e.record check_1328765c49c7_41.branch check_1328765c49c7_41.response = .yes :=
  documented_iff check_1328765c49c7_41 e
example : tests check_1328765c49c7_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第七十六条（节选）　定点医药机构违反本条例规定，造成医疗保障基金重大损失或者其他严重不良社会影响的，其法定代表人、实际控制人或者主要负责人五年内禁止从事定点医药机构管理活动，由有关部门依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_270edf5e71bd_76 : Rule :=
  ⟨"定点医药机构违反本条例规定，造成医疗保障基金重大损失或者其他严重不良社会影响的", "其法定代表人、实际控制人或者主要负责人五年内禁止从事定点医药机构管理活动，由有关部门依法给予处分", .discipline⟩
theorem rule_270edf5e71bd_76 (e : Evidence) :
    inspectCase check_270edf5e71bd_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_270edf5e71bd_76.situation = .yes ∧ e.responseScope check_270edf5e71bd_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_270edf5e71bd_76.branch e = .yes ∧
    e.record check_270edf5e71bd_76.branch check_270edf5e71bd_76.response = .yes :=
  documented_iff check_270edf5e71bd_76 e
example : tests check_270edf5e71bd_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第七十九条（节选）　公立医疗机构违反本条例第五十一条第二款规定，线下采购、线下议价，或者虚构采购数据的，由省医疗保障行政部门责令改正，并可以约谈有关负责人；
明示条件分句·责令事项及前提核对
-/
def check_270edf5e71bd_79 : Rule :=
  ⟨"公立医疗机构违反本条例第五十一条第二款规定，线下采购、线下议价，或者虚构采购数据的", "由省医疗保障行政部门责令改正，并可以约谈有关负责人", .rectify⟩
theorem rule_270edf5e71bd_79 (e : Evidence) :
    inspectCase check_270edf5e71bd_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_270edf5e71bd_79.situation = .yes ∧ e.responseScope check_270edf5e71bd_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_270edf5e71bd_79.branch e = .yes ∧
    e.record check_270edf5e71bd_79.branch check_270edf5e71bd_79.response = .yes :=
  documented_iff check_270edf5e71bd_79 e
example : tests check_270edf5e71bd_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十二条（节选）　医疗纠纷诉讼过程中，人民法院决定委托进行医疗损害鉴定的，医疗损害鉴定机构的选择依照最高人民法院的有关规定执行。
明示条件分句·处理依据转引核对
-/
def check_140d761491b5_42 : Rule :=
  ⟨"医疗纠纷诉讼过程中，人民法院决定委托进行医疗损害鉴定的", "医疗损害鉴定机构的选择依照最高人民法院的有关规定执行", .refer⟩
theorem rule_140d761491b5_42 (e : Evidence) :
    inspectCase check_140d761491b5_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_140d761491b5_42.situation = .yes ∧ e.responseScope check_140d761491b5_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_140d761491b5_42.branch e = .yes ∧
    e.record check_140d761491b5_42.branch check_140d761491b5_42.response = .yes :=
  documented_iff check_140d761491b5_42 e
example : tests check_140d761491b5_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第五十九条（节选）　医务人员在执业活动中造成医疗事故的，依照医疗事故处理的有关规定承担法律责任。
明示条件分句·追责前提及认定核对
-/
def check_140d761491b5_59 : Rule :=
  ⟨"医务人员在执业活动中造成医疗事故的", "依照医疗事故处理的有关规定承担法律责任", .liability⟩
theorem rule_140d761491b5_59 (e : Evidence) :
    inspectCase check_140d761491b5_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_140d761491b5_59.situation = .yes ∧ e.responseScope check_140d761491b5_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_140d761491b5_59.branch e = .yes ∧
    e.record check_140d761491b5_59.branch check_140d761491b5_59.response = .yes :=
  documented_iff check_140d761491b5_59 e
example : tests check_140d761491b5_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第六十四条（节选）　医疗纠纷发生后，新闻媒体作失实报道，或者网络用户发布虚假信息，造成严重社会不良影响和后果的，依照国家有关规定追究责任。
明示条件分句·追责前提及认定核对
-/
def check_140d761491b5_64 : Rule :=
  ⟨"医疗纠纷发生后，新闻媒体作失实报道，或者网络用户发布虚假信息，造成严重社会不良影响和后果的", "依照国家有关规定追究责任", .liability⟩
theorem rule_140d761491b5_64 (e : Evidence) :
    inspectCase check_140d761491b5_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_140d761491b5_64.situation = .yes ∧ e.responseScope check_140d761491b5_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_140d761491b5_64.branch e = .yes ∧
    e.record check_140d761491b5_64.branch check_140d761491b5_64.response = .yes :=
  documented_iff check_140d761491b5_64 e
example : tests check_140d761491b5_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第五十一条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员违反本条例规定未及时向公安机关报案，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_dd8c7fba045f_51 : Rule :=
  ⟨"学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员违反本条例规定未及时向公安机关报案，造成严重后果的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_dd8c7fba045f_51 (e : Evidence) :
    inspectCase check_dd8c7fba045f_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd8c7fba045f_51.situation = .yes ∧ e.responseScope check_dd8c7fba045f_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd8c7fba045f_51.branch e = .yes ∧
    e.record check_dd8c7fba045f_51.branch check_dd8c7fba045f_51.response = .yes :=
  documented_iff check_dd8c7fba045f_51 e
example : tests check_dd8c7fba045f_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十七条（节选）　违反本条例规定，未经批准擅自转让、出租、抵押划拨土地使用权依法应当给予罚款处罚的，按照非法收入总额的百分之二十至百分之五十处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9ab3ca9b6267_77 : Rule :=
  ⟨"违反本条例规定，未经批准擅自转让、出租、抵押划拨土地使用权依法应当给予罚款处罚的", "按照非法收入总额的百分之二十至百分之五十处以罚款", .impose⟩
theorem rule_9ab3ca9b6267_77 (e : Evidence) :
    inspectCase check_9ab3ca9b6267_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ab3ca9b6267_77.situation = .yes ∧ e.responseScope check_9ab3ca9b6267_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ab3ca9b6267_77.branch e = .yes ∧
    e.record check_9ab3ca9b6267_77.branch check_9ab3ca9b6267_77.response = .yes :=
  documented_iff check_9ab3ca9b6267_77 e
example : tests check_9ab3ca9b6267_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第三十九条（节选）　转让、抵押房地产或者租赁房屋，按照本条例规定应当办理登记或者备案手续而未办理的，由负责登记或者备案的机关责令限期办理。
明示条件分句·责令事项及前提核对
-/
def check_6f9de4c4238f_39 : Rule :=
  ⟨"转让、抵押房地产或者租赁房屋，按照本条例规定应当办理登记或者备案手续而未办理的", "由负责登记或者备案的机关责令限期办理", .rectify⟩
theorem rule_6f9de4c4238f_39 (e : Evidence) :
    inspectCase check_6f9de4c4238f_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f9de4c4238f_39.situation = .yes ∧ e.responseScope check_6f9de4c4238f_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f9de4c4238f_39.branch e = .yes ∧
    e.record check_6f9de4c4238f_39.branch check_6f9de4c4238f_39.response = .yes :=
  documented_iff check_6f9de4c4238f_39 e
example : tests check_6f9de4c4238f_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第四十二条（节选）　违反本条例规定，属于自然资源、市场监督管理、税务、发展改革等部门职责范围的，分别由自然资源、市场监督管理、税务、发展改革等部门按照有关法律、法规的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_6f9de4c4238f_42 : Rule :=
  ⟨"违反本条例规定，属于自然资源、市场监督管理、税务、发展改革等部门职责范围的", "分别由自然资源、市场监督管理、税务、发展改革等部门按照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_6f9de4c4238f_42 (e : Evidence) :
    inspectCase check_6f9de4c4238f_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f9de4c4238f_42.situation = .yes ∧ e.responseScope check_6f9de4c4238f_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f9de4c4238f_42.branch e = .yes ∧
    e.record check_6f9de4c4238f_42.branch check_6f9de4c4238f_42.response = .yes :=
  documented_iff check_6f9de4c4238f_42 e
example : tests check_6f9de4c4238f_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第二十九条（节选）　非法转让基本农田保护区内土地用于非农业经营的，没收违法所得，限期拆除新建的建筑物及其他设施，恢复耕种条件，并可对当事人处以违法所得百分之五十以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_34af40edb745_29 : Rule :=
  ⟨"非法转让基本农田保护区内土地用于非农业经营的", "没收违法所得，限期拆除新建的建筑物及其他设施，恢复耕种条件，并可对当事人处以违法所得百分之五十以下的罚款", .impose⟩
theorem rule_34af40edb745_29 (e : Evidence) :
    inspectCase check_34af40edb745_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34af40edb745_29.situation = .yes ∧ e.responseScope check_34af40edb745_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34af40edb745_29.branch e = .yes ∧
    e.record check_34af40edb745_29.branch check_34af40edb745_29.response = .yes :=
  documented_iff check_34af40edb745_29 e
example : tests check_34af40edb745_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第三十五条（节选）　挪用基本农田建设保护基金的，责令立即退回，并对单位主管人员给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_34af40edb745_35 : Rule :=
  ⟨"挪用基本农田建设保护基金的", "责令立即退回，并对单位主管人员给予行政处分", .discipline⟩
theorem rule_34af40edb745_35 (e : Evidence) :
    inspectCase check_34af40edb745_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34af40edb745_35.situation = .yes ∧ e.responseScope check_34af40edb745_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34af40edb745_35.branch e = .yes ∧
    e.record check_34af40edb745_35.branch check_34af40edb745_35.response = .yes :=
  documented_iff check_34af40edb745_35 e
example : tests check_34af40edb745_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第八十一条（节选）　违反本条例第四十五条规定，高排放机动车在禁止行驶的区域、时段行驶的，由公安机关交通管理部门按照违反禁令标志依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_30fd59594ff7_81 : Rule :=
  ⟨"违反本条例第四十五条规定，高排放机动车在禁止行驶的区域、时段行驶的", "由公安机关交通管理部门按照违反禁令标志依法予以处罚", .impose⟩
theorem rule_30fd59594ff7_81 (e : Evidence) :
    inspectCase check_30fd59594ff7_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30fd59594ff7_81.situation = .yes ∧ e.responseScope check_30fd59594ff7_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30fd59594ff7_81.branch e = .yes ∧
    e.record check_30fd59594ff7_81.branch check_30fd59594ff7_81.response = .yes :=
  documented_iff check_30fd59594ff7_81 e
example : tests check_30fd59594ff7_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四十七条（节选）　见义勇为受益人、知情人、有关单位拒绝提供、未如实提供见义勇为证明材料，或者隐瞒、歪曲事实的，公安机关可以给予训诫或者责令赔礼道歉，依法追究其法律责任。
明示条件分句·追责前提及认定核对
-/
def check_2e4bcff4c1f2_47 : Rule :=
  ⟨"见义勇为受益人、知情人、有关单位拒绝提供、未如实提供见义勇为证明材料，或者隐瞒、歪曲事实的", "公安机关可以给予训诫或者责令赔礼道歉，依法追究其法律责任", .liability⟩
theorem rule_2e4bcff4c1f2_47 (e : Evidence) :
    inspectCase check_2e4bcff4c1f2_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e4bcff4c1f2_47.situation = .yes ∧ e.responseScope check_2e4bcff4c1f2_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e4bcff4c1f2_47.branch e = .yes ∧
    e.record check_2e4bcff4c1f2_47.branch check_2e4bcff4c1f2_47.response = .yes :=
  documented_iff check_2e4bcff4c1f2_47 e
example : tests check_2e4bcff4c1f2_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第四十三条（节选）　侮辱、威胁、殴打母婴保健工作人员或者以其他方式妨碍母婴保健工作正常进行，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_74545fd0383b_43 : Rule :=
  ⟨"侮辱、威胁、殴打母婴保健工作人员或者以其他方式妨碍母婴保健工作正常进行，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_74545fd0383b_43 (e : Evidence) :
    inspectCase check_74545fd0383b_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74545fd0383b_43.situation = .yes ∧ e.responseScope check_74545fd0383b_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74545fd0383b_43.branch e = .yes ∧
    e.record check_74545fd0383b_43.branch check_74545fd0383b_43.response = .yes :=
  documented_iff check_74545fd0383b_43 e
example : tests check_74545fd0383b_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第四十五条（节选）　幼儿园、中小学、中等职业学校开展家庭教育指导收取费用的，由其主管部门给予批评教育并责令改正。
明示条件分句·责令事项及前提核对
-/
def check_fe8beeab724c_45 : Rule :=
  ⟨"幼儿园、中小学、中等职业学校开展家庭教育指导收取费用的", "由其主管部门给予批评教育并责令改正", .rectify⟩
theorem rule_fe8beeab724c_45 (e : Evidence) :
    inspectCase check_fe8beeab724c_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe8beeab724c_45.situation = .yes ∧ e.responseScope check_fe8beeab724c_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe8beeab724c_45.branch e = .yes ∧
    e.record check_fe8beeab724c_45.branch check_fe8beeab724c_45.response = .yes :=
  documented_iff check_fe8beeab724c_45 e
example : tests check_fe8beeab724c_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第三十条（节选）　劳动法律监督组织成员违反本条例的规定，损害劳动者或者用人单位合法权益的，由同级工会责令改正；
明示条件分句·责令事项及前提核对
-/
def check_9ceba6c05c3d_30 : Rule :=
  ⟨"劳动法律监督组织成员违反本条例的规定，损害劳动者或者用人单位合法权益的", "由同级工会责令改正", .rectify⟩
theorem rule_9ceba6c05c3d_30 (e : Evidence) :
    inspectCase check_9ceba6c05c3d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ceba6c05c3d_30.situation = .yes ∧ e.responseScope check_9ceba6c05c3d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ceba6c05c3d_30.branch e = .yes ∧
    e.record check_9ceba6c05c3d_30.branch check_9ceba6c05c3d_30.response = .yes :=
  documented_iff check_9ceba6c05c3d_30 e
example : tests check_9ceba6c05c3d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第三十条（节选）　违反档案法律、法规和本条例规定，造成财产损失或者其他损害的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_65364a9ef3d4_30 : Rule :=
  ⟨"违反档案法律、法规和本条例规定，造成财产损失或者其他损害的", "依法承担民事责任", .liability⟩
theorem rule_65364a9ef3d4_30 (e : Evidence) :
    inspectCase check_65364a9ef3d4_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65364a9ef3d4_30.situation = .yes ∧ e.responseScope check_65364a9ef3d4_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65364a9ef3d4_30.branch e = .yes ∧
    e.record check_65364a9ef3d4_30.branch check_65364a9ef3d4_30.response = .yes :=
  documented_iff check_65364a9ef3d4_30 e
example : tests check_65364a9ef3d4_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第四十五条（节选）　对检验检测机构及其检验检测人员违反本条例规定的行为，有关法律、法规有处罚规定的，依照其规定执行；
明示条件分句·处理依据转引核对
-/
def check_b8e7e3acf88d_45 : Rule :=
  ⟨"对检验检测机构及其检验检测人员违反本条例规定的行为，有关法律、法规有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_b8e7e3acf88d_45 (e : Evidence) :
    inspectCase check_b8e7e3acf88d_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8e7e3acf88d_45.situation = .yes ∧ e.responseScope check_b8e7e3acf88d_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8e7e3acf88d_45.branch e = .yes ∧
    e.record check_b8e7e3acf88d_45.branch check_b8e7e3acf88d_45.response = .yes :=
  documented_iff check_b8e7e3acf88d_45 e
example : tests check_b8e7e3acf88d_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第六十三条（节选）　违反本条例第三十四条第三款规定，用人单位未按照规定缴纳残疾人就业保障金的，由有关部门给予警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_fa87354493a0_63 : Rule :=
  ⟨"违反本条例第三十四条第三款规定，用人单位未按照规定缴纳残疾人就业保障金的", "由有关部门给予警告，责令限期缴纳", .impose⟩
theorem rule_fa87354493a0_63 (e : Evidence) :
    inspectCase check_fa87354493a0_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fa87354493a0_63.situation = .yes ∧ e.responseScope check_fa87354493a0_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fa87354493a0_63.branch e = .yes ∧
    e.record check_fa87354493a0_63.branch check_fa87354493a0_63.response = .yes :=
  documented_iff check_fa87354493a0_63 e
example : tests check_fa87354493a0_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第四十一条（节选）　违反本条例第三十五条第二款规定，编造、传播有关水上突发事件事态发展或者水上搜寻救助工作的虚假信息造成不良影响的，由水上搜救中心责令其消除影响；
明示条件分句·责令事项及前提核对
-/
def check_87c1b1e47fd8_41 : Rule :=
  ⟨"违反本条例第三十五条第二款规定，编造、传播有关水上突发事件事态发展或者水上搜寻救助工作的虚假信息造成不良影响的", "由水上搜救中心责令其消除影响", .rectify⟩
theorem rule_87c1b1e47fd8_41 (e : Evidence) :
    inspectCase check_87c1b1e47fd8_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87c1b1e47fd8_41.situation = .yes ∧ e.responseScope check_87c1b1e47fd8_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87c1b1e47fd8_41.branch e = .yes ∧
    e.record check_87c1b1e47fd8_41.branch check_87c1b1e47fd8_41.response = .yes :=
  documented_iff check_87c1b1e47fd8_41 e
example : tests check_87c1b1e47fd8_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第四十二条（节选）　对违反水域治安管理的行为，法律、行政法规另有规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_0ff3dfd51d73_42 : Rule :=
  ⟨"对违反水域治安管理的行为，法律、行政法规另有规定的", "从其规定", .refer⟩
theorem rule_0ff3dfd51d73_42 (e : Evidence) :
    inspectCase check_0ff3dfd51d73_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ff3dfd51d73_42.situation = .yes ∧ e.responseScope check_0ff3dfd51d73_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ff3dfd51d73_42.branch e = .yes ∧
    e.record check_0ff3dfd51d73_42.branch check_0ff3dfd51d73_42.response = .yes :=
  documented_iff check_0ff3dfd51d73_42 e
example : tests check_0ff3dfd51d73_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第四十条（节选）　违反本条例规定，造成国家渔业资源损失的，渔业资源损失的赔偿，按照渔业生物致死量的零点五到三倍计算。
明示条件分句·赔偿和致损归属核对
-/
def check_9467bd115ba2_40 : Rule :=
  ⟨"违反本条例规定，造成国家渔业资源损失的", "渔业资源损失的赔偿，按照渔业生物致死量的零点五到三倍计算", .compensate⟩
theorem rule_9467bd115ba2_40 (e : Evidence) :
    inspectCase check_9467bd115ba2_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9467bd115ba2_40.situation = .yes ∧ e.responseScope check_9467bd115ba2_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9467bd115ba2_40.branch e = .yes ∧
    e.record check_9467bd115ba2_40.branch check_9467bd115ba2_40.response = .yes :=
  documented_iff check_9467bd115ba2_40 e
example : tests check_9467bd115ba2_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第四十一条（节选）　违反本条例规定，在禁渔区、禁渔期捕捞，或者在禁止垂钓的区域、期限垂钓的，依照《中华人民共和国渔业法》、《中华人民共和国野生动物保护法》等法律、法规的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_9467bd115ba2_41 : Rule :=
  ⟨"违反本条例规定，在禁渔区、禁渔期捕捞，或者在禁止垂钓的区域、期限垂钓的", "依照《中华人民共和国渔业法》、《中华人民共和国野生动物保护法》等法律、法规的规定处罚", .refer⟩
theorem rule_9467bd115ba2_41 (e : Evidence) :
    inspectCase check_9467bd115ba2_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9467bd115ba2_41.situation = .yes ∧ e.responseScope check_9467bd115ba2_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9467bd115ba2_41.branch e = .yes ∧
    e.record check_9467bd115ba2_41.branch check_9467bd115ba2_41.response = .yes :=
  documented_iff check_9467bd115ba2_41 e
example : tests check_9467bd115ba2_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第九十一条（节选）　违反本条例第六十八条第一款规定，给他人造成损害的，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_4ba1afce5484_91 : Rule :=
  ⟨"违反本条例第六十八条第一款规定，给他人造成损害的", "依法承担民事责任", .liability⟩
theorem rule_4ba1afce5484_91 (e : Evidence) :
    inspectCase check_4ba1afce5484_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ba1afce5484_91.situation = .yes ∧ e.responseScope check_4ba1afce5484_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ba1afce5484_91.branch e = .yes ∧
    e.record check_4ba1afce5484_91.branch check_4ba1afce5484_91.response = .yes :=
  documented_iff check_4ba1afce5484_91 e
example : tests check_4ba1afce5484_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第三十一条（节选）　发布虚假种子广告，欺骗和误导购种者，致使其合法权益受到损害的，广告主、广告经营者、广告发布者依法承担相关责任。
明示条件分句·追责前提及认定核对
-/
def check_29db3561825c_31 : Rule :=
  ⟨"发布虚假种子广告，欺骗和误导购种者，致使其合法权益受到损害的", "广告主、广告经营者、广告发布者依法承担相关责任", .liability⟩
theorem rule_29db3561825c_31 (e : Evidence) :
    inspectCase check_29db3561825c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_29db3561825c_31.situation = .yes ∧ e.responseScope check_29db3561825c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_29db3561825c_31.branch e = .yes ∧
    e.record check_29db3561825c_31.branch check_29db3561825c_31.response = .yes :=
  documented_iff check_29db3561825c_31 e
example : tests check_29db3561825c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第四十条（节选）　从事反科学、伪科学活动，骗取钱财，扰乱社会秩序的，由公安机关依照《中华人民共和国治安管理处罚条例》予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_612dcd9a0340_40 : Rule :=
  ⟨"从事反科学、伪科学活动，骗取钱财，扰乱社会秩序的", "由公安机关依照《中华人民共和国治安管理处罚条例》予以处罚", .impose⟩
theorem rule_612dcd9a0340_40 (e : Evidence) :
    inspectCase check_612dcd9a0340_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_612dcd9a0340_40.situation = .yes ∧ e.responseScope check_612dcd9a0340_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_612dcd9a0340_40.branch e = .yes ∧
    e.record check_612dcd9a0340_40.branch check_612dcd9a0340_40.response = .yes :=
  documented_iff check_612dcd9a0340_40 e
example : tests check_612dcd9a0340_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第六十条（节选）　违反本条例规定，有歧视、侮辱、虐待精神障碍患者，或者非法限制精神障碍患者人身自由等侵害精神障碍患者合法权益行为，构成违反治安管理行为的，依法给予治安管理处罚；
明示条件分句·处罚条件及认定核对
-/
def check_ac36e71ba5c1_60 : Rule :=
  ⟨"违反本条例规定，有歧视、侮辱、虐待精神障碍患者，或者非法限制精神障碍患者人身自由等侵害精神障碍患者合法权益行为，构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_ac36e71ba5c1_60 (e : Evidence) :
    inspectCase check_ac36e71ba5c1_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ac36e71ba5c1_60.situation = .yes ∧ e.responseScope check_ac36e71ba5c1_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ac36e71ba5c1_60.branch e = .yes ∧
    e.record check_ac36e71ba5c1_60.branch check_ac36e71ba5c1_60.response = .yes :=
  documented_iff check_ac36e71ba5c1_60 e
example : tests check_ac36e71ba5c1_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第五十条（节选）　违反本条例第十六条第二款规定，被监督检查单位拒绝、阻碍节能监督检查的，由节能主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_aab5993d91c1_50 : Rule :=
  ⟨"违反本条例第十六条第二款规定，被监督检查单位拒绝、阻碍节能监督检查的", "由节能主管部门责令限期改正", .rectify⟩
theorem rule_aab5993d91c1_50 (e : Evidence) :
    inspectCase check_aab5993d91c1_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aab5993d91c1_50.situation = .yes ∧ e.responseScope check_aab5993d91c1_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aab5993d91c1_50.branch e = .yes ∧
    e.record check_aab5993d91c1_50.branch check_aab5993d91c1_50.response = .yes :=
  documented_iff check_aab5993d91c1_50 e
example : tests check_aab5993d91c1_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第四十三条（节选）　违反本条例规定，打击报复举报人或者财会监督人员的，依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_4f7a9ca15ba2_43 : Rule :=
  ⟨"违反本条例规定，打击报复举报人或者财会监督人员的", "依法给予处分", .discipline⟩
theorem rule_4f7a9ca15ba2_43 (e : Evidence) :
    inspectCase check_4f7a9ca15ba2_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f7a9ca15ba2_43.situation = .yes ∧ e.responseScope check_4f7a9ca15ba2_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f7a9ca15ba2_43.branch e = .yes ∧
    e.record check_4f7a9ca15ba2_43.branch check_4f7a9ca15ba2_43.response = .yes :=
  documented_iff check_4f7a9ca15ba2_43 e
example : tests check_4f7a9ca15ba2_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第六十八条（节选）　机动车发生道路交通事故造成人身伤亡、财产损失的，由保险公司在机动车交通事故责任强制保险责任限额范围内予以赔偿；
明示条件分句·赔偿和致损归属核对
-/
def check_ea992f929534_68 : Rule :=
  ⟨"机动车发生道路交通事故造成人身伤亡、财产损失的", "由保险公司在机动车交通事故责任强制保险责任限额范围内予以赔偿", .compensate⟩
theorem rule_ea992f929534_68 (e : Evidence) :
    inspectCase check_ea992f929534_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea992f929534_68.situation = .yes ∧ e.responseScope check_ea992f929534_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea992f929534_68.branch e = .yes ∧
    e.record check_ea992f929534_68.branch check_ea992f929534_68.response = .yes :=
  documented_iff check_ea992f929534_68 e
example : tests check_ea992f929534_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十五条（节选）　有条件自动驾驶汽车、高度自动驾驶汽车发生道路交通安全违法行为的，由公安机关交通管理部门依法对机动车驾驶人实施处罚；
明示条件分句·处罚条件及认定核对
-/
def check_ea992f929534_85 : Rule :=
  ⟨"有条件自动驾驶汽车、高度自动驾驶汽车发生道路交通安全违法行为的", "由公安机关交通管理部门依法对机动车驾驶人实施处罚", .impose⟩
theorem rule_ea992f929534_85 (e : Evidence) :
    inspectCase check_ea992f929534_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea992f929534_85.situation = .yes ∧ e.responseScope check_ea992f929534_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea992f929534_85.branch e = .yes ∧
    e.record check_ea992f929534_85.branch check_ea992f929534_85.response = .yes :=
  documented_iff check_ea992f929534_85 e
example : tests check_ea992f929534_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第六十一条（节选）　违反本条例第四十三条第二款规定，邮政企业、快递企业未遵守法律、行政法规以及国务院及其有关部门关于禁止寄递或者限制寄递物品的规定，或者未依法建立、执行收寄验视制度，违法行为轻微的，由邮政管理部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_9bfbcb0f3f29_61 : Rule :=
  ⟨"违反本条例第四十三条第二款规定，邮政企业、快递企业未遵守法律、行政法规以及国务院及其有关部门关于禁止寄递或者限制寄递物品的规定，或者未依法建立、执行收寄验视制度，违法行为轻微的", "由邮政管理部门责令改正", .rectify⟩
theorem rule_9bfbcb0f3f29_61 (e : Evidence) :
    inspectCase check_9bfbcb0f3f29_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9bfbcb0f3f29_61.situation = .yes ∧ e.responseScope check_9bfbcb0f3f29_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9bfbcb0f3f29_61.branch e = .yes ∧
    e.record check_9bfbcb0f3f29_61.branch check_9bfbcb0f3f29_61.response = .yes :=
  documented_iff check_9bfbcb0f3f29_61 e
example : tests check_9bfbcb0f3f29_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第五十四条（节选）　违反本条例规定，向社会散布地震预测意见、地震预报意见及其评审结果，扰乱社会秩序，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_63d1cbdae674_54 : Rule :=
  ⟨"违反本条例规定，向社会散布地震预测意见、地震预报意见及其评审结果，扰乱社会秩序，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_63d1cbdae674_54 (e : Evidence) :
    inspectCase check_63d1cbdae674_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63d1cbdae674_54.situation = .yes ∧ e.responseScope check_63d1cbdae674_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63d1cbdae674_54.branch e = .yes ∧
    e.record check_63d1cbdae674_54.branch check_63d1cbdae674_54.response = .yes :=
  documented_iff check_63d1cbdae674_54 e
example : tests check_63d1cbdae674_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
