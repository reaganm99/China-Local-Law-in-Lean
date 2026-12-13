import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四条（节选）　自贸试验区应当成为投资开放、贸易便利、金融创新功能突出、服务体系健全、监管高效便捷、法治环境规范的自由贸易园区，在服务经济转型发展、对台合作和21世纪海上丝绸之路核心区建设中发挥示范引领作用。
主语或事项与履行记录
-/
def check_8238a70eabf2_4 : Rule :=
  ⟨"自贸试验区", .subject, "应当成为投资开放、贸易便利、金融创新功能突出、服务体系健全、监管高效便捷、法治环境规范的自由贸易园区，在服务经济转型发展、对台合作和21世纪海上丝绸之路核心区建设中发挥示范引领作用"⟩
theorem rule_8238a70eabf2_4 (e : Evidence) :
    review check_8238a70eabf2_4 e = .supports ↔ e.scope check_8238a70eabf2_4.lead = .yes ∧
      e.subject check_8238a70eabf2_4.lead = .yes ∧ frameMatches check_8238a70eabf2_4 e = .yes ∧ e.excepted = .no ∧
      found check_8238a70eabf2_4 e true = true ∧ found check_8238a70eabf2_4 e false = false :=
  support_iff check_8238a70eabf2_4 e
example : tests check_8238a70eabf2_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十条（节选）　标志说明应当包括世界文化遗产的名称、核心区、缓冲区和保护机构等内容，以及联合国教科文组织公布的世界遗产标志图案。
主语或事项与履行记录
-/
def check_1a48c0d79d73_10 : Rule :=
  ⟨"标志说明", .subject, "应当包括世界文化遗产的名称、核心区、缓冲区和保护机构等内容，以及联合国教科文组织公布的世界遗产标志图案"⟩
theorem rule_1a48c0d79d73_10 (e : Evidence) :
    review check_1a48c0d79d73_10 e = .supports ↔ e.scope check_1a48c0d79d73_10.lead = .yes ∧
      e.subject check_1a48c0d79d73_10.lead = .yes ∧ frameMatches check_1a48c0d79d73_10 e = .yes ∧ e.excepted = .no ∧
      found check_1a48c0d79d73_10 e true = true ∧ found check_1a48c0d79d73_10 e false = false :=
  support_iff check_1a48c0d79d73_10 e
example : tests check_1a48c0d79d73_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十一条（节选）　在参观游览场所设置服务项目，应当符合世界文化遗产的保护要求，注重维护当地群众的权益，遵循公开、公平、公正的原则，接受社会监督。
主语或事项与履行记录
-/
def check_1a48c0d79d73_11 : Rule :=
  ⟨"在参观游览场所设置服务项目，", .subject, "应当符合世界文化遗产的保护要求，注重维护当地群众的权益，遵循公开、公平、公正的原则，接受社会监督"⟩
theorem rule_1a48c0d79d73_11 (e : Evidence) :
    review check_1a48c0d79d73_11 e = .supports ↔ e.scope check_1a48c0d79d73_11.lead = .yes ∧
      e.subject check_1a48c0d79d73_11.lead = .yes ∧ frameMatches check_1a48c0d79d73_11 e = .yes ∧ e.excepted = .no ∧
      found check_1a48c0d79d73_11 e true = true ∧ found check_1a48c0d79d73_11 e false = false :=
  support_iff check_1a48c0d79d73_11 e
example : tests check_1a48c0d79d73_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十八条（节选）　财政经济委员会或者计划和预算审查委员会进行审查时，有关部门负责人应当到会，听取意见，回答询问。
办理场合与履行记录
-/
def check_5c39907991c8_38 : Rule :=
  ⟨"财政经济委员会或者计划和预算审查委员会进行审查时，有关部门负责人", .event, "应当到会，听取意见，回答询问"⟩
theorem rule_5c39907991c8_38 (e : Evidence) :
    review check_5c39907991c8_38 e = .supports ↔ e.scope check_5c39907991c8_38.lead = .yes ∧
      e.subject check_5c39907991c8_38.lead = .yes ∧ frameMatches check_5c39907991c8_38 e = .yes ∧ e.excepted = .no ∧
      found check_5c39907991c8_38 e true = true ∧ found check_5c39907991c8_38 e false = false :=
  support_iff check_5c39907991c8_38 e
example : tests check_5c39907991c8_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六十二条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_5c39907991c8_62 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_5c39907991c8_62 (e : Evidence) :
    review check_5c39907991c8_62 e = .supports ↔ e.scope check_5c39907991c8_62.lead = .yes ∧
      e.subject check_5c39907991c8_62.lead = .yes ∧ frameMatches check_5c39907991c8_62 e = .yes ∧ e.excepted = .no ∧
      found check_5c39907991c8_62 e true = true ∧ found check_5c39907991c8_62 e false = false :=
  support_iff check_5c39907991c8_62 e
example : tests check_5c39907991c8_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二十五条（节选）　县级以上地方人民政府设立的科学技术进步专项资金和其他有关资金，应当重点支持中小企业技术创新。
主语或事项与履行记录
-/
def check_26a4d8af53d9_25 : Rule :=
  ⟨"县级以上地方人民政府设立的科学技术进步专项资金和其他有关资金，", .subject, "应当重点支持中小企业技术创新"⟩
theorem rule_26a4d8af53d9_25 (e : Evidence) :
    review check_26a4d8af53d9_25 e = .supports ↔ e.scope check_26a4d8af53d9_25.lead = .yes ∧
      e.subject check_26a4d8af53d9_25.lead = .yes ∧ frameMatches check_26a4d8af53d9_25 e = .yes ∧ e.excepted = .no ∧
      found check_26a4d8af53d9_25 e true = true ∧ found check_26a4d8af53d9_25 e false = false :=
  support_iff check_26a4d8af53d9_25 e
example : tests check_26a4d8af53d9_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第十八条（节选）　鼓励工贸企业外包原材料采购供应、运输、仓储等物流业务，推动生产和商贸企业与物流企业联动发展，对接成功的项目，县级以上地方人民政府应当给予扶持。
主语或事项与履行记录
-/
def check_63bd457f2811_18 : Rule :=
  ⟨"鼓励工贸企业外包原材料采购供应、运输、仓储等物流业务，推动生产和商贸企业与物流企业联动发展，对接成功的项目，县级以上地方人民政府", .subject, "应当给予扶持"⟩
theorem rule_63bd457f2811_18 (e : Evidence) :
    review check_63bd457f2811_18 e = .supports ↔ e.scope check_63bd457f2811_18.lead = .yes ∧
      e.subject check_63bd457f2811_18.lead = .yes ∧ frameMatches check_63bd457f2811_18 e = .yes ∧ e.excepted = .no ∧
      found check_63bd457f2811_18 e true = true ∧ found check_63bd457f2811_18 e false = false :=
  support_iff check_63bd457f2811_18 e
example : tests check_63bd457f2811_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十三条（节选）　扣除对完成和转化职务科技成果做出重要贡献人员的奖励和报酬后的剩余部分，应当主要用于科学技术研发与成果转化等相关工作。
主语或事项与履行记录
-/
def check_36b1793e431f_43 : Rule :=
  ⟨"扣除对完成和转化职务科技成果做出重要贡献人员的奖励和报酬后的剩余部分，", .subject, "应当主要用于科学技术研发与成果转化等相关工作"⟩
theorem rule_36b1793e431f_43 (e : Evidence) :
    review check_36b1793e431f_43 e = .supports ↔ e.scope check_36b1793e431f_43.lead = .yes ∧
      e.subject check_36b1793e431f_43.lead = .yes ∧ frameMatches check_36b1793e431f_43 e = .yes ∧ e.excepted = .no ∧
      found check_36b1793e431f_43 e true = true ∧ found check_36b1793e431f_43 e false = false :=
  support_iff check_36b1793e431f_43 e
example : tests check_36b1793e431f_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第五条（节选）　华侨投资者可委托他人作为其投资代理人，代理人应当持有具有法律效力的委托书。
主语或事项与履行记录
-/
def check_00e72ec6a4c3_5 : Rule :=
  ⟨"华侨投资者可委托他人作为其投资代理人，代理人", .subject, "应当持有具有法律效力的委托书"⟩
theorem rule_00e72ec6a4c3_5 (e : Evidence) :
    review check_00e72ec6a4c3_5 e = .supports ↔ e.scope check_00e72ec6a4c3_5.lead = .yes ∧
      e.subject check_00e72ec6a4c3_5.lead = .yes ∧ frameMatches check_00e72ec6a4c3_5 e = .yes ∧ e.excepted = .no ∧
      found check_00e72ec6a4c3_5 e true = true ∧ found check_00e72ec6a4c3_5 e false = false :=
  support_iff check_00e72ec6a4c3_5 e
example : tests check_00e72ec6a4c3_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十八条（节选）　县级以上地方人民政府及其有关部门、乡（镇）人民政府、街道办事处应当通过优化公共文化服务资源配置，加强功能融合，实现共用共享，提高公共文化设施的利用率，因地制宜提供优质便民公共文化服务。
主语或事项与履行记录
-/
def check_21e41f5ac9d3_18 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门、乡（镇）人民政府、街道办事处", .subject, "应当通过优化公共文化服务资源配置，加强功能融合，实现共用共享，提高公共文化设施的利用率，因地制宜提供优质便民公共文化服务"⟩
theorem rule_21e41f5ac9d3_18 (e : Evidence) :
    review check_21e41f5ac9d3_18 e = .supports ↔ e.scope check_21e41f5ac9d3_18.lead = .yes ∧
      e.subject check_21e41f5ac9d3_18.lead = .yes ∧ frameMatches check_21e41f5ac9d3_18 e = .yes ∧ e.excepted = .no ∧
      found check_21e41f5ac9d3_18 e true = true ∧ found check_21e41f5ac9d3_18 e false = false :=
  support_iff check_21e41f5ac9d3_18 e
example : tests check_21e41f5ac9d3_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十九条（节选）　国道、省道、县道两侧建筑控制区内依法设置的广告牌、路名牌、地名牌等设施，应当规范、整洁、完好。
主语或事项与履行记录
-/
def check_aafcd7199ffd_19 : Rule :=
  ⟨"国道、省道、县道两侧建筑控制区内依法设置的广告牌、路名牌、地名牌等设施，", .subject, "应当规范、整洁、完好"⟩
theorem rule_aafcd7199ffd_19 (e : Evidence) :
    review check_aafcd7199ffd_19 e = .supports ↔ e.scope check_aafcd7199ffd_19.lead = .yes ∧
      e.subject check_aafcd7199ffd_19.lead = .yes ∧ frameMatches check_aafcd7199ffd_19 e = .yes ∧ e.excepted = .no ∧
      found check_aafcd7199ffd_19 e true = true ∧ found check_aafcd7199ffd_19 e false = false :=
  support_iff check_aafcd7199ffd_19 e
example : tests check_aafcd7199ffd_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第二十六条（节选）　对农业生态环境有影响的建设项目，建设单位提供的环境影响报告书（表）应当有农业生态环境影响评价和防治对策的内容。
主语或事项与履行记录
-/
def check_c793095b1b84_26 : Rule :=
  ⟨"对农业生态环境有影响的建设项目，建设单位提供的环境影响报告书（表）", .subject, "应当有农业生态环境影响评价和防治对策的内容"⟩
theorem rule_c793095b1b84_26 (e : Evidence) :
    review check_c793095b1b84_26 e = .supports ↔ e.scope check_c793095b1b84_26.lead = .yes ∧
      e.subject check_c793095b1b84_26.lead = .yes ∧ frameMatches check_c793095b1b84_26 e = .yes ∧ e.excepted = .no ∧
      found check_c793095b1b84_26 e true = true ∧ found check_c793095b1b84_26 e false = false :=
  support_iff check_c793095b1b84_26 e
example : tests check_c793095b1b84_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第六条（节选）　地方各级归国华侨联合会应当反映华侨的意见和要求，为华侨提供政策咨询和法律服务，维护华侨的合法权益。
主语或事项与履行记录
-/
def check_adcfa1acd905_6 : Rule :=
  ⟨"地方各级归国华侨联合会", .subject, "应当反映华侨的意见和要求，为华侨提供政策咨询和法律服务，维护华侨的合法权益"⟩
theorem rule_adcfa1acd905_6 (e : Evidence) :
    review check_adcfa1acd905_6 e = .supports ↔ e.scope check_adcfa1acd905_6.lead = .yes ∧
      e.subject check_adcfa1acd905_6.lead = .yes ∧ frameMatches check_adcfa1acd905_6 e = .yes ∧ e.excepted = .no ∧
      found check_adcfa1acd905_6 e true = true ∧ found check_adcfa1acd905_6 e false = false :=
  support_iff check_adcfa1acd905_6 e
example : tests check_adcfa1acd905_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省发挥村规民约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a21b1d0e81
原文节选
第二条（节选）　村规民约应当规范村民行为，维护公共秩序，保障村民权益，调解群众纠纷，坚持男女平等，弘扬尊老爱幼、尊师重教、扶弱济困、勤俭节约、邻里和睦等公序良俗，倡导健康文明、绿色环保生产生活方式。
主语或事项与履行记录
-/
def check_afb6a2c5458e_2 : Rule :=
  ⟨"村规民约", .subject, "应当规范村民行为，维护公共秩序，保障村民权益，调解群众纠纷，坚持男女平等，弘扬尊老爱幼、尊师重教、扶弱济困、勤俭节约、邻里和睦等公序良俗，倡导健康文明、绿色环保生产生活方式"⟩
theorem rule_afb6a2c5458e_2 (e : Evidence) :
    review check_afb6a2c5458e_2 e = .supports ↔ e.scope check_afb6a2c5458e_2.lead = .yes ∧
      e.subject check_afb6a2c5458e_2.lead = .yes ∧ frameMatches check_afb6a2c5458e_2 e = .yes ∧ e.excepted = .no ∧
      found check_afb6a2c5458e_2 e true = true ∧ found check_afb6a2c5458e_2 e false = false :=
  support_iff check_afb6a2c5458e_2 e
example : tests check_afb6a2c5458e_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省发挥村规民约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a21b1d0e81
原文节选
第三条（节选）　村规民约应当有利于推进移风易俗、提升村民文明素质，针对封建迷信和高价彩礼、人情攀比、厚葬薄养、铺张浪费等陈规陋习，制定抵制和约束规定。
主语或事项与履行记录
-/
def check_afb6a2c5458e_3 : Rule :=
  ⟨"村规民约", .subject, "应当有利于推进移风易俗、提升村民文明素质，针对封建迷信和高价彩礼、人情攀比、厚葬薄养、铺张浪费等陈规陋习，制定抵制和约束规定"⟩
theorem rule_afb6a2c5458e_3 (e : Evidence) :
    review check_afb6a2c5458e_3 e = .supports ↔ e.scope check_afb6a2c5458e_3.lead = .yes ∧
      e.subject check_afb6a2c5458e_3.lead = .yes ∧ frameMatches check_afb6a2c5458e_3 e = .yes ∧ e.excepted = .no ∧
      found check_afb6a2c5458e_3 e true = true ∧ found check_afb6a2c5458e_3 e false = false :=
  support_iff check_afb6a2c5458e_3 e
example : tests check_afb6a2c5458e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第三条（节选）　人大常委会讨论、决定重大事项，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家做主、依法治国有机统一，坚持民主集中制原则，坚持围绕中心服务大局，依照法定权限和程序行使职权。
主语或事项与履行记录
-/
def check_08c489470381_3 : Rule :=
  ⟨"人大常委会讨论、决定重大事项，", .subject, "应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家做主、依法治国有机统一，坚持民主集中制原则，坚持围绕中心服务大局，依照法定权限和程序行使职权"⟩
theorem rule_08c489470381_3 (e : Evidence) :
    review check_08c489470381_3 e = .supports ↔ e.scope check_08c489470381_3.lead = .yes ∧
      e.subject check_08c489470381_3.lead = .yes ∧ frameMatches check_08c489470381_3 e = .yes ∧ e.excepted = .no ∧
      found check_08c489470381_3 e true = true ∧ found check_08c489470381_3 e false = false :=
  support_iff check_08c489470381_3 e
example : tests check_08c489470381_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十二条（节选）　人大常委会拟讨论涉及重大体制、重大政策调整和重大创新举措等的决议、决定草案，应当先向同级党委请示报告。
主语或事项与履行记录
-/
def check_08c489470381_12 : Rule :=
  ⟨"人大常委会拟讨论涉及重大体制、重大政策调整和重大创新举措等的决议、决定草案，", .subject, "应当先向同级党委请示报告"⟩
theorem rule_08c489470381_12 (e : Evidence) :
    review check_08c489470381_12 e = .supports ↔ e.scope check_08c489470381_12.lead = .yes ∧
      e.subject check_08c489470381_12.lead = .yes ∧ frameMatches check_08c489470381_12 e = .yes ∧ e.excepted = .no ∧
      found check_08c489470381_12 e true = true ∧ found check_08c489470381_12 e false = false :=
  support_iff check_08c489470381_12 e
example : tests check_08c489470381_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十三条（节选）　人大常委会讨论、决定重大事项，应当重点加强合法性审查，确保不与宪法、法律、法规和上级人大及其常委会决议、决定相抵触，维护法制统一。
主语或事项与履行记录
-/
def check_08c489470381_13 : Rule :=
  ⟨"人大常委会讨论、决定重大事项，", .subject, "应当重点加强合法性审查，确保不与宪法、法律、法规和上级人大及其常委会决议、决定相抵触，维护法制统一"⟩
theorem rule_08c489470381_13 (e : Evidence) :
    review check_08c489470381_13 e = .supports ↔ e.scope check_08c489470381_13.lead = .yes ∧
      e.subject check_08c489470381_13.lead = .yes ∧ frameMatches check_08c489470381_13 e = .yes ∧ e.excepted = .no ∧
      found check_08c489470381_13 e true = true ∧ found check_08c489470381_13 e false = false :=
  support_iff check_08c489470381_13 e
example : tests check_08c489470381_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第三十一条（节选）　财政部门每年度应当拨给土地管理部门专项执法办案经费，保证正常办案需要，奖励举报有功人员和查处案件的有功人员。
主语或事项与履行记录
-/
def check_358088361cfc_31 : Rule :=
  ⟨"财政部门每年度", .subject, "应当拨给土地管理部门专项执法办案经费，保证正常办案需要，奖励举报有功人员和查处案件的有功人员"⟩
theorem rule_358088361cfc_31 (e : Evidence) :
    review check_358088361cfc_31 e = .supports ↔ e.scope check_358088361cfc_31.lead = .yes ∧
      e.subject check_358088361cfc_31.lead = .yes ∧ frameMatches check_358088361cfc_31 e = .yes ∧ e.excepted = .no ∧
      found check_358088361cfc_31 e true = true ∧ found check_358088361cfc_31 e false = false :=
  support_iff check_358088361cfc_31 e
example : tests check_358088361cfc_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十六条（节选）　设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门、乡（镇）人民政府、街道办事处应当按照职责分工以及相关标准、规范建设生活垃圾转运设施。
主语或事项与履行记录
-/
def check_d29a035b8004_16 : Rule :=
  ⟨"设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门、乡（镇）人民政府、街道办事处", .subject, "应当按照职责分工以及相关标准、规范建设生活垃圾转运设施"⟩
theorem rule_d29a035b8004_16 (e : Evidence) :
    review check_d29a035b8004_16 e = .supports ↔ e.scope check_d29a035b8004_16.lead = .yes ∧
      e.subject check_d29a035b8004_16.lead = .yes ∧ frameMatches check_d29a035b8004_16 e = .yes ∧ e.excepted = .no ∧
      found check_d29a035b8004_16 e true = true ∧ found check_d29a035b8004_16 e false = false :=
  support_iff check_d29a035b8004_16 e
example : tests check_d29a035b8004_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第五十九条（节选）　设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门应当畅通举报和投诉渠道，及时受理和依法查处有关生活垃圾管理事项的举报和投诉。
主语或事项与履行记录
-/
def check_d29a035b8004_59 : Rule :=
  ⟨"设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门", .subject, "应当畅通举报和投诉渠道，及时受理和依法查处有关生活垃圾管理事项的举报和投诉"⟩
theorem rule_d29a035b8004_59 (e : Evidence) :
    review check_d29a035b8004_59 e = .supports ↔ e.scope check_d29a035b8004_59.lead = .yes ∧
      e.subject check_d29a035b8004_59.lead = .yes ∧ frameMatches check_d29a035b8004_59 e = .yes ∧ e.excepted = .no ∧
      found check_d29a035b8004_59 e true = true ∧ found check_d29a035b8004_59 e false = false :=
  support_iff check_d29a035b8004_59 e
example : tests check_d29a035b8004_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第十六条（节选）　城建监察大队应当使用省建设委员会统一制作的执法文书。
主语或事项与履行记录
-/
def check_f3cf5c86687a_16 : Rule :=
  ⟨"城建监察大队", .subject, "应当使用省建设委员会统一制作的执法文书"⟩
theorem rule_f3cf5c86687a_16 (e : Evidence) :
    review check_f3cf5c86687a_16 e = .supports ↔ e.scope check_f3cf5c86687a_16.lead = .yes ∧
      e.subject check_f3cf5c86687a_16.lead = .yes ∧ frameMatches check_f3cf5c86687a_16 e = .yes ∧ e.excepted = .no ∧
      found check_f3cf5c86687a_16 e true = true ∧ found check_f3cf5c86687a_16 e false = false :=
  support_iff check_f3cf5c86687a_16 e
example : tests check_f3cf5c86687a_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三条（节选）　防治大气污染，应当以改善和提升大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
主语或事项与履行记录
-/
def check_451fcd34a361_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以改善和提升大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_451fcd34a361_3 (e : Evidence) :
    review check_451fcd34a361_3 e = .supports ↔ e.scope check_451fcd34a361_3.lead = .yes ∧
      e.subject check_451fcd34a361_3.lead = .yes ∧ frameMatches check_451fcd34a361_3 e = .yes ∧ e.excepted = .no ∧
      found check_451fcd34a361_3 e true = true ∧ found check_451fcd34a361_3 e false = false :=
  support_iff check_451fcd34a361_3 e
example : tests check_451fcd34a361_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十一条（节选）　见义勇为经费应当专款专用，向社会公开，依法接受有关国家机关、社会和捐赠人的监督。
主语或事项与履行记录
-/
def check_0f8ef197873c_31 : Rule :=
  ⟨"见义勇为经费", .subject, "应当专款专用，向社会公开，依法接受有关国家机关、社会和捐赠人的监督"⟩
theorem rule_0f8ef197873c_31 (e : Evidence) :
    review check_0f8ef197873c_31 e = .supports ↔ e.scope check_0f8ef197873c_31.lead = .yes ∧
      e.subject check_0f8ef197873c_31.lead = .yes ∧ frameMatches check_0f8ef197873c_31 e = .yes ∧ e.excepted = .no ∧
      found check_0f8ef197873c_31 e true = true ∧ found check_0f8ef197873c_31 e false = false :=
  support_iff check_0f8ef197873c_31 e
example : tests check_0f8ef197873c_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第十七条（节选）　乡（镇）农业技术推广机构的专业技术人员可按照有关规定享受浮动工资待遇和岗位津贴，其职称评定，应当以考核其推广工作的业务技术水平和实绩为主。
主语或事项与履行记录
-/
def check_80597f834cfb_17 : Rule :=
  ⟨"乡（镇）农业技术推广机构的专业技术人员可按照有关规定享受浮动工资待遇和岗位津贴，其职称评定，", .subject, "应当以考核其推广工作的业务技术水平和实绩为主"⟩
theorem rule_80597f834cfb_17 (e : Evidence) :
    review check_80597f834cfb_17 e = .supports ↔ e.scope check_80597f834cfb_17.lead = .yes ∧
      e.subject check_80597f834cfb_17.lead = .yes ∧ frameMatches check_80597f834cfb_17 e = .yes ∧ e.excepted = .no ∧
      found check_80597f834cfb_17 e true = true ∧ found check_80597f834cfb_17 e false = false :=
  support_iff check_80597f834cfb_17 e
example : tests check_80597f834cfb_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第五条（节选）　常务委员会行使监督职权，应当坚持和发展全过程人民民主，依托基层联系点、代表联络站等平台，通过组织人大代表参加视察、专题调查研究、执法检查、专题询问和其他活动，以及邀请人大代表列席会议等方式，密切同人民群众的联系，扩大人大代表和人民群众对监督工作的参与。
主语或事项与履行记录
-/
def check_0b08bedcdc43_5 : Rule :=
  ⟨"常务委员会行使监督职权，", .subject, "应当坚持和发展全过程人民民主，依托基层联系点、代表联络站等平台，通过组织人大代表参加视察、专题调查研究、执法检查、专题询问和其他活动，以及邀请人大代表列席会议等方式，密切同人民群众的联系，扩大人大代表和人民群众对监督工作的参与"⟩
theorem rule_0b08bedcdc43_5 (e : Evidence) :
    review check_0b08bedcdc43_5 e = .supports ↔ e.scope check_0b08bedcdc43_5.lead = .yes ∧
      e.subject check_0b08bedcdc43_5.lead = .yes ∧ frameMatches check_0b08bedcdc43_5 e = .yes ∧ e.excepted = .no ∧
      found check_0b08bedcdc43_5 e true = true ∧ found check_0b08bedcdc43_5 e false = false :=
  support_iff check_0b08bedcdc43_5 e
set_option maxRecDepth 4096 in
example : tests check_0b08bedcdc43_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十五条（节选）　在公共场所使用繁体字、异体字的手书招牌，应当在明显的位置配放规范汉字的招牌。
主语或事项与履行记录
-/
def check_7c0a4edf3beb_15 : Rule :=
  ⟨"在公共场所使用繁体字、异体字的手书招牌，", .subject, "应当在明显的位置配放规范汉字的招牌"⟩
theorem rule_7c0a4edf3beb_15 (e : Evidence) :
    review check_7c0a4edf3beb_15 e = .supports ↔ e.scope check_7c0a4edf3beb_15.lead = .yes ∧
      e.subject check_7c0a4edf3beb_15.lead = .yes ∧ frameMatches check_7c0a4edf3beb_15 e = .yes ∧ e.excepted = .no ∧
      found check_7c0a4edf3beb_15 e true = true ∧ found check_7c0a4edf3beb_15 e false = false :=
  support_iff check_7c0a4edf3beb_15 e
example : tests check_7c0a4edf3beb_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第五十二条（节选）　修改后的控制性详细规划，应当按照《中华人民共和国城乡规划法》规定的审批程序报批。
主语或事项与履行记录
-/
def check_8bb9819fece5_52 : Rule :=
  ⟨"修改后的控制性详细规划，", .subject, "应当按照《中华人民共和国城乡规划法》规定的审批程序报批"⟩
theorem rule_8bb9819fece5_52 (e : Evidence) :
    review check_8bb9819fece5_52 e = .supports ↔ e.scope check_8bb9819fece5_52.lead = .yes ∧
      e.subject check_8bb9819fece5_52.lead = .yes ∧ frameMatches check_8bb9819fece5_52 e = .yes ∧ e.excepted = .no ∧
      found check_8bb9819fece5_52 e true = true ∧ found check_8bb9819fece5_52 e false = false :=
  support_iff check_8bb9819fece5_52 e
example : tests check_8bb9819fece5_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二条（节选）　同华侨、归侨有七年以上扶养关系的其他亲属，申请认定侨眷身份时仍保持扶养关系，且提供公证机构出具的扶养证明，应当认定其为侨眷身份。
主语或事项与履行记录
-/
def check_1d876f5b6e0a_2 : Rule :=
  ⟨"同华侨、归侨有七年以上扶养关系的其他亲属，申请认定侨眷身份时仍保持扶养关系，且提供公证机构出具的扶养证明，", .subject, "应当认定其为侨眷身份"⟩
theorem rule_1d876f5b6e0a_2 (e : Evidence) :
    review check_1d876f5b6e0a_2 e = .supports ↔ e.scope check_1d876f5b6e0a_2.lead = .yes ∧
      e.subject check_1d876f5b6e0a_2.lead = .yes ∧ frameMatches check_1d876f5b6e0a_2 e = .yes ∧ e.excepted = .no ∧
      found check_1d876f5b6e0a_2 e true = true ∧ found check_1d876f5b6e0a_2 e false = false :=
  support_iff check_1d876f5b6e0a_2 e
example : tests check_1d876f5b6e0a_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第十三条（节选）　地方各级人民政府和有关部门组织开展与残疾人权益有关的专项工作监督、检查和验收，应当有残疾人组织参加。
主语或事项与履行记录
-/
def check_1b7ae0a399a8_13 : Rule :=
  ⟨"地方各级人民政府和有关部门组织开展与残疾人权益有关的专项工作监督、检查和验收，", .subject, "应当有残疾人组织参加"⟩
theorem rule_1b7ae0a399a8_13 (e : Evidence) :
    review check_1b7ae0a399a8_13 e = .supports ↔ e.scope check_1b7ae0a399a8_13.lead = .yes ∧
      e.subject check_1b7ae0a399a8_13.lead = .yes ∧ frameMatches check_1b7ae0a399a8_13 e = .yes ∧ e.excepted = .no ∧
      found check_1b7ae0a399a8_13 e true = true ∧ found check_1b7ae0a399a8_13 e false = false :=
  support_iff check_1b7ae0a399a8_13 e
example : tests check_1b7ae0a399a8_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第三十四条（节选）　新闻媒体应当开辟专版、专栏和专题节目，宣传残疾人事业、残疾人自强模范和扶残助残先进事迹，免费刊播扶残助残公益广告。
主语或事项与履行记录
-/
def check_1b7ae0a399a8_34 : Rule :=
  ⟨"新闻媒体", .subject, "应当开辟专版、专栏和专题节目，宣传残疾人事业、残疾人自强模范和扶残助残先进事迹，免费刊播扶残助残公益广告"⟩
theorem rule_1b7ae0a399a8_34 (e : Evidence) :
    review check_1b7ae0a399a8_34 e = .supports ↔ e.scope check_1b7ae0a399a8_34.lead = .yes ∧
      e.subject check_1b7ae0a399a8_34.lead = .yes ∧ frameMatches check_1b7ae0a399a8_34 e = .yes ∧ e.excepted = .no ∧
      found check_1b7ae0a399a8_34 e true = true ∧ found check_1b7ae0a399a8_34 e false = false :=
  support_iff check_1b7ae0a399a8_34 e
example : tests check_1b7ae0a399a8_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十三条（节选）　县级以上地方人民政府及其渔业行政主管部门对其所辖渔业水域，应当统一规划，采取有效措施，保护和增殖渔业资源。
主语或事项与履行记录
-/
def check_8324ad2d5752_33 : Rule :=
  ⟨"县级以上地方人民政府及其渔业行政主管部门对其所辖渔业水域，", .subject, "应当统一规划，采取有效措施，保护和增殖渔业资源"⟩
theorem rule_8324ad2d5752_33 (e : Evidence) :
    review check_8324ad2d5752_33 e = .supports ↔ e.scope check_8324ad2d5752_33.lead = .yes ∧
      e.subject check_8324ad2d5752_33.lead = .yes ∧ frameMatches check_8324ad2d5752_33 e = .yes ∧ e.excepted = .no ∧
      found check_8324ad2d5752_33 e true = true ∧ found check_8324ad2d5752_33 e false = false :=
  support_iff check_8324ad2d5752_33 e
example : tests check_8324ad2d5752_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十四条（节选）　机动车进出或者穿越道路、进出停车场或者停车泊位，应当让正常行驶的车辆或者行人先行。
主语或事项与履行记录
-/
def check_cfc84faa2a5f_34 : Rule :=
  ⟨"机动车进出或者穿越道路、进出停车场或者停车泊位，", .subject, "应当让正常行驶的车辆或者行人先行"⟩
theorem rule_cfc84faa2a5f_34 (e : Evidence) :
    review check_cfc84faa2a5f_34 e = .supports ↔ e.scope check_cfc84faa2a5f_34.lead = .yes ∧
      e.subject check_cfc84faa2a5f_34.lead = .yes ∧ frameMatches check_cfc84faa2a5f_34 e = .yes ∧ e.excepted = .no ∧
      found check_cfc84faa2a5f_34 e true = true ∧ found check_cfc84faa2a5f_34 e false = false :=
  support_iff check_cfc84faa2a5f_34 e
example : tests check_cfc84faa2a5f_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第八条（节选）　举行集会、游行、示威的负责人必须持本人的居民身份证或者能证明身份的证件，在举行集会、游行、示威的五日前到主管机关递交申请书，并填写《集会游行示威申请登记表》，回答有关询问。
主语或事项与履行记录
-/
def check_1f0192212018_8 : Rule :=
  ⟨"举行集会、游行、示威的负责人", .subject, "必须持本人的居民身份证或者能证明身份的证件，在举行集会、游行、示威的五日前到主管机关递交申请书，并填写《集会游行示威申请登记表》，回答有关询问"⟩
theorem rule_1f0192212018_8 (e : Evidence) :
    review check_1f0192212018_8 e = .supports ↔ e.scope check_1f0192212018_8.lead = .yes ∧
      e.subject check_1f0192212018_8.lead = .yes ∧ frameMatches check_1f0192212018_8 e = .yes ∧ e.excepted = .no ∧
      found check_1f0192212018_8 e true = true ∧ found check_1f0192212018_8 e false = false :=
  support_iff check_1f0192212018_8 e
example : tests check_1f0192212018_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第十条（节选）　以国家机关、社会团体、企业事业单位的名义组织或者参加集会、游行、示威，申请书必须经本单位的法定代表人签字并加盖公章。
主语或事项与履行记录
-/
def check_1f0192212018_10 : Rule :=
  ⟨"以国家机关、社会团体、企业事业单位的名义组织或者参加集会、游行、示威，申请书", .subject, "必须经本单位的法定代表人签字并加盖公章"⟩
theorem rule_1f0192212018_10 (e : Evidence) :
    review check_1f0192212018_10 e = .supports ↔ e.scope check_1f0192212018_10.lead = .yes ∧
      e.subject check_1f0192212018_10.lead = .yes ∧ frameMatches check_1f0192212018_10 e = .yes ∧ e.excepted = .no ∧
      found check_1f0192212018_10 e true = true ∧ found check_1f0192212018_10 e false = false :=
  support_iff check_1f0192212018_10 e
example : tests check_1f0192212018_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第六条（节选）　少数民族人口千人以上的乡（镇）人民政府的组成人员中，应当注意选配少数民族成员。
主语或事项与履行记录
-/
def check_1c6b2fd5b196_6 : Rule :=
  ⟨"少数民族人口千人以上的乡（镇）人民政府的组成人员中，", .subject, "应当注意选配少数民族成员"⟩
theorem rule_1c6b2fd5b196_6 (e : Evidence) :
    review check_1c6b2fd5b196_6 e = .supports ↔ e.scope check_1c6b2fd5b196_6.lead = .yes ∧
      e.subject check_1c6b2fd5b196_6.lead = .yes ∧ frameMatches check_1c6b2fd5b196_6 e = .yes ∧ e.excepted = .no ∧
      found check_1c6b2fd5b196_6 e true = true ∧ found check_1c6b2fd5b196_6 e false = false :=
  support_iff check_1c6b2fd5b196_6 e
example : tests check_1c6b2fd5b196_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第五条（节选）　扫除文盲与普及初等义务教育应当统筹规划，同步实施。
主语或事项与履行记录
-/
def check_7db38cd1d778_5 : Rule :=
  ⟨"扫除文盲与普及初等义务教育", .subject, "应当统筹规划，同步实施"⟩
theorem rule_7db38cd1d778_5 (e : Evidence) :
    review check_7db38cd1d778_5 e = .supports ↔ e.scope check_7db38cd1d778_5.lead = .yes ∧
      e.subject check_7db38cd1d778_5.lead = .yes ∧ frameMatches check_7db38cd1d778_5 e = .yes ∧ e.excepted = .no ∧
      found check_7db38cd1d778_5 e true = true ∧ found check_7db38cd1d778_5 e false = false :=
  support_iff check_7db38cd1d778_5 e
example : tests check_7db38cd1d778_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第六条（节选）　《中华人民共和国招标投标法》第三条规定范围内的工程建设项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，必须进行招标。
主语或事项与履行记录
-/
def check_e6718b0a6d5c_6 : Rule :=
  ⟨"《中华人民共和国招标投标法》第三条规定范围内的工程建设项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，", .subject, "必须进行招标"⟩
theorem rule_e6718b0a6d5c_6 (e : Evidence) :
    review check_e6718b0a6d5c_6 e = .supports ↔ e.scope check_e6718b0a6d5c_6.lead = .yes ∧
      e.subject check_e6718b0a6d5c_6.lead = .yes ∧ frameMatches check_e6718b0a6d5c_6 e = .yes ∧ e.excepted = .no ∧
      found check_e6718b0a6d5c_6 e true = true ∧ found check_e6718b0a6d5c_6 e false = false :=
  support_iff check_e6718b0a6d5c_6 e
example : tests check_e6718b0a6d5c_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十七条（节选）　抚恤优待对象的定期抚恤金或者定期补助金标准应当随着经济发展和人民生活水平的提高作相应调整。
主语或事项与履行记录
-/
def check_e28281b09d7b_27 : Rule :=
  ⟨"抚恤优待对象的定期抚恤金或者定期补助金标准", .subject, "应当随着经济发展和人民生活水平的提高作相应调整"⟩
theorem rule_e28281b09d7b_27 (e : Evidence) :
    review check_e28281b09d7b_27 e = .supports ↔ e.scope check_e28281b09d7b_27.lead = .yes ∧
      e.subject check_e28281b09d7b_27.lead = .yes ∧ frameMatches check_e28281b09d7b_27 e = .yes ∧ e.excepted = .no ∧
      found check_e28281b09d7b_27 e true = true ∧ found check_e28281b09d7b_27 e false = false :=
  support_iff check_e28281b09d7b_27 e
example : tests check_e28281b09d7b_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第二十六条（节选）　反映大陆和台湾之间政治、经济、文化等方面交流交往，体现两岸同胞同宗同源关系，并具有历史、艺术、科学价值的实物和重要史迹，应当列为涉台文物予以保护。
主语或事项与履行记录
-/
def check_a0463a945a8f_26 : Rule :=
  ⟨"反映大陆和台湾之间政治、经济、文化等方面交流交往，体现两岸同胞同宗同源关系，并具有历史、艺术、科学价值的实物和重要史迹，", .subject, "应当列为涉台文物予以保护"⟩
theorem rule_a0463a945a8f_26 (e : Evidence) :
    review check_a0463a945a8f_26 e = .supports ↔ e.scope check_a0463a945a8f_26.lead = .yes ∧
      e.subject check_a0463a945a8f_26.lead = .yes ∧ frameMatches check_a0463a945a8f_26 e = .yes ∧ e.excepted = .no ∧
      found check_a0463a945a8f_26 e true = true ∧ found check_a0463a945a8f_26 e false = false :=
  support_iff check_a0463a945a8f_26 e
example : tests check_a0463a945a8f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第三十五条（节选）　景区应当在醒目位置公示门票价格、另行收费项目的价格及团体收费价格。
主语或事项与履行记录
-/
def check_50df47bf24e8_35 : Rule :=
  ⟨"景区", .subject, "应当在醒目位置公示门票价格、另行收费项目的价格及团体收费价格"⟩
theorem rule_50df47bf24e8_35 (e : Evidence) :
    review check_50df47bf24e8_35 e = .supports ↔ e.scope check_50df47bf24e8_35.lead = .yes ∧
      e.subject check_50df47bf24e8_35.lead = .yes ∧ frameMatches check_50df47bf24e8_35 e = .yes ∧ e.excepted = .no ∧
      found check_50df47bf24e8_35 e true = true ∧ found check_50df47bf24e8_35 e false = false :=
  support_iff check_50df47bf24e8_35 e
example : tests check_50df47bf24e8_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第二十一条（节选）　对无民事行为能力人或者限制民事行为能力人，监护人以及乡（镇）人民政府、村（居）民委员会应当加强监管，防止其进入林区用火、玩火。
主语或事项与履行记录
-/
def check_7241dc953955_21 : Rule :=
  ⟨"对无民事行为能力人或者限制民事行为能力人，监护人以及乡（镇）人民政府、村（居）民委员会", .subject, "应当加强监管，防止其进入林区用火、玩火"⟩
theorem rule_7241dc953955_21 (e : Evidence) :
    review check_7241dc953955_21 e = .supports ↔ e.scope check_7241dc953955_21.lead = .yes ∧
      e.subject check_7241dc953955_21.lead = .yes ∧ frameMatches check_7241dc953955_21 e = .yes ∧ e.excepted = .no ∧
      found check_7241dc953955_21 e true = true ∧ found check_7241dc953955_21 e false = false :=
  support_iff check_7241dc953955_21 e
example : tests check_7241dc953955_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第四十三条（节选）　武夷山国家公园所在地设区的市、县（市、区）人民政府应当会同国家公园管理机构，挖掘利用国家公园文化资源，探索文化资源价值实现路径，发展文化创意产业，支持建设朱子理学、建本、茶等特色文化博物馆，通过多种方式宣传展示国家公园的人文景观和文化资源，推动优秀传统文化创造性转化、创新性发展。
主语或事项与履行记录
-/
def check_3111ea86d4ef_43 : Rule :=
  ⟨"武夷山国家公园所在地设区的市、县（市、区）人民政府", .subject, "应当会同国家公园管理机构，挖掘利用国家公园文化资源，探索文化资源价值实现路径，发展文化创意产业，支持建设朱子理学、建本、茶等特色文化博物馆，通过多种方式宣传展示国家公园的人文景观和文化资源，推动优秀传统文化创造性转化、创新性发展"⟩
theorem rule_3111ea86d4ef_43 (e : Evidence) :
    review check_3111ea86d4ef_43 e = .supports ↔ e.scope check_3111ea86d4ef_43.lead = .yes ∧
      e.subject check_3111ea86d4ef_43.lead = .yes ∧ frameMatches check_3111ea86d4ef_43 e = .yes ∧ e.excepted = .no ∧
      found check_3111ea86d4ef_43 e true = true ∧ found check_3111ea86d4ef_43 e false = false :=
  support_iff check_3111ea86d4ef_43 e
set_option maxRecDepth 4096 in
example : tests check_3111ea86d4ef_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第三十八条（节选）　水土保持跟踪检查情况，应当向被检查单位或者个人反馈。
主语或事项与履行记录
-/
def check_2b2492101078_38 : Rule :=
  ⟨"水土保持跟踪检查情况，", .subject, "应当向被检查单位或者个人反馈"⟩
theorem rule_2b2492101078_38 (e : Evidence) :
    review check_2b2492101078_38 e = .supports ↔ e.scope check_2b2492101078_38.lead = .yes ∧
      e.subject check_2b2492101078_38.lead = .yes ∧ frameMatches check_2b2492101078_38 e = .yes ∧ e.excepted = .no ∧
      found check_2b2492101078_38 e true = true ∧ found check_2b2492101078_38 e false = false :=
  support_iff check_2b2492101078_38 e
example : tests check_2b2492101078_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第三十八条（节选）　本省地方性中小学教学地图，应当由省人民政府教育行政部门会同同级人民政府测绘地理信息主管部门组织审定。
主语或事项与履行记录
-/
def check_5ca802163610_38 : Rule :=
  ⟨"本省地方性中小学教学地图，", .subject, "应当由省人民政府教育行政部门会同同级人民政府测绘地理信息主管部门组织审定"⟩
theorem rule_5ca802163610_38 (e : Evidence) :
    review check_5ca802163610_38 e = .supports ↔ e.scope check_5ca802163610_38.lead = .yes ∧
      e.subject check_5ca802163610_38.lead = .yes ∧ frameMatches check_5ca802163610_38 e = .yes ∧ e.excepted = .no ∧
      found check_5ca802163610_38 e true = true ∧ found check_5ca802163610_38 e false = false :=
  support_iff check_5ca802163610_38 e
example : tests check_5ca802163610_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第十条（节选）　编制海岸带保护与利用规划应当按照海岸带的自然属性，保持湿地、江河入海口、半封闭海湾、沙滩及其他滨海独立生境单元的完整性，并根据经济社会发展的需要，统筹兼顾，合理布局，达到生态效益、经济效益和社会效益的统一。
主语或事项与履行记录
-/
def check_f2574a4b8563_10 : Rule :=
  ⟨"编制海岸带保护与利用规划", .subject, "应当按照海岸带的自然属性，保持湿地、江河入海口、半封闭海湾、沙滩及其他滨海独立生境单元的完整性，并根据经济社会发展的需要，统筹兼顾，合理布局，达到生态效益、经济效益和社会效益的统一"⟩
theorem rule_f2574a4b8563_10 (e : Evidence) :
    review check_f2574a4b8563_10 e = .supports ↔ e.scope check_f2574a4b8563_10.lead = .yes ∧
      e.subject check_f2574a4b8563_10.lead = .yes ∧ frameMatches check_f2574a4b8563_10 e = .yes ∧ e.excepted = .no ∧
      found check_f2574a4b8563_10 e true = true ∧ found check_f2574a4b8563_10 e false = false :=
  support_iff check_f2574a4b8563_10 e
example : tests check_f2574a4b8563_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第十六条（节选）　开挖、疏浚航道应当避开赤潮多发期。
主语或事项与履行记录
-/
def check_827a225daf50_16 : Rule :=
  ⟨"开挖、疏浚航道", .subject, "应当避开赤潮多发期"⟩
theorem rule_827a225daf50_16 (e : Evidence) :
    review check_827a225daf50_16 e = .supports ↔ e.scope check_827a225daf50_16.lead = .yes ∧
      e.subject check_827a225daf50_16.lead = .yes ∧ frameMatches check_827a225daf50_16 e = .yes ∧ e.excepted = .no ∧
      found check_827a225daf50_16 e true = true ∧ found check_827a225daf50_16 e false = false :=
  support_iff check_827a225daf50_16 e
example : tests check_827a225daf50_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第十七条（节选）　生态公益林应当逐步调整林分树种结构，采取天然更新和人工培植相结合的方式开展生态修复，形成多树种、多层次、多功能的混交复层林。
主语或事项与履行记录
-/
def check_f4396bc09c9d_17 : Rule :=
  ⟨"生态公益林", .subject, "应当逐步调整林分树种结构，采取天然更新和人工培植相结合的方式开展生态修复，形成多树种、多层次、多功能的混交复层林"⟩
theorem rule_f4396bc09c9d_17 (e : Evidence) :
    review check_f4396bc09c9d_17 e = .supports ↔ e.scope check_f4396bc09c9d_17.lead = .yes ∧
      e.subject check_f4396bc09c9d_17.lead = .yes ∧ frameMatches check_f4396bc09c9d_17 e = .yes ∧ e.excepted = .no ∧
      found check_f4396bc09c9d_17 e true = true ∧ found check_f4396bc09c9d_17 e false = false :=
  support_iff check_f4396bc09c9d_17 e
example : tests check_f4396bc09c9d_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第五十三条（节选）　县级以上地方人民政府及其有关部门对列入重点投资领域的生态文明建设项目，应当按照国家产业政策要求在项目布点、土地利用等方面给予重点支持。
主语或事项与履行记录
-/
def check_a6d04900bfbf_53 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门对列入重点投资领域的生态文明建设项目，", .subject, "应当按照国家产业政策要求在项目布点、土地利用等方面给予重点支持"⟩
theorem rule_a6d04900bfbf_53 (e : Evidence) :
    review check_a6d04900bfbf_53 e = .supports ↔ e.scope check_a6d04900bfbf_53.lead = .yes ∧
      e.subject check_a6d04900bfbf_53.lead = .yes ∧ frameMatches check_a6d04900bfbf_53 e = .yes ∧ e.excepted = .no ∧
      found check_a6d04900bfbf_53 e true = true ∧ found check_a6d04900bfbf_53 e false = false :=
  support_iff check_a6d04900bfbf_53 e
example : tests check_a6d04900bfbf_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第三条（节选）　开展科普，应当以人民为中心，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，培育和弘扬创新文化，推动形成崇尚科学、追求创新的风尚，服务高质量发展，为建设科技强国奠定坚实基础。
主语或事项与履行记录
-/
def check_d253e906b541_3 : Rule :=
  ⟨"开展科普，", .subject, "应当以人民为中心，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，培育和弘扬创新文化，推动形成崇尚科学、追求创新的风尚，服务高质量发展，为建设科技强国奠定坚实基础"⟩
theorem rule_d253e906b541_3 (e : Evidence) :
    review check_d253e906b541_3 e = .supports ↔ e.scope check_d253e906b541_3.lead = .yes ∧
      e.subject check_d253e906b541_3.lead = .yes ∧ frameMatches check_d253e906b541_3 e = .yes ∧ e.excepted = .no ∧
      found check_d253e906b541_3 e true = true ∧ found check_d253e906b541_3 e false = false :=
  support_iff check_d253e906b541_3 e
example : tests check_d253e906b541_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第三条（节选）　粮食安全工作应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，实施国家粮食安全战略，坚持藏粮于地、藏粮于技，确保粮食生产稳定发展、粮食市场供求基本平衡、粮食市场价格基本平稳、粮食质量符合法定标准，不断满足人民群众和社会生产对粮食的需求。
主语或事项与履行记录
-/
def check_3eec6a90b5bc_3 : Rule :=
  ⟨"粮食安全工作", .subject, "应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，实施国家粮食安全战略，坚持藏粮于地、藏粮于技，确保粮食生产稳定发展、粮食市场供求基本平衡、粮食市场价格基本平稳、粮食质量符合法定标准，不断满足人民群众和社会生产对粮食的需求"⟩
theorem rule_3eec6a90b5bc_3 (e : Evidence) :
    review check_3eec6a90b5bc_3 e = .supports ↔ e.scope check_3eec6a90b5bc_3.lead = .yes ∧
      e.subject check_3eec6a90b5bc_3.lead = .yes ∧ frameMatches check_3eec6a90b5bc_3 e = .yes ∧ e.excepted = .no ∧
      found check_3eec6a90b5bc_3 e true = true ∧ found check_3eec6a90b5bc_3 e false = false :=
  support_iff check_3eec6a90b5bc_3 e
set_option maxRecDepth 4096 in
example : tests check_3eec6a90b5bc_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第四条（节选）　保障粮食安全应当树立和践行大食物观，充分发挥福建山海资源优势，因地制宜发展特色农业，统筹用好耕地、海洋、森林、河湖等，全方位、多途径开发食物资源，构建多元化食物供给体系。
主语或事项与履行记录
-/
def check_3eec6a90b5bc_4 : Rule :=
  ⟨"保障粮食安全", .subject, "应当树立和践行大食物观，充分发挥福建山海资源优势，因地制宜发展特色农业，统筹用好耕地、海洋、森林、河湖等，全方位、多途径开发食物资源，构建多元化食物供给体系"⟩
theorem rule_3eec6a90b5bc_4 (e : Evidence) :
    review check_3eec6a90b5bc_4 e = .supports ↔ e.scope check_3eec6a90b5bc_4.lead = .yes ∧
      e.subject check_3eec6a90b5bc_4.lead = .yes ∧ frameMatches check_3eec6a90b5bc_4 e = .yes ∧ e.excepted = .no ∧
      found check_3eec6a90b5bc_4 e true = true ∧ found check_3eec6a90b5bc_4 e false = false :=
  support_iff check_3eec6a90b5bc_4 e
example : tests check_3eec6a90b5bc_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五条（节选）　全社会应当重视、珍惜老年人的知识、技能、经验和优良品德，为老年人参与经济、政治、社会活动创造条件，发挥老年人专长和作用。
主语或事项与履行记录
-/
def check_852b3b54a213_5 : Rule :=
  ⟨"全社会", .subject, "应当重视、珍惜老年人的知识、技能、经验和优良品德，为老年人参与经济、政治、社会活动创造条件，发挥老年人专长和作用"⟩
theorem rule_852b3b54a213_5 (e : Evidence) :
    review check_852b3b54a213_5 e = .supports ↔ e.scope check_852b3b54a213_5.lead = .yes ∧
      e.subject check_852b3b54a213_5.lead = .yes ∧ frameMatches check_852b3b54a213_5 e = .yes ∧ e.excepted = .no ∧
      found check_852b3b54a213_5 e true = true ∧ found check_852b3b54a213_5 e false = false :=
  support_iff check_852b3b54a213_5 e
example : tests check_852b3b54a213_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十五条（节选）　县（市、区）以及乡（镇）人民政府和街道办事处应当根据本行政区域内老年人口的分布状况，按照方便老年人的原则，合理设置文化活动室等场所。
主语或事项与履行记录
-/
def check_852b3b54a213_65 : Rule :=
  ⟨"县（市、区）以及乡（镇）人民政府和街道办事处", .subject, "应当根据本行政区域内老年人口的分布状况，按照方便老年人的原则，合理设置文化活动室等场所"⟩
theorem rule_852b3b54a213_65 (e : Evidence) :
    review check_852b3b54a213_65 e = .supports ↔ e.scope check_852b3b54a213_65.lead = .yes ∧
      e.subject check_852b3b54a213_65.lead = .yes ∧ frameMatches check_852b3b54a213_65 e = .yes ∧ e.excepted = .no ∧
      found check_852b3b54a213_65 e true = true ∧ found check_852b3b54a213_65 e false = false :=
  support_iff check_852b3b54a213_65 e
example : tests check_852b3b54a213_65 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第十九条（节选）　在内河通航水域采挖砂石，应当符合河道采砂规划，并经河道主管部门依法批准，按照批准的时间、范围、数量、采挖深度、作业方式、作业规程开采。
主语或事项与履行记录
-/
def check_8279be21f511_19 : Rule :=
  ⟨"在内河通航水域采挖砂石，", .subject, "应当符合河道采砂规划，并经河道主管部门依法批准，按照批准的时间、范围、数量、采挖深度、作业方式、作业规程开采"⟩
theorem rule_8279be21f511_19 (e : Evidence) :
    review check_8279be21f511_19 e = .supports ↔ e.scope check_8279be21f511_19.lead = .yes ∧
      e.subject check_8279be21f511_19.lead = .yes ∧ frameMatches check_8279be21f511_19 e = .yes ∧ e.excepted = .no ∧
      found check_8279be21f511_19 e true = true ∧ found check_8279be21f511_19 e false = false :=
  support_iff check_8279be21f511_19 e
example : tests check_8279be21f511_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第二十条（节选）　收费单位收费时应当开具规定的收费票据。
办理场合与履行记录
-/
def check_f3d71c1a3787_20 : Rule :=
  ⟨"收费单位收费时", .event, "应当开具规定的收费票据"⟩
theorem rule_f3d71c1a3787_20 (e : Evidence) :
    review check_f3d71c1a3787_20 e = .supports ↔ e.scope check_f3d71c1a3787_20.lead = .yes ∧
      e.subject check_f3d71c1a3787_20.lead = .yes ∧ frameMatches check_f3d71c1a3787_20 e = .yes ∧ e.excepted = .no ∧
      found check_f3d71c1a3787_20 e true = true ∧ found check_f3d71c1a3787_20 e false = false :=
  support_iff check_f3d71c1a3787_20 e
example : tests check_f3d71c1a3787_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第二十九条（节选）　机场客运站、铁路客运站、道路旅客运输站（场）、客运码头等单位，应当划定出租汽车行驶路线和专用候车区域，向出租汽车开放运营。
主语或事项与履行记录
-/
def check_5a4237eca946_29 : Rule :=
  ⟨"机场客运站、铁路客运站、道路旅客运输站（场）、客运码头等单位，", .subject, "应当划定出租汽车行驶路线和专用候车区域，向出租汽车开放运营"⟩
theorem rule_5a4237eca946_29 (e : Evidence) :
    review check_5a4237eca946_29 e = .supports ↔ e.scope check_5a4237eca946_29.lead = .yes ∧
      e.subject check_5a4237eca946_29.lead = .yes ∧ frameMatches check_5a4237eca946_29 e = .yes ∧ e.excepted = .no ∧
      found check_5a4237eca946_29 e true = true ∧ found check_5a4237eca946_29 e false = false :=
  support_iff check_5a4237eca946_29 e
example : tests check_5a4237eca946_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十八条（节选）　闽江、九龙江流域中下游地区设区的市、县（市、区）人民政府应当在项目、资金、人才、管理等方面加强对流域源头和上游地区实施生态系统修复和其他生态环境保护措施的支持，提升流域源头和上游地区实施生态系统修复和其他相关生态环境保护措施的能力。
主语或事项与履行记录
-/
def check_c69bb6a47609_38 : Rule :=
  ⟨"闽江、九龙江流域中下游地区设区的市、县（市、区）人民政府", .subject, "应当在项目、资金、人才、管理等方面加强对流域源头和上游地区实施生态系统修复和其他生态环境保护措施的支持，提升流域源头和上游地区实施生态系统修复和其他相关生态环境保护措施的能力"⟩
theorem rule_c69bb6a47609_38 (e : Evidence) :
    review check_c69bb6a47609_38 e = .supports ↔ e.scope check_c69bb6a47609_38.lead = .yes ∧
      e.subject check_c69bb6a47609_38.lead = .yes ∧ frameMatches check_c69bb6a47609_38 e = .yes ∧ e.excepted = .no ∧
      found check_c69bb6a47609_38 e true = true ∧ found check_c69bb6a47609_38 e false = false :=
  support_iff check_c69bb6a47609_38 e
example : tests check_c69bb6a47609_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十九条（节选）　乡镇人民政府（街道办事处）应当根据上级人民政府及其防汛指挥机构的统一部署，做好本行政区域的防汛抗洪工作。
主语或事项与履行记录
-/
def check_f0948cd3f72e_29 : Rule :=
  ⟨"乡镇人民政府（街道办事处）", .subject, "应当根据上级人民政府及其防汛指挥机构的统一部署，做好本行政区域的防汛抗洪工作"⟩
theorem rule_f0948cd3f72e_29 (e : Evidence) :
    review check_f0948cd3f72e_29 e = .supports ↔ e.scope check_f0948cd3f72e_29.lead = .yes ∧
      e.subject check_f0948cd3f72e_29.lead = .yes ∧ frameMatches check_f0948cd3f72e_29 e = .yes ∧ e.excepted = .no ∧
      found check_f0948cd3f72e_29 e true = true ∧ found check_f0948cd3f72e_29 e false = false :=
  support_iff check_f0948cd3f72e_29 e
example : tests check_f0948cd3f72e_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第四十九条（节选）　人民法院、劳动人事争议仲裁机构、工会、调解组织等，应当依法、及时、妥善处理劳动争议纠纷，推动构建和谐劳动关系，保护劳动者合法权益。
主语或事项与履行记录
-/
def check_b5b6bf305be7_49 : Rule :=
  ⟨"人民法院、劳动人事争议仲裁机构、工会、调解组织等，", .subject, "应当依法、及时、妥善处理劳动争议纠纷，推动构建和谐劳动关系，保护劳动者合法权益"⟩
theorem rule_b5b6bf305be7_49 (e : Evidence) :
    review check_b5b6bf305be7_49 e = .supports ↔ e.scope check_b5b6bf305be7_49.lead = .yes ∧
      e.subject check_b5b6bf305be7_49.lead = .yes ∧ frameMatches check_b5b6bf305be7_49 e = .yes ∧ e.excepted = .no ∧
      found check_b5b6bf305be7_49 e true = true ∧ found check_b5b6bf305be7_49 e false = false :=
  support_iff check_b5b6bf305be7_49 e
example : tests check_b5b6bf305be7_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
