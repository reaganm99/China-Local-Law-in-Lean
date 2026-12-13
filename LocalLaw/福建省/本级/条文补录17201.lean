import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第五条（节选）　执法检查监督应当有计划、有重点地进行，在广泛征求各方面意见基础上，编制年度执法检查监督计划，经省人大常委会主任会议同意，印发省人大常委会会议。
明确要求的主语或事项与履行记录
-/
def check_7567bd1001b7_5 : Rule :=
  ⟨"执法检查监督", .subject, "应当有计划、有重点地进行，在广泛征求各方面意见基础上，编制年度执法检查监督计划，经省人大常委会主任会议同意，印发省人大常委会会议"⟩
theorem rule_7567bd1001b7_5 (e : Evidence) :
    review check_7567bd1001b7_5 e = .supports ↔ e.scope check_7567bd1001b7_5.lead = .yes ∧
      e.subject check_7567bd1001b7_5.lead = .yes ∧ frameMatches check_7567bd1001b7_5 e = .yes ∧ e.excepted = .no ∧
      found check_7567bd1001b7_5 e true = true ∧ found check_7567bd1001b7_5 e false = false :=
  support_iff check_7567bd1001b7_5 e
example : tests check_7567bd1001b7_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十四条（节选）　因见义勇为负伤的人员在救治期间的医疗费用，医疗机构应当予以适当减免。
明确要求的主语或事项与履行记录
-/
def check_0f8ef197873c_14 : Rule :=
  ⟨"因见义勇为负伤的人员在救治期间的医疗费用，医疗机构", .subject, "应当予以适当减免"⟩
theorem rule_0f8ef197873c_14 (e : Evidence) :
    review check_0f8ef197873c_14 e = .supports ↔ e.scope check_0f8ef197873c_14.lead = .yes ∧
      e.subject check_0f8ef197873c_14.lead = .yes ∧ frameMatches check_0f8ef197873c_14 e = .yes ∧ e.excepted = .no ∧
      found check_0f8ef197873c_14 e true = true ∧ found check_0f8ef197873c_14 e false = false :=
  support_iff check_0f8ef197873c_14 e
example : tests check_0f8ef197873c_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第四条（节选）　矿山建设工程必须有保障安全生产、防止事故和防止尘毒等危害的安全设施。
明确要求的主语或事项与履行记录
-/
def check_536d3066d874_4 : Rule :=
  ⟨"矿山建设工程", .subject, "必须有保障安全生产、防止事故和防止尘毒等危害的安全设施"⟩
theorem rule_536d3066d874_4 (e : Evidence) :
    review check_536d3066d874_4 e = .supports ↔ e.scope check_536d3066d874_4.lead = .yes ∧
      e.subject check_536d3066d874_4.lead = .yes ∧ frameMatches check_536d3066d874_4 e = .yes ∧ e.excepted = .no ∧
      found check_536d3066d874_4 e true = true ∧ found check_536d3066d874_4 e false = false :=
  support_iff check_536d3066d874_4 e
example : tests check_536d3066d874_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第五十条（节选）　当地人民政府应当及时组织、协调道路交通事故处理，直至启动应急救援预案。
明确要求的主语或事项与履行记录
-/
def check_cfc84faa2a5f_50 : Rule :=
  ⟨"当地人民政府", .subject, "应当及时组织、协调道路交通事故处理，直至启动应急救援预案"⟩
theorem rule_cfc84faa2a5f_50 (e : Evidence) :
    review check_cfc84faa2a5f_50 e = .supports ↔ e.scope check_cfc84faa2a5f_50.lead = .yes ∧
      e.subject check_cfc84faa2a5f_50.lead = .yes ∧ frameMatches check_cfc84faa2a5f_50 e = .yes ∧ e.excepted = .no ∧
      found check_cfc84faa2a5f_50 e true = true ∧ found check_cfc84faa2a5f_50 e false = false :=
  support_iff check_cfc84faa2a5f_50 e
example : tests check_cfc84faa2a5f_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十一条（节选）　宠物饲养者应当在所在地县级人民政府野生动物保护主管部门的指导下，及时妥善处置野生动物。
明确要求的主语或事项与履行记录
-/
def check_428e7be28098_21 : Rule :=
  ⟨"宠物饲养者", .subject, "应当在所在地县级人民政府野生动物保护主管部门的指导下，及时妥善处置野生动物"⟩
theorem rule_428e7be28098_21 (e : Evidence) :
    review check_428e7be28098_21 e = .supports ↔ e.scope check_428e7be28098_21.lead = .yes ∧
      e.subject check_428e7be28098_21.lead = .yes ∧ frameMatches check_428e7be28098_21 e = .yes ∧ e.excepted = .no ∧
      found check_428e7be28098_21 e true = true ∧ found check_428e7be28098_21 e false = false :=
  support_iff check_428e7be28098_21 e
example : tests check_428e7be28098_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十五条（节选）　设区的市、县（市、区）人民政府应当结合旧村整治、新村建设、农村危房改造、洪涝和地质灾害工程治理、避险搬迁等工作，因地制宜采取分类处置措施，及时消除自建房安全隐患。
明确要求的主语或事项与履行记录
-/
def check_acc8978a5a84_55 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .subject, "应当结合旧村整治、新村建设、农村危房改造、洪涝和地质灾害工程治理、避险搬迁等工作，因地制宜采取分类处置措施，及时消除自建房安全隐患"⟩
theorem rule_acc8978a5a84_55 (e : Evidence) :
    review check_acc8978a5a84_55 e = .supports ↔ e.scope check_acc8978a5a84_55.lead = .yes ∧
      e.subject check_acc8978a5a84_55.lead = .yes ∧ frameMatches check_acc8978a5a84_55 e = .yes ∧ e.excepted = .no ∧
      found check_acc8978a5a84_55 e true = true ∧ found check_acc8978a5a84_55 e false = false :=
  support_iff check_acc8978a5a84_55 e
example : tests check_acc8978a5a84_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第二十五条（节选）　县级以上地方人民政府交通运输主管部门、公安机关、机动车安全技术检验机构等单位在受理机动车相关业务时，发现货物运输车辆存在超限信息且未接受处理的，应当告知当事人及时到交通运输综合执法机构接受处理。
明确要求的前件与履行记录
-/
def check_a068e8f87dec_25 : Rule :=
  ⟨"县级以上地方人民政府交通运输主管部门、公安机关、机动车安全技术检验机构等单位在受理机动车相关业务时，发现货物运输车辆存在超限信息且未接受处理的，", .condition, "应当告知当事人及时到交通运输综合执法机构接受处理"⟩
theorem rule_a068e8f87dec_25 (e : Evidence) :
    review check_a068e8f87dec_25 e = .supports ↔ e.scope check_a068e8f87dec_25.lead = .yes ∧
      e.subject check_a068e8f87dec_25.lead = .yes ∧ frameMatches check_a068e8f87dec_25 e = .yes ∧ e.excepted = .no ∧
      found check_a068e8f87dec_25 e true = true ∧ found check_a068e8f87dec_25 e false = false :=
  support_iff check_a068e8f87dec_25 e
example : tests check_a068e8f87dec_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第三十三条（节选）　基础测绘成果和国家投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，应当无偿提供。
明确要求的前件与履行记录
-/
def check_5ca802163610_33 : Rule :=
  ⟨"基础测绘成果和国家投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，", .condition, "应当无偿提供"⟩
theorem rule_5ca802163610_33 (e : Evidence) :
    review check_5ca802163610_33 e = .supports ↔ e.scope check_5ca802163610_33.lead = .yes ∧
      e.subject check_5ca802163610_33.lead = .yes ∧ frameMatches check_5ca802163610_33 e = .yes ∧ e.excepted = .no ∧
      found check_5ca802163610_33 e true = true ∧ found check_5ca802163610_33 e false = false :=
  support_iff check_5ca802163610_33 e
example : tests check_5ca802163610_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十四条（节选）　船舶及有关作业活动向海洋排放污染物、废气或者其它有毒有害物质，必须符合国家和地方规定的排放标准。
明确要求的主语或事项与履行记录
-/
def check_827a225daf50_24 : Rule :=
  ⟨"船舶及有关作业活动向海洋排放污染物、废气或者其它有毒有害物质，", .subject, "必须符合国家和地方规定的排放标准"⟩
theorem rule_827a225daf50_24 (e : Evidence) :
    review check_827a225daf50_24 e = .supports ↔ e.scope check_827a225daf50_24.lead = .yes ∧
      e.subject check_827a225daf50_24.lead = .yes ∧ frameMatches check_827a225daf50_24 e = .yes ∧ e.excepted = .no ∧
      found check_827a225daf50_24 e true = true ∧ found check_827a225daf50_24 e false = false :=
  support_iff check_827a225daf50_24 e
example : tests check_827a225daf50_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第九条（节选）　屠宰多种牲畜的，应当分别有独立的待宰间、屠宰间、急宰间；
明确要求的前件与履行记录
-/
def check_f61940fa982d_9 : Rule :=
  ⟨"屠宰多种牲畜的，", .condition, "应当分别有独立的待宰间、屠宰间、急宰间"⟩
theorem rule_f61940fa982d_9 (e : Evidence) :
    review check_f61940fa982d_9 e = .supports ↔ e.scope check_f61940fa982d_9.lead = .yes ∧
      e.subject check_f61940fa982d_9.lead = .yes ∧ frameMatches check_f61940fa982d_9 e = .yes ∧ e.excepted = .no ∧
      found check_f61940fa982d_9 e true = true ∧ found check_f61940fa982d_9 e false = false :=
  support_iff check_f61940fa982d_9 e
example : tests check_f61940fa982d_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第二十二条（节选）　实行牲畜屠宰、牲畜产品加工一体化经营的牲畜定点屠宰厂（场），屠宰车间与加工车间应当独立设置。
明确要求的主语或事项与履行记录
-/
def check_f61940fa982d_22 : Rule :=
  ⟨"实行牲畜屠宰、牲畜产品加工一体化经营的牲畜定点屠宰厂（场），屠宰车间与加工车间", .subject, "应当独立设置"⟩
theorem rule_f61940fa982d_22 (e : Evidence) :
    review check_f61940fa982d_22 e = .supports ↔ e.scope check_f61940fa982d_22.lead = .yes ∧
      e.subject check_f61940fa982d_22.lead = .yes ∧ frameMatches check_f61940fa982d_22 e = .yes ∧ e.excepted = .no ∧
      found check_f61940fa982d_22 e true = true ∧ found check_f61940fa982d_22 e false = false :=
  support_iff check_f61940fa982d_22 e
example : tests check_f61940fa982d_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第四十八条（节选）　对在贮存、食用等方面有特殊要求的食品，还应当在显著位置予以说明和提示。
明确要求的主语或事项与履行记录
-/
def check_13c31f72871c_48 : Rule :=
  ⟨"对在贮存、食用等方面有特殊要求的食品，还", .subject, "应当在显著位置予以说明和提示"⟩
theorem rule_13c31f72871c_48 (e : Evidence) :
    review check_13c31f72871c_48 e = .supports ↔ e.scope check_13c31f72871c_48.lead = .yes ∧
      e.subject check_13c31f72871c_48.lead = .yes ∧ frameMatches check_13c31f72871c_48 e = .yes ∧ e.excepted = .no ∧
      found check_13c31f72871c_48 e true = true ∧ found check_13c31f72871c_48 e false = false :=
  support_iff check_13c31f72871c_48 e
example : tests check_13c31f72871c_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
