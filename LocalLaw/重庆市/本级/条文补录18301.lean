import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第二十七条（节选）　公园门票、展览、游乐设施和其他有关服务收费的项目及标准，应报发展改革部门核定并公示。
单字义务词与主语或事项与履行记录
-/
def check_52d3e02b61e6_27 : Rule :=
  ⟨"公园门票、展览、游乐设施和其他有关服务收费的项目及标准，", .subject, "应报发展改革部门核定并公示"⟩
theorem rule_52d3e02b61e6_27 (e : Evidence) :
    review check_52d3e02b61e6_27 e = .supports ↔ e.scope check_52d3e02b61e6_27.lead = .yes ∧
      e.subject check_52d3e02b61e6_27.lead = .yes ∧ frameMatches check_52d3e02b61e6_27 e = .yes ∧ e.excepted = .no ∧
      found check_52d3e02b61e6_27 e true = true ∧ found check_52d3e02b61e6_27 e false = false :=
  support_iff check_52d3e02b61e6_27 e
example : tests check_52d3e02b61e6_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第二十九条（节选）　驻在公园内的单位和人员应遵守公园的各项管理制度。
单字义务词与主语或事项与履行记录
-/
def check_52d3e02b61e6_29 : Rule :=
  ⟨"驻在公园内的单位和人员", .subject, "应遵守公园的各项管理制度"⟩
theorem rule_52d3e02b61e6_29 (e : Evidence) :
    review check_52d3e02b61e6_29 e = .supports ↔ e.scope check_52d3e02b61e6_29.lead = .yes ∧
      e.subject check_52d3e02b61e6_29.lead = .yes ∧ frameMatches check_52d3e02b61e6_29 e = .yes ∧ e.excepted = .no ∧
      found check_52d3e02b61e6_29 e true = true ∧ found check_52d3e02b61e6_29 e false = false :=
  support_iff check_52d3e02b61e6_29 e
example : tests check_52d3e02b61e6_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第十四条（节选）　企业职工代表大会中的女性代表比例，应与本单位女职工所占比例相适应。
单字义务词与主语或事项与履行记录
-/
def check_9d665c54bbbc_14 : Rule :=
  ⟨"企业职工代表大会中的女性代表比例，", .subject, "应与本单位女职工所占比例相适应"⟩
theorem rule_9d665c54bbbc_14 (e : Evidence) :
    review check_9d665c54bbbc_14 e = .supports ↔ e.scope check_9d665c54bbbc_14.lead = .yes ∧
      e.subject check_9d665c54bbbc_14.lead = .yes ∧ frameMatches check_9d665c54bbbc_14 e = .yes ∧ e.excepted = .no ∧
      found check_9d665c54bbbc_14 e true = true ∧ found check_9d665c54bbbc_14 e false = false :=
  support_iff check_9d665c54bbbc_14 e
example : tests check_9d665c54bbbc_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十三条（节选）　丧失或部分丧失独立生活能力的已婚妇女，其配偶应履行扶养义务。
单字义务词与主语或事项与履行记录
-/
def check_9d665c54bbbc_43 : Rule :=
  ⟨"丧失或部分丧失独立生活能力的已婚妇女，其配偶", .subject, "应履行扶养义务"⟩
theorem rule_9d665c54bbbc_43 (e : Evidence) :
    review check_9d665c54bbbc_43 e = .supports ↔ e.scope check_9d665c54bbbc_43.lead = .yes ∧
      e.subject check_9d665c54bbbc_43.lead = .yes ∧ frameMatches check_9d665c54bbbc_43 e = .yes ∧ e.excepted = .no ∧
      found check_9d665c54bbbc_43 e true = true ∧ found check_9d665c54bbbc_43 e false = false :=
  support_iff check_9d665c54bbbc_43 e
example : tests check_9d665c54bbbc_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第六条（节选）　教师承担教书育人、培养社会主义事业建设者和接班人、实施素质教育、提高民族素质的使命，享有和履行教师法规定的权利和义务，应遵守教师的职业道德，为人师表，忠诚于人民的教育事业。
单字义务词与主语或事项与履行记录
-/
def check_24fccb016346_6 : Rule :=
  ⟨"教师承担教书育人、培养社会主义事业建设者和接班人、实施素质教育、提高民族素质的使命，享有和履行教师法规定的权利和义务，", .subject, "应遵守教师的职业道德，为人师表，忠诚于人民的教育事业"⟩
theorem rule_24fccb016346_6 (e : Evidence) :
    review check_24fccb016346_6 e = .supports ↔ e.scope check_24fccb016346_6.lead = .yes ∧
      e.subject check_24fccb016346_6.lead = .yes ∧ frameMatches check_24fccb016346_6 e = .yes ∧ e.excepted = .no ∧
      found check_24fccb016346_6 e true = true ∧ found check_24fccb016346_6 e false = false :=
  support_iff check_24fccb016346_6 e
example : tests check_24fccb016346_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第二十二条（节选）　医疗保健机构应建立孕产妇、婴儿死亡和新生儿出生缺陷统计报告制度。
单字义务词与主语或事项与履行记录
-/
def check_e957d3c4857e_22 : Rule :=
  ⟨"医疗保健机构", .subject, "应建立孕产妇、婴儿死亡和新生儿出生缺陷统计报告制度"⟩
theorem rule_e957d3c4857e_22 (e : Evidence) :
    review check_e957d3c4857e_22 e = .supports ↔ e.scope check_e957d3c4857e_22.lead = .yes ∧
      e.subject check_e957d3c4857e_22.lead = .yes ∧ frameMatches check_e957d3c4857e_22 e = .yes ∧ e.excepted = .no ∧
      found check_e957d3c4857e_22 e true = true ∧ found check_e957d3c4857e_22 e false = false :=
  support_iff check_e957d3c4857e_22 e
example : tests check_e957d3c4857e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第四十条（节选）　乡（镇）医疗保健机构母婴保健人员的工资、补贴，应由县、乡（镇）人民政府负责解决。
单字义务词与主语或事项与履行记录
-/
def check_e957d3c4857e_40 : Rule :=
  ⟨"乡（镇）医疗保健机构母婴保健人员的工资、补贴，", .subject, "应由县、乡（镇）人民政府负责解决"⟩
theorem rule_e957d3c4857e_40 (e : Evidence) :
    review check_e957d3c4857e_40 e = .supports ↔ e.scope check_e957d3c4857e_40.lead = .yes ∧
      e.subject check_e957d3c4857e_40.lead = .yes ∧ frameMatches check_e957d3c4857e_40 e = .yes ∧ e.excepted = .no ∧
      found check_e957d3c4857e_40 e true = true ∧ found check_e957d3c4857e_40 e false = false :=
  support_iff check_e957d3c4857e_40 e
example : tests check_e957d3c4857e_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第二十七条（节选）　淹没企业合并、分立等，应依法进行。
单字义务词与主语或事项与履行记录
-/
def check_540e00300e52_27 : Rule :=
  ⟨"淹没企业合并、分立等，", .subject, "应依法进行"⟩
theorem rule_540e00300e52_27 (e : Evidence) :
    review check_540e00300e52_27 e = .supports ↔ e.scope check_540e00300e52_27.lead = .yes ∧
      e.subject check_540e00300e52_27.lead = .yes ∧ frameMatches check_540e00300e52_27 e = .yes ∧ e.excepted = .no ∧
      found check_540e00300e52_27 e true = true ∧ found check_540e00300e52_27 e false = false :=
  support_iff check_540e00300e52_27 e
example : tests check_540e00300e52_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第二十九条（节选）　淹没企业或承担企业迁建任务的单位作为项目法人，应按照国家有关法规和产业政策，自行承担建设和生产经营风险，按时完成企业迁建任务。
单字义务词与主语或事项与履行记录
-/
def check_540e00300e52_29 : Rule :=
  ⟨"淹没企业或承担企业迁建任务的单位作为项目法人，", .subject, "应按照国家有关法规和产业政策，自行承担建设和生产经营风险，按时完成企业迁建任务"⟩
theorem rule_540e00300e52_29 (e : Evidence) :
    review check_540e00300e52_29 e = .supports ↔ e.scope check_540e00300e52_29.lead = .yes ∧
      e.subject check_540e00300e52_29.lead = .yes ∧ frameMatches check_540e00300e52_29 e = .yes ∧ e.excepted = .no ∧
      found check_540e00300e52_29 e true = true ∧ found check_540e00300e52_29 e false = false :=
  support_iff check_540e00300e52_29 e
example : tests check_540e00300e52_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十七条（节选）　文物行政部门应制定具体保护方案，切实做好库区文物的发掘、抢救、搬迁和保护工作。
单字义务词与主语或事项与履行记录
-/
def check_540e00300e52_37 : Rule :=
  ⟨"文物行政部门", .subject, "应制定具体保护方案，切实做好库区文物的发掘、抢救、搬迁和保护工作"⟩
theorem rule_540e00300e52_37 (e : Evidence) :
    review check_540e00300e52_37 e = .supports ↔ e.scope check_540e00300e52_37.lead = .yes ∧
      e.subject check_540e00300e52_37.lead = .yes ∧ frameMatches check_540e00300e52_37 e = .yes ∧ e.excepted = .no ∧
      found check_540e00300e52_37 e true = true ∧ found check_540e00300e52_37 e false = false :=
  support_iff check_540e00300e52_37 e
example : tests check_540e00300e52_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十六条（节选）　年度移民任务及项目投资计划应确定库区各区县（自治县）及有关单位的年度移民任务，落实相应的投资额度。
单字义务词与主语或事项与履行记录
-/
def check_540e00300e52_46 : Rule :=
  ⟨"年度移民任务及项目投资计划", .subject, "应确定库区各区县（自治县）及有关单位的年度移民任务，落实相应的投资额度"⟩
theorem rule_540e00300e52_46 (e : Evidence) :
    review check_540e00300e52_46 e = .supports ↔ e.scope check_540e00300e52_46.lead = .yes ∧
      e.subject check_540e00300e52_46.lead = .yes ∧ frameMatches check_540e00300e52_46 e = .yes ∧ e.excepted = .no ∧
      found check_540e00300e52_46 e true = true ∧ found check_540e00300e52_46 e false = false :=
  support_iff check_540e00300e52_46 e
example : tests check_540e00300e52_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十四条（节选）　按国家规定返还的库区移民耕地占用税，应由区县（自治县）人民政府统筹，全额用于农村移民生产安置补助，以及库区为农村移民服务的基础设施和高效生态农业项目建设。
单字义务词与主语或事项与履行记录
-/
def check_540e00300e52_54 : Rule :=
  ⟨"按国家规定返还的库区移民耕地占用税，", .subject, "应由区县（自治县）人民政府统筹，全额用于农村移民生产安置补助，以及库区为农村移民服务的基础设施和高效生态农业项目建设"⟩
theorem rule_540e00300e52_54 (e : Evidence) :
    review check_540e00300e52_54 e = .supports ↔ e.scope check_540e00300e52_54.lead = .yes ∧
      e.subject check_540e00300e52_54.lead = .yes ∧ frameMatches check_540e00300e52_54 e = .yes ∧ e.excepted = .no ∧
      found check_540e00300e52_54 e true = true ∧ found check_540e00300e52_54 e false = false :=
  support_iff check_540e00300e52_54 e
example : tests check_540e00300e52_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十九条（节选）　按照国家规定不予补偿的外迁移民的原有的固定资产，可采取市场拍卖、租赁及转让等方式处置，迁出地的各级人民政府及相关部门应给予帮助，依法减免有关税费。
单字义务词与主语或事项与履行记录
-/
def check_540e00300e52_59 : Rule :=
  ⟨"按照国家规定不予补偿的外迁移民的原有的固定资产，可采取市场拍卖、租赁及转让等方式处置，迁出地的各级人民政府及相关部门", .subject, "应给予帮助，依法减免有关税费"⟩
theorem rule_540e00300e52_59 (e : Evidence) :
    review check_540e00300e52_59 e = .supports ↔ e.scope check_540e00300e52_59.lead = .yes ∧
      e.subject check_540e00300e52_59.lead = .yes ∧ frameMatches check_540e00300e52_59 e = .yes ∧ e.excepted = .no ∧
      found check_540e00300e52_59 e true = true ∧ found check_540e00300e52_59 e false = false :=
  support_iff check_540e00300e52_59 e
example : tests check_540e00300e52_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第六十条（节选）　市内接受外迁移民安置地的各级人民政府应制定移民生产过渡期、移民困难户、移民子女入学、移民劳务等方面的优惠措施，组织开展帮扶工作，为移民逐步提高生活水平创造条件。
单字义务词与主语或事项与履行记录
-/
def check_540e00300e52_60 : Rule :=
  ⟨"市内接受外迁移民安置地的各级人民政府", .subject, "应制定移民生产过渡期、移民困难户、移民子女入学、移民劳务等方面的优惠措施，组织开展帮扶工作，为移民逐步提高生活水平创造条件"⟩
theorem rule_540e00300e52_60 (e : Evidence) :
    review check_540e00300e52_60 e = .supports ↔ e.scope check_540e00300e52_60.lead = .yes ∧
      e.subject check_540e00300e52_60.lead = .yes ∧ frameMatches check_540e00300e52_60 e = .yes ∧ e.excepted = .no ∧
      found check_540e00300e52_60 e true = true ∧ found check_540e00300e52_60 e false = false :=
  support_iff check_540e00300e52_60 e
example : tests check_540e00300e52_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第三条（节选）　惩治拐卖妇女、儿童的违法犯罪，应坚持综合治理的方针，实行打击和防范相结合、专门机关和群众路线相结合的原则。
单字义务词与主语或事项与履行记录
-/
def check_bf225a005086_3 : Rule :=
  ⟨"惩治拐卖妇女、儿童的违法犯罪，", .subject, "应坚持综合治理的方针，实行打击和防范相结合、专门机关和群众路线相结合的原则"⟩
theorem rule_bf225a005086_3 (e : Evidence) :
    review check_bf225a005086_3 e = .supports ↔ e.scope check_bf225a005086_3.lead = .yes ∧
      e.subject check_bf225a005086_3.lead = .yes ∧ frameMatches check_bf225a005086_3 e = .yes ∧ e.excepted = .no ∧
      found check_bf225a005086_3 e true = true ∧ found check_bf225a005086_3 e false = false :=
  support_iff check_bf225a005086_3 e
example : tests check_bf225a005086_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十六条（节选）　各区县（自治县）和乡（镇）人民政府对散居少数民族中的贫困户，应在生产、生活方面给予适当照顾或救济。
单字义务词与主语或事项与履行记录
-/
def check_e64bb3ae9cd4_16 : Rule :=
  ⟨"各区县（自治县）和乡（镇）人民政府对散居少数民族中的贫困户，", .subject, "应在生产、生活方面给予适当照顾或救济"⟩
theorem rule_e64bb3ae9cd4_16 (e : Evidence) :
    review check_e64bb3ae9cd4_16 e = .supports ↔ e.scope check_e64bb3ae9cd4_16.lead = .yes ∧
      e.subject check_e64bb3ae9cd4_16.lead = .yes ∧ frameMatches check_e64bb3ae9cd4_16 e = .yes ∧ e.excepted = .no ∧
      found check_e64bb3ae9cd4_16 e true = true ∧ found check_e64bb3ae9cd4_16 e false = false :=
  support_iff check_e64bb3ae9cd4_16 e
example : tests check_e64bb3ae9cd4_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第二条（节选）　在本市行政区域内从事烟草专卖品生产经营、专卖管理活动的单位和个人均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_a833291cc530_2 : Rule :=
  ⟨"在本市行政区域内从事烟草专卖品生产经营、专卖管理活动的单位和个人均", .subject, "应遵守本条例"⟩
theorem rule_a833291cc530_2 (e : Evidence) :
    review check_a833291cc530_2 e = .supports ↔ e.scope check_a833291cc530_2.lead = .yes ∧
      e.subject check_a833291cc530_2.lead = .yes ∧ frameMatches check_a833291cc530_2 e = .yes ∧ e.excepted = .no ∧
      found check_a833291cc530_2 e true = true ∧ found check_a833291cc530_2 e false = false :=
  support_iff check_a833291cc530_2 e
example : tests check_a833291cc530_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十四条（节选）　从事烟草制品批发业务的，应按烟草专卖法及其实施条例的规定，取得烟草专卖批发企业许可证并依法取得工商营业执照后，在规定的经营范围和地域范围内从事烟草制品的批发业务。
单字义务词与前件与履行记录
-/
def check_a833291cc530_14 : Rule :=
  ⟨"从事烟草制品批发业务的，", .condition, "应按烟草专卖法及其实施条例的规定，取得烟草专卖批发企业许可证并依法取得工商营业执照后，在规定的经营范围和地域范围内从事烟草制品的批发业务"⟩
theorem rule_a833291cc530_14 (e : Evidence) :
    review check_a833291cc530_14 e = .supports ↔ e.scope check_a833291cc530_14.lead = .yes ∧
      e.subject check_a833291cc530_14.lead = .yes ∧ frameMatches check_a833291cc530_14 e = .yes ∧ e.excepted = .no ∧
      found check_a833291cc530_14 e true = true ∧ found check_a833291cc530_14 e false = false :=
  support_iff check_a833291cc530_14 e
example : tests check_a833291cc530_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第二十条（节选）　储存烟草专卖品应持有合法有效证明。
单字义务词与主语或事项与履行记录
-/
def check_a833291cc530_20 : Rule :=
  ⟨"储存烟草专卖品", .subject, "应持有合法有效证明"⟩
theorem rule_a833291cc530_20 (e : Evidence) :
    review check_a833291cc530_20 e = .supports ↔ e.scope check_a833291cc530_20.lead = .yes ∧
      e.subject check_a833291cc530_20.lead = .yes ∧ frameMatches check_a833291cc530_20 e = .yes ∧ e.excepted = .no ∧
      found check_a833291cc530_20 e true = true ∧ found check_a833291cc530_20 e false = false :=
  support_iff check_a833291cc530_20 e
example : tests check_a833291cc530_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第二十二条（节选）　市内跨区县（自治县）运输烟草专卖品，应持有市烟草专卖行政主管部门或其授权（委托）机构签发的准运证。
单字义务词与主语或事项与履行记录
-/
def check_a833291cc530_22 : Rule :=
  ⟨"市内跨区县（自治县）运输烟草专卖品，", .subject, "应持有市烟草专卖行政主管部门或其授权（委托）机构签发的准运证"⟩
theorem rule_a833291cc530_22 (e : Evidence) :
    review check_a833291cc530_22 e = .supports ↔ e.scope check_a833291cc530_22.lead = .yes ∧
      e.subject check_a833291cc530_22.lead = .yes ∧ frameMatches check_a833291cc530_22 e = .yes ∧ e.excepted = .no ∧
      found check_a833291cc530_22 e true = true ∧ found check_a833291cc530_22 e false = false :=
  support_iff check_a833291cc530_22 e
example : tests check_a833291cc530_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第三条（节选）　在本市行政区域内的机关、团体、企事业单位及其他组织（以下简称单位）和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_bd80839530a4_3 : Rule :=
  ⟨"在本市行政区域内的机关、团体、企事业单位及其他组织（以下简称单位）和个人，均", .subject, "应遵守本条例"⟩
theorem rule_bd80839530a4_3 (e : Evidence) :
    review check_bd80839530a4_3 e = .supports ↔ e.scope check_bd80839530a4_3.lead = .yes ∧
      e.subject check_bd80839530a4_3.lead = .yes ∧ frameMatches check_bd80839530a4_3 e = .yes ∧ e.excepted = .no ∧
      found check_bd80839530a4_3 e true = true ∧ found check_bd80839530a4_3 e false = false :=
  support_iff check_bd80839530a4_3 e
example : tests check_bd80839530a4_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十六条（节选）　学会办事机构所在单位应为学会开展活动提供必要的条件，并保持人员的相对稳定。
单字义务词与主语或事项与履行记录
-/
def check_0f5af2aa51fa_16 : Rule :=
  ⟨"学会办事机构所在单位", .subject, "应为学会开展活动提供必要的条件，并保持人员的相对稳定"⟩
theorem rule_0f5af2aa51fa_16 (e : Evidence) :
    review check_0f5af2aa51fa_16 e = .supports ↔ e.scope check_0f5af2aa51fa_16.lead = .yes ∧
      e.subject check_0f5af2aa51fa_16.lead = .yes ∧ frameMatches check_0f5af2aa51fa_16 e = .yes ∧ e.excepted = .no ∧
      found check_0f5af2aa51fa_16 e true = true ∧ found check_0f5af2aa51fa_16 e false = false :=
  support_iff check_0f5af2aa51fa_16 e
example : tests check_0f5af2aa51fa_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第二十三条（节选）　本市行政区域内的各级科协、学会、机关、企业事业单位和个人应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_0f5af2aa51fa_23 : Rule :=
  ⟨"本市行政区域内的各级科协、学会、机关、企业事业单位和个人", .subject, "应遵守本条例"⟩
theorem rule_0f5af2aa51fa_23 (e : Evidence) :
    review check_0f5af2aa51fa_23 e = .supports ↔ e.scope check_0f5af2aa51fa_23.lead = .yes ∧
      e.subject check_0f5af2aa51fa_23.lead = .yes ∧ frameMatches check_0f5af2aa51fa_23 e = .yes ∧ e.excepted = .no ∧
      found check_0f5af2aa51fa_23 e true = true ∧ found check_0f5af2aa51fa_23 e false = false :=
  support_iff check_0f5af2aa51fa_23 e
example : tests check_0f5af2aa51fa_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第四条（节选）　绿化工作应坚持统一领导、统一规划、分类指导、各负其责、分期实施、限期绿化，依靠科学技术，实行树竹、灌木、花草相结合和生态效益、经济效益、社会效益并重。
单字义务词与主语或事项与履行记录
-/
def check_6a51f6bb66ea_4 : Rule :=
  ⟨"绿化工作", .subject, "应坚持统一领导、统一规划、分类指导、各负其责、分期实施、限期绿化，依靠科学技术，实行树竹、灌木、花草相结合和生态效益、经济效益、社会效益并重"⟩
theorem rule_6a51f6bb66ea_4 (e : Evidence) :
    review check_6a51f6bb66ea_4 e = .supports ↔ e.scope check_6a51f6bb66ea_4.lead = .yes ∧
      e.subject check_6a51f6bb66ea_4.lead = .yes ∧ frameMatches check_6a51f6bb66ea_4 e = .yes ∧ e.excepted = .no ∧
      found check_6a51f6bb66ea_4 e true = true ∧ found check_6a51f6bb66ea_4 e false = false :=
  support_iff check_6a51f6bb66ea_4 e
example : tests check_6a51f6bb66ea_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第九条（节选）　农村宜林、宜竹、宜草的荒山、荒坡、荒地、荒滩、荒原、疏林地和村旁、宅旁、水旁、路旁的空隙地，城市现有宜于绿化的土地和按城市总体规划确定的绿化用地，应纳入绿化规划。
单字义务词与主语或事项与履行记录
-/
def check_6a51f6bb66ea_9 : Rule :=
  ⟨"农村宜林、宜竹、宜草的荒山、荒坡、荒地、荒滩、荒原、疏林地和村旁、宅旁、水旁、路旁的空隙地，城市现有宜于绿化的土地和按城市总体规划确定的绿化用地，", .subject, "应纳入绿化规划"⟩
theorem rule_6a51f6bb66ea_9 (e : Evidence) :
    review check_6a51f6bb66ea_9 e = .supports ↔ e.scope check_6a51f6bb66ea_9.lead = .yes ∧
      e.subject check_6a51f6bb66ea_9.lead = .yes ∧ frameMatches check_6a51f6bb66ea_9 e = .yes ∧ e.excepted = .no ∧
      found check_6a51f6bb66ea_9 e true = true ∧ found check_6a51f6bb66ea_9 e false = false :=
  support_iff check_6a51f6bb66ea_9 e
example : tests check_6a51f6bb66ea_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第三条（节选）　市、区县（自治县）人民政府应加强对蚕种管理工作的领导，对蚕品种资源的搜集、整理、保存和家蚕品种选育、审定、生产、冷藏、供应、推广工作给予扶持，鼓励蚕种生产者和使用者采用先进的科学技术，保障蚕丝业健康发展。
单字义务词与主语或事项与履行记录
-/
def check_bc4b0a915e8e_3 : Rule :=
  ⟨"市、区县（自治县）人民政府", .subject, "应加强对蚕种管理工作的领导，对蚕品种资源的搜集、整理、保存和家蚕品种选育、审定、生产、冷藏、供应、推广工作给予扶持，鼓励蚕种生产者和使用者采用先进的科学技术，保障蚕丝业健康发展"⟩
theorem rule_bc4b0a915e8e_3 (e : Evidence) :
    review check_bc4b0a915e8e_3 e = .supports ↔ e.scope check_bc4b0a915e8e_3.lead = .yes ∧
      e.subject check_bc4b0a915e8e_3.lead = .yes ∧ frameMatches check_bc4b0a915e8e_3 e = .yes ∧ e.excepted = .no ∧
      found check_bc4b0a915e8e_3 e true = true ∧ found check_bc4b0a915e8e_3 e false = false :=
  support_iff check_bc4b0a915e8e_3 e
example : tests check_bc4b0a915e8e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第十七条（节选）　行政事业性收费经批准设定后，需调高收费标准，扩大收费范围，增加收费频次的，市人民政府有关主管部门或区县（自治县）人民政府应按本条例第十条、第十一条、第十三条和第十四条的规定办理。
单字义务词与前件与履行记录
-/
def check_c7cd60342733_17 : Rule :=
  ⟨"行政事业性收费经批准设定后，需调高收费标准，扩大收费范围，增加收费频次的，市人民政府有关主管部门或区县（自治县）人民政府", .condition, "应按本条例第十条、第十一条、第十三条和第十四条的规定办理"⟩
theorem rule_c7cd60342733_17 (e : Evidence) :
    review check_c7cd60342733_17 e = .supports ↔ e.scope check_c7cd60342733_17.lead = .yes ∧
      e.subject check_c7cd60342733_17.lead = .yes ∧ frameMatches check_c7cd60342733_17 e = .yes ∧ e.excepted = .no ∧
      found check_c7cd60342733_17 e true = true ∧ found check_c7cd60342733_17 e false = false :=
  support_iff check_c7cd60342733_17 e
example : tests check_c7cd60342733_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二十五条（节选）　由收费单位直接收取的资金，应在财政部门规定的时间内及时缴入同级国库或财政专户。
单字义务词与主语或事项与履行记录
-/
def check_c7cd60342733_25 : Rule :=
  ⟨"由收费单位直接收取的资金，", .subject, "应在财政部门规定的时间内及时缴入同级国库或财政专户"⟩
theorem rule_c7cd60342733_25 (e : Evidence) :
    review check_c7cd60342733_25 e = .supports ↔ e.scope check_c7cd60342733_25.lead = .yes ∧
      e.subject check_c7cd60342733_25.lead = .yes ∧ frameMatches check_c7cd60342733_25 e = .yes ∧ e.excepted = .no ∧
      found check_c7cd60342733_25 e true = true ∧ found check_c7cd60342733_25 e false = false :=
  support_iff check_c7cd60342733_25 e
example : tests check_c7cd60342733_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第十五条（节选）　重要计算机信息系统的使用单位发现计算机信息系统出现安全问题，应及时处理，并报告公安机关。
单字义务词与主语或事项与履行记录
-/
def check_8424cf1e4166_15 : Rule :=
  ⟨"重要计算机信息系统的使用单位发现计算机信息系统出现安全问题，", .subject, "应及时处理，并报告公安机关"⟩
theorem rule_8424cf1e4166_15 (e : Evidence) :
    review check_8424cf1e4166_15 e = .supports ↔ e.scope check_8424cf1e4166_15.lead = .yes ∧
      e.subject check_8424cf1e4166_15.lead = .yes ∧ frameMatches check_8424cf1e4166_15 e = .yes ∧ e.excepted = .no ∧
      found check_8424cf1e4166_15 e true = true ∧ found check_8424cf1e4166_15 e false = false :=
  support_iff check_8424cf1e4166_15 e
example : tests check_8424cf1e4166_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
