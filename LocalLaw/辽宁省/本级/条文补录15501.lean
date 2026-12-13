import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第二十四条（节选）　人民法院或者专利管理部门作出认定专利侵权行为成立并责令侵权人立即停止侵权行为的判决或者处理决定生效之后，被申请人就同一专利权再次作出相同类型的侵权行为，专利权人或者利害关系人申请处理的，专利管理部门可以直接作出责令立即停止侵权行为的处理决定。
明示条件分句·责令事项及前提核对
-/
def check_c68baed0e66b_24 : Rule :=
  ⟨"人民法院或者专利管理部门作出认定专利侵权行为成立并责令侵权人立即停止侵权行为的判决或者处理决定生效之后，被申请人就同一专利权再次作出相同类型的侵权行为，专利权人或者利害关系人申请处理的", "专利管理部门可以直接作出责令立即停止侵权行为的处理决定", .rectify⟩
theorem rule_c68baed0e66b_24 (e : Evidence) :
    inspectCase check_c68baed0e66b_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c68baed0e66b_24.situation = .yes ∧ e.responseScope check_c68baed0e66b_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c68baed0e66b_24.branch e = .yes ∧
    e.record check_c68baed0e66b_24.branch check_c68baed0e66b_24.response = .yes :=
  documented_iff check_c68baed0e66b_24 e
example : tests check_c68baed0e66b_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第三十五条（节选）　违反本条例规定，假冒专利的，除依法承担民事责任外，由专利管理部门责令改正并公告，没收违法所得，可以并处违法所得四倍罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c68baed0e66b_35 : Rule :=
  ⟨"违反本条例规定，假冒专利的", "除依法承担民事责任外，由专利管理部门责令改正并公告，没收违法所得，可以并处违法所得四倍罚款", .impose⟩
theorem rule_c68baed0e66b_35 (e : Evidence) :
    inspectCase check_c68baed0e66b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c68baed0e66b_35.situation = .yes ∧ e.responseScope check_c68baed0e66b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c68baed0e66b_35.branch e = .yes ∧
    e.record check_c68baed0e66b_35.branch check_c68baed0e66b_35.response = .yes :=
  documented_iff check_c68baed0e66b_35 e
example : tests check_c68baed0e66b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十五条（节选）　国家出资企业管理者违反法律、法规和有关规定，未履行或者未正确履行职责，造成国有资产损失或者其他严重后果的，经调查核实和责任认定，按照管理权限和法定程序，对相关责任人依法采取组织处理、扣减或者追索薪酬、禁入限制、纪律处分、移送监察机关或者司法机关等处理方式追究责任。
明示条件分句·处分对象及认定核对
-/
def check_67cfe99e8bb9_35 : Rule :=
  ⟨"国家出资企业管理者违反法律、法规和有关规定，未履行或者未正确履行职责，造成国有资产损失或者其他严重后果的", "经调查核实和责任认定，按照管理权限和法定程序，对相关责任人依法采取组织处理、扣减或者追索薪酬、禁入限制、纪律处分、移送监察机关或者司法机关等处理方式追究责任", .discipline⟩
theorem rule_67cfe99e8bb9_35 (e : Evidence) :
    inspectCase check_67cfe99e8bb9_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67cfe99e8bb9_35.situation = .yes ∧ e.responseScope check_67cfe99e8bb9_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67cfe99e8bb9_35.branch e = .yes ∧
    e.record check_67cfe99e8bb9_35.branch check_67cfe99e8bb9_35.response = .yes :=
  documented_iff check_67cfe99e8bb9_35 e
example : tests check_67cfe99e8bb9_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第六十一条（节选）　各级机关和有关部门、单位违反本条例规定，有损害营商环境行为的，由有关机关根据有关规定给予相应处理；
明示条件分句·处理依据转引核对
-/
def check_40647c718fb4_61 : Rule :=
  ⟨"各级机关和有关部门、单位违反本条例规定，有损害营商环境行为的", "由有关机关根据有关规定给予相应处理", .refer⟩
theorem rule_40647c718fb4_61 (e : Evidence) :
    inspectCase check_40647c718fb4_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_40647c718fb4_61.situation = .yes ∧ e.responseScope check_40647c718fb4_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_40647c718fb4_61.branch e = .yes ∧
    e.record check_40647c718fb4_61.branch check_40647c718fb4_61.response = .yes :=
  documented_iff check_40647c718fb4_61 e
example : tests check_40647c718fb4_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第六十三条（节选）　公用企业、金融机构、政府性融资担保机构、中介机构和行业协会、商会违反本条例规定、损害营商环境的，除依照有关法律、法规给予行政处罚外，政府有关部门应当将违法情况纳入诚信档案，并依法采取重点监管、信用预警、失信曝光等惩戒措施。
明示条件分句·处罚条件及认定核对
-/
def check_40647c718fb4_63 : Rule :=
  ⟨"公用企业、金融机构、政府性融资担保机构、中介机构和行业协会、商会违反本条例规定、损害营商环境的", "除依照有关法律、法规给予行政处罚外，政府有关部门应当将违法情况纳入诚信档案，并依法采取重点监管、信用预警、失信曝光等惩戒措施", .impose⟩
theorem rule_40647c718fb4_63 (e : Evidence) :
    inspectCase check_40647c718fb4_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_40647c718fb4_63.situation = .yes ∧ e.responseScope check_40647c718fb4_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_40647c718fb4_63.branch e = .yes ∧
    e.record check_40647c718fb4_63.branch check_40647c718fb4_63.response = .yes :=
  documented_iff check_40647c718fb4_63 e
example : tests check_40647c718fb4_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三十二条（节选）　违反本条例第十一条规定的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_e126017d3aba_32 : Rule :=
  ⟨"违反本条例第十一条规定的", "由公安机关责令限期改正", .rectify⟩
theorem rule_e126017d3aba_32 (e : Evidence) :
    inspectCase check_e126017d3aba_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e126017d3aba_32.situation = .yes ∧ e.responseScope check_e126017d3aba_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e126017d3aba_32.branch e = .yes ∧
    e.record check_e126017d3aba_32.branch check_e126017d3aba_32.response = .yes :=
  documented_iff check_e126017d3aba_32 e
example : tests check_e126017d3aba_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第四十七条（节选）　承担公路建设项目的设计、施工和工程监理单位，未依照有关法律、法规、规章以及公路工程技术标准的要求和合同约定进行设计、施工和监理，造成公路工程质量事故的，依法追究相关单位和人员的责任。
明示条件分句·追责前提及认定核对
-/
def check_fd7c93069473_47 : Rule :=
  ⟨"承担公路建设项目的设计、施工和工程监理单位，未依照有关法律、法规、规章以及公路工程技术标准的要求和合同约定进行设计、施工和监理，造成公路工程质量事故的", "依法追究相关单位和人员的责任", .liability⟩
theorem rule_fd7c93069473_47 (e : Evidence) :
    inspectCase check_fd7c93069473_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd7c93069473_47.situation = .yes ∧ e.responseScope check_fd7c93069473_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd7c93069473_47.branch e = .yes ∧
    e.record check_fd7c93069473_47.branch check_fd7c93069473_47.response = .yes :=
  documented_iff check_fd7c93069473_47 e
example : tests check_fd7c93069473_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第二十六条（节选）　在养犬重点管理区内，养犬人的养犬行为严重妨碍、干扰居民正常生活的，由公安机关给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_484b83c44705_26 : Rule :=
  ⟨"在养犬重点管理区内，养犬人的养犬行为严重妨碍、干扰居民正常生活的", "由公安机关给予警告，责令限期改正", .impose⟩
theorem rule_484b83c44705_26 (e : Evidence) :
    inspectCase check_484b83c44705_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_484b83c44705_26.situation = .yes ∧ e.responseScope check_484b83c44705_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_484b83c44705_26.branch e = .yes ∧
    e.record check_484b83c44705_26.branch check_484b83c44705_26.response = .yes :=
  documented_iff check_484b83c44705_26 e
example : tests check_484b83c44705_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第三十九条（节选）　违反本条例规定，通过互联网等信息网络销售种子，未依法取得种子生产经营许可证或者有其他违反种子生产经营许可规定行为、未按照规定备案的，由农业农村主管部门依照《中华人民共和国种子法》进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_84f422e01734_39 : Rule :=
  ⟨"违反本条例规定，通过互联网等信息网络销售种子，未依法取得种子生产经营许可证或者有其他违反种子生产经营许可规定行为、未按照规定备案的", "由农业农村主管部门依照《中华人民共和国种子法》进行处罚", .impose⟩
theorem rule_84f422e01734_39 (e : Evidence) :
    inspectCase check_84f422e01734_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84f422e01734_39.situation = .yes ∧ e.responseScope check_84f422e01734_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84f422e01734_39.branch e = .yes ∧
    e.record check_84f422e01734_39.branch check_84f422e01734_39.response = .yes :=
  documented_iff check_84f422e01734_39 e
example : tests check_84f422e01734_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第二十七条（节选）　违反本条例规定，构成治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚条例》的规定处罚；
明示条件分句·处罚条件及认定核对
-/
def check_5695f3c00412_27 : Rule :=
  ⟨"违反本条例规定，构成治安管理处罚的", "由公安机关依照《中华人民共和国治安管理处罚条例》的规定处罚", .impose⟩
theorem rule_5695f3c00412_27 (e : Evidence) :
    inspectCase check_5695f3c00412_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5695f3c00412_27.situation = .yes ∧ e.responseScope check_5695f3c00412_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5695f3c00412_27.branch e = .yes ∧
    e.record check_5695f3c00412_27.branch check_5695f3c00412_27.response = .yes :=
  documented_iff check_5695f3c00412_27 e
example : tests check_5695f3c00412_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第六十三条（节选）　违反本条例规定，企业事业单位未按照要求编制重污染天气应急响应操作方案的，由生态环境主管部门或者其他负有监督管理职责的部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_c35d5f74b45e_63 : Rule :=
  ⟨"违反本条例规定，企业事业单位未按照要求编制重污染天气应急响应操作方案的", "由生态环境主管部门或者其他负有监督管理职责的部门责令限期改正", .rectify⟩
theorem rule_c35d5f74b45e_63 (e : Evidence) :
    inspectCase check_c35d5f74b45e_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c35d5f74b45e_63.situation = .yes ∧ e.responseScope check_c35d5f74b45e_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c35d5f74b45e_63.branch e = .yes ∧
    e.record check_c35d5f74b45e_63.branch check_c35d5f74b45e_63.response = .yes :=
  documented_iff check_c35d5f74b45e_63 e
example : tests check_c35d5f74b45e_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三十条（节选）　对非法捕杀国家重点保护野生动物的，按照《野生动物保护法》第三十一条规定处罚。
明示条件分句·处理依据转引核对
-/
def check_031e4642103b_30 : Rule :=
  ⟨"对非法捕杀国家重点保护野生动物的", "按照《野生动物保护法》第三十一条规定处罚", .refer⟩
theorem rule_031e4642103b_30 (e : Evidence) :
    inspectCase check_031e4642103b_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_031e4642103b_30.situation = .yes ∧ e.responseScope check_031e4642103b_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_031e4642103b_30.branch e = .yes ∧
    e.record check_031e4642103b_30.branch check_031e4642103b_30.response = .yes :=
  documented_iff check_031e4642103b_30 e
example : tests check_031e4642103b_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三十一条（节选）　违反本办法规定，在自然保护区、禁猎区、禁猎期或者使用禁用工具、方法猎捕野生动物的，由野生动物主管部门没收猎获物、猎捕工具和违法所得，按照猎获物指导价格2倍至5倍的金额处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_031e4642103b_31 : Rule :=
  ⟨"违反本办法规定，在自然保护区、禁猎区、禁猎期或者使用禁用工具、方法猎捕野生动物的", "由野生动物主管部门没收猎获物、猎捕工具和违法所得，按照猎获物指导价格2倍至5倍的金额处以罚款", .impose⟩
theorem rule_031e4642103b_31 (e : Evidence) :
    inspectCase check_031e4642103b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_031e4642103b_31.situation = .yes ∧ e.responseScope check_031e4642103b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_031e4642103b_31.branch e = .yes ∧
    e.record check_031e4642103b_31.branch check_031e4642103b_31.response = .yes :=
  documented_iff check_031e4642103b_31 e
example : tests check_031e4642103b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三十二条（节选）　违反本办法规定，未取得特许猎捕证、狩猎证或者未按照特许猎捕证、狩猎证规定猎捕省重点保护的野生动物和有益的有价值的野生动物的，由野生动物主管部门没收猎获物和违法所得，并按照猎获物指导价格2倍至4倍的金额处以罚款，可以没收猎捕工具，吊销特许猎捕证、狩猎证。
明示条件分句·处罚条件及认定核对
-/
def check_031e4642103b_32 : Rule :=
  ⟨"违反本办法规定，未取得特许猎捕证、狩猎证或者未按照特许猎捕证、狩猎证规定猎捕省重点保护的野生动物和有益的有价值的野生动物的", "由野生动物主管部门没收猎获物和违法所得，并按照猎获物指导价格2倍至4倍的金额处以罚款，可以没收猎捕工具，吊销特许猎捕证、狩猎证", .impose⟩
theorem rule_031e4642103b_32 (e : Evidence) :
    inspectCase check_031e4642103b_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_031e4642103b_32.situation = .yes ∧ e.responseScope check_031e4642103b_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_031e4642103b_32.branch e = .yes ∧
    e.record check_031e4642103b_32.branch check_031e4642103b_32.response = .yes :=
  documented_iff check_031e4642103b_32 e
example : tests check_031e4642103b_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三十八条（节选）　野生动物主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，按照《野生动物保护法》第三十八条规定处罚。
明示条件分句·处理依据转引核对
-/
def check_031e4642103b_38 : Rule :=
  ⟨"野生动物主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "按照《野生动物保护法》第三十八条规定处罚", .refer⟩
theorem rule_031e4642103b_38 (e : Evidence) :
    inspectCase check_031e4642103b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_031e4642103b_38.situation = .yes ∧ e.responseScope check_031e4642103b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_031e4642103b_38.branch e = .yes ∧
    e.record check_031e4642103b_38.branch check_031e4642103b_38.response = .yes :=
  documented_iff check_031e4642103b_38 e
example : tests check_031e4642103b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第二十六条（节选）　违反本条例规定，机动车违反交通管制，进入污染防治限行区域的，由公安机关交通管理部门处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0d77b392756f_26 : Rule :=
  ⟨"违反本条例规定，机动车违反交通管制，进入污染防治限行区域的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_0d77b392756f_26 (e : Evidence) :
    inspectCase check_0d77b392756f_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d77b392756f_26.situation = .yes ∧ e.responseScope check_0d77b392756f_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d77b392756f_26.branch e = .yes ∧
    e.record check_0d77b392756f_26.branch check_0d77b392756f_26.response = .yes :=
  documented_iff check_0d77b392756f_26 e
example : tests check_0d77b392756f_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第三十五条（节选）　违反本条例规定，司法行政部门和公安机关、人民检察院、人民法院等有关国家机关工作人员在法律援助工作中有滥用职权、玩忽职守行为的，依法给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_0d78b7c20544_35 : Rule :=
  ⟨"违反本条例规定，司法行政部门和公安机关、人民检察院、人民法院等有关国家机关工作人员在法律援助工作中有滥用职权、玩忽职守行为的", "依法给予行政处分", .discipline⟩
theorem rule_0d78b7c20544_35 (e : Evidence) :
    inspectCase check_0d78b7c20544_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d78b7c20544_35.situation = .yes ∧ e.responseScope check_0d78b7c20544_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d78b7c20544_35.branch e = .yes ∧
    e.record check_0d78b7c20544_35.branch check_0d78b7c20544_35.response = .yes :=
  documented_iff check_0d78b7c20544_35 e
example : tests check_0d78b7c20544_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第二十条（节选）　拒绝、阻挠渔业船舶检验人员执行职务，构成治安管理处罚的，按照《中华人民共和国治安管理处罚条例》的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_31a9e93aeb2b_20 : Rule :=
  ⟨"拒绝、阻挠渔业船舶检验人员执行职务，构成治安管理处罚的", "按照《中华人民共和国治安管理处罚条例》的有关规定处理", .refer⟩
theorem rule_31a9e93aeb2b_20 (e : Evidence) :
    inspectCase check_31a9e93aeb2b_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31a9e93aeb2b_20.situation = .yes ∧ e.responseScope check_31a9e93aeb2b_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31a9e93aeb2b_20.branch e = .yes ∧
    e.record check_31a9e93aeb2b_20.branch check_31a9e93aeb2b_20.response = .yes :=
  documented_iff check_31a9e93aeb2b_20 e
example : tests check_31a9e93aeb2b_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十八条（节选）　违反本条例规定，依法应当给予行政处罚的，除本条例另有规定外，由有关主管部门依照有关法律、法规的规定执行。
明示条件分句·处理依据转引核对
-/
def check_4b4d8eff6f11_48 : Rule :=
  ⟨"违反本条例规定，依法应当给予行政处罚的", "除本条例另有规定外，由有关主管部门依照有关法律、法规的规定执行", .refer⟩
theorem rule_4b4d8eff6f11_48 (e : Evidence) :
    inspectCase check_4b4d8eff6f11_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b4d8eff6f11_48.situation = .yes ∧ e.responseScope check_4b4d8eff6f11_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b4d8eff6f11_48.branch e = .yes ∧
    e.record check_4b4d8eff6f11_48.branch check_4b4d8eff6f11_48.response = .yes :=
  documented_iff check_4b4d8eff6f11_48 e
example : tests check_4b4d8eff6f11_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第三十六条（节选）　煤矿企业拒不执行煤矿安全生产监督管理部门依法下达的执法指令，构成违反治安管理行为的，由公安机关依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_80cae21d12f7_36 : Rule :=
  ⟨"煤矿企业拒不执行煤矿安全生产监督管理部门依法下达的执法指令，构成违反治安管理行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_80cae21d12f7_36 (e : Evidence) :
    inspectCase check_80cae21d12f7_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80cae21d12f7_36.situation = .yes ∧ e.responseScope check_80cae21d12f7_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80cae21d12f7_36.branch e = .yes ∧
    e.record check_80cae21d12f7_36.branch check_80cae21d12f7_36.response = .yes :=
  documented_iff check_80cae21d12f7_36 e
example : tests check_80cae21d12f7_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第八十三条（节选）　业主委员会作出的决定，违反法律、法规规定或者业主大会决定，给业主、物业服务企业造成损害的，由签字同意该决定的业主委员会成员承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_c717c743a0b1_83 : Rule :=
  ⟨"业主委员会作出的决定，违反法律、法规规定或者业主大会决定，给业主、物业服务企业造成损害的", "由签字同意该决定的业主委员会成员承担民事责任", .liability⟩
theorem rule_c717c743a0b1_83 (e : Evidence) :
    inspectCase check_c717c743a0b1_83 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c717c743a0b1_83.situation = .yes ∧ e.responseScope check_c717c743a0b1_83.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c717c743a0b1_83.branch e = .yes ∧
    e.record check_c717c743a0b1_83.branch check_c717c743a0b1_83.response = .yes :=
  documented_iff check_c717c743a0b1_83 e
example : tests check_c717c743a0b1_83 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第三十八条（节选）　妨碍卫生执法人员依法执行职务，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚；
明示条件分句·处罚条件及认定核对
-/
def check_cbdfd8f27e8b_38 : Rule :=
  ⟨"妨碍卫生执法人员依法执行职务，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚", .impose⟩
theorem rule_cbdfd8f27e8b_38 (e : Evidence) :
    inspectCase check_cbdfd8f27e8b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbdfd8f27e8b_38.situation = .yes ∧ e.responseScope check_cbdfd8f27e8b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbdfd8f27e8b_38.branch e = .yes ∧
    e.record check_cbdfd8f27e8b_38.branch check_cbdfd8f27e8b_38.response = .yes :=
  documented_iff check_cbdfd8f27e8b_38 e
example : tests check_cbdfd8f27e8b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三十四条（节选）　违反本条例规定，阻碍、拒绝畜禽产品质量安全监督抽查检测的，由畜牧兽医主管部门处5000元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_95a90ad40c50_34 : Rule :=
  ⟨"违反本条例规定，阻碍、拒绝畜禽产品质量安全监督抽查检测的", "由畜牧兽医主管部门处5000元罚款", .impose⟩
theorem rule_95a90ad40c50_34 (e : Evidence) :
    inspectCase check_95a90ad40c50_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95a90ad40c50_34.situation = .yes ∧ e.responseScope check_95a90ad40c50_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95a90ad40c50_34.branch e = .yes ∧
    e.record check_95a90ad40c50_34.branch check_95a90ad40c50_34.response = .yes :=
  documented_iff check_95a90ad40c50_34 e
example : tests check_95a90ad40c50_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三十六条（节选）　违反本条例规定，畜禽产品贮藏经营者未按照规定建立或者保存贮藏记录的，由畜牧兽医主管部门责令限期改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_95a90ad40c50_36 : Rule :=
  ⟨"违反本条例规定，畜禽产品贮藏经营者未按照规定建立或者保存贮藏记录的", "由畜牧兽医主管部门责令限期改正，给予警告", .impose⟩
theorem rule_95a90ad40c50_36 (e : Evidence) :
    inspectCase check_95a90ad40c50_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95a90ad40c50_36.situation = .yes ∧ e.responseScope check_95a90ad40c50_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95a90ad40c50_36.branch e = .yes ∧
    e.record check_95a90ad40c50_36.branch check_95a90ad40c50_36.response = .yes :=
  documented_iff check_95a90ad40c50_36 e
example : tests check_95a90ad40c50_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第三十七条（节选）　违反本条例规定，生产耗能较高的产品的单位，其产品低于国家制定的强制性用能设备能效标准和超过国家、省制定的单位产品能耗限额用能，情节严重，经限期治理逾期不治理或者没有达到治理要求的，可以由县级以上人民政府主管节能工作部门提出意见，报请同级人民政府按照国务院规定的权限责令停业整顿或者关闭。
明示条件分句·责令事项及前提核对
-/
def check_4aae65160395_37 : Rule :=
  ⟨"违反本条例规定，生产耗能较高的产品的单位，其产品低于国家制定的强制性用能设备能效标准和超过国家、省制定的单位产品能耗限额用能，情节严重，经限期治理逾期不治理或者没有达到治理要求的", "可以由县级以上人民政府主管节能工作部门提出意见，报请同级人民政府按照国务院规定的权限责令停业整顿或者关闭", .rectify⟩
theorem rule_4aae65160395_37 (e : Evidence) :
    inspectCase check_4aae65160395_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4aae65160395_37.situation = .yes ∧ e.responseScope check_4aae65160395_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4aae65160395_37.branch e = .yes ∧
    e.record check_4aae65160395_37.branch check_4aae65160395_37.response = .yes :=
  documented_iff check_4aae65160395_37 e
example : tests check_4aae65160395_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第二十二条（节选）　信息系统运营、使用单位违反本条例第八条、第十一条第一款规定的，由公安机关给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_f66d40c6aacc_22 : Rule :=
  ⟨"信息系统运营、使用单位违反本条例第八条、第十一条第一款规定的", "由公安机关给予警告，责令限期改正", .impose⟩
theorem rule_f66d40c6aacc_22 (e : Evidence) :
    inspectCase check_f66d40c6aacc_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f66d40c6aacc_22.situation = .yes ∧ e.responseScope check_f66d40c6aacc_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f66d40c6aacc_22.branch e = .yes ∧
    e.record check_f66d40c6aacc_22.branch check_f66d40c6aacc_22.response = .yes :=
  documented_iff check_f66d40c6aacc_22 e
example : tests check_f66d40c6aacc_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第二十四条（节选）　第三级以上信息系统运营、使用单位违反本条例第十条、第十三条第一款规定，未使用符合国家有关规定并能够满足安全保护等级要求的技术产品或者未选择符合国家规定条件的等级测评机构进行测评的，由公安机关和有关部门按照职责分工责令其限期改正；
明示条件分句·责令事项及前提核对
-/
def check_f66d40c6aacc_24 : Rule :=
  ⟨"第三级以上信息系统运营、使用单位违反本条例第十条、第十三条第一款规定，未使用符合国家有关规定并能够满足安全保护等级要求的技术产品或者未选择符合国家规定条件的等级测评机构进行测评的", "由公安机关和有关部门按照职责分工责令其限期改正", .rectify⟩
theorem rule_f66d40c6aacc_24 (e : Evidence) :
    inspectCase check_f66d40c6aacc_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f66d40c6aacc_24.situation = .yes ∧ e.responseScope check_f66d40c6aacc_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f66d40c6aacc_24.branch e = .yes ∧
    e.record check_f66d40c6aacc_24.branch check_f66d40c6aacc_24.response = .yes :=
  documented_iff check_f66d40c6aacc_24 e
example : tests check_f66d40c6aacc_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第二十七条（节选）　互联网服务提供者和联网使用单位违反本条例第二十条规定的，由公安机关给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_f66d40c6aacc_27 : Rule :=
  ⟨"互联网服务提供者和联网使用单位违反本条例第二十条规定的", "由公安机关给予警告，责令限期改正", .impose⟩
theorem rule_f66d40c6aacc_27 (e : Evidence) :
    inspectCase check_f66d40c6aacc_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f66d40c6aacc_27.situation = .yes ∧ e.responseScope check_f66d40c6aacc_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f66d40c6aacc_27.branch e = .yes ∧
    e.record check_f66d40c6aacc_27.branch check_f66d40c6aacc_27.response = .yes :=
  documented_iff check_f66d40c6aacc_27 e
example : tests check_f66d40c6aacc_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三十七条（节选）　使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，处5000元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f9cae2df8ec3_37 : Rule :=
  ⟨"使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的", "处5000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_37 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_37.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_37.branch e = .yes ∧
    e.record check_f9cae2df8ec3_37.branch check_f9cae2df8ec3_37.response = .yes :=
  documented_iff check_f9cae2df8ec3_37 e
example : tests check_f9cae2df8ec3_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十条（节选）　伪造、变造机动车登记证书、号牌、行驶证、驾驶证的，处5000元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f9cae2df8ec3_40 : Rule :=
  ⟨"伪造、变造机动车登记证书、号牌、行驶证、驾驶证的", "处5000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_40 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_40.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_40.branch e = .yes ∧
    e.record check_f9cae2df8ec3_40.branch check_f9cae2df8ec3_40.response = .yes :=
  documented_iff check_f9cae2df8ec3_40 e
example : tests check_f9cae2df8ec3_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第七十七条（节选）　食品小作坊、小餐饮、小食杂店、食品摊贩违反本条例第四十条规定，未按照规定履行进货查验义务或者建立生产加工记录制度、销售记录制度的，由市场监督管理部门责令改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_7eb974fe22eb_77 : Rule :=
  ⟨"食品小作坊、小餐饮、小食杂店、食品摊贩违反本条例第四十条规定，未按照规定履行进货查验义务或者建立生产加工记录制度、销售记录制度的", "由市场监督管理部门责令改正，给予警告", .impose⟩
theorem rule_7eb974fe22eb_77 (e : Evidence) :
    inspectCase check_7eb974fe22eb_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7eb974fe22eb_77.situation = .yes ∧ e.responseScope check_7eb974fe22eb_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7eb974fe22eb_77.branch e = .yes ∧
    e.record check_7eb974fe22eb_77.branch check_7eb974fe22eb_77.response = .yes :=
  documented_iff check_7eb974fe22eb_77 e
example : tests check_7eb974fe22eb_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
