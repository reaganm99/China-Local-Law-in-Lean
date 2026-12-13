import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第九条（节选）　主任委员缺位或者因为健康情况等不能主持专门委员会工作时，由市人民代表大会常务委员会主任会议在该专门委员会驻会副主任委员中明确一人临时主持专门委员会工作。
所列场合的承办核对
-/
def check_67e45eb19923_9 : Rule :=
  ⟨"主任委员缺位或者因为健康情况等不能主持专门委员会工作时", .atOccasion, "市人民代表大会常务委员会主任会议在该专门委员会驻会副主任委员中明确一人临时主持专门委员会工作"⟩
theorem rule_67e45eb19923_9 (e : Evidence) :
    review check_67e45eb19923_9 e = .recorded ↔ e.scope check_67e45eb19923_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_67e45eb19923_9 e = .yes ∧ e.office check_67e45eb19923_9.handling = .yes ∧
      e.action check_67e45eb19923_9.handling = .yes :=
  recorded_iff check_67e45eb19923_9 e
example : tests check_67e45eb19923_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十条（节选）　主任会议的议题，由秘书长提出，常务委员会主任或主任委托的副主任确定。
明列事项的承办核对
-/
def check_b6d160302ee2_10 : Rule :=
  ⟨"主任会议的议题", .matter, "秘书长提出，常务委员会主任或主任委托的副主任确定"⟩
theorem rule_b6d160302ee2_10 (e : Evidence) :
    review check_b6d160302ee2_10 e = .recorded ↔ e.scope check_b6d160302ee2_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6d160302ee2_10 e = .yes ∧ e.office check_b6d160302ee2_10.handling = .yes ∧
      e.action check_b6d160302ee2_10.handling = .yes :=
  recorded_iff check_b6d160302ee2_10 e
example : tests check_b6d160302ee2_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十八条（节选）　主任会议通过的文件和决定的事项需要行文时，由常务委员会主任或分管的副主任签发。
所列场合的承办核对
-/
def check_b6d160302ee2_18 : Rule :=
  ⟨"主任会议通过的文件和决定的事项需要行文时", .atOccasion, "常务委员会主任或分管的副主任签发"⟩
theorem rule_b6d160302ee2_18 (e : Evidence) :
    review check_b6d160302ee2_18 e = .recorded ↔ e.scope check_b6d160302ee2_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6d160302ee2_18 e = .yes ∧ e.office check_b6d160302ee2_18.handling = .yes ∧
      e.action check_b6d160302ee2_18.handling = .yes :=
  recorded_iff check_b6d160302ee2_18 e
example : tests check_b6d160302ee2_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第十六条（节选）　国家机关依法向市人大常委会书面提出的对规范性文件的审查要求，由常委会办公厅接收、登记，报秘书长批转有关委员会会同法工委进行审查研究。
明列事项的承办核对
-/
def check_5b5b877011dc_16 : Rule :=
  ⟨"国家机关依法向市人大常委会书面提出的对规范性文件的审查要求", .matter, "常委会办公厅接收、登记，报秘书长批转有关委员会会同法工委进行审查研究"⟩
theorem rule_5b5b877011dc_16 (e : Evidence) :
    review check_5b5b877011dc_16 e = .recorded ↔ e.scope check_5b5b877011dc_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5b5b877011dc_16 e = .yes ∧ e.office check_5b5b877011dc_16.handling = .yes ∧
      e.action check_5b5b877011dc_16.handling = .yes :=
  recorded_iff check_5b5b877011dc_16 e
example : tests check_5b5b877011dc_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三十三条（节选）　经审查研究，认为规范性文件存在本条例第三章第三节规定情形，需要予以纠正的，由法工委会同有关委员会提出研究意见，与制定机关沟通，要求制定机关予以修改或者废止。
明示前提的承办核对
-/
def check_5b5b877011dc_33 : Rule :=
  ⟨"经审查研究，认为规范性文件存在本条例第三章第三节规定情形，需要予以纠正的", .ifCase, "法工委会同有关委员会提出研究意见，与制定机关沟通，要求制定机关予以修改或者废止"⟩
theorem rule_5b5b877011dc_33 (e : Evidence) :
    review check_5b5b877011dc_33 e = .recorded ↔ e.scope check_5b5b877011dc_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5b5b877011dc_33 e = .yes ∧ e.office check_5b5b877011dc_33.handling = .yes ∧
      e.action check_5b5b877011dc_33.handling = .yes :=
  recorded_iff check_5b5b877011dc_33 e
example : tests check_5b5b877011dc_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第五十二条（节选）　本条例的具体应用问题，由市交通行政管理部门负责解释。
明列事项的承办核对
-/
def check_b73823c17155_52 : Rule :=
  ⟨"本条例的具体应用问题", .matter, "市交通行政管理部门负责解释"⟩
theorem rule_b73823c17155_52 (e : Evidence) :
    review check_b73823c17155_52 e = .recorded ↔ e.scope check_b73823c17155_52.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b73823c17155_52 e = .yes ∧ e.office check_b73823c17155_52.handling = .yes ∧
      e.action check_b73823c17155_52.handling = .yes :=
  recorded_iff check_b73823c17155_52 e
example : tests check_b73823c17155_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
明列事项的承办核对
-/
def check_46784262d050_16 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案", .matter, "有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_46784262d050_16 (e : Evidence) :
    review check_46784262d050_16 e = .recorded ↔ e.scope check_46784262d050_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_46784262d050_16 e = .yes ∧ e.office check_46784262d050_16.handling = .yes ∧
      e.action check_46784262d050_16.handling = .yes :=
  recorded_iff check_46784262d050_16 e
example : tests check_46784262d050_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十五条（节选）　对实施本市地方性法规有关具体问题的询问，由常务委员会法制工作机构研究后予以答复，并报常务委员会备案。
明列事项的承办核对
-/
def check_46784262d050_85 : Rule :=
  ⟨"对实施本市地方性法规有关具体问题的询问", .matter, "常务委员会法制工作机构研究后予以答复，并报常务委员会备案"⟩
theorem rule_46784262d050_85 (e : Evidence) :
    review check_46784262d050_85 e = .recorded ↔ e.scope check_46784262d050_85.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_46784262d050_85 e = .yes ∧ e.office check_46784262d050_85.handling = .yes ∧
      e.action check_46784262d050_85.handling = .yes :=
  recorded_iff check_46784262d050_85 e
example : tests check_46784262d050_85 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第十二条（节选）　区和乡镇人民代表大会代表名额，由区和乡镇选举委员会根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则进行分配。
明列事项的承办核对
-/
def check_c4eb1675a11e_12 : Rule :=
  ⟨"区和乡镇人民代表大会代表名额", .matter, "区和乡镇选举委员会根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则进行分配"⟩
theorem rule_c4eb1675a11e_12 (e : Evidence) :
    review check_c4eb1675a11e_12 e = .recorded ↔ e.scope check_c4eb1675a11e_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c4eb1675a11e_12 e = .yes ∧ e.office check_c4eb1675a11e_12.handling = .yes ∧
      e.action check_c4eb1675a11e_12.handling = .yes :=
  recorded_iff check_c4eb1675a11e_12 e
example : tests check_c4eb1675a11e_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十五条（节选）　依照本市有关规定，华侨在本市办理子女就读、升学、照顾生育、社会救助等事务需要认定身份的，由市或者区人民政府侨务部门出具相关身份证明。
明示前提的承办核对
-/
def check_16b1c498444e_25 : Rule :=
  ⟨"依照本市有关规定，华侨在本市办理子女就读、升学、照顾生育、社会救助等事务需要认定身份的", .ifCase, "市或者区人民政府侨务部门出具相关身份证明"⟩
theorem rule_16b1c498444e_25 (e : Evidence) :
    review check_16b1c498444e_25 e = .recorded ↔ e.scope check_16b1c498444e_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_16b1c498444e_25 e = .yes ∧ e.office check_16b1c498444e_25.handling = .yes ∧
      e.action check_16b1c498444e_25.handling = .yes :=
  recorded_iff check_16b1c498444e_25 e
example : tests check_16b1c498444e_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十一条（节选）　对不正当竞争行为，由市和区、县监督检查部门按照职责分工和规定程序进行查处。
明列事项的承办核对
-/
def check_e8af45c92c0a_21 : Rule :=
  ⟨"对不正当竞争行为", .matter, "市和区、县监督检查部门按照职责分工和规定程序进行查处"⟩
theorem rule_e8af45c92c0a_21 (e : Evidence) :
    review check_e8af45c92c0a_21 e = .recorded ↔ e.scope check_e8af45c92c0a_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e8af45c92c0a_21 e = .yes ∧ e.office check_e8af45c92c0a_21.handling = .yes ∧
      e.action check_e8af45c92c0a_21.handling = .yes :=
  recorded_iff check_e8af45c92c0a_21 e
example : tests check_e8af45c92c0a_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十三条（节选）　集住地、集镇名称，由街道办事处或者乡、镇人民政府报区、县地名办审批。
明列事项的承办核对
-/
def check_ca0bdcdcb82c_13 : Rule :=
  ⟨"集住地、集镇名称", .matter, "街道办事处或者乡、镇人民政府报区、县地名办审批"⟩
theorem rule_ca0bdcdcb82c_13 (e : Evidence) :
    review check_ca0bdcdcb82c_13 e = .recorded ↔ e.scope check_ca0bdcdcb82c_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ca0bdcdcb82c_13 e = .yes ∧ e.office check_ca0bdcdcb82c_13.handling = .yes ∧
      e.action check_ca0bdcdcb82c_13.handling = .yes :=
  recorded_iff check_ca0bdcdcb82c_13 e
example : tests check_ca0bdcdcb82c_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十六条（节选）　跨省、市公路名称，由市市政工程主管部门征求市地名办意见后向市人民政府申报。
明列事项的承办核对
-/
def check_ca0bdcdcb82c_16 : Rule :=
  ⟨"跨省、市公路名称", .matter, "市市政工程主管部门征求市地名办意见后向市人民政府申报"⟩
theorem rule_ca0bdcdcb82c_16 (e : Evidence) :
    review check_ca0bdcdcb82c_16 e = .recorded ↔ e.scope check_ca0bdcdcb82c_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ca0bdcdcb82c_16 e = .yes ∧ e.office check_ca0bdcdcb82c_16.handling = .yes ∧
      e.action check_ca0bdcdcb82c_16.handling = .yes :=
  recorded_iff check_ca0bdcdcb82c_16 e
example : tests check_ca0bdcdcb82c_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三十二条（节选）　因路名变更、路型变化或者道路延伸而更换的门弄号牌，由道路建设单位或者市和区、县人民政府负责设置。
明列事项的承办核对
-/
def check_ca0bdcdcb82c_32 : Rule :=
  ⟨"因路名变更、路型变化或者道路延伸而更换的门弄号牌", .matter, "道路建设单位或者市和区、县人民政府负责设置"⟩
theorem rule_ca0bdcdcb82c_32 (e : Evidence) :
    review check_ca0bdcdcb82c_32 e = .recorded ↔ e.scope check_ca0bdcdcb82c_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ca0bdcdcb82c_32 e = .yes ∧ e.office check_ca0bdcdcb82c_32.handling = .yes ∧
      e.action check_ca0bdcdcb82c_32.handling = .yes :=
  recorded_iff check_ca0bdcdcb82c_32 e
example : tests check_ca0bdcdcb82c_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十四条（节选）　调查委员会的组成人员，由主席团在本级人民代表大会代表中提名，提请大会全体会议通过。
明列事项的承办核对
-/
def check_862463fa6200_24 : Rule :=
  ⟨"调查委员会的组成人员", .matter, "主席团在本级人民代表大会代表中提名，提请大会全体会议通过"⟩
theorem rule_862463fa6200_24 (e : Evidence) :
    review check_862463fa6200_24 e = .recorded ↔ e.scope check_862463fa6200_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_862463fa6200_24 e = .yes ∧ e.office check_862463fa6200_24.handling = .yes ∧
      e.action check_862463fa6200_24.handling = .yes :=
  recorded_iff check_862463fa6200_24 e
example : tests check_862463fa6200_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十条（节选）　有偿使用国有建设用地的，由规划资源部门与建设单位签订国有土地有偿使用合同。
明示前提的承办核对
-/
def check_0a5e96b40015_20 : Rule :=
  ⟨"有偿使用国有建设用地的", .ifCase, "规划资源部门与建设单位签订国有土地有偿使用合同"⟩
theorem rule_0a5e96b40015_20 (e : Evidence) :
    review check_0a5e96b40015_20 e = .recorded ↔ e.scope check_0a5e96b40015_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0a5e96b40015_20 e = .yes ∧ e.office check_0a5e96b40015_20.handling = .yes ∧
      e.action check_0a5e96b40015_20.handling = .yes :=
  recorded_iff check_0a5e96b40015_20 e
example : tests check_0a5e96b40015_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第九条（节选）　居民委员会的设置、撤销、规模调整，由街道办事处或者乡镇人民政府提出，报区人民政府批准。
明列事项的承办核对
-/
def check_142b5a1330fc_9 : Rule :=
  ⟨"居民委员会的设置、撤销、规模调整", .matter, "街道办事处或者乡镇人民政府提出，报区人民政府批准"⟩
theorem rule_142b5a1330fc_9 (e : Evidence) :
    review check_142b5a1330fc_9 e = .recorded ↔ e.scope check_142b5a1330fc_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_142b5a1330fc_9 e = .yes ∧ e.office check_142b5a1330fc_9.handling = .yes ∧
      e.action check_142b5a1330fc_9.handling = .yes :=
  recorded_iff check_142b5a1330fc_9 e
example : tests check_142b5a1330fc_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第九条（节选）　在征兵工作中作出显著成绩的单位和个人，由市人民政府、上海警备区或者市和区、县人民政府征兵办公室予以表彰、奖励。
明列事项的承办核对
-/
def check_881baf7c18cf_9 : Rule :=
  ⟨"在征兵工作中作出显著成绩的单位和个人", .matter, "市人民政府、上海警备区或者市和区、县人民政府征兵办公室予以表彰、奖励"⟩
theorem rule_881baf7c18cf_9 (e : Evidence) :
    review check_881baf7c18cf_9 e = .recorded ↔ e.scope check_881baf7c18cf_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_881baf7c18cf_9 e = .yes ∧ e.office check_881baf7c18cf_9.handling = .yes ∧
      e.action check_881baf7c18cf_9.handling = .yes :=
  recorded_iff check_881baf7c18cf_9 e
example : tests check_881baf7c18cf_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第四十三条（节选）　既是不可移动文物又是优秀历史建筑的，由市人民政府相关行政管理部门依照文物保护的相关法律、法规和本市有关法规规定，共同做好保护工作。
明示前提的承办核对
-/
def check_016c7267f7f9_43 : Rule :=
  ⟨"既是不可移动文物又是优秀历史建筑的", .ifCase, "市人民政府相关行政管理部门依照文物保护的相关法律、法规和本市有关法规规定，共同做好保护工作"⟩
theorem rule_016c7267f7f9_43 (e : Evidence) :
    review check_016c7267f7f9_43 e = .recorded ↔ e.scope check_016c7267f7f9_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_016c7267f7f9_43 e = .yes ∧ e.office check_016c7267f7f9_43.handling = .yes ∧
      e.action check_016c7267f7f9_43.handling = .yes :=
  recorded_iff check_016c7267f7f9_43 e
example : tests check_016c7267f7f9_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第六条（节选）　凡尚未利用的渔业水域，由市、区人民政府按照职权，根据地理条件、面积大小和历史状况，因地制宜，划分使用范围。
明列事项的承办核对
-/
def check_9902f1bb7bab_6 : Rule :=
  ⟨"凡尚未利用的渔业水域", .matter, "市、区人民政府按照职权，根据地理条件、面积大小和历史状况，因地制宜，划分使用范围"⟩
theorem rule_9902f1bb7bab_6 (e : Evidence) :
    review check_9902f1bb7bab_6 e = .recorded ↔ e.scope check_9902f1bb7bab_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9902f1bb7bab_6 e = .yes ∧ e.office check_9902f1bb7bab_6.handling = .yes ∧
      e.action check_9902f1bb7bab_6.handling = .yes :=
  recorded_iff check_9902f1bb7bab_6 e
example : tests check_9902f1bb7bab_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第四条（节选）　全国和本市各级人民代表大会代表在任期内因故出缺，由原选区或者原选举单位补选。
明列事项的承办核对
-/
def check_a0cea540447a_4 : Rule :=
  ⟨"全国和本市各级人民代表大会代表在任期内因故出缺", .matter, "原选区或者原选举单位补选"⟩
theorem rule_a0cea540447a_4 (e : Evidence) :
    review check_a0cea540447a_4 e = .recorded ↔ e.scope check_a0cea540447a_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a0cea540447a_4 e = .yes ∧ e.office check_a0cea540447a_4.handling = .yes ∧
      e.action check_a0cea540447a_4.handling = .yes :=
  recorded_iff check_a0cea540447a_4 e
example : tests check_a0cea540447a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二十九条（节选）　本规定在具体应用中的问题，由市人民代表大会常务委员会代表资格审查委员会解释。
明列事项的承办核对
-/
def check_a0cea540447a_29 : Rule :=
  ⟨"本规定在具体应用中的问题", .matter, "市人民代表大会常务委员会代表资格审查委员会解释"⟩
theorem rule_a0cea540447a_29 (e : Evidence) :
    review check_a0cea540447a_29 e = .recorded ↔ e.scope check_a0cea540447a_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a0cea540447a_29 e = .yes ∧ e.office check_a0cea540447a_29.handling = .yes ∧
      e.action check_a0cea540447a_29.handling = .yes :=
  recorded_iff check_a0cea540447a_29 e
example : tests check_a0cea540447a_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
