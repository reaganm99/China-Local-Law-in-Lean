import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十六条（节选）　在东江湖行驶的以汽油、柴油为燃料的船舶应当限期改用电力、液化气等清洁能源。
主语或事项与履行记录
-/
def check_1194d1dd4b28_16 : Rule :=
  ⟨"在东江湖行驶的以汽油、柴油为燃料的船舶", .subject, "应当限期改用电力、液化气等清洁能源"⟩
theorem rule_1194d1dd4b28_16 (e : Evidence) :
    review check_1194d1dd4b28_16 e = .supports ↔ e.scope check_1194d1dd4b28_16.lead = .yes ∧
      e.subject check_1194d1dd4b28_16.lead = .yes ∧ frameMatches check_1194d1dd4b28_16 e = .yes ∧ e.excepted = .no ∧
      found check_1194d1dd4b28_16 e true = true ∧ found check_1194d1dd4b28_16 e false = false :=
  support_iff check_1194d1dd4b28_16 e
example : tests check_1194d1dd4b28_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第十条（节选）　制定、调整关系国计民生的公用事业、公益性服务以及自然垄断经营的商品和服务的政府指导价、政府定价，应当按照国家和省人民政府规定的适用范围实行定价听证。
主语或事项与履行记录
-/
def check_44b241a4025d_10 : Rule :=
  ⟨"制定、调整关系国计民生的公用事业、公益性服务以及自然垄断经营的商品和服务的政府指导价、政府定价，", .subject, "应当按照国家和省人民政府规定的适用范围实行定价听证"⟩
theorem rule_44b241a4025d_10 (e : Evidence) :
    review check_44b241a4025d_10 e = .supports ↔ e.scope check_44b241a4025d_10.lead = .yes ∧
      e.subject check_44b241a4025d_10.lead = .yes ∧ frameMatches check_44b241a4025d_10 e = .yes ∧ e.excepted = .no ∧
      found check_44b241a4025d_10 e true = true ∧ found check_44b241a4025d_10 e false = false :=
  support_iff check_44b241a4025d_10 e
example : tests check_44b241a4025d_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四条（节选）　职工方或者企业方按照本条例规定的程序提出工资集体协商要约的，要约相对方应当开展工资集体协商。
前件与履行记录
-/
def check_89b834292f78_4 : Rule :=
  ⟨"职工方或者企业方按照本条例规定的程序提出工资集体协商要约的，要约相对方", .condition, "应当开展工资集体协商"⟩
theorem rule_89b834292f78_4 (e : Evidence) :
    review check_89b834292f78_4 e = .supports ↔ e.scope check_89b834292f78_4.lead = .yes ∧
      e.subject check_89b834292f78_4.lead = .yes ∧ frameMatches check_89b834292f78_4 e = .yes ∧ e.excepted = .no ∧
      found check_89b834292f78_4 e true = true ∧ found check_89b834292f78_4 e false = false :=
  support_iff check_89b834292f78_4 e
example : tests check_89b834292f78_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第四十四条（节选）　开展清理整顿、专项整治等活动，应当依法进行。
主语或事项与履行记录
-/
def check_383ee5cc2574_44 : Rule :=
  ⟨"开展清理整顿、专项整治等活动，", .subject, "应当依法进行"⟩
theorem rule_383ee5cc2574_44 (e : Evidence) :
    review check_383ee5cc2574_44 e = .supports ↔ e.scope check_383ee5cc2574_44.lead = .yes ∧
      e.subject check_383ee5cc2574_44.lead = .yes ∧ frameMatches check_383ee5cc2574_44 e = .yes ∧ e.excepted = .no ∧
      found check_383ee5cc2574_44 e true = true ∧ found check_383ee5cc2574_44 e false = false :=
  support_iff check_383ee5cc2574_44 e
example : tests check_383ee5cc2574_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第二十三条（节选）　县级以上人民政府制定对先进制造业企业利益、权利义务、正常生产经营有重大影响的政策，应当事先征求相关企业的意见。
主语或事项与履行记录
-/
def check_c4e9f33397ec_23 : Rule :=
  ⟨"县级以上人民政府制定对先进制造业企业利益、权利义务、正常生产经营有重大影响的政策，", .subject, "应当事先征求相关企业的意见"⟩
theorem rule_c4e9f33397ec_23 (e : Evidence) :
    review check_c4e9f33397ec_23 e = .supports ↔ e.scope check_c4e9f33397ec_23.lead = .yes ∧
      e.subject check_c4e9f33397ec_23.lead = .yes ∧ frameMatches check_c4e9f33397ec_23 e = .yes ∧ e.excepted = .no ∧
      found check_c4e9f33397ec_23 e true = true ∧ found check_c4e9f33397ec_23 e false = false :=
  support_iff check_c4e9f33397ec_23 e
example : tests check_c4e9f33397ec_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第三条（节选）　县级以上人民代表大会常务委员会行使监督职权，应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，助力谱写中国式现代化湖南篇章。
主语或事项与履行记录
-/
def check_937e2cef25da_3 : Rule :=
  ⟨"县级以上人民代表大会常务委员会行使监督职权，", .subject, "应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，助力谱写中国式现代化湖南篇章"⟩
theorem rule_937e2cef25da_3 (e : Evidence) :
    review check_937e2cef25da_3 e = .supports ↔ e.scope check_937e2cef25da_3.lead = .yes ∧
      e.subject check_937e2cef25da_3.lead = .yes ∧ frameMatches check_937e2cef25da_3 e = .yes ∧ e.excepted = .no ∧
      found check_937e2cef25da_3 e true = true ∧ found check_937e2cef25da_3 e false = false :=
  support_iff check_937e2cef25da_3 e
example : tests check_937e2cef25da_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第六条（节选）　县级以上人民代表大会常务委员会行使监督职权，应当坚持和发展全过程人民民主，充分发挥代表联络站、基层联系点等机制和平台的作用，扩大人民代表大会代表和人民群众对监督工作的参与。
主语或事项与履行记录
-/
def check_937e2cef25da_6 : Rule :=
  ⟨"县级以上人民代表大会常务委员会行使监督职权，", .subject, "应当坚持和发展全过程人民民主，充分发挥代表联络站、基层联系点等机制和平台的作用，扩大人民代表大会代表和人民群众对监督工作的参与"⟩
theorem rule_937e2cef25da_6 (e : Evidence) :
    review check_937e2cef25da_6 e = .supports ↔ e.scope check_937e2cef25da_6.lead = .yes ∧
      e.subject check_937e2cef25da_6.lead = .yes ∧ frameMatches check_937e2cef25da_6 e = .yes ∧ e.excepted = .no ∧
      found check_937e2cef25da_6 e true = true ∧ found check_937e2cef25da_6 e false = false :=
  support_iff check_937e2cef25da_6 e
example : tests check_937e2cef25da_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第十二条（节选）　在县、自治县的人民代表大会中，人口较少的乡、民族乡、镇，至少应当有代表一人。
主语或事项与履行记录
-/
def check_27397d0c188a_12 : Rule :=
  ⟨"在县、自治县的人民代表大会中，人口较少的乡、民族乡、镇，至少", .subject, "应当有代表一人"⟩
theorem rule_27397d0c188a_12 (e : Evidence) :
    review check_27397d0c188a_12 e = .supports ↔ e.scope check_27397d0c188a_12.lead = .yes ∧
      e.subject check_27397d0c188a_12.lead = .yes ∧ frameMatches check_27397d0c188a_12 e = .yes ∧ e.excepted = .no ∧
      found check_27397d0c188a_12 e true = true ∧ found check_27397d0c188a_12 e false = false :=
  support_iff check_27397d0c188a_12 e
example : tests check_27397d0c188a_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四十条（节选）　选票应当封存备查。
主语或事项与履行记录
-/
def check_27397d0c188a_40 : Rule :=
  ⟨"选票", .subject, "应当封存备查"⟩
theorem rule_27397d0c188a_40 (e : Evidence) :
    review check_27397d0c188a_40 e = .supports ↔ e.scope check_27397d0c188a_40.lead = .yes ∧
      e.subject check_27397d0c188a_40.lead = .yes ∧ frameMatches check_27397d0c188a_40 e = .yes ∧ e.excepted = .no ∧
      found check_27397d0c188a_40 e true = true ∧ found check_27397d0c188a_40 e false = false :=
  support_iff check_27397d0c188a_40 e
example : tests check_27397d0c188a_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十六条（节选）　经营者履行退货责任，应当将该商品的原销售价款当即一次退还消费者。
主语或事项与履行记录
-/
def check_4ca434741c2d_16 : Rule :=
  ⟨"经营者履行退货责任，", .subject, "应当将该商品的原销售价款当即一次退还消费者"⟩
theorem rule_4ca434741c2d_16 (e : Evidence) :
    review check_4ca434741c2d_16 e = .supports ↔ e.scope check_4ca434741c2d_16.lead = .yes ∧
      e.subject check_4ca434741c2d_16.lead = .yes ∧ frameMatches check_4ca434741c2d_16 e = .yes ∧ e.excepted = .no ∧
      found check_4ca434741c2d_16 e true = true ∧ found check_4ca434741c2d_16 e false = false :=
  support_iff check_4ca434741c2d_16 e
example : tests check_4ca434741c2d_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第七条（节选）　省人民政府编制的土地利用总体规划，应当确保本行政区域耕地总量不减少。
主语或事项与履行记录
-/
def check_7d17c1adf523_7 : Rule :=
  ⟨"省人民政府编制的土地利用总体规划，", .subject, "应当确保本行政区域耕地总量不减少"⟩
theorem rule_7d17c1adf523_7 (e : Evidence) :
    review check_7d17c1adf523_7 e = .supports ↔ e.scope check_7d17c1adf523_7.lead = .yes ∧
      e.subject check_7d17c1adf523_7.lead = .yes ∧ frameMatches check_7d17c1adf523_7 e = .yes ∧ e.excepted = .no ∧
      found check_7d17c1adf523_7 e true = true ∧ found check_7d17c1adf523_7 e false = false :=
  support_iff check_7d17c1adf523_7 e
example : tests check_7d17c1adf523_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第六十一条（节选）　省人民政府规章和设区的市、自治州人民政府规章，应当分别由省长、市长或者州长签署命令予以公布，并及时在本级人民政府公报和在本行政区域范围内发行的报纸上刊登。
主语或事项与履行记录
-/
def check_fc8a9b27dd84_61 : Rule :=
  ⟨"省人民政府规章和设区的市、自治州人民政府规章，", .subject, "应当分别由省长、市长或者州长签署命令予以公布，并及时在本级人民政府公报和在本行政区域范围内发行的报纸上刊登"⟩
theorem rule_fc8a9b27dd84_61 (e : Evidence) :
    review check_fc8a9b27dd84_61 e = .supports ↔ e.scope check_fc8a9b27dd84_61.lead = .yes ∧
      e.subject check_fc8a9b27dd84_61.lead = .yes ∧ frameMatches check_fc8a9b27dd84_61 e = .yes ∧ e.excepted = .no ∧
      found check_fc8a9b27dd84_61 e true = true ∧ found check_fc8a9b27dd84_61 e false = false :=
  support_iff check_fc8a9b27dd84_61 e
example : tests check_fc8a9b27dd84_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第四十一条（节选）　省人民政府和有移民工作任务的设区的市、州、县（市、区）人民政府应当对本条例实施以前自然条件艰苦、缺乏基本生存条件的已建大中型水库移民的生产生活困难问题，按照国务院规定的原则，区分不同情况，制定切实可行的扶持规划，分级负责，组织实施。
主语或事项与履行记录
-/
def check_154248f7cd84_41 : Rule :=
  ⟨"省人民政府和有移民工作任务的设区的市、州、县（市、区）人民政府", .subject, "应当对本条例实施以前自然条件艰苦、缺乏基本生存条件的已建大中型水库移民的生产生活困难问题，按照国务院规定的原则，区分不同情况，制定切实可行的扶持规划，分级负责，组织实施"⟩
theorem rule_154248f7cd84_41 (e : Evidence) :
    review check_154248f7cd84_41 e = .supports ↔ e.scope check_154248f7cd84_41.lead = .yes ∧
      e.subject check_154248f7cd84_41.lead = .yes ∧ frameMatches check_154248f7cd84_41 e = .yes ∧ e.excepted = .no ∧
      found check_154248f7cd84_41 e true = true ∧ found check_154248f7cd84_41 e false = false :=
  support_iff check_154248f7cd84_41 e
example : tests check_154248f7cd84_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第二十九条（节选）　设区的市、自治州、县（市）人民政府在编制或者修改城市规划时，应当按照有利于大气污染物扩散的原则，合理规划城市建设空间布局，规划城市风道，扩大绿地、水面、湿地面积。
办理场合与履行记录
-/
def check_f247cf0f2efd_29 : Rule :=
  ⟨"设区的市、自治州、县（市）人民政府在编制或者修改城市规划时，", .event, "应当按照有利于大气污染物扩散的原则，合理规划城市建设空间布局，规划城市风道，扩大绿地、水面、湿地面积"⟩
theorem rule_f247cf0f2efd_29 (e : Evidence) :
    review check_f247cf0f2efd_29 e = .supports ↔ e.scope check_f247cf0f2efd_29.lead = .yes ∧
      e.subject check_f247cf0f2efd_29.lead = .yes ∧ frameMatches check_f247cf0f2efd_29 e = .yes ∧ e.excepted = .no ∧
      found check_f247cf0f2efd_29 e true = true ∧ found check_f247cf0f2efd_29 e false = false :=
  support_iff check_f247cf0f2efd_29 e
example : tests check_f247cf0f2efd_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第五十二条（节选）　省人民政府和辖有自治县、民族乡的地方人民政府基本建设投资计划中，用于民族地区学校的基本建设投资比例应当高于其他地区。
主语或事项与履行记录
-/
def check_86fa7b368847_52 : Rule :=
  ⟨"省人民政府和辖有自治县、民族乡的地方人民政府基本建设投资计划中，用于民族地区学校的基本建设投资比例", .subject, "应当高于其他地区"⟩
theorem rule_86fa7b368847_52 (e : Evidence) :
    review check_86fa7b368847_52 e = .supports ↔ e.scope check_86fa7b368847_52.lead = .yes ∧
      e.subject check_86fa7b368847_52.lead = .yes ∧ frameMatches check_86fa7b368847_52 e = .yes ∧ e.excepted = .no ∧
      found check_86fa7b368847_52 e true = true ∧ found check_86fa7b368847_52 e false = false :=
  support_iff check_86fa7b368847_52 e
example : tests check_86fa7b368847_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第九条（节选）　广播电视的播音、节目主持、采访等和影视制作、文艺演出，必须使用普通话。
主语或事项与履行记录
-/
def check_113011d98c25_9 : Rule :=
  ⟨"广播电视的播音、节目主持、采访等和影视制作、文艺演出，", .subject, "必须使用普通话"⟩
theorem rule_113011d98c25_9 (e : Evidence) :
    review check_113011d98c25_9 e = .supports ↔ e.scope check_113011d98c25_9.lead = .yes ∧
      e.subject check_113011d98c25_9.lead = .yes ∧ frameMatches check_113011d98c25_9 e = .yes ∧ e.excepted = .no ∧
      found check_113011d98c25_9 e true = true ∧ found check_113011d98c25_9 e false = false :=
  support_iff check_113011d98c25_9 e
example : tests check_113011d98c25_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十一条（节选）　公共服务行业的名称牌、标志牌、指示牌、公文、印章、执照、票据、报表、电子屏幕、商品说明书、病历处方等，应当使用规范汉字。
主语或事项与履行记录
-/
def check_113011d98c25_11 : Rule :=
  ⟨"公共服务行业的名称牌、标志牌、指示牌、公文、印章、执照、票据、报表、电子屏幕、商品说明书、病历处方等，", .subject, "应当使用规范汉字"⟩
theorem rule_113011d98c25_11 (e : Evidence) :
    review check_113011d98c25_11 e = .supports ↔ e.scope check_113011d98c25_11.lead = .yes ∧
      e.subject check_113011d98c25_11.lead = .yes ∧ frameMatches check_113011d98c25_11 e = .yes ∧ e.excepted = .no ∧
      found check_113011d98c25_11 e true = true ∧ found check_113011d98c25_11 e false = false :=
  support_iff check_113011d98c25_11 e
example : tests check_113011d98c25_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第十条（节选）　企业、事业单位研究经营管理和发展的重大问题，制订、修改规章制度，讨论决定工资、福利、劳动安全卫生、社会保险等涉及职工切身利益的事项，必须有工会代表参加，听取工会的意见。
主语或事项与履行记录
-/
def check_5b42be4ab311_10 : Rule :=
  ⟨"企业、事业单位研究经营管理和发展的重大问题，制订、修改规章制度，讨论决定工资、福利、劳动安全卫生、社会保险等涉及职工切身利益的事项，", .subject, "必须有工会代表参加，听取工会的意见"⟩
theorem rule_5b42be4ab311_10 (e : Evidence) :
    review check_5b42be4ab311_10 e = .supports ↔ e.scope check_5b42be4ab311_10.lead = .yes ∧
      e.subject check_5b42be4ab311_10.lead = .yes ∧ frameMatches check_5b42be4ab311_10 e = .yes ∧ e.excepted = .no ∧
      found check_5b42be4ab311_10 e true = true ∧ found check_5b42be4ab311_10 e false = false :=
  support_iff check_5b42be4ab311_10 e
example : tests check_5b42be4ab311_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第三条（节选）　全社会都应当尊重教师。
主语或事项与履行记录
-/
def check_971b2ff5f8e6_3 : Rule :=
  ⟨"全社会都", .subject, "应当尊重教师"⟩
theorem rule_971b2ff5f8e6_3 (e : Evidence) :
    review check_971b2ff5f8e6_3 e = .supports ↔ e.scope check_971b2ff5f8e6_3.lead = .yes ∧
      e.subject check_971b2ff5f8e6_3.lead = .yes ∧ frameMatches check_971b2ff5f8e6_3 e = .yes ∧ e.excepted = .no ∧
      found check_971b2ff5f8e6_3 e true = true ∧ found check_971b2ff5f8e6_3 e false = false :=
  support_iff check_971b2ff5f8e6_3 e
example : tests check_971b2ff5f8e6_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第十一条（节选）　法治副校长应当每学年面向师生开展不少于四课时的法治教育。
主语或事项与履行记录
-/
def check_b35fcc6b4aaa_11 : Rule :=
  ⟨"法治副校长", .subject, "应当每学年面向师生开展不少于四课时的法治教育"⟩
theorem rule_b35fcc6b4aaa_11 (e : Evidence) :
    review check_b35fcc6b4aaa_11 e = .supports ↔ e.scope check_b35fcc6b4aaa_11.lead = .yes ∧
      e.subject check_b35fcc6b4aaa_11.lead = .yes ∧ frameMatches check_b35fcc6b4aaa_11 e = .yes ∧ e.excepted = .no ∧
      found check_b35fcc6b4aaa_11 e true = true ∧ found check_b35fcc6b4aaa_11 e false = false :=
  support_iff check_b35fcc6b4aaa_11 e
example : tests check_b35fcc6b4aaa_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十条（节选）　对在残疾人奥运会、亚洲残疾人运动会、全国残疾人运动会等国内外重大赛事中获奖的残疾人运动员、教练员，县级以上人民政府应当给予奖励。
主语或事项与履行记录
-/
def check_8ff6bb81b949_30 : Rule :=
  ⟨"对在残疾人奥运会、亚洲残疾人运动会、全国残疾人运动会等国内外重大赛事中获奖的残疾人运动员、教练员，县级以上人民政府", .subject, "应当给予奖励"⟩
theorem rule_8ff6bb81b949_30 (e : Evidence) :
    review check_8ff6bb81b949_30 e = .supports ↔ e.scope check_8ff6bb81b949_30.lead = .yes ∧
      e.subject check_8ff6bb81b949_30.lead = .yes ∧ frameMatches check_8ff6bb81b949_30 e = .yes ∧ e.excepted = .no ∧
      found check_8ff6bb81b949_30 e true = true ∧ found check_8ff6bb81b949_30 e false = false :=
  support_iff check_8ff6bb81b949_30 e
example : tests check_8ff6bb81b949_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十九条（节选）　民办学校举办者应当与教职工签订聘用合同或者劳动合同，明确双方的权利义务，依法保障教职工的工资、福利待遇等合法权益，并按国家规定为学校教职工缴纳社会保险费。
主语或事项与履行记录
-/
def check_72f84cd5052d_19 : Rule :=
  ⟨"民办学校举办者", .subject, "应当与教职工签订聘用合同或者劳动合同，明确双方的权利义务，依法保障教职工的工资、福利待遇等合法权益，并按国家规定为学校教职工缴纳社会保险费"⟩
theorem rule_72f84cd5052d_19 (e : Evidence) :
    review check_72f84cd5052d_19 e = .supports ↔ e.scope check_72f84cd5052d_19.lead = .yes ∧
      e.subject check_72f84cd5052d_19.lead = .yes ∧ frameMatches check_72f84cd5052d_19 e = .yes ∧ e.excepted = .no ∧
      found check_72f84cd5052d_19 e true = true ∧ found check_72f84cd5052d_19 e false = false :=
  support_iff check_72f84cd5052d_19 e
example : tests check_72f84cd5052d_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十五条（节选）　民办学校的招生简章、广告应当与报审批机关备案的内容一致，客观、真实、准确载明学校名称、学校性质、培养目标、办学层次等有关事项。
主语或事项与履行记录
-/
def check_72f84cd5052d_25 : Rule :=
  ⟨"民办学校的招生简章、广告", .subject, "应当与报审批机关备案的内容一致，客观、真实、准确载明学校名称、学校性质、培养目标、办学层次等有关事项"⟩
theorem rule_72f84cd5052d_25 (e : Evidence) :
    review check_72f84cd5052d_25 e = .supports ↔ e.scope check_72f84cd5052d_25.lead = .yes ∧
      e.subject check_72f84cd5052d_25.lead = .yes ∧ frameMatches check_72f84cd5052d_25 e = .yes ∧ e.excepted = .no ∧
      found check_72f84cd5052d_25 e true = true ∧ found check_72f84cd5052d_25 e false = false :=
  support_iff check_72f84cd5052d_25 e
example : tests check_72f84cd5052d_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第十一条（节选）　在洞庭湖和湘江、资江、沅江、澧水干流及大型水库新建、改建或者扩大排污口，应当由省人民政府生态环境行政主管部门进行审批。
主语或事项与履行记录
-/
def check_85db4955626b_11 : Rule :=
  ⟨"在洞庭湖和湘江、资江、沅江、澧水干流及大型水库新建、改建或者扩大排污口，", .subject, "应当由省人民政府生态环境行政主管部门进行审批"⟩
theorem rule_85db4955626b_11 (e : Evidence) :
    review check_85db4955626b_11 e = .supports ↔ e.scope check_85db4955626b_11.lead = .yes ∧
      e.subject check_85db4955626b_11.lead = .yes ∧ frameMatches check_85db4955626b_11 e = .yes ∧ e.excepted = .no ∧
      found check_85db4955626b_11 e true = true ∧ found check_85db4955626b_11 e false = false :=
  support_iff check_85db4955626b_11 e
example : tests check_85db4955626b_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第十一条（节选）　矿山企业特种作业人员的考核，必须按照国家《特种作业人员安全技术培训考核管理规定》的规定执行。
主语或事项与履行记录
-/
def check_fd41d37ee818_11 : Rule :=
  ⟨"矿山企业特种作业人员的考核，", .subject, "必须按照国家《特种作业人员安全技术培训考核管理规定》的规定执行"⟩
theorem rule_fd41d37ee818_11 (e : Evidence) :
    review check_fd41d37ee818_11 e = .supports ↔ e.scope check_fd41d37ee818_11.lead = .yes ∧
      e.subject check_fd41d37ee818_11.lead = .yes ∧ frameMatches check_fd41d37ee818_11 e = .yes ∧ e.excepted = .no ∧
      found check_fd41d37ee818_11 e true = true ∧ found check_fd41d37ee818_11 e false = false :=
  support_iff check_fd41d37ee818_11 e
example : tests check_fd41d37ee818_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第二十五条（节选）　金融机构对办理转账、汇款或者购买金融产品等业务的老年人，应当提示相应风险。
主语或事项与履行记录
-/
def check_7771e2965c12_25 : Rule :=
  ⟨"金融机构对办理转账、汇款或者购买金融产品等业务的老年人，", .subject, "应当提示相应风险"⟩
theorem rule_7771e2965c12_25 (e : Evidence) :
    review check_7771e2965c12_25 e = .supports ↔ e.scope check_7771e2965c12_25.lead = .yes ∧
      e.subject check_7771e2965c12_25.lead = .yes ∧ frameMatches check_7771e2965c12_25 e = .yes ∧ e.excepted = .no ∧
      found check_7771e2965c12_25 e true = true ∧ found check_7771e2965c12_25 e false = false :=
  support_iff check_7771e2965c12_25 e
example : tests check_7771e2965c12_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a288383ef1
原文节选
第九条（节选）　固定资产投资工程项目的可行性研究报告，应当包括合理用能的专题论证或者节能篇（章）。
主语或事项与履行记录
-/
def check_4c35e58240bc_9 : Rule :=
  ⟨"固定资产投资工程项目的可行性研究报告，", .subject, "应当包括合理用能的专题论证或者节能篇（章）"⟩
theorem rule_4c35e58240bc_9 (e : Evidence) :
    review check_4c35e58240bc_9 e = .supports ↔ e.scope check_4c35e58240bc_9.lead = .yes ∧
      e.subject check_4c35e58240bc_9.lead = .yes ∧ frameMatches check_4c35e58240bc_9 e = .yes ∧ e.excepted = .no ∧
      found check_4c35e58240bc_9 e true = true ∧ found check_4c35e58240bc_9 e false = false :=
  support_iff check_4c35e58240bc_9 e
example : tests check_4c35e58240bc_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第十五条（节选）　乡镇人民政府、企业事业单位根据防汛抗洪工作的需要，应当在汛期设立临时防汛指挥机构，组织和指挥本乡镇、本单位的防汛抗洪工作。
主语或事项与履行记录
-/
def check_ec2268f15ef2_15 : Rule :=
  ⟨"乡镇人民政府、企业事业单位根据防汛抗洪工作的需要，", .subject, "应当在汛期设立临时防汛指挥机构，组织和指挥本乡镇、本单位的防汛抗洪工作"⟩
theorem rule_ec2268f15ef2_15 (e : Evidence) :
    review check_ec2268f15ef2_15 e = .supports ↔ e.scope check_ec2268f15ef2_15.lead = .yes ∧
      e.subject check_ec2268f15ef2_15.lead = .yes ∧ frameMatches check_ec2268f15ef2_15 e = .yes ∧ e.excepted = .no ∧
      found check_ec2268f15ef2_15 e true = true ∧ found check_ec2268f15ef2_15 e false = false :=
  support_iff check_ec2268f15ef2_15 e
example : tests check_ec2268f15ef2_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第十一条（节选）　一方履行家庭教育义务时,另一方应当予以配合。
主语或事项与履行记录
-/
def check_1a7c0d9fe3ff_11 : Rule :=
  ⟨"一方履行家庭教育义务时,另一方", .subject, "应当予以配合"⟩
theorem rule_1a7c0d9fe3ff_11 (e : Evidence) :
    review check_1a7c0d9fe3ff_11 e = .supports ↔ e.scope check_1a7c0d9fe3ff_11.lead = .yes ∧
      e.subject check_1a7c0d9fe3ff_11.lead = .yes ∧ frameMatches check_1a7c0d9fe3ff_11 e = .yes ∧ e.excepted = .no ∧
      found check_1a7c0d9fe3ff_11 e true = true ∧ found check_1a7c0d9fe3ff_11 e false = false :=
  support_iff check_1a7c0d9fe3ff_11 e
example : tests check_1a7c0d9fe3ff_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第十八条（节选）　工程项目的勘察、设计、施工，必须发包给持有相应工程建设资质等级证书和营业执照的单位。
主语或事项与履行记录
-/
def check_67368b9b6757_18 : Rule :=
  ⟨"工程项目的勘察、设计、施工，", .subject, "必须发包给持有相应工程建设资质等级证书和营业执照的单位"⟩
theorem rule_67368b9b6757_18 (e : Evidence) :
    review check_67368b9b6757_18 e = .supports ↔ e.scope check_67368b9b6757_18.lead = .yes ∧
      e.subject check_67368b9b6757_18.lead = .yes ∧ frameMatches check_67368b9b6757_18 e = .yes ∧ e.excepted = .no ∧
      found check_67368b9b6757_18 e true = true ∧ found check_67368b9b6757_18 e false = false :=
  support_iff check_67368b9b6757_18 e
example : tests check_67368b9b6757_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三十九条（节选）　勘察设计拟采用超出国家现行技术标准的方案，应当经省人民政府住房和城乡建设主管部门组织有关专业管理部门和技术专家进行鉴定认可。
主语或事项与履行记录
-/
def check_3a45e4edce13_39 : Rule :=
  ⟨"勘察设计拟采用超出国家现行技术标准的方案，", .subject, "应当经省人民政府住房和城乡建设主管部门组织有关专业管理部门和技术专家进行鉴定认可"⟩
theorem rule_3a45e4edce13_39 (e : Evidence) :
    review check_3a45e4edce13_39 e = .supports ↔ e.scope check_3a45e4edce13_39.lead = .yes ∧
      e.subject check_3a45e4edce13_39.lead = .yes ∧ frameMatches check_3a45e4edce13_39 e = .yes ∧ e.excepted = .no ∧
      found check_3a45e4edce13_39 e true = true ∧ found check_3a45e4edce13_39 e false = false :=
  support_iff check_3a45e4edce13_39 e
example : tests check_3a45e4edce13_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第十五条（节选）　革命老区应当按照国民经济和社会发展规划的要求，根据本地实际制定经济和社会发展中长期目标，充分利用扶持革命老区发展的优惠政策，自力更生，发挥自身优势和潜力，促进本行政区域经济社会的全面发展。
主语或事项与履行记录
-/
def check_6e03cfe2ca23_15 : Rule :=
  ⟨"革命老区", .subject, "应当按照国民经济和社会发展规划的要求，根据本地实际制定经济和社会发展中长期目标，充分利用扶持革命老区发展的优惠政策，自力更生，发挥自身优势和潜力，促进本行政区域经济社会的全面发展"⟩
theorem rule_6e03cfe2ca23_15 (e : Evidence) :
    review check_6e03cfe2ca23_15 e = .supports ↔ e.scope check_6e03cfe2ca23_15.lead = .yes ∧
      e.subject check_6e03cfe2ca23_15.lead = .yes ∧ frameMatches check_6e03cfe2ca23_15 e = .yes ∧ e.excepted = .no ∧
      found check_6e03cfe2ca23_15 e true = true ∧ found check_6e03cfe2ca23_15 e false = false :=
  support_iff check_6e03cfe2ca23_15 e
example : tests check_6e03cfe2ca23_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第九条（节选）　县级以上人民政府有关部门对符合新型墙体材料推广应用规划的新型墙体材料的生产建设项目，应当在立项、用地、资金等方面给予优先安排。
主语或事项与履行记录
-/
def check_3c67da2c6372_9 : Rule :=
  ⟨"县级以上人民政府有关部门对符合新型墙体材料推广应用规划的新型墙体材料的生产建设项目，", .subject, "应当在立项、用地、资金等方面给予优先安排"⟩
theorem rule_3c67da2c6372_9 (e : Evidence) :
    review check_3c67da2c6372_9 e = .supports ↔ e.scope check_3c67da2c6372_9.lead = .yes ∧
      e.subject check_3c67da2c6372_9.lead = .yes ∧ frameMatches check_3c67da2c6372_9 e = .yes ∧ e.excepted = .no ∧
      found check_3c67da2c6372_9 e true = true ∧ found check_3c67da2c6372_9 e false = false :=
  support_iff check_3c67da2c6372_9 e
example : tests check_3c67da2c6372_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第十八条（节选）　采伐林地上的林木，应当申请林木采伐许可证。
主语或事项与履行记录
-/
def check_fd04f3864540_18 : Rule :=
  ⟨"采伐林地上的林木，", .subject, "应当申请林木采伐许可证"⟩
theorem rule_fd04f3864540_18 (e : Evidence) :
    review check_fd04f3864540_18 e = .supports ↔ e.scope check_fd04f3864540_18.lead = .yes ∧
      e.subject check_fd04f3864540_18.lead = .yes ∧ frameMatches check_fd04f3864540_18 e = .yes ∧ e.excepted = .no ∧
      found check_fd04f3864540_18 e true = true ∧ found check_fd04f3864540_18 e false = false :=
  support_iff check_fd04f3864540_18 e
example : tests check_fd04f3864540_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文节选
第十六条（节选）　进入植物园从事科研、教学、考察、拍摄影视片等活动，应当经植物园管理单位同意。
主语或事项与履行记录
-/
def check_40bd4deff2af_16 : Rule :=
  ⟨"进入植物园从事科研、教学、考察、拍摄影视片等活动，", .subject, "应当经植物园管理单位同意"⟩
theorem rule_40bd4deff2af_16 (e : Evidence) :
    review check_40bd4deff2af_16 e = .supports ↔ e.scope check_40bd4deff2af_16.lead = .yes ∧
      e.subject check_40bd4deff2af_16.lead = .yes ∧ frameMatches check_40bd4deff2af_16 e = .yes ∧ e.excepted = .no ∧
      found check_40bd4deff2af_16 e true = true ∧ found check_40bd4deff2af_16 e false = false :=
  support_iff check_40bd4deff2af_16 e
example : tests check_40bd4deff2af_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文节选
第十七条（节选）　植物园管理单位经县级以上人民政府有关主管部门依法批准、利用园内植物资源开展观光游览等取得的服务收入，应当用于植物园的物种保育、科学研究和科普教育。
主语或事项与履行记录
-/
def check_40bd4deff2af_17 : Rule :=
  ⟨"植物园管理单位经县级以上人民政府有关主管部门依法批准、利用园内植物资源开展观光游览等取得的服务收入，", .subject, "应当用于植物园的物种保育、科学研究和科普教育"⟩
theorem rule_40bd4deff2af_17 (e : Evidence) :
    review check_40bd4deff2af_17 e = .supports ↔ e.scope check_40bd4deff2af_17.lead = .yes ∧
      e.subject check_40bd4deff2af_17.lead = .yes ∧ frameMatches check_40bd4deff2af_17 e = .yes ∧ e.excepted = .no ∧
      found check_40bd4deff2af_17 e true = true ∧ found check_40bd4deff2af_17 e false = false :=
  support_iff check_40bd4deff2af_17 e
example : tests check_40bd4deff2af_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第十条（节选）　民族自治地方的发展资金、扶贫资金、农业综合开发资金、水利建设资金和其他有关资金以及民族自治地方的民族机动金，应当有一定比例用于科学技术进步事业。
主语或事项与履行记录
-/
def check_704c6151e89b_10 : Rule :=
  ⟨"民族自治地方的发展资金、扶贫资金、农业综合开发资金、水利建设资金和其他有关资金以及民族自治地方的民族机动金，", .subject, "应当有一定比例用于科学技术进步事业"⟩
theorem rule_704c6151e89b_10 (e : Evidence) :
    review check_704c6151e89b_10 e = .supports ↔ e.scope check_704c6151e89b_10.lead = .yes ∧
      e.subject check_704c6151e89b_10.lead = .yes ∧ frameMatches check_704c6151e89b_10 e = .yes ∧ e.excepted = .no ∧
      found check_704c6151e89b_10 e true = true ∧ found check_704c6151e89b_10 e false = false :=
  support_iff check_704c6151e89b_10 e
example : tests check_704c6151e89b_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第二十三条（节选）　具有历史文化价值的水利工程的利用，应当按照其原有功能、建筑特点和历史风貌，加强管理和保护。
主语或事项与履行记录
-/
def check_d4af416641b6_23 : Rule :=
  ⟨"具有历史文化价值的水利工程的利用，", .subject, "应当按照其原有功能、建筑特点和历史风貌，加强管理和保护"⟩
theorem rule_d4af416641b6_23 (e : Evidence) :
    review check_d4af416641b6_23 e = .supports ↔ e.scope check_d4af416641b6_23.lead = .yes ∧
      e.subject check_d4af416641b6_23.lead = .yes ∧ frameMatches check_d4af416641b6_23 e = .yes ∧ e.excepted = .no ∧
      found check_d4af416641b6_23 e true = true ∧ found check_d4af416641b6_23 e false = false :=
  support_iff check_d4af416641b6_23 e
example : tests check_d4af416641b6_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二十四条（节选）　河道砂石资源有偿使用收入应当主要用于河道生态环境治理、河道建设维护管理以及河道采砂管理，具体管理办法由省财政部门会同同级水行政、自然资源、交通运输、税务等部门制定。
主语或事项与履行记录
-/
def check_21f949f58c39_24 : Rule :=
  ⟨"河道砂石资源有偿使用收入", .subject, "应当主要用于河道生态环境治理、河道建设维护管理以及河道采砂管理，具体管理办法由省财政部门会同同级水行政、自然资源、交通运输、税务等部门制定"⟩
theorem rule_21f949f58c39_24 (e : Evidence) :
    review check_21f949f58c39_24 e = .supports ↔ e.scope check_21f949f58c39_24.lead = .yes ∧
      e.subject check_21f949f58c39_24.lead = .yes ∧ frameMatches check_21f949f58c39_24 e = .yes ∧ e.excepted = .no ∧
      found check_21f949f58c39_24 e true = true ∧ found check_21f949f58c39_24 e false = false :=
  support_iff check_21f949f58c39_24 e
example : tests check_21f949f58c39_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第二十二条（节选）　对湘江流域排污量超出水功能区限制排污总量的地区，县级以上人民政府水行政主管部门应当暂停审批建设项目新增取水和排污口（渠）。
主语或事项与履行记录
-/
def check_e44140fc931c_22 : Rule :=
  ⟨"对湘江流域排污量超出水功能区限制排污总量的地区，县级以上人民政府水行政主管部门", .subject, "应当暂停审批建设项目新增取水和排污口（渠）"⟩
theorem rule_e44140fc931c_22 (e : Evidence) :
    review check_e44140fc931c_22 e = .supports ↔ e.scope check_e44140fc931c_22.lead = .yes ∧
      e.subject check_e44140fc931c_22.lead = .yes ∧ frameMatches check_e44140fc931c_22 e = .yes ∧ e.excepted = .no ∧
      found check_e44140fc931c_22 e true = true ∧ found check_e44140fc931c_22 e false = false :=
  support_iff check_e44140fc931c_22 e
example : tests check_e44140fc931c_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第五条（节选）　同一城市的燃气管网应当统一规划、统一管理。
主语或事项与履行记录
-/
def check_f34796336f02_5 : Rule :=
  ⟨"同一城市的燃气管网", .subject, "应当统一规划、统一管理"⟩
theorem rule_f34796336f02_5 (e : Evidence) :
    review check_f34796336f02_5 e = .supports ↔ e.scope check_f34796336f02_5.lead = .yes ∧
      e.subject check_f34796336f02_5.lead = .yes ∧ frameMatches check_f34796336f02_5 e = .yes ∧ e.excepted = .no ∧
      found check_f34796336f02_5 e true = true ∧ found check_f34796336f02_5 e false = false :=
  support_iff check_f34796336f02_5 e
example : tests check_f34796336f02_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第十条（节选）　乡（镇）、村应当按照村镇建设规划整治环境，以普及科学卫生知识、改善农村饮用水卫生条件、修建卫生厕所和除害防病为重点，开展创建卫生乡（镇）、卫生村的活动。
主语或事项与履行记录
-/
def check_e37cac71110d_10 : Rule :=
  ⟨"乡（镇）、村", .subject, "应当按照村镇建设规划整治环境，以普及科学卫生知识、改善农村饮用水卫生条件、修建卫生厕所和除害防病为重点，开展创建卫生乡（镇）、卫生村的活动"⟩
theorem rule_e37cac71110d_10 (e : Evidence) :
    review check_e37cac71110d_10 e = .supports ↔ e.scope check_e37cac71110d_10.lead = .yes ∧
      e.subject check_e37cac71110d_10.lead = .yes ∧ frameMatches check_e37cac71110d_10 e = .yes ∧ e.excepted = .no ∧
      found check_e37cac71110d_10 e true = true ∧ found check_e37cac71110d_10 e false = false :=
  support_iff check_e37cac71110d_10 e
example : tests check_e37cac71110d_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第四条（节选）　勘查、开采矿产资源必须遵守法律、法规，服从国家和本省统一规划，做到合理布局，综合勘查，科学开采，综合利用。
主语或事项与履行记录
-/
def check_f909db27834b_4 : Rule :=
  ⟨"勘查、开采矿产资源", .subject, "必须遵守法律、法规，服从国家和本省统一规划，做到合理布局，综合勘查，科学开采，综合利用"⟩
theorem rule_f909db27834b_4 (e : Evidence) :
    review check_f909db27834b_4 e = .supports ↔ e.scope check_f909db27834b_4.lead = .yes ∧
      e.subject check_f909db27834b_4.lead = .yes ∧ frameMatches check_f909db27834b_4 e = .yes ∧ e.excepted = .no ∧
      found check_f909db27834b_4 e true = true ∧ found check_f909db27834b_4 e false = false :=
  support_iff check_f909db27834b_4 e
example : tests check_f909db27834b_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第十三条（节选）　科协应当在科学技术工作者中倡导献身、创新、求实、协作精神，表彰、奖励优秀科学技术工作者，激励科学技术工作者坚持真理，勇于探索，努力提高自身的科学技术水平。
主语或事项与履行记录
-/
def check_fd3023166bb4_13 : Rule :=
  ⟨"科协", .subject, "应当在科学技术工作者中倡导献身、创新、求实、协作精神，表彰、奖励优秀科学技术工作者，激励科学技术工作者坚持真理，勇于探索，努力提高自身的科学技术水平"⟩
theorem rule_fd3023166bb4_13 (e : Evidence) :
    review check_fd3023166bb4_13 e = .supports ↔ e.scope check_fd3023166bb4_13.lead = .yes ∧
      e.subject check_fd3023166bb4_13.lead = .yes ∧ frameMatches check_fd3023166bb4_13 e = .yes ∧ e.excepted = .no ∧
      found check_fd3023166bb4_13 e true = true ∧ found check_fd3023166bb4_13 e false = false :=
  support_iff check_fd3023166bb4_13 e
example : tests check_fd3023166bb4_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第十九条（节选）　对从事科普工作的人员在专业技术职务晋升、科技成果评奖等方面，应当与从事科技工作的专业技术人员同等对待。
主语或事项与履行记录
-/
def check_b78ca03ad620_19 : Rule :=
  ⟨"对从事科普工作的人员在专业技术职务晋升、科技成果评奖等方面，", .subject, "应当与从事科技工作的专业技术人员同等对待"⟩
theorem rule_b78ca03ad620_19 (e : Evidence) :
    review check_b78ca03ad620_19 e = .supports ↔ e.scope check_b78ca03ad620_19.lead = .yes ∧
      e.subject check_b78ca03ad620_19.lead = .yes ∧ frameMatches check_b78ca03ad620_19 e = .yes ∧ e.excepted = .no ∧
      found check_b78ca03ad620_19 e true = true ∧ found check_b78ca03ad620_19 e false = false :=
  support_iff check_b78ca03ad620_19 e
example : tests check_b78ca03ad620_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第四十八条（节选）　县级以上人民政府编制国民经济和社会发展规划、国土空间规划，应当充分体现促进科学技术进步的基本要求，将创新体系建设、高新技术产业发展、科技基础设施建设、重大科技工程建设等作为重要内容。
主语或事项与履行记录
-/
def check_93489db5f353_48 : Rule :=
  ⟨"县级以上人民政府编制国民经济和社会发展规划、国土空间规划，", .subject, "应当充分体现促进科学技术进步的基本要求，将创新体系建设、高新技术产业发展、科技基础设施建设、重大科技工程建设等作为重要内容"⟩
theorem rule_93489db5f353_48 (e : Evidence) :
    review check_93489db5f353_48 e = .supports ↔ e.scope check_93489db5f353_48.lead = .yes ∧
      e.subject check_93489db5f353_48.lead = .yes ∧ frameMatches check_93489db5f353_48 e = .yes ∧ e.excepted = .no ∧
      found check_93489db5f353_48 e true = true ∧ found check_93489db5f353_48 e false = false :=
  support_iff check_93489db5f353_48 e
example : tests check_93489db5f353_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第八条（节选）　县级以上人民政府教育、人力资源社会保障、工业和信息化等行政部门应当密切配合，统筹指导职业学校根据国家和区域产业布局以及技术变革趋势，建立健全专业动态调整机制，加快高水平专业建设，提升技术技能人才培养质量，推动形成紧密对接产业链、服务新质生产力发展的特色专业体系，培养大国工匠、能工巧匠、高技能人才。
主语或事项与履行记录
-/
def check_387dd6040a52_8 : Rule :=
  ⟨"县级以上人民政府教育、人力资源社会保障、工业和信息化等行政部门", .subject, "应当密切配合，统筹指导职业学校根据国家和区域产业布局以及技术变革趋势，建立健全专业动态调整机制，加快高水平专业建设，提升技术技能人才培养质量，推动形成紧密对接产业链、服务新质生产力发展的特色专业体系，培养大国工匠、能工巧匠、高技能人才"⟩
theorem rule_387dd6040a52_8 (e : Evidence) :
    review check_387dd6040a52_8 e = .supports ↔ e.scope check_387dd6040a52_8.lead = .yes ∧
      e.subject check_387dd6040a52_8.lead = .yes ∧ frameMatches check_387dd6040a52_8 e = .yes ∧ e.excepted = .no ∧
      found check_387dd6040a52_8 e true = true ∧ found check_387dd6040a52_8 e false = false :=
  support_iff check_387dd6040a52_8 e
set_option maxRecDepth 4096 in
example : tests check_387dd6040a52_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第九条（节选）　行政执法机关之间应当相互配合、相互支持，共同做好行政执法工作。
主语或事项与履行记录
-/
def check_012111d661a3_9 : Rule :=
  ⟨"行政执法机关之间", .subject, "应当相互配合、相互支持，共同做好行政执法工作"⟩
theorem rule_012111d661a3_9 (e : Evidence) :
    review check_012111d661a3_9 e = .supports ↔ e.scope check_012111d661a3_9.lead = .yes ∧
      e.subject check_012111d661a3_9.lead = .yes ∧ frameMatches check_012111d661a3_9 e = .yes ∧ e.excepted = .no ∧
      found check_012111d661a3_9 e true = true ∧ found check_012111d661a3_9 e false = false :=
  support_iff check_012111d661a3_9 e
example : tests check_012111d661a3_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第七条（节选）　规划道路、桥梁、隧道等公共基础设施，应当同步考虑通信设施建设需要，及时与通信管理机构协商预留通信管线等事宜。
主语或事项与履行记录
-/
def check_7fc5fe70fe96_7 : Rule :=
  ⟨"规划道路、桥梁、隧道等公共基础设施，", .subject, "应当同步考虑通信设施建设需要，及时与通信管理机构协商预留通信管线等事宜"⟩
theorem rule_7fc5fe70fe96_7 (e : Evidence) :
    review check_7fc5fe70fe96_7 e = .supports ↔ e.scope check_7fc5fe70fe96_7.lead = .yes ∧
      e.subject check_7fc5fe70fe96_7.lead = .yes ∧ frameMatches check_7fc5fe70fe96_7 e = .yes ∧ e.excepted = .no ∧
      found check_7fc5fe70fe96_7 e true = true ∧ found check_7fc5fe70fe96_7 e false = false :=
  support_iff check_7fc5fe70fe96_7 e
example : tests check_7fc5fe70fe96_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第九条（节选）　建设城市新区、独立工矿区、开发区、住宅区、旅游区、商业区或者对旧城区进行改建，应当按照城乡规划的要求，同时建设配套的邮政服务网点和邮筒（箱）、邮政报刊亭等邮政设施。
主语或事项与履行记录
-/
def check_02f218506635_9 : Rule :=
  ⟨"建设城市新区、独立工矿区、开发区、住宅区、旅游区、商业区或者对旧城区进行改建，", .subject, "应当按照城乡规划的要求，同时建设配套的邮政服务网点和邮筒（箱）、邮政报刊亭等邮政设施"⟩
theorem rule_02f218506635_9 (e : Evidence) :
    review check_02f218506635_9 e = .supports ↔ e.scope check_02f218506635_9.lead = .yes ∧
      e.subject check_02f218506635_9.lead = .yes ∧ frameMatches check_02f218506635_9 e = .yes ∧ e.excepted = .no ∧
      found check_02f218506635_9 e true = true ∧ found check_02f218506635_9 e false = false :=
  support_iff check_02f218506635_9 e
example : tests check_02f218506635_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第二十六条（节选）　一般公共预算支出应当按功能分类编列到项，按经济性质分类编列到款。
主语或事项与履行记录
-/
def check_7f6c61f49d03_26 : Rule :=
  ⟨"一般公共预算支出", .subject, "应当按功能分类编列到项，按经济性质分类编列到款"⟩
theorem rule_7f6c61f49d03_26 (e : Evidence) :
    review check_7f6c61f49d03_26 e = .supports ↔ e.scope check_7f6c61f49d03_26.lead = .yes ∧
      e.subject check_7f6c61f49d03_26.lead = .yes ∧ frameMatches check_7f6c61f49d03_26 e = .yes ∧ e.excepted = .no ∧
      found check_7f6c61f49d03_26 e true = true ∧ found check_7f6c61f49d03_26 e false = false :=
  support_iff check_7f6c61f49d03_26 e
example : tests check_7f6c61f49d03_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
