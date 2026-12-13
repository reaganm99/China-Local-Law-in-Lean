import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二十五条（节选）　学校违反本条例，安全管理制度和预防措施不落实、存在重大安全隐患的，教育、卫生健康部门或者公安机关应当责令限期改正，并依法给予行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d83eea7a6cd1_25 : Rule :=
  ⟨"学校违反本条例，安全管理制度和预防措施不落实、存在重大安全隐患的", "教育、卫生健康部门或者公安机关应当责令限期改正，并依法给予行政处罚", .impose⟩
theorem rule_d83eea7a6cd1_25 (e : Evidence) :
    inspectCase check_d83eea7a6cd1_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d83eea7a6cd1_25.situation = .yes ∧ e.responseScope check_d83eea7a6cd1_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d83eea7a6cd1_25.branch e = .yes ∧
    e.record check_d83eea7a6cd1_25.branch check_d83eea7a6cd1_25.response = .yes :=
  documented_iff check_d83eea7a6cd1_25 e
example : tests check_d83eea7a6cd1_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二十八条（节选）　教育、卫生健康部门和公安机关等有关部门及其工作人员未履行本条例规定的法定职责，玩忽职守的，由有关部门对直接负责的主管人员和直接责任人依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_d83eea7a6cd1_28 : Rule :=
  ⟨"教育、卫生健康部门和公安机关等有关部门及其工作人员未履行本条例规定的法定职责，玩忽职守的", "由有关部门对直接负责的主管人员和直接责任人依法给予处分", .discipline⟩
theorem rule_d83eea7a6cd1_28 (e : Evidence) :
    inspectCase check_d83eea7a6cd1_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d83eea7a6cd1_28.situation = .yes ∧ e.responseScope check_d83eea7a6cd1_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d83eea7a6cd1_28.branch e = .yes ∧
    e.record check_d83eea7a6cd1_28.branch check_d83eea7a6cd1_28.response = .yes :=
  documented_iff check_d83eea7a6cd1_28 e
example : tests check_d83eea7a6cd1_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第三十九条（节选）　行政机关及其工作人员违反本条例有关规定，不履行法定职责，使私营企业和个体工商户及其投资者、经营者、从业人员合法权益受到损害，或者应当享有的权益未能享有的，由上级机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_30c186e41709_39 : Rule :=
  ⟨"行政机关及其工作人员违反本条例有关规定，不履行法定职责，使私营企业和个体工商户及其投资者、经营者、从业人员合法权益受到损害，或者应当享有的权益未能享有的", "由上级机关责令改正", .rectify⟩
theorem rule_30c186e41709_39 (e : Evidence) :
    inspectCase check_30c186e41709_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30c186e41709_39.situation = .yes ∧ e.responseScope check_30c186e41709_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30c186e41709_39.branch e = .yes ∧
    e.record check_30c186e41709_39.branch check_30c186e41709_39.response = .yes :=
  documented_iff check_30c186e41709_39 e
example : tests check_30c186e41709_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第四十一条（节选）　违反本条例第二十一条规定，侵占、损坏公共体育设施的，依法承担相应的民事责任；
明示条件分句·追责前提及认定核对
-/
def check_a0ef8dd9b933_41 : Rule :=
  ⟨"违反本条例第二十一条规定，侵占、损坏公共体育设施的", "依法承担相应的民事责任", .liability⟩
theorem rule_a0ef8dd9b933_41 (e : Evidence) :
    inspectCase check_a0ef8dd9b933_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0ef8dd9b933_41.situation = .yes ∧ e.responseScope check_a0ef8dd9b933_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0ef8dd9b933_41.branch e = .yes ∧
    e.record check_a0ef8dd9b933_41.branch check_a0ef8dd9b933_41.response = .yes :=
  documented_iff check_a0ef8dd9b933_41 e
example : tests check_a0ef8dd9b933_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第二十七条（节选）　对违反本规定第九条，未经登记、年检养犬的，由公安机关没收其犬，或者对单位处5000元罚款，对个人处2000元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c6ae6edc5ea8_27 : Rule :=
  ⟨"对违反本规定第九条，未经登记、年检养犬的", "由公安机关没收其犬，或者对单位处5000元罚款，对个人处2000元罚款", .impose⟩
theorem rule_c6ae6edc5ea8_27 (e : Evidence) :
    inspectCase check_c6ae6edc5ea8_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6ae6edc5ea8_27.situation = .yes ∧ e.responseScope check_c6ae6edc5ea8_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6ae6edc5ea8_27.branch e = .yes ∧
    e.record check_c6ae6edc5ea8_27.branch check_c6ae6edc5ea8_27.response = .yes :=
  documented_iff check_c6ae6edc5ea8_27 e
example : tests check_c6ae6edc5ea8_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第二十八条（节选）　对违反本规定第十四条、第十五条，逾期不办理养犬变更登记的或者丢失养犬登记证逾期不补办的，由公安机关责令限期改正，并可对单位处2000元罚款，对个人处500元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c6ae6edc5ea8_28 : Rule :=
  ⟨"对违反本规定第十四条、第十五条，逾期不办理养犬变更登记的或者丢失养犬登记证逾期不补办的", "由公安机关责令限期改正，并可对单位处2000元罚款，对个人处500元罚款", .impose⟩
theorem rule_c6ae6edc5ea8_28 (e : Evidence) :
    inspectCase check_c6ae6edc5ea8_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6ae6edc5ea8_28.situation = .yes ∧ e.responseScope check_c6ae6edc5ea8_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6ae6edc5ea8_28.branch e = .yes ∧
    e.record check_c6ae6edc5ea8_28.branch check_c6ae6edc5ea8_28.response = .yes :=
  documented_iff check_c6ae6edc5ea8_28 e
example : tests check_c6ae6edc5ea8_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第七十一条（节选）　养老机构、养老服务中心、养老服务站违反安全生产、突发事件应对、价格管理、产品质量管理、标准化管理、广告管理等相关法律法规的，按照有关规定处罚。
明示条件分句·处理依据转引核对
-/
def check_a5d1e412c3da_71 : Rule :=
  ⟨"养老机构、养老服务中心、养老服务站违反安全生产、突发事件应对、价格管理、产品质量管理、标准化管理、广告管理等相关法律法规的", "按照有关规定处罚", .refer⟩
theorem rule_a5d1e412c3da_71 (e : Evidence) :
    inspectCase check_a5d1e412c3da_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5d1e412c3da_71.situation = .yes ∧ e.responseScope check_a5d1e412c3da_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5d1e412c3da_71.branch e = .yes ∧
    e.record check_a5d1e412c3da_71.branch check_a5d1e412c3da_71.response = .yes :=
  documented_iff check_a5d1e412c3da_71 e
example : tests check_a5d1e412c3da_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三十一条（节选）　出租汽车驾驶员违反本条例的规定，私自拆除、改装计价器或者在计价器上弄虚作假的，由交通行政主管部门吊销其营运资格证件。
明示条件分句·处罚条件及认定核对
-/
def check_c78ade3f8e20_31 : Rule :=
  ⟨"出租汽车驾驶员违反本条例的规定，私自拆除、改装计价器或者在计价器上弄虚作假的", "由交通行政主管部门吊销其营运资格证件", .impose⟩
theorem rule_c78ade3f8e20_31 (e : Evidence) :
    inspectCase check_c78ade3f8e20_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c78ade3f8e20_31.situation = .yes ∧ e.responseScope check_c78ade3f8e20_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c78ade3f8e20_31.branch e = .yes ∧
    e.record check_c78ade3f8e20_31.branch check_c78ade3f8e20_31.response = .yes :=
  documented_iff check_c78ade3f8e20_31 e
example : tests check_c78ade3f8e20_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第三十七条（节选）　违反本条例第十六条规定，产生危险废物的企业事业单位和其他生产经营者委托他人收集、运输、利用、处置危险废物，未对受托方的主体资格和技术能力进行核实、未依法签订书面合同或者未在合同中约定污染防治要求的，应当与造成环境污染和生态破坏的受托方依法承担连带责任。
明示条件分句·追责前提及认定核对
-/
def check_e7a45bffd17e_37 : Rule :=
  ⟨"违反本条例第十六条规定，产生危险废物的企业事业单位和其他生产经营者委托他人收集、运输、利用、处置危险废物，未对受托方的主体资格和技术能力进行核实、未依法签订书面合同或者未在合同中约定污染防治要求的", "应当与造成环境污染和生态破坏的受托方依法承担连带责任", .liability⟩
theorem rule_e7a45bffd17e_37 (e : Evidence) :
    inspectCase check_e7a45bffd17e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7a45bffd17e_37.situation = .yes ∧ e.responseScope check_e7a45bffd17e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7a45bffd17e_37.branch e = .yes ∧
    e.record check_e7a45bffd17e_37.branch check_e7a45bffd17e_37.response = .yes :=
  documented_iff check_e7a45bffd17e_37 e
example : tests check_e7a45bffd17e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第四十四条（节选）　单位和个人违反本条例第三十四条、第三十五条规定的，由城市管理综合行政执法部门依照《北京市生活垃圾管理条例》进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e7a45bffd17e_44 : Rule :=
  ⟨"单位和个人违反本条例第三十四条、第三十五条规定的", "由城市管理综合行政执法部门依照《北京市生活垃圾管理条例》进行处罚", .impose⟩
theorem rule_e7a45bffd17e_44 (e : Evidence) :
    inspectCase check_e7a45bffd17e_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7a45bffd17e_44.situation = .yes ∧ e.responseScope check_e7a45bffd17e_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7a45bffd17e_44.branch e = .yes ∧
    e.record check_e7a45bffd17e_44.branch check_e7a45bffd17e_44.response = .yes :=
  documented_iff check_e7a45bffd17e_44 e
example : tests check_e7a45bffd17e_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第七十五条（节选）　建设工程未取得规划许可证件或者未按照规划许可证件许可内容进行建设，尚可采取改正措施消除对规划实施的影响的，执法机关责令限期改正，处该建设工程造价百分之五以上百分之十以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_6265f046b122_75 : Rule :=
  ⟨"建设工程未取得规划许可证件或者未按照规划许可证件许可内容进行建设，尚可采取改正措施消除对规划实施的影响的", "执法机关责令限期改正，处该建设工程造价百分之五以上百分之十以下的罚款", .impose⟩
theorem rule_6265f046b122_75 (e : Evidence) :
    inspectCase check_6265f046b122_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6265f046b122_75.situation = .yes ∧ e.responseScope check_6265f046b122_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6265f046b122_75.branch e = .yes ∧
    e.record check_6265f046b122_75.branch check_6265f046b122_75.response = .yes :=
  documented_iff check_6265f046b122_75 e
example : tests check_6265f046b122_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第三十九条（节选）　承担大型活动安全风险评估的机构未尽到安全提示义务，或者应当预见而没有预见安全风险，造成大型活动安全事故的，应当依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_6975d7e377d9_39 : Rule :=
  ⟨"承担大型活动安全风险评估的机构未尽到安全提示义务，或者应当预见而没有预见安全风险，造成大型活动安全事故的", "应当依法承担民事责任", .liability⟩
theorem rule_6975d7e377d9_39 (e : Evidence) :
    inspectCase check_6975d7e377d9_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6975d7e377d9_39.situation = .yes ∧ e.responseScope check_6975d7e377d9_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6975d7e377d9_39.branch e = .yes ∧
    e.record check_6975d7e377d9_39.branch check_6975d7e377d9_39.response = .yes :=
  documented_iff check_6975d7e377d9_39 e
example : tests check_6975d7e377d9_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第八十九条（节选）　造成大气污染危害的，有责任排除危害，并对直接遭受损失的单位或者个人赔偿损失。
明示条件分句·赔偿和致损归属核对
-/
def check_070b03337fb1_89 : Rule :=
  ⟨"造成大气污染危害的", "有责任排除危害，并对直接遭受损失的单位或者个人赔偿损失", .compensate⟩
theorem rule_070b03337fb1_89 (e : Evidence) :
    inspectCase check_070b03337fb1_89 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_070b03337fb1_89.situation = .yes ∧ e.responseScope check_070b03337fb1_89.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_070b03337fb1_89.branch e = .yes ∧
    e.record check_070b03337fb1_89.branch check_070b03337fb1_89.response = .yes :=
  documented_iff check_070b03337fb1_89 e
example : tests check_070b03337fb1_89 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第一百一十五条（节选）　违反本条例第七十一条规定，机动车进入限制行驶区域的，由公安机关交通管理部门责令停止违法行为并依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_070b03337fb1_115 : Rule :=
  ⟨"违反本条例第七十一条规定，机动车进入限制行驶区域的", "由公安机关交通管理部门责令停止违法行为并依法处罚", .impose⟩
theorem rule_070b03337fb1_115 (e : Evidence) :
    inspectCase check_070b03337fb1_115 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_070b03337fb1_115.situation = .yes ∧ e.responseScope check_070b03337fb1_115.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_070b03337fb1_115.branch e = .yes ∧
    e.record check_070b03337fb1_115.branch check_070b03337fb1_115.response = .yes :=
  documented_iff check_070b03337fb1_115 e
example : tests check_070b03337fb1_115 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三十五条（节选）　违反本办法第十七条第二款规定，未及时回收、销毁从疫区调运的松木材料的，由区园林绿化部门责令改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_663cc1b16af1_35 : Rule :=
  ⟨"违反本办法第十七条第二款规定，未及时回收、销毁从疫区调运的松木材料的", "由区园林绿化部门责令改正，给予警告", .impose⟩
theorem rule_663cc1b16af1_35 (e : Evidence) :
    inspectCase check_663cc1b16af1_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_663cc1b16af1_35.situation = .yes ∧ e.responseScope check_663cc1b16af1_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_663cc1b16af1_35.branch e = .yes ∧
    e.record check_663cc1b16af1_35.branch check_663cc1b16af1_35.response = .yes :=
  documented_iff check_663cc1b16af1_35 e
example : tests check_663cc1b16af1_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三十五条（节选）　医疗保健机构及其工作人员不按照母婴保健法和本办法规定开展母婴保健工作的，由市或者区卫生健康部门给予警告或者责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_2d953da17fac_35 : Rule :=
  ⟨"医疗保健机构及其工作人员不按照母婴保健法和本办法规定开展母婴保健工作的", "由市或者区卫生健康部门给予警告或者责令限期改正", .impose⟩
theorem rule_2d953da17fac_35 (e : Evidence) :
    inspectCase check_2d953da17fac_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d953da17fac_35.situation = .yes ∧ e.responseScope check_2d953da17fac_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d953da17fac_35.branch e = .yes ∧
    e.record check_2d953da17fac_35.branch check_2d953da17fac_35.response = .yes :=
  documented_iff check_2d953da17fac_35 e
example : tests check_2d953da17fac_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第二十二条（节选）　经营者提供商品或者服务，造成消费者或者其他受害人人身伤害或者死亡的，按照《消费者权益保护法》第四十一条、第四十二条的规定承担法律责任。
明示条件分句·追责前提及认定核对
-/
def check_6a7f1ac0321c_22 : Rule :=
  ⟨"经营者提供商品或者服务，造成消费者或者其他受害人人身伤害或者死亡的", "按照《消费者权益保护法》第四十一条、第四十二条的规定承担法律责任", .liability⟩
theorem rule_6a7f1ac0321c_22 (e : Evidence) :
    inspectCase check_6a7f1ac0321c_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a7f1ac0321c_22.situation = .yes ∧ e.responseScope check_6a7f1ac0321c_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a7f1ac0321c_22.branch e = .yes ∧
    e.record check_6a7f1ac0321c_22.branch check_6a7f1ac0321c_22.response = .yes :=
  documented_iff check_6a7f1ac0321c_22 e
example : tests check_6a7f1ac0321c_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第十八条（节选）　未按照规定及时、如实报告矿山事故的，按照《矿山安全法》第四十条的规定处理。
明示条件分句·处理依据转引核对
-/
def check_290ebfbcc630_18 : Rule :=
  ⟨"未按照规定及时、如实报告矿山事故的", "按照《矿山安全法》第四十条的规定处理", .refer⟩
theorem rule_290ebfbcc630_18 (e : Evidence) :
    inspectCase check_290ebfbcc630_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_290ebfbcc630_18.situation = .yes ∧ e.responseScope check_290ebfbcc630_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_290ebfbcc630_18.branch e = .yes ∧
    e.record check_290ebfbcc630_18.branch check_290ebfbcc630_18.response = .yes :=
  documented_iff check_290ebfbcc630_18 e
example : tests check_290ebfbcc630_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第六十五条（节选）　对违反本办法的行为，《中华人民共和国突发事件应对法》以及其他有关法律、行政法规已经规定法律责任的，依照法律、行政法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_c747a087ce4a_65 : Rule :=
  ⟨"对违反本办法的行为，《中华人民共和国突发事件应对法》以及其他有关法律、行政法规已经规定法律责任的", "依照法律、行政法规的规定处理", .refer⟩
theorem rule_c747a087ce4a_65 (e : Evidence) :
    inspectCase check_c747a087ce4a_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c747a087ce4a_65.situation = .yes ∧ e.responseScope check_c747a087ce4a_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c747a087ce4a_65.branch e = .yes ∧
    e.record check_c747a087ce4a_65.branch check_c747a087ce4a_65.response = .yes :=
  documented_iff check_c747a087ce4a_65 e
example : tests check_c747a087ce4a_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十八条（节选）　职业学校和职业培训机构违反本办法第十二条规定，给学业成绩不合格者颁发学历证书、培训证书的，由教育行政部门或者劳动行政部门宣布证书无效，责令收回或者予以没收；
明示条件分句·处罚条件及认定核对
-/
def check_27499f068498_28 : Rule :=
  ⟨"职业学校和职业培训机构违反本办法第十二条规定，给学业成绩不合格者颁发学历证书、培训证书的", "由教育行政部门或者劳动行政部门宣布证书无效，责令收回或者予以没收", .impose⟩
theorem rule_27499f068498_28 (e : Evidence) :
    inspectCase check_27499f068498_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27499f068498_28.situation = .yes ∧ e.responseScope check_27499f068498_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27499f068498_28.branch e = .yes ∧
    e.record check_27499f068498_28.branch check_27499f068498_28.response = .yes :=
  documented_iff check_27499f068498_28 e
example : tests check_27499f068498_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第六十四条（节选）　固定资产投资项目建设单位开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的，由发展改革部门责令停止建设或者停止生产、使用，限期改造；
明示条件分句·责令事项及前提核对
-/
def check_5f0023bddd78_64 : Rule :=
  ⟨"固定资产投资项目建设单位开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的", "由发展改革部门责令停止建设或者停止生产、使用，限期改造", .rectify⟩
theorem rule_5f0023bddd78_64 (e : Evidence) :
    inspectCase check_5f0023bddd78_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f0023bddd78_64.situation = .yes ∧ e.responseScope check_5f0023bddd78_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f0023bddd78_64.branch e = .yes ∧
    e.record check_5f0023bddd78_64.branch check_5f0023bddd78_64.response = .yes :=
  documented_iff check_5f0023bddd78_64 e
example : tests check_5f0023bddd78_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第六十八条（节选）　瞒报、伪造、篡改能源统计资料或者编造虚假能源统计数据的，依照《中华人民共和国统计法》的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_5f0023bddd78_68 : Rule :=
  ⟨"瞒报、伪造、篡改能源统计资料或者编造虚假能源统计数据的", "依照《中华人民共和国统计法》的规定处罚", .refer⟩
theorem rule_5f0023bddd78_68 (e : Evidence) :
    inspectCase check_5f0023bddd78_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f0023bddd78_68.situation = .yes ∧ e.responseScope check_5f0023bddd78_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f0023bddd78_68.branch e = .yes ∧
    e.record check_5f0023bddd78_68.branch check_5f0023bddd78_68.response = .yes :=
  documented_iff check_5f0023bddd78_68 e
example : tests check_5f0023bddd78_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第七十条（节选）　机动车之间发生交通事故造成人身伤亡、财产损失的，超过第三者责任强制保险责任限额部分，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_b63be49b9f98_70 : Rule :=
  ⟨"机动车之间发生交通事故造成人身伤亡、财产损失的", "超过第三者责任强制保险责任限额部分，由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_b63be49b9f98_70 (e : Evidence) :
    inspectCase check_b63be49b9f98_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b63be49b9f98_70.situation = .yes ∧ e.responseScope check_b63be49b9f98_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b63be49b9f98_70.branch e = .yes ∧
    e.record check_b63be49b9f98_70.branch check_b63be49b9f98_70.response = .yes :=
  documented_iff check_b63be49b9f98_70 e
example : tests check_b63be49b9f98_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第七十一条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_b63be49b9f98_71 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_b63be49b9f98_71 (e : Evidence) :
    inspectCase check_b63be49b9f98_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b63be49b9f98_71.situation = .yes ∧ e.responseScope check_b63be49b9f98_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b63be49b9f98_71.branch e = .yes ∧
    e.record check_b63be49b9f98_71.branch check_b63be49b9f98_71.response = .yes :=
  documented_iff check_b63be49b9f98_71 e
example : tests check_b63be49b9f98_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第七十二条（节选）　机动车与非机动车、行人之间发生交通事故造成人身伤亡、财产损失的，由保险公司在机动车第三者责任强制保险责任限额范围内先行赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_b63be49b9f98_72 : Rule :=
  ⟨"机动车与非机动车、行人之间发生交通事故造成人身伤亡、财产损失的", "由保险公司在机动车第三者责任强制保险责任限额范围内先行赔偿", .compensate⟩
theorem rule_b63be49b9f98_72 (e : Evidence) :
    inspectCase check_b63be49b9f98_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b63be49b9f98_72.situation = .yes ∧ e.responseScope check_b63be49b9f98_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b63be49b9f98_72.branch e = .yes ∧
    e.record check_b63be49b9f98_72.branch check_b63be49b9f98_72.response = .yes :=
  documented_iff check_b63be49b9f98_72 e
example : tests check_b63be49b9f98_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第一百零六条（节选）　违反本办法第二十九条规定的，由公安机关交通管理部门责令停止违法行为，恢复原状。
明示条件分句·责令事项及前提核对
-/
def check_b63be49b9f98_106 : Rule :=
  ⟨"违反本办法第二十九条规定的", "由公安机关交通管理部门责令停止违法行为，恢复原状", .rectify⟩
theorem rule_b63be49b9f98_106 (e : Evidence) :
    inspectCase check_b63be49b9f98_106 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b63be49b9f98_106.situation = .yes ∧ e.responseScope check_b63be49b9f98_106.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b63be49b9f98_106.branch e = .yes ∧
    e.record check_b63be49b9f98_106.branch check_b63be49b9f98_106.response = .yes :=
  documented_iff check_b63be49b9f98_106 e
example : tests check_b63be49b9f98_106 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第一百零七条（节选）　违反本办法第三十一条、第三十二条、第六十条规定的，由公安机关交通管理部门责令施工作业单位立即改正，消除道路交通安全隐患；
明示条件分句·责令事项及前提核对
-/
def check_b63be49b9f98_107 : Rule :=
  ⟨"违反本办法第三十一条、第三十二条、第六十条规定的", "由公安机关交通管理部门责令施工作业单位立即改正，消除道路交通安全隐患", .rectify⟩
theorem rule_b63be49b9f98_107 (e : Evidence) :
    inspectCase check_b63be49b9f98_107 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b63be49b9f98_107.situation = .yes ∧ e.responseScope check_b63be49b9f98_107.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b63be49b9f98_107.branch e = .yes ∧
    e.record check_b63be49b9f98_107.branch check_b63be49b9f98_107.response = .yes :=
  documented_iff check_b63be49b9f98_107 e
example : tests check_b63be49b9f98_107 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第三十六条（节选）　房屋建筑使用安全责任人拒不履行解危责任的，区住房城乡建设或者房屋主管部门应当制发危险房屋解危督促通知书，责令限期解危。
明示条件分句·责令事项及前提核对
-/
def check_0358d2cfdd3e_36 : Rule :=
  ⟨"房屋建筑使用安全责任人拒不履行解危责任的", "区住房城乡建设或者房屋主管部门应当制发危险房屋解危督促通知书，责令限期解危", .rectify⟩
theorem rule_0358d2cfdd3e_36 (e : Evidence) :
    inspectCase check_0358d2cfdd3e_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0358d2cfdd3e_36.situation = .yes ∧ e.responseScope check_0358d2cfdd3e_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0358d2cfdd3e_36.branch e = .yes ∧
    e.record check_0358d2cfdd3e_36.branch check_0358d2cfdd3e_36.response = .yes :=
  documented_iff check_0358d2cfdd3e_36 e
example : tests check_0358d2cfdd3e_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第五十六条（节选）　违反本条例第三章规定，实施随地吐痰、便溺，乱丢废弃物，在禁止吸烟场所吸烟，从建筑物中抛掷物品，产生噪声干扰周围生活环境，在公共区域堆放杂物等行为的，依照《中华人民共和国治安管理处罚法》《北京市市容环境卫生条例》《北京市控制吸烟条例》《北京市物业管理条例》《北京市消防条例》《北京市环境噪声污染防治办法》等法律、法规、规章的规定处理。
明示条件分句·处理依据转引核对
-/
def check_f169fc7964b5_56 : Rule :=
  ⟨"违反本条例第三章规定，实施随地吐痰、便溺，乱丢废弃物，在禁止吸烟场所吸烟，从建筑物中抛掷物品，产生噪声干扰周围生活环境，在公共区域堆放杂物等行为的", "依照《中华人民共和国治安管理处罚法》《北京市市容环境卫生条例》《北京市控制吸烟条例》《北京市物业管理条例》《北京市消防条例》《北京市环境噪声污染防治办法》等法律、法规、规章的规定处理", .refer⟩
theorem rule_f169fc7964b5_56 (e : Evidence) :
    inspectCase check_f169fc7964b5_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f169fc7964b5_56.situation = .yes ∧ e.responseScope check_f169fc7964b5_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f169fc7964b5_56.branch e = .yes ∧
    e.record check_f169fc7964b5_56.branch check_f169fc7964b5_56.response = .yes :=
  documented_iff check_f169fc7964b5_56 e
example : tests check_f169fc7964b5_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第九条（节选）　违反特殊保障有关规定的，由公安机关责令限期改正，并依照第八条规定的处罚种类和幅度予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_af87a787019d_9 : Rule :=
  ⟨"违反特殊保障有关规定的", "由公安机关责令限期改正，并依照第八条规定的处罚种类和幅度予以处罚", .impose⟩
theorem rule_af87a787019d_9 (e : Evidence) :
    inspectCase check_af87a787019d_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af87a787019d_9.situation = .yes ∧ e.responseScope check_af87a787019d_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af87a787019d_9.branch e = .yes ∧
    e.record check_af87a787019d_9.branch check_af87a787019d_9.response = .yes :=
  documented_iff check_af87a787019d_9 e
example : tests check_af87a787019d_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第四十六条（节选）　违反本条例第二十一条、第三十五条规定，导致发生重大、特别重大气象灾害或者气象灾害危害扩大的，按照《中华人民共和国突发事件应对法》和《北京市实施〈中华人民共和国突发事件应对法〉办法》的规定对有关单位进行处罚。
明示条件分句·处理依据转引核对
-/
def check_3672cad15814_46 : Rule :=
  ⟨"违反本条例第二十一条、第三十五条规定，导致发生重大、特别重大气象灾害或者气象灾害危害扩大的", "按照《中华人民共和国突发事件应对法》和《北京市实施〈中华人民共和国突发事件应对法〉办法》的规定对有关单位进行处罚", .refer⟩
theorem rule_3672cad15814_46 (e : Evidence) :
    inspectCase check_3672cad15814_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3672cad15814_46.situation = .yes ∧ e.responseScope check_3672cad15814_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3672cad15814_46.branch e = .yes ∧
    e.record check_3672cad15814_46.branch check_3672cad15814_46.response = .yes :=
  documented_iff check_3672cad15814_46 e
example : tests check_3672cad15814_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第九十条（节选）　违反本条例规定，造成水污染事故的，由市或者区生态环境部门依照国家规定处以罚款，责令消除污染；
明示条件分句·处罚条件及认定核对
-/
def check_c07088b7d566_90 : Rule :=
  ⟨"违反本条例规定，造成水污染事故的", "由市或者区生态环境部门依照国家规定处以罚款，责令消除污染", .impose⟩
theorem rule_c07088b7d566_90 (e : Evidence) :
    inspectCase check_c07088b7d566_90 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c07088b7d566_90.situation = .yes ∧ e.responseScope check_c07088b7d566_90.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c07088b7d566_90.branch e = .yes ∧
    e.record check_c07088b7d566_90.branch check_c07088b7d566_90.response = .yes :=
  documented_iff check_c07088b7d566_90 e
example : tests check_c07088b7d566_90 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第三十六条（节选）　律师事务所拒绝法律援助机构的指派，不安排律师办理法律援助的，由司法行政部门给予警告、责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_6e07009da71d_36 : Rule :=
  ⟨"律师事务所拒绝法律援助机构的指派，不安排律师办理法律援助的", "由司法行政部门给予警告、责令改正", .impose⟩
theorem rule_6e07009da71d_36 (e : Evidence) :
    inspectCase check_6e07009da71d_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e07009da71d_36.situation = .yes ∧ e.responseScope check_6e07009da71d_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e07009da71d_36.branch e = .yes ∧
    e.record check_6e07009da71d_36.branch check_6e07009da71d_36.response = .yes :=
  documented_iff check_6e07009da71d_36 e
example : tests check_6e07009da71d_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第九十一条（节选）　对违反本条例的行为，《中华人民共和国消防法》和其他有关法律、行政法规已经规定法律责任的，依照法律、行政法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_e9ae54ac125c_91 : Rule :=
  ⟨"对违反本条例的行为，《中华人民共和国消防法》和其他有关法律、行政法规已经规定法律责任的", "依照法律、行政法规的规定处理", .refer⟩
theorem rule_e9ae54ac125c_91 (e : Evidence) :
    inspectCase check_e9ae54ac125c_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9ae54ac125c_91.situation = .yes ∧ e.responseScope check_e9ae54ac125c_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9ae54ac125c_91.branch e = .yes ∧
    e.record check_e9ae54ac125c_91.branch check_e9ae54ac125c_91.response = .yes :=
  documented_iff check_e9ae54ac125c_91 e
example : tests check_e9ae54ac125c_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第六十八条（节选）　违反本条例第四十六条第一款规定，盗用燃气或者损毁燃气设施的，由公安机关依照治安管理处罚有关规定处理。
明示条件分句·处罚条件及认定核对
-/
def check_5f15951357a5_68 : Rule :=
  ⟨"违反本条例第四十六条第一款规定，盗用燃气或者损毁燃气设施的", "由公安机关依照治安管理处罚有关规定处理", .impose⟩
theorem rule_5f15951357a5_68 (e : Evidence) :
    inspectCase check_5f15951357a5_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f15951357a5_68.situation = .yes ∧ e.responseScope check_5f15951357a5_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f15951357a5_68.branch e = .yes ∧
    e.record check_5f15951357a5_68.branch check_5f15951357a5_68.response = .yes :=
  documented_iff check_5f15951357a5_68 e
example : tests check_5f15951357a5_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第七十七条（节选）　违反本条例，妨碍、阻挠生活垃圾管理监督检查人员依法执行职务，或者围堵生活垃圾收集、处理设施和运输车辆，或者阻碍生活垃圾处理设施建设和正常运行，违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》处理。
明示条件分句·处罚条件及认定核对
-/
def check_1cbc7a1b3f49_77 : Rule :=
  ⟨"违反本条例，妨碍、阻挠生活垃圾管理监督检查人员依法执行职务，或者围堵生活垃圾收集、处理设施和运输车辆，或者阻碍生活垃圾处理设施建设和正常运行，违反治安管理规定的", "由公安机关依照《中华人民共和国治安管理处罚法》处理", .impose⟩
theorem rule_1cbc7a1b3f49_77 (e : Evidence) :
    inspectCase check_1cbc7a1b3f49_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1cbc7a1b3f49_77.situation = .yes ∧ e.responseScope check_1cbc7a1b3f49_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1cbc7a1b3f49_77.branch e = .yes ∧
    e.record check_1cbc7a1b3f49_77.branch check_1cbc7a1b3f49_77.response = .yes :=
  documented_iff check_1cbc7a1b3f49_77 e
example : tests check_1cbc7a1b3f49_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第五十二条（节选）　种子广告内容违反本条例第三十三条规定的，依照《中华人民共和国广告法》的有关规定追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_ea7d5f1b9db0_52 : Rule :=
  ⟨"种子广告内容违反本条例第三十三条规定的", "依照《中华人民共和国广告法》的有关规定追究法律责任", .liability⟩
theorem rule_ea7d5f1b9db0_52 (e : Evidence) :
    inspectCase check_ea7d5f1b9db0_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea7d5f1b9db0_52.situation = .yes ∧ e.responseScope check_ea7d5f1b9db0_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea7d5f1b9db0_52.branch e = .yes ∧
    e.record check_ea7d5f1b9db0_52.branch check_ea7d5f1b9db0_52.response = .yes :=
  documented_iff check_ea7d5f1b9db0_52 e
example : tests check_ea7d5f1b9db0_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第四十一条（节选）　违反本条例规定，侵害科普工作者和公民的合法权益并造成损失的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_d02355c26278_41 : Rule :=
  ⟨"违反本条例规定，侵害科普工作者和公民的合法权益并造成损失的", "依法承担民事责任", .liability⟩
theorem rule_d02355c26278_41 (e : Evidence) :
    inspectCase check_d02355c26278_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d02355c26278_41.situation = .yes ∧ e.responseScope check_d02355c26278_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d02355c26278_41.branch e = .yes ∧
    e.record check_d02355c26278_41.branch check_d02355c26278_41.response = .yes :=
  documented_iff check_d02355c26278_41 e
example : tests check_d02355c26278_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第六十一条（节选）　单位或者个人违反本条例规定，导致突发公共卫生事件发生或者危害扩大，给他人人身、财产造成损害的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_d0d3c410d074_61 : Rule :=
  ⟨"单位或者个人违反本条例规定，导致突发公共卫生事件发生或者危害扩大，给他人人身、财产造成损害的", "依法承担民事责任", .liability⟩
theorem rule_d0d3c410d074_61 (e : Evidence) :
    inspectCase check_d0d3c410d074_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0d3c410d074_61.situation = .yes ∧ e.responseScope check_d0d3c410d074_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0d3c410d074_61.branch e = .yes ∧
    e.record check_d0d3c410d074_61.branch check_d0d3c410d074_61.response = .yes :=
  documented_iff check_d0d3c410d074_61 e
example : tests check_d0d3c410d074_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七十三条（节选）　违反本条例规定，按照规划自然资源、住房城乡建设、生态环境等法律、法规和规章的规定应当给予行政处罚的，由各有关部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0073d439641f_73 : Rule :=
  ⟨"违反本条例规定，按照规划自然资源、住房城乡建设、生态环境等法律、法规和规章的规定应当给予行政处罚的", "由各有关部门依法给予处罚", .impose⟩
theorem rule_0073d439641f_73 (e : Evidence) :
    inspectCase check_0073d439641f_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0073d439641f_73.situation = .yes ∧ e.responseScope check_0073d439641f_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0073d439641f_73.branch e = .yes ∧
    e.record check_0073d439641f_73.branch check_0073d439641f_73.response = .yes :=
  documented_iff check_0073d439641f_73 e
example : tests check_0073d439641f_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第四十二条（节选）　侵害老年人的房屋、储蓄、收入、生产资料等合法财产和知识产权的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_e5aafec255f5_42 : Rule :=
  ⟨"侵害老年人的房屋、储蓄、收入、生产资料等合法财产和知识产权的", "依法承担民事责任", .liability⟩
theorem rule_e5aafec255f5_42 (e : Evidence) :
    inspectCase check_e5aafec255f5_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5aafec255f5_42.situation = .yes ∧ e.responseScope check_e5aafec255f5_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5aafec255f5_42.branch e = .yes ∧
    e.record check_e5aafec255f5_42.branch check_e5aafec255f5_42.response = .yes :=
  documented_iff check_e5aafec255f5_42 e
example : tests check_e5aafec255f5_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第三十一条（节选）　自动驾驶汽车上路通行期间，违反道路交通安全法律法规或者发生交通事故的，由公安机关交通管理部门按照国家有关规定调查和处理。
明示条件分句·处理依据转引核对
-/
def check_ef82b6b0f7fb_31 : Rule :=
  ⟨"自动驾驶汽车上路通行期间，违反道路交通安全法律法规或者发生交通事故的", "由公安机关交通管理部门按照国家有关规定调查和处理", .refer⟩
theorem rule_ef82b6b0f7fb_31 (e : Evidence) :
    inspectCase check_ef82b6b0f7fb_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef82b6b0f7fb_31.situation = .yes ∧ e.responseScope check_ef82b6b0f7fb_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef82b6b0f7fb_31.branch e = .yes ∧
    e.record check_ef82b6b0f7fb_31.branch check_ef82b6b0f7fb_31.response = .yes :=
  documented_iff check_ef82b6b0f7fb_31 e
example : tests check_ef82b6b0f7fb_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第七十三条（节选）　违反本条例规定，造成轨道交通设备设施损坏或者造成其他损失的，除依法给予行政处罚外，还应当承担相应的民事赔偿责任。
明示条件分句·处罚条件及认定核对
-/
def check_74c873796ae2_73 : Rule :=
  ⟨"违反本条例规定，造成轨道交通设备设施损坏或者造成其他损失的", "除依法给予行政处罚外，还应当承担相应的民事赔偿责任", .impose⟩
theorem rule_74c873796ae2_73 (e : Evidence) :
    inspectCase check_74c873796ae2_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74c873796ae2_73.situation = .yes ∧ e.responseScope check_74c873796ae2_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74c873796ae2_73.branch e = .yes ∧
    e.record check_74c873796ae2_73.branch check_74c873796ae2_73.response = .yes :=
  documented_iff check_74c873796ae2_73 e
example : tests check_74c873796ae2_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第三十条（节选）　在货运经营者的责任期间，货物发生灭失或者损坏的，货运经营者依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_80728dd05c7f_30 : Rule :=
  ⟨"在货运经营者的责任期间，货物发生灭失或者损坏的", "货运经营者依法承担赔偿责任", .compensate⟩
theorem rule_80728dd05c7f_30 (e : Evidence) :
    inspectCase check_80728dd05c7f_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80728dd05c7f_30.situation = .yes ∧ e.responseScope check_80728dd05c7f_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80728dd05c7f_30.branch e = .yes ∧
    e.record check_80728dd05c7f_30.branch check_80728dd05c7f_30.response = .yes :=
  documented_iff check_80728dd05c7f_30 e
example : tests check_80728dd05c7f_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第三十五条（节选）　市、区人民政府及有关部门不依法履行职责的，依法依规追究责任。
明示条件分句·追责前提及认定核对
-/
def check_57c160480a31_35 : Rule :=
  ⟨"市、区人民政府及有关部门不依法履行职责的", "依法依规追究责任", .liability⟩
theorem rule_57c160480a31_35 (e : Evidence) :
    inspectCase check_57c160480a31_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57c160480a31_35.situation = .yes ∧ e.responseScope check_57c160480a31_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57c160480a31_35.branch e = .yes ∧
    e.record check_57c160480a31_35.branch check_57c160480a31_35.response = .yes :=
  documented_iff check_57c160480a31_35 e
example : tests check_57c160480a31_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第四十三条（节选）　违反本条例第三十条规定，为违反野生动物保护管理法律法规的行为制作、发布广告的，依照《中华人民共和国广告法》的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_57c160480a31_43 : Rule :=
  ⟨"违反本条例第三十条规定，为违反野生动物保护管理法律法规的行为制作、发布广告的", "依照《中华人民共和国广告法》的规定处罚", .refer⟩
theorem rule_57c160480a31_43 (e : Evidence) :
    inspectCase check_57c160480a31_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57c160480a31_43.situation = .yes ∧ e.responseScope check_57c160480a31_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57c160480a31_43.branch e = .yes ∧
    e.record check_57c160480a31_43.branch check_57c160480a31_43.response = .yes :=
  documented_iff check_57c160480a31_43 e
example : tests check_57c160480a31_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第五十三条（节选）　调度机构及其调度人员违反本条例第二十条，提供服务不符合规定的，由市卫生健康部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_07bdbb0617bb_53 : Rule :=
  ⟨"调度机构及其调度人员违反本条例第二十条，提供服务不符合规定的", "由市卫生健康部门责令限期改正", .rectify⟩
theorem rule_07bdbb0617bb_53 (e : Evidence) :
    inspectCase check_07bdbb0617bb_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07bdbb0617bb_53.situation = .yes ∧ e.responseScope check_07bdbb0617bb_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07bdbb0617bb_53.branch e = .yes ∧
    e.record check_07bdbb0617bb_53.branch check_07bdbb0617bb_53.response = .yes :=
  documented_iff check_07bdbb0617bb_53 e
example : tests check_07bdbb0617bb_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
