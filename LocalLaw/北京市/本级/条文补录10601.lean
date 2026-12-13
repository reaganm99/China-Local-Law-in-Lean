import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第六十七条（节选）　实施本条例需要制定配套规章或者其他具体办法的，由市人民政府或者有关行政管理部门研究制定并发布实施。
明示前提的承办核对
-/
def check_735b9808b856_67 : Rule :=
  ⟨"实施本条例需要制定配套规章或者其他具体办法的", .ifCase, "市人民政府或者有关行政管理部门研究制定并发布实施"⟩
theorem rule_735b9808b856_67 (e : Evidence) :
    review check_735b9808b856_67 e = .recorded ↔ e.scope check_735b9808b856_67.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_735b9808b856_67 e = .yes ∧ e.office check_735b9808b856_67.handling = .yes ∧
      e.action check_735b9808b856_67.handling = .yes :=
  recorded_iff check_735b9808b856_67 e
example : tests check_735b9808b856_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二十五条（节选）　每届乡、民族乡、镇人民代表大会代表选出后，由上届人民代表大会主席团根据上届代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
所列节点之后的承办核对
-/
def check_e99c62bae113_25 : Rule :=
  ⟨"每届乡、民族乡、镇人民代表大会代表选出后", .later, "上届人民代表大会主席团根据上届代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单"⟩
theorem rule_e99c62bae113_25 (e : Evidence) :
    review check_e99c62bae113_25 e = .recorded ↔ e.scope check_e99c62bae113_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e99c62bae113_25 e = .yes ∧ e.office check_e99c62bae113_25.handling = .yes ∧
      e.action check_e99c62bae113_25.handling = .yes :=
  recorded_iff check_e99c62bae113_25 e
example : tests check_e99c62bae113_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第十四条（节选）　流动人口的计划生育工作，由其户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主。
明列事项的承办核对
-/
def check_5640cfd8d364_14 : Rule :=
  ⟨"流动人口的计划生育工作", .matter, "其户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主"⟩
theorem rule_5640cfd8d364_14 (e : Evidence) :
    review check_5640cfd8d364_14 e = .recorded ↔ e.scope check_5640cfd8d364_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5640cfd8d364_14 e = .yes ∧ e.office check_5640cfd8d364_14.handling = .yes ∧
      e.action check_5640cfd8d364_14.handling = .yes :=
  recorded_iff check_5640cfd8d364_14 e
example : tests check_5640cfd8d364_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第十八条（节选）　在市人民代表大会闭会期间提出的代表建议、批评和意见，由常务委员会代表工作委员会及时交有关机关、组织研究办理。
明列事项的承办核对
-/
def check_c744bcdb48a6_18 : Rule :=
  ⟨"在市人民代表大会闭会期间提出的代表建议、批评和意见", .matter, "常务委员会代表工作委员会及时交有关机关、组织研究办理"⟩
theorem rule_c744bcdb48a6_18 (e : Evidence) :
    review check_c744bcdb48a6_18 e = .recorded ↔ e.scope check_c744bcdb48a6_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c744bcdb48a6_18 e = .yes ∧ e.office check_c744bcdb48a6_18.handling = .yes ∧
      e.action check_c744bcdb48a6_18.handling = .yes :=
  recorded_iff check_c744bcdb48a6_18 e
example : tests check_c744bcdb48a6_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第二十六条（节选）　侵占、破坏学校体育设施的，由市和区人民政府或者教育部门令其限期清退和修复。
明示前提的承办核对
-/
def check_4ef847ad2add_26 : Rule :=
  ⟨"侵占、破坏学校体育设施的", .ifCase, "市和区人民政府或者教育部门令其限期清退和修复"⟩
theorem rule_4ef847ad2add_26 (e : Evidence) :
    review check_4ef847ad2add_26 e = .recorded ↔ e.scope check_4ef847ad2add_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4ef847ad2add_26 e = .yes ∧ e.office check_4ef847ad2add_26.handling = .yes ∧
      e.action check_4ef847ad2add_26.handling = .yes :=
  recorded_iff check_4ef847ad2add_26 e
example : tests check_4ef847ad2add_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十八条（节选）　本市国有资产监督管理部门监管的企业事业单位的信访工作，由本市国有资产监督管理部门参照本条例制定具体办法。
明列事项的承办核对
-/
def check_dc11849470fc_68 : Rule :=
  ⟨"本市国有资产监督管理部门监管的企业事业单位的信访工作", .matter, "本市国有资产监督管理部门参照本条例制定具体办法"⟩
theorem rule_dc11849470fc_68 (e : Evidence) :
    review check_dc11849470fc_68 e = .recorded ↔ e.scope check_dc11849470fc_68.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dc11849470fc_68 e = .yes ∧ e.office check_dc11849470fc_68.handling = .yes ∧
      e.action check_dc11849470fc_68.handling = .yes :=
  recorded_iff check_dc11849470fc_68 e
example : tests check_dc11849470fc_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第十九条（节选）　设立企业的筹备工作结束后，由合作股东大会指定的代表或者共同委托的代理人向当地工商行政管理部门申请注册登记，领取营业执照，并报乡镇企业主管机关备案。
所列节点之后的承办核对
-/
def check_60370634f57d_19 : Rule :=
  ⟨"设立企业的筹备工作结束后", .later, "合作股东大会指定的代表或者共同委托的代理人向当地工商行政管理部门申请注册登记，领取营业执照，并报乡镇企业主管机关备案"⟩
theorem rule_60370634f57d_19 (e : Evidence) :
    review check_60370634f57d_19 e = .recorded ↔ e.scope check_60370634f57d_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_60370634f57d_19 e = .yes ∧ e.office check_60370634f57d_19.handling = .yes ∧
      e.action check_60370634f57d_19.handling = .yes :=
  recorded_iff check_60370634f57d_19 e
example : tests check_60370634f57d_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
明列事项的承办核对
-/
def check_8d2ac0144783_28 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案", .matter, "有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_8d2ac0144783_28 (e : Evidence) :
    review check_8d2ac0144783_28 e = .recorded ↔ e.scope check_8d2ac0144783_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8d2ac0144783_28 e = .yes ∧ e.office check_8d2ac0144783_28.handling = .yes ∧
      e.action check_8d2ac0144783_28.handling = .yes :=
  recorded_iff check_8d2ac0144783_28 e
example : tests check_8d2ac0144783_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十二条（节选）　质询案以口头答复的，由受质询机关的负责人到会答复。
明示前提的承办核对
-/
def check_40a96db71e92_82 : Rule :=
  ⟨"质询案以口头答复的", .ifCase, "受质询机关的负责人到会答复"⟩
theorem rule_40a96db71e92_82 (e : Evidence) :
    review check_40a96db71e92_82 e = .recorded ↔ e.scope check_40a96db71e92_82.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_40a96db71e92_82 e = .yes ∧ e.office check_40a96db71e92_82.handling = .yes ∧
      e.action check_40a96db71e92_82.handling = .yes :=
  recorded_iff check_40a96db71e92_82 e
example : tests check_40a96db71e92_82 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第十七条（节选）　补建的基本农田，由农村集体经济组织负责建设，费用从基本农田开发建设基金中给予补助。
明列事项的承办核对
-/
def check_afff081e271e_17 : Rule :=
  ⟨"补建的基本农田", .matter, "农村集体经济组织负责建设，费用从基本农田开发建设基金中给予补助"⟩
theorem rule_afff081e271e_17 (e : Evidence) :
    review check_afff081e271e_17 e = .recorded ↔ e.scope check_afff081e271e_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_afff081e271e_17 e = .yes ∧ e.office check_afff081e271e_17.handling = .yes ∧
      e.action check_afff081e271e_17.handling = .yes :=
  recorded_iff check_afff081e271e_17 e
example : tests check_afff081e271e_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十三条（节选）　对无劳动能力又无其它经济来源或者生活确有困难的归侨、侨眷，由民政、侨务部门给予救济、照顾，妥善安置。
明列事项的承办核对
-/
def check_5a30ec14cc75_13 : Rule :=
  ⟨"对无劳动能力又无其它经济来源或者生活确有困难的归侨、侨眷", .matter, "民政、侨务部门给予救济、照顾，妥善安置"⟩
theorem rule_5a30ec14cc75_13 (e : Evidence) :
    review check_5a30ec14cc75_13 e = .recorded ↔ e.scope check_5a30ec14cc75_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5a30ec14cc75_13 e = .yes ∧ e.office check_5a30ec14cc75_13.handling = .yes ∧
      e.action check_5a30ec14cc75_13.handling = .yes :=
  recorded_iff check_5a30ec14cc75_13 e
example : tests check_5a30ec14cc75_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第十四条（节选）　市或者区的重点建设工程、技术改造、科学技术研究和重要设备更新等项目进行竣工验收、鉴定时，由同级档案行政管理部门会同项目主管部门的档案机构对项目档案进行验收。
所列场合的承办核对
-/
def check_0a6927abf77a_14 : Rule :=
  ⟨"市或者区的重点建设工程、技术改造、科学技术研究和重要设备更新等项目进行竣工验收、鉴定时", .atOccasion, "同级档案行政管理部门会同项目主管部门的档案机构对项目档案进行验收"⟩
theorem rule_0a6927abf77a_14 (e : Evidence) :
    review check_0a6927abf77a_14 e = .recorded ↔ e.scope check_0a6927abf77a_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0a6927abf77a_14 e = .yes ∧ e.office check_0a6927abf77a_14.handling = .yes ∧
      e.action check_0a6927abf77a_14.handling = .yes :=
  recorded_iff check_0a6927abf77a_14 e
example : tests check_0a6927abf77a_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第六十四条（节选）　实施本条例需要制定配套规章或者其他具体办法的，由市人民政府或者有关部门研究制定并发布实施。
明示前提的承办核对
-/
def check_d4c0b22ca88a_64 : Rule :=
  ⟨"实施本条例需要制定配套规章或者其他具体办法的", .ifCase, "市人民政府或者有关部门研究制定并发布实施"⟩
theorem rule_d4c0b22ca88a_64 (e : Evidence) :
    review check_d4c0b22ca88a_64 e = .recorded ↔ e.scope check_d4c0b22ca88a_64.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d4c0b22ca88a_64 e = .yes ∧ e.office check_d4c0b22ca88a_64.handling = .yes ∧
      e.action check_d4c0b22ca88a_64.handling = .yes :=
  recorded_iff check_d4c0b22ca88a_64 e
example : tests check_d4c0b22ca88a_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第十一条（节选）　依法划定的防洪规划保留区，由市或者区人民政府公告，明确界限，并设立标志。
明列事项的承办核对
-/
def check_48a8b1488034_11 : Rule :=
  ⟨"依法划定的防洪规划保留区", .matter, "市或者区人民政府公告，明确界限，并设立标志"⟩
theorem rule_48a8b1488034_11 (e : Evidence) :
    review check_48a8b1488034_11 e = .recorded ↔ e.scope check_48a8b1488034_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_48a8b1488034_11 e = .yes ∧ e.office check_48a8b1488034_11.handling = .yes ∧
      e.action check_48a8b1488034_11.handling = .yes :=
  recorded_iff check_48a8b1488034_11 e
example : tests check_48a8b1488034_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第二十六条（节选）　建设、勘察、设计、施工、监理等单位的项目负责人、供应涉及建筑主体和承重结构材料的单位的法定代表人，其签署的工程质量终身责任承诺书作为建设工程各阶段相关合同的附件，由建设单位在办理施工图设计文件审查、工程质量监督注册手续时向有关监督管理部门提交。
明列事项的承办核对
-/
def check_635dcb8af2d1_26 : Rule :=
  ⟨"建设、勘察、设计、施工、监理等单位的项目负责人、供应涉及建筑主体和承重结构材料的单位的法定代表人，其签署的工程质量终身责任承诺书作为建设工程各阶段相关合同的附件", .matter, "建设单位在办理施工图设计文件审查、工程质量监督注册手续时向有关监督管理部门提交"⟩
theorem rule_635dcb8af2d1_26 (e : Evidence) :
    review check_635dcb8af2d1_26 e = .recorded ↔ e.scope check_635dcb8af2d1_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_635dcb8af2d1_26 e = .yes ∧ e.office check_635dcb8af2d1_26.handling = .yes ∧
      e.action check_635dcb8af2d1_26.handling = .yes :=
  recorded_iff check_635dcb8af2d1_26 e
example : tests check_635dcb8af2d1_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第八条（节选）　对在法律援助工作中做出突出贡献的组织和个人，由市和区、县人民政府或者司法行政部门给予表彰、奖励。
明列事项的承办核对
-/
def check_6e07009da71d_8 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人", .matter, "市和区、县人民政府或者司法行政部门给予表彰、奖励"⟩
theorem rule_6e07009da71d_8 (e : Evidence) :
    review check_6e07009da71d_8 e = .recorded ↔ e.scope check_6e07009da71d_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6e07009da71d_8 e = .yes ∧ e.office check_6e07009da71d_8.handling = .yes ∧
      e.action check_6e07009da71d_8.handling = .yes :=
  recorded_iff check_6e07009da71d_8 e
example : tests check_6e07009da71d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第十六条（节选）　申请人为无民事行为能力人或者限制民事行为能力人的，由其法定代理人、住所地居民委员会或者村民委员会以及法律、法规规定的其他组织、人员代为申请法律援助。
明示前提的承办核对
-/
def check_6e07009da71d_16 : Rule :=
  ⟨"申请人为无民事行为能力人或者限制民事行为能力人的", .ifCase, "其法定代理人、住所地居民委员会或者村民委员会以及法律、法规规定的其他组织、人员代为申请法律援助"⟩
theorem rule_6e07009da71d_16 (e : Evidence) :
    review check_6e07009da71d_16 e = .recorded ↔ e.scope check_6e07009da71d_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6e07009da71d_16 e = .yes ∧ e.office check_6e07009da71d_16.handling = .yes ∧
      e.action check_6e07009da71d_16.handling = .yes :=
  recorded_iff check_6e07009da71d_16 e
example : tests check_6e07009da71d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
