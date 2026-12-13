import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十二条（节选）　国有林场应当建立健全各项财务管理制度，加强财务管理，搞好经济核算，有效地利用其经营管理的资源资产。
主语或事项与履行记录
-/
def check_da28f18c756f_22 : Rule :=
  ⟨"国有林场", .subject, "应当建立健全各项财务管理制度，加强财务管理，搞好经济核算，有效地利用其经营管理的资源资产"⟩
theorem rule_da28f18c756f_22 (e : Evidence) :
    review check_da28f18c756f_22 e = .supports ↔ e.scope check_da28f18c756f_22.lead = .yes ∧
      e.subject check_da28f18c756f_22.lead = .yes ∧ frameMatches check_da28f18c756f_22 e = .yes ∧ e.excepted = .no ∧
      found check_da28f18c756f_22 e true = true ∧ found check_da28f18c756f_22 e false = false :=
  support_iff check_da28f18c756f_22 e
example : tests check_da28f18c756f_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第二十条（节选）　省域和区域性城镇体系规划、城市总体规划、县城总体规划、镇总体规划的组织编制机关，应当定期组织规划编制单位、有关部门和专家，对规划实施情况进行评估，并采取论证会、听证会等方式征求公众意见，向城乡规划审批机关提出评估报告。
主语或事项与履行记录
-/
def check_7633544400d9_20 : Rule :=
  ⟨"省域和区域性城镇体系规划、城市总体规划、县城总体规划、镇总体规划的组织编制机关，", .subject, "应当定期组织规划编制单位、有关部门和专家，对规划实施情况进行评估，并采取论证会、听证会等方式征求公众意见，向城乡规划审批机关提出评估报告"⟩
theorem rule_7633544400d9_20 (e : Evidence) :
    review check_7633544400d9_20 e = .supports ↔ e.scope check_7633544400d9_20.lead = .yes ∧
      e.subject check_7633544400d9_20.lead = .yes ∧ frameMatches check_7633544400d9_20 e = .yes ∧ e.excepted = .no ∧
      found check_7633544400d9_20 e true = true ∧ found check_7633544400d9_20 e false = false :=
  support_iff check_7633544400d9_20 e
example : tests check_7633544400d9_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十一条（节选）　城市新区和各类开发区的开发和建设，应当合理确定建设规模和时序，系统配置基础设施和公共服务设施，严格保护自然资源和生态环境，体现地方特色。
主语或事项与履行记录
-/
def check_7633544400d9_31 : Rule :=
  ⟨"城市新区和各类开发区的开发和建设，", .subject, "应当合理确定建设规模和时序，系统配置基础设施和公共服务设施，严格保护自然资源和生态环境，体现地方特色"⟩
theorem rule_7633544400d9_31 (e : Evidence) :
    review check_7633544400d9_31 e = .supports ↔ e.scope check_7633544400d9_31.lead = .yes ∧
      e.subject check_7633544400d9_31.lead = .yes ∧ frameMatches check_7633544400d9_31 e = .yes ∧ e.excepted = .no ∧
      found check_7633544400d9_31 e true = true ∧ found check_7633544400d9_31 e false = false :=
  support_iff check_7633544400d9_31 e
example : tests check_7633544400d9_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第九条（节选）　符合国务院《基本农田保护条例》第十条规定的耕地，应当划入基本农田保护区。
主语或事项与履行记录
-/
def check_8b9c7bb76098_9 : Rule :=
  ⟨"符合国务院《基本农田保护条例》第十条规定的耕地，", .subject, "应当划入基本农田保护区"⟩
theorem rule_8b9c7bb76098_9 (e : Evidence) :
    review check_8b9c7bb76098_9 e = .supports ↔ e.scope check_8b9c7bb76098_9.lead = .yes ∧
      e.subject check_8b9c7bb76098_9.lead = .yes ∧ frameMatches check_8b9c7bb76098_9 e = .yes ∧ e.excepted = .no ∧
      found check_8b9c7bb76098_9 e true = true ∧ found check_8b9c7bb76098_9 e false = false :=
  support_iff check_8b9c7bb76098_9 e
example : tests check_8b9c7bb76098_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十四条（节选）　县级以上人民政府人力资源社会保障、卫生和计划生育、国土资源、农业、市场监督管理、民政、住房城乡建设、环境保护、金融监督管理等有关部门和机构，应当按照各自职责依法开展行政调解、行政裁决，培育和推动本系统行业性调解组织建设。
主语或事项与履行记录
-/
def check_9c7edd3960be_14 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障、卫生和计划生育、国土资源、农业、市场监督管理、民政、住房城乡建设、环境保护、金融监督管理等有关部门和机构，", .subject, "应当按照各自职责依法开展行政调解、行政裁决，培育和推动本系统行业性调解组织建设"⟩
theorem rule_9c7edd3960be_14 (e : Evidence) :
    review check_9c7edd3960be_14 e = .supports ↔ e.scope check_9c7edd3960be_14.lead = .yes ∧
      e.subject check_9c7edd3960be_14.lead = .yes ∧ frameMatches check_9c7edd3960be_14 e = .yes ∧ e.excepted = .no ∧
      found check_9c7edd3960be_14 e true = true ∧ found check_9c7edd3960be_14 e false = false :=
  support_iff check_9c7edd3960be_14 e
example : tests check_9c7edd3960be_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十五条（节选）　对不适宜调解或者调解不成的纠纷，调解组织应当为当事人提供咨询意见，在法律规定的范围内引导其通过其他适宜的途径化解纠纷。
主语或事项与履行记录
-/
def check_9c7edd3960be_35 : Rule :=
  ⟨"对不适宜调解或者调解不成的纠纷，调解组织", .subject, "应当为当事人提供咨询意见，在法律规定的范围内引导其通过其他适宜的途径化解纠纷"⟩
theorem rule_9c7edd3960be_35 (e : Evidence) :
    review check_9c7edd3960be_35 e = .supports ↔ e.scope check_9c7edd3960be_35.lead = .yes ∧
      e.subject check_9c7edd3960be_35.lead = .yes ∧ frameMatches check_9c7edd3960be_35 e = .yes ∧ e.excepted = .no ∧
      found check_9c7edd3960be_35 e true = true ∧ found check_9c7edd3960be_35 e false = false :=
  support_iff check_9c7edd3960be_35 e
example : tests check_9c7edd3960be_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十八条（节选）　县级以上人民政府有关部门和乡镇人民政府、街道办事处，人民法院、人民检察院应当加强信息化建设，推进大数据运用，完善信息共享平台，实现在线办理、咨询、监督以及联网核查，提高纠纷预防和化解工作效率。
主语或事项与履行记录
-/
def check_9c7edd3960be_58 : Rule :=
  ⟨"县级以上人民政府有关部门和乡镇人民政府、街道办事处，人民法院、人民检察院", .subject, "应当加强信息化建设，推进大数据运用，完善信息共享平台，实现在线办理、咨询、监督以及联网核查，提高纠纷预防和化解工作效率"⟩
theorem rule_9c7edd3960be_58 (e : Evidence) :
    review check_9c7edd3960be_58 e = .supports ↔ e.scope check_9c7edd3960be_58.lead = .yes ∧
      e.subject check_9c7edd3960be_58.lead = .yes ∧ frameMatches check_9c7edd3960be_58 e = .yes ∧ e.excepted = .no ∧
      found check_9c7edd3960be_58 e true = true ∧ found check_9c7edd3960be_58 e false = false :=
  support_iff check_9c7edd3960be_58 e
example : tests check_9c7edd3960be_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十一条（节选）　评标委员会中有关技术、经济等方面的专家，应当采取随机抽取的方式确定。
主语或事项与履行记录
-/
def check_6abcebca8cd5_31 : Rule :=
  ⟨"评标委员会中有关技术、经济等方面的专家，", .subject, "应当采取随机抽取的方式确定"⟩
theorem rule_6abcebca8cd5_31 (e : Evidence) :
    review check_6abcebca8cd5_31 e = .supports ↔ e.scope check_6abcebca8cd5_31.lead = .yes ∧
      e.subject check_6abcebca8cd5_31.lead = .yes ∧ frameMatches check_6abcebca8cd5_31 e = .yes ∧ e.excepted = .no ∧
      found check_6abcebca8cd5_31 e true = true ∧ found check_6abcebca8cd5_31 e false = false :=
  support_iff check_6abcebca8cd5_31 e
example : tests check_6abcebca8cd5_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第十四条（节选）　县级以上人民政府水利、农业等主管部门，应当加强农田水利建设和节水灌溉技术改造，实行用水定额管理，因地制宜推广渠道防渗、暗渠、管道输水灌溉、喷灌、微灌、用水计量和智能控制技术，提高水资源利用效率。
主语或事项与履行记录
-/
def check_9a5819594652_14 : Rule :=
  ⟨"县级以上人民政府水利、农业等主管部门，", .subject, "应当加强农田水利建设和节水灌溉技术改造，实行用水定额管理，因地制宜推广渠道防渗、暗渠、管道输水灌溉、喷灌、微灌、用水计量和智能控制技术，提高水资源利用效率"⟩
theorem rule_9a5819594652_14 (e : Evidence) :
    review check_9a5819594652_14 e = .supports ↔ e.scope check_9a5819594652_14.lead = .yes ∧
      e.subject check_9a5819594652_14.lead = .yes ∧ frameMatches check_9a5819594652_14 e = .yes ∧ e.excepted = .no ∧
      found check_9a5819594652_14 e true = true ∧ found check_9a5819594652_14 e false = false :=
  support_iff check_9a5819594652_14 e
example : tests check_9a5819594652_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第十七条（节选）　城镇新建建筑物应当符合建筑节能和绿色建筑标准，采用有利于资源循环利用和保护环境的建筑设计方案，使用节能、节水、节地、节材的技术、工艺、设备和材料，因地制宜利用太阳能、风能、地热能等可再生能源。
主语或事项与履行记录
-/
def check_9a5819594652_17 : Rule :=
  ⟨"城镇新建建筑物", .subject, "应当符合建筑节能和绿色建筑标准，采用有利于资源循环利用和保护环境的建筑设计方案，使用节能、节水、节地、节材的技术、工艺、设备和材料，因地制宜利用太阳能、风能、地热能等可再生能源"⟩
theorem rule_9a5819594652_17 (e : Evidence) :
    review check_9a5819594652_17 e = .supports ↔ e.scope check_9a5819594652_17.lead = .yes ∧
      e.subject check_9a5819594652_17.lead = .yes ∧ frameMatches check_9a5819594652_17 e = .yes ∧ e.excepted = .no ∧
      found check_9a5819594652_17 e true = true ∧ found check_9a5819594652_17 e false = false :=
  support_iff check_9a5819594652_17 e
example : tests check_9a5819594652_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二十二条（节选）　煤炭、电力、钢铁、有色金属、石油加工、化工、建材、纺织、造纸等行业，应当积极研究开发和推广循环经济产业链接技术，推进企业间、行业间、产业间耦合共生，实现能量梯级利用、资源循环利用和废物交换利用。
主语或事项与履行记录
-/
def check_9a5819594652_22 : Rule :=
  ⟨"煤炭、电力、钢铁、有色金属、石油加工、化工、建材、纺织、造纸等行业，", .subject, "应当积极研究开发和推广循环经济产业链接技术，推进企业间、行业间、产业间耦合共生，实现能量梯级利用、资源循环利用和废物交换利用"⟩
theorem rule_9a5819594652_22 (e : Evidence) :
    review check_9a5819594652_22 e = .supports ↔ e.scope check_9a5819594652_22.lead = .yes ∧
      e.subject check_9a5819594652_22.lead = .yes ∧ frameMatches check_9a5819594652_22 e = .yes ∧ e.excepted = .no ∧
      found check_9a5819594652_22 e true = true ∧ found check_9a5819594652_22 e false = false :=
  support_iff check_9a5819594652_22 e
example : tests check_9a5819594652_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二十七条（节选）　新建、改建和扩建城市基础设施、建筑与小区，应当同步建造雨水收集、利用、下渗等设施，推行雨污分流，提高雨水的资源化利用效率。
主语或事项与履行记录
-/
def check_9a5819594652_27 : Rule :=
  ⟨"新建、改建和扩建城市基础设施、建筑与小区，", .subject, "应当同步建造雨水收集、利用、下渗等设施，推行雨污分流，提高雨水的资源化利用效率"⟩
theorem rule_9a5819594652_27 (e : Evidence) :
    review check_9a5819594652_27 e = .supports ↔ e.scope check_9a5819594652_27.lead = .yes ∧
      e.subject check_9a5819594652_27.lead = .yes ∧ frameMatches check_9a5819594652_27 e = .yes ∧ e.excepted = .no ∧
      found check_9a5819594652_27 e true = true ∧ found check_9a5819594652_27 e false = false :=
  support_iff check_9a5819594652_27 e
example : tests check_9a5819594652_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第二十三条（节选）　档案行政管理部门对收购、征购、代为保管的档案，应当组织专家进鉴定。
主语或事项与履行记录
-/
def check_053f8eff7652_23 : Rule :=
  ⟨"档案行政管理部门对收购、征购、代为保管的档案，", .subject, "应当组织专家进鉴定"⟩
theorem rule_053f8eff7652_23 (e : Evidence) :
    review check_053f8eff7652_23 e = .supports ↔ e.scope check_053f8eff7652_23.lead = .yes ∧
      e.subject check_053f8eff7652_23.lead = .yes ∧ frameMatches check_053f8eff7652_23 e = .yes ∧ e.excepted = .no ∧
      found check_053f8eff7652_23 e true = true ∧ found check_053f8eff7652_23 e false = false :=
  support_iff check_053f8eff7652_23 e
example : tests check_053f8eff7652_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第三十八条（节选）　在山区、丘陵区，各级人民政府以及有关部门应当组织单位和个人，以天然沟壑及其两侧山坡地形成的小流域为单元，因地制宜地采取工程措施、植物措施和保护性耕作等措施，进行坡耕地和沟道水土流失综合治理。
主语或事项与履行记录
-/
def check_30cb59a90895_38 : Rule :=
  ⟨"在山区、丘陵区，各级人民政府以及有关部门", .subject, "应当组织单位和个人，以天然沟壑及其两侧山坡地形成的小流域为单元，因地制宜地采取工程措施、植物措施和保护性耕作等措施，进行坡耕地和沟道水土流失综合治理"⟩
theorem rule_30cb59a90895_38 (e : Evidence) :
    review check_30cb59a90895_38 e = .supports ↔ e.scope check_30cb59a90895_38.lead = .yes ∧
      e.subject check_30cb59a90895_38.lead = .yes ∧ frameMatches check_30cb59a90895_38 e = .yes ∧ e.excepted = .no ∧
      found check_30cb59a90895_38 e true = true ∧ found check_30cb59a90895_38 e false = false :=
  support_iff check_30cb59a90895_38 e
example : tests check_30cb59a90895_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十条（节选）　人员密集场所应当在房间、走道、厅堂等的醒目位置设置安全疏散路线图。
主语或事项与履行记录
-/
def check_ca9dd422bfcd_30 : Rule :=
  ⟨"人员密集场所", .subject, "应当在房间、走道、厅堂等的醒目位置设置安全疏散路线图"⟩
theorem rule_ca9dd422bfcd_30 (e : Evidence) :
    review check_ca9dd422bfcd_30 e = .supports ↔ e.scope check_ca9dd422bfcd_30.lead = .yes ∧
      e.subject check_ca9dd422bfcd_30.lead = .yes ∧ frameMatches check_ca9dd422bfcd_30 e = .yes ∧ e.excepted = .no ∧
      found check_ca9dd422bfcd_30 e true = true ∧ found check_ca9dd422bfcd_30 e false = false :=
  support_iff check_ca9dd422bfcd_30 e
example : tests check_ca9dd422bfcd_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第七条（节选）　县级以上人民政府对邮政局（所）、邮件处理中心、邮件转运站、国际邮件互换局、邮政物流配送中心等邮政设施建设用地，应当按照城市基础设施建设用地依法划拨，并可根据当地实际情况，减征、缓征或者免征城市基础设施配套补助费。
主语或事项与履行记录
-/
def check_e6384622f691_7 : Rule :=
  ⟨"县级以上人民政府对邮政局（所）、邮件处理中心、邮件转运站、国际邮件互换局、邮政物流配送中心等邮政设施建设用地，", .subject, "应当按照城市基础设施建设用地依法划拨，并可根据当地实际情况，减征、缓征或者免征城市基础设施配套补助费"⟩
theorem rule_e6384622f691_7 (e : Evidence) :
    review check_e6384622f691_7 e = .supports ↔ e.scope check_e6384622f691_7.lead = .yes ∧
      e.subject check_e6384622f691_7.lead = .yes ∧ frameMatches check_e6384622f691_7 e = .yes ∧ e.excepted = .no ∧
      found check_e6384622f691_7 e true = true ∧ found check_e6384622f691_7 e false = false :=
  support_iff check_e6384622f691_7 e
example : tests check_e6384622f691_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第十二条（节选）　境外组织在本省行政区域内进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。
主语或事项与履行记录
-/
def check_362e5db5185c_12 : Rule :=
  ⟨"境外组织在本省行政区域内进行非物质文化遗产调查，", .subject, "应当与境内非物质文化遗产学术研究机构合作进行"⟩
theorem rule_362e5db5185c_12 (e : Evidence) :
    review check_362e5db5185c_12 e = .supports ↔ e.scope check_362e5db5185c_12.lead = .yes ∧
      e.subject check_362e5db5185c_12.lead = .yes ∧ frameMatches check_362e5db5185c_12 e = .yes ∧ e.excepted = .no ∧
      found check_362e5db5185c_12 e true = true ∧ found check_362e5db5185c_12 e false = false :=
  support_iff check_362e5db5185c_12 e
example : tests check_362e5db5185c_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
