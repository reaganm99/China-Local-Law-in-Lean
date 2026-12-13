import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第三十五条（节选）　阻碍辅警依法履行职责或者对辅警实施不法侵害的，依法追究阻碍人或者侵害人的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_07d966e92372_35 : Rule :=
  ⟨"阻碍辅警依法履行职责或者对辅警实施不法侵害的", "依法追究阻碍人或者侵害人的法律责任", .liability⟩
theorem rule_07d966e92372_35 (e : Evidence) :
    inspectCase check_07d966e92372_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07d966e92372_35.situation = .yes ∧ e.responseScope check_07d966e92372_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07d966e92372_35.branch e = .yes ∧
    e.record check_07d966e92372_35.branch check_07d966e92372_35.response = .yes :=
  documented_iff check_07d966e92372_35 e
example : tests check_07d966e92372_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第六十四条（节选）　违反本条例第二十六条规定，造成工程质量事故或安全事故的，由交通主管部门对项目法人给予警告、限期整改；
明示条件分句·处罚条件及认定核对
-/
def check_e82a8b2dd0b1_64 : Rule :=
  ⟨"违反本条例第二十六条规定，造成工程质量事故或安全事故的", "由交通主管部门对项目法人给予警告、限期整改", .impose⟩
theorem rule_e82a8b2dd0b1_64 (e : Evidence) :
    inspectCase check_e82a8b2dd0b1_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e82a8b2dd0b1_64.situation = .yes ∧ e.responseScope check_e82a8b2dd0b1_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e82a8b2dd0b1_64.branch e = .yes ∧
    e.record check_e82a8b2dd0b1_64.branch check_e82a8b2dd0b1_64.response = .yes :=
  documented_iff check_e82a8b2dd0b1_64 e
example : tests check_e82a8b2dd0b1_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十八条（节选）　违反本规定其他条款的，由县级以上人民政府藏语文工作部门给予批评教育或者由所在单位给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_530fdc978db8_18 : Rule :=
  ⟨"违反本规定其他条款的", "由县级以上人民政府藏语文工作部门给予批评教育或者由所在单位给予行政处分", .discipline⟩
theorem rule_530fdc978db8_18 (e : Evidence) :
    inspectCase check_530fdc978db8_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_530fdc978db8_18.situation = .yes ∧ e.responseScope check_530fdc978db8_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_530fdc978db8_18.branch e = .yes ∧
    e.record check_530fdc978db8_18.branch check_530fdc978db8_18.response = .yes :=
  documented_iff check_530fdc978db8_18 e
example : tests check_530fdc978db8_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二十七条（节选）　阻碍母婴保健人员执行公务，违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_2d3f842df26e_27 : Rule :=
  ⟨"阻碍母婴保健人员执行公务，违反《中华人民共和国治安管理处罚法》的", "由公安机关依法予以处罚", .impose⟩
theorem rule_2d3f842df26e_27 (e : Evidence) :
    inspectCase check_2d3f842df26e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d3f842df26e_27.situation = .yes ∧ e.responseScope check_2d3f842df26e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d3f842df26e_27.branch e = .yes ∧
    e.record check_2d3f842df26e_27.branch check_2d3f842df26e_27.response = .yes :=
  documented_iff check_2d3f842df26e_27 e
example : tests check_2d3f842df26e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第三十三条（节选）　违反本办法第十五条第二款规定，涂改、转让、出租、出借无偿献血证的，由县级以上人民政府卫生计生行政部门予以警告，并收回无偿献血证；
明示条件分句·处罚条件及认定核对
-/
def check_942944ab0fa6_33 : Rule :=
  ⟨"违反本办法第十五条第二款规定，涂改、转让、出租、出借无偿献血证的", "由县级以上人民政府卫生计生行政部门予以警告，并收回无偿献血证", .impose⟩
theorem rule_942944ab0fa6_33 (e : Evidence) :
    inspectCase check_942944ab0fa6_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_942944ab0fa6_33.situation = .yes ∧ e.responseScope check_942944ab0fa6_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_942944ab0fa6_33.branch e = .yes ∧
    e.record check_942944ab0fa6_33.branch check_942944ab0fa6_33.response = .yes :=
  documented_iff check_942944ab0fa6_33 e
example : tests check_942944ab0fa6_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第四十九条（节选）　违反统计法律、法规和本办法的规定，篡改统计资料、编造虚假数据骗取荣誉称号、物质奖励或者晋升职务的，除对其编造虚假统计资料或者要求他人编造虚假统计资料的行为依法追究法律责任外，由作出有关决定的机关或者其上级机关、监察机关予以取消荣誉称号，追缴获得的物质利益，撤销晋升的职务。
明示条件分句·追责前提及认定核对
-/
def check_e43192586c54_49 : Rule :=
  ⟨"违反统计法律、法规和本办法的规定，篡改统计资料、编造虚假数据骗取荣誉称号、物质奖励或者晋升职务的", "除对其编造虚假统计资料或者要求他人编造虚假统计资料的行为依法追究法律责任外，由作出有关决定的机关或者其上级机关、监察机关予以取消荣誉称号，追缴获得的物质利益，撤销晋升的职务", .liability⟩
theorem rule_e43192586c54_49 (e : Evidence) :
    inspectCase check_e43192586c54_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e43192586c54_49.situation = .yes ∧ e.responseScope check_e43192586c54_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e43192586c54_49.branch e = .yes ∧
    e.record check_e43192586c54_49.branch check_e43192586c54_49.response = .yes :=
  documented_iff check_e43192586c54_49 e
example : tests check_e43192586c54_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四十八条（节选）　违反本办法第二十八条第四款规定的，由县级人民政府草原行政主管部门给予警告，并责令其在规定的期限内出栏超载的牲畜。
明示条件分句·处罚条件及认定核对
-/
def check_8d22e6f31869_48 : Rule :=
  ⟨"违反本办法第二十八条第四款规定的", "由县级人民政府草原行政主管部门给予警告，并责令其在规定的期限内出栏超载的牲畜", .impose⟩
theorem rule_8d22e6f31869_48 (e : Evidence) :
    inspectCase check_8d22e6f31869_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d22e6f31869_48.situation = .yes ∧ e.responseScope check_8d22e6f31869_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d22e6f31869_48.branch e = .yes ∧
    e.record check_8d22e6f31869_48.branch check_8d22e6f31869_48.response = .yes :=
  documented_iff check_8d22e6f31869_48 e
example : tests check_8d22e6f31869_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第三十一条（节选）　对拒绝、阻碍野生动物管理人员依法执行公务或者偷窃、哄抢、破坏野生动物保护管理设施的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_87584af74f84_31 : Rule :=
  ⟨"对拒绝、阻碍野生动物管理人员依法执行公务或者偷窃、哄抢、破坏野生动物保护管理设施的", "由公安机关依法处罚", .impose⟩
theorem rule_87584af74f84_31 (e : Evidence) :
    inspectCase check_87584af74f84_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87584af74f84_31.situation = .yes ∧ e.responseScope check_87584af74f84_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87584af74f84_31.branch e = .yes ∧
    e.record check_87584af74f84_31.branch check_87584af74f84_31.response = .yes :=
  documented_iff check_87584af74f84_31 e
example : tests check_87584af74f84_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四十八条（节选）　违反本办法规定，破坏属于非物质文化遗产珍贵资料、实物和场所的，由县级以上人民政府文化主管部门责令改正，并依法承担相应的民事责任；
明示条件分句·追责前提及认定核对
-/
def check_2f78473c90f6_48 : Rule :=
  ⟨"违反本办法规定，破坏属于非物质文化遗产珍贵资料、实物和场所的", "由县级以上人民政府文化主管部门责令改正，并依法承担相应的民事责任", .liability⟩
theorem rule_2f78473c90f6_48 (e : Evidence) :
    inspectCase check_2f78473c90f6_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2f78473c90f6_48.situation = .yes ∧ e.responseScope check_2f78473c90f6_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2f78473c90f6_48.branch e = .yes ∧
    e.record check_2f78473c90f6_48.branch check_2f78473c90f6_48.response = .yes :=
  documented_iff check_2f78473c90f6_48 e
example : tests check_2f78473c90f6_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第四十四条（节选）　工程监理单位及有关监理人员不按照本条例规定履行旁站监理职责的，由住房和城乡建设主管部门予以通报，责令改正，并作为不良记录载入该企业和有关人员的信用档案；
明示条件分句·责令事项及前提核对
-/
def check_06ac4c5cfcec_44 : Rule :=
  ⟨"工程监理单位及有关监理人员不按照本条例规定履行旁站监理职责的", "由住房和城乡建设主管部门予以通报，责令改正，并作为不良记录载入该企业和有关人员的信用档案", .rectify⟩
theorem rule_06ac4c5cfcec_44 (e : Evidence) :
    inspectCase check_06ac4c5cfcec_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06ac4c5cfcec_44.situation = .yes ∧ e.responseScope check_06ac4c5cfcec_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06ac4c5cfcec_44.branch e = .yes ∧
    e.record check_06ac4c5cfcec_44.branch check_06ac4c5cfcec_44.response = .yes :=
  documented_iff check_06ac4c5cfcec_44 e
example : tests check_06ac4c5cfcec_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第六十四条（节选）　互联网上网服务营业场所违反本条例第二十七条第一款规定，为上网消费者提供住宿服务的，由县级以上人民政府文化行政主管部门予以警告，并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_b62d991f8e76_64 : Rule :=
  ⟨"互联网上网服务营业场所违反本条例第二十七条第一款规定，为上网消费者提供住宿服务的", "由县级以上人民政府文化行政主管部门予以警告，并责令改正", .impose⟩
theorem rule_b62d991f8e76_64 (e : Evidence) :
    inspectCase check_b62d991f8e76_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b62d991f8e76_64.situation = .yes ∧ e.responseScope check_b62d991f8e76_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b62d991f8e76_64.branch e = .yes ∧
    e.record check_b62d991f8e76_64.branch check_b62d991f8e76_64.response = .yes :=
  documented_iff check_b62d991f8e76_64 e
example : tests check_b62d991f8e76_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第六十八条（节选）　歌舞娱乐场所及兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所违反本条例第三十三条规定的，由县级以上人民政府文化行政主管部门、公安部门予以警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_b62d991f8e76_68 : Rule :=
  ⟨"歌舞娱乐场所及兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所违反本条例第三十三条规定的", "由县级以上人民政府文化行政主管部门、公安部门予以警告，责令改正", .impose⟩
theorem rule_b62d991f8e76_68 (e : Evidence) :
    inspectCase check_b62d991f8e76_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b62d991f8e76_68.situation = .yes ∧ e.responseScope check_b62d991f8e76_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b62d991f8e76_68.branch e = .yes ∧
    e.record check_b62d991f8e76_68.branch check_b62d991f8e76_68.response = .yes :=
  documented_iff check_b62d991f8e76_68 e
example : tests check_b62d991f8e76_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第八十一条（节选）　违反本条例第四十五条规定的，由县级以上人民政府应急管理主管部门依照有关法律、法规规定给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_88912db05c36_81 : Rule :=
  ⟨"违反本条例第四十五条规定的", "由县级以上人民政府应急管理主管部门依照有关法律、法规规定给予处罚", .impose⟩
theorem rule_88912db05c36_81 (e : Evidence) :
    inspectCase check_88912db05c36_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88912db05c36_81.situation = .yes ∧ e.responseScope check_88912db05c36_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88912db05c36_81.branch e = .yes ∧
    e.record check_88912db05c36_81.branch check_88912db05c36_81.response = .yes :=
  documented_iff check_88912db05c36_81 e
example : tests check_88912db05c36_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第三十二条（节选）　违反本条例第十八条规定，擅自改变调度计划或者阻碍计划实施的，由县级以上人民政府水行政主管部门予以警告，责令采取补救措施，可以并处1000元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f40b13485c62_32 : Rule :=
  ⟨"违反本条例第十八条规定，擅自改变调度计划或者阻碍计划实施的", "由县级以上人民政府水行政主管部门予以警告，责令采取补救措施，可以并处1000元的罚款", .impose⟩
theorem rule_f40b13485c62_32 (e : Evidence) :
    inspectCase check_f40b13485c62_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f40b13485c62_32.situation = .yes ∧ e.responseScope check_f40b13485c62_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f40b13485c62_32.branch e = .yes ∧
    e.record check_f40b13485c62_32.branch check_f40b13485c62_32.response = .yes :=
  documented_iff check_f40b13485c62_32 e
example : tests check_f40b13485c62_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第四十二条（节选）　违反本条例规定，流动人口不按时申报居住登记、变更居住登记的，由公安机关给予警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_485bb695aa8b_42 : Rule :=
  ⟨"违反本条例规定，流动人口不按时申报居住登记、变更居住登记的", "由公安机关给予警告，责令限期改正", .impose⟩
theorem rule_485bb695aa8b_42 (e : Evidence) :
    inspectCase check_485bb695aa8b_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_485bb695aa8b_42.situation = .yes ∧ e.responseScope check_485bb695aa8b_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_485bb695aa8b_42.branch e = .yes ∧
    e.record check_485bb695aa8b_42.branch check_485bb695aa8b_42.response = .yes :=
  documented_iff check_485bb695aa8b_42 e
example : tests check_485bb695aa8b_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第七十二条（节选）　违反本条例规定，在建筑物的公共走道、楼梯间、门厅内停放电动自行车或者为其充电，拒不改正的，由消防救援机构处警告或者五百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a62c00e7ea04_72 : Rule :=
  ⟨"违反本条例规定，在建筑物的公共走道、楼梯间、门厅内停放电动自行车或者为其充电，拒不改正的", "由消防救援机构处警告或者五百元以下罚款", .impose⟩
theorem rule_a62c00e7ea04_72 (e : Evidence) :
    inspectCase check_a62c00e7ea04_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a62c00e7ea04_72.situation = .yes ∧ e.responseScope check_a62c00e7ea04_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a62c00e7ea04_72.branch e = .yes ∧
    e.record check_a62c00e7ea04_72.branch check_a62c00e7ea04_72.response = .yes :=
  documented_iff check_a62c00e7ea04_72 e
example : tests check_a62c00e7ea04_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五十九条（节选）　超越批准的矿区范围采矿的，责令退回到批准的矿区范围内开采、赔偿损失，没收越界开采的矿产品和违法所得，可以并处10万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_94352a7cabee_59 : Rule :=
  ⟨"超越批准的矿区范围采矿的", "责令退回到批准的矿区范围内开采、赔偿损失，没收越界开采的矿产品和违法所得，可以并处10万元以下的罚款", .impose⟩
theorem rule_94352a7cabee_59 (e : Evidence) :
    inspectCase check_94352a7cabee_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94352a7cabee_59.situation = .yes ∧ e.responseScope check_94352a7cabee_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94352a7cabee_59.branch e = .yes ∧
    e.record check_94352a7cabee_59.branch check_94352a7cabee_59.response = .yes :=
  documented_iff check_94352a7cabee_59 e
example : tests check_94352a7cabee_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第九十三条（节选）　公安机关交通管理部门及其交通警察有本条例第九十条所列行为之一，给当事人造成损失的，应当依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_cd73cbb174f5_93 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察有本条例第九十条所列行为之一，给当事人造成损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_cd73cbb174f5_93 (e : Evidence) :
    inspectCase check_cd73cbb174f5_93 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd73cbb174f5_93.situation = .yes ∧ e.responseScope check_cd73cbb174f5_93.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd73cbb174f5_93.branch e = .yes ∧
    e.record check_cd73cbb174f5_93.branch check_cd73cbb174f5_93.response = .yes :=
  documented_iff check_cd73cbb174f5_93 e
example : tests check_cd73cbb174f5_93 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第六十三条（节选）　违反本条例规定，客运经营者未按照规定放置客运标志牌，危险货物运输经营者未按照规定悬挂明显的危险货物运输标志的，由县级以上人民政府交通运输主管部门给予警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_0ee86020247a_63 : Rule :=
  ⟨"违反本条例规定，客运经营者未按照规定放置客运标志牌，危险货物运输经营者未按照规定悬挂明显的危险货物运输标志的", "由县级以上人民政府交通运输主管部门给予警告，责令限期改正", .impose⟩
theorem rule_0ee86020247a_63 (e : Evidence) :
    inspectCase check_0ee86020247a_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ee86020247a_63.situation = .yes ∧ e.responseScope check_0ee86020247a_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ee86020247a_63.branch e = .yes ∧
    e.record check_0ee86020247a_63.branch check_0ee86020247a_63.response = .yes :=
  documented_iff check_0ee86020247a_63 e
example : tests check_0ee86020247a_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六十条（节选）　违反本条例第三十六条规定的，由公安机关依照《中华人民共和国治安管理处罚条例》处罚；
明示条件分句·处罚条件及认定核对
-/
def check_c351da1cef2c_60 : Rule :=
  ⟨"违反本条例第三十六条规定的", "由公安机关依照《中华人民共和国治安管理处罚条例》处罚", .impose⟩
theorem rule_c351da1cef2c_60 (e : Evidence) :
    inspectCase check_c351da1cef2c_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c351da1cef2c_60.situation = .yes ∧ e.responseScope check_c351da1cef2c_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c351da1cef2c_60.branch e = .yes ∧
    e.record check_c351da1cef2c_60.branch check_c351da1cef2c_60.response = .yes :=
  documented_iff check_c351da1cef2c_60 e
example : tests check_c351da1cef2c_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六十一条（节选）　违反本条例第四十四条规定的，由邮电通信主管部门或其授权的邮电部门责令赔偿经济损失，可并处以500元至2000元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c351da1cef2c_61 : Rule :=
  ⟨"违反本条例第四十四条规定的", "由邮电通信主管部门或其授权的邮电部门责令赔偿经济损失，可并处以500元至2000元罚款", .impose⟩
theorem rule_c351da1cef2c_61 (e : Evidence) :
    inspectCase check_c351da1cef2c_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c351da1cef2c_61.situation = .yes ∧ e.responseScope check_c351da1cef2c_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c351da1cef2c_61.branch e = .yes ∧
    e.record check_c351da1cef2c_61.branch check_c351da1cef2c_61.response = .yes :=
  documented_iff check_c351da1cef2c_61 e
example : tests check_c351da1cef2c_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
