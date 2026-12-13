import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十条（节选）　决定代理检察长，须由省人民检察院报最高人民检察院和全国人民代表大会常务委员会备案。
单字义务词与主语或事项与履行记录
-/
def check_8b1f4985a375_20 : Rule :=
  ⟨"决定代理检察长，", .subject, "须由省人民检察院报最高人民检察院和全国人民代表大会常务委员会备案"⟩
theorem rule_8b1f4985a375_20 (e : Evidence) :
    review check_8b1f4985a375_20 e = .supports ↔ e.scope check_8b1f4985a375_20.lead = .yes ∧
      e.subject check_8b1f4985a375_20.lead = .yes ∧ frameMatches check_8b1f4985a375_20 e = .yes ∧ e.excepted = .no ∧
      found check_8b1f4985a375_20 e true = true ∧ found check_8b1f4985a375_20 e false = false :=
  support_iff check_8b1f4985a375_20 e
example : tests check_8b1f4985a375_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十九条（节选）　经营者、使用者应按时完成下达的防治任务；
单字义务词与主语或事项与履行记录
-/
def check_fab2807a45f4_29 : Rule :=
  ⟨"经营者、使用者", .subject, "应按时完成下达的防治任务"⟩
theorem rule_fab2807a45f4_29 (e : Evidence) :
    review check_fab2807a45f4_29 e = .supports ↔ e.scope check_fab2807a45f4_29.lead = .yes ∧
      e.subject check_fab2807a45f4_29.lead = .yes ∧ frameMatches check_fab2807a45f4_29 e = .yes ∧ e.excepted = .no ∧
      found check_fab2807a45f4_29 e true = true ∧ found check_fab2807a45f4_29 e false = false :=
  support_iff check_fab2807a45f4_29 e
example : tests check_fab2807a45f4_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第三十一条（节选）　在国家和地方重点保护野生动物的主要生息繁衍地区、水域，重点保护野生植物物种的集中分布区域以及具有代表性的自然生态区域，都应建立自然保护区。
单字义务词与主语或事项与履行记录
-/
def check_fab2807a45f4_31 : Rule :=
  ⟨"在国家和地方重点保护野生动物的主要生息繁衍地区、水域，重点保护野生植物物种的集中分布区域以及具有代表性的自然生态区域，都", .subject, "应建立自然保护区"⟩
theorem rule_fab2807a45f4_31 (e : Evidence) :
    review check_fab2807a45f4_31 e = .supports ↔ e.scope check_fab2807a45f4_31.lead = .yes ∧
      e.subject check_fab2807a45f4_31.lead = .yes ∧ frameMatches check_fab2807a45f4_31 e = .yes ∧ e.excepted = .no ∧
      found check_fab2807a45f4_31 e true = true ∧ found check_fab2807a45f4_31 e false = false :=
  support_iff check_fab2807a45f4_31 e
example : tests check_fab2807a45f4_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第二十八条（节选）　如属双方的过错，根据实际情况，由双方分别承担各自应负的违约责任。
单字义务词与主语或事项与履行记录
-/
def check_77494c24e603_28 : Rule :=
  ⟨"如属双方的过错，根据实际情况，由双方分别承担各自", .subject, "应负的违约责任"⟩
theorem rule_77494c24e603_28 (e : Evidence) :
    review check_77494c24e603_28 e = .supports ↔ e.scope check_77494c24e603_28.lead = .yes ∧
      e.subject check_77494c24e603_28.lead = .yes ∧ frameMatches check_77494c24e603_28 e = .yes ∧ e.excepted = .no ∧
      found check_77494c24e603_28 e true = true ∧ found check_77494c24e603_28 e false = false :=
  support_iff check_77494c24e603_28 e
example : tests check_77494c24e603_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二条（节选）　我省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位），均应遵守《工会法》和本规定。
单字义务词与主语或事项与履行记录
-/
def check_d70e081f13f4_2 : Rule :=
  ⟨"我省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位），均", .subject, "应遵守《工会法》和本规定"⟩
theorem rule_d70e081f13f4_2 (e : Evidence) :
    review check_d70e081f13f4_2 e = .supports ↔ e.scope check_d70e081f13f4_2.lead = .yes ∧
      e.subject check_d70e081f13f4_2.lead = .yes ∧ frameMatches check_d70e081f13f4_2 e = .yes ∧ e.excepted = .no ∧
      found check_d70e081f13f4_2 e true = true ∧ found check_d70e081f13f4_2 e false = false :=
  support_iff check_d70e081f13f4_2 e
example : tests check_d70e081f13f4_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二条（节选）　各级人民政府应制定教师队伍建设规划，加强尊师重教的宣传工作，为教师办实事，在全社会形成尊师重教的风尚；
单字义务词与主语或事项与履行记录
-/
def check_1f943f699e04_2 : Rule :=
  ⟨"各级人民政府", .subject, "应制定教师队伍建设规划，加强尊师重教的宣传工作，为教师办实事，在全社会形成尊师重教的风尚"⟩
theorem rule_1f943f699e04_2 (e : Evidence) :
    review check_1f943f699e04_2 e = .supports ↔ e.scope check_1f943f699e04_2.lead = .yes ∧
      e.subject check_1f943f699e04_2.lead = .yes ∧ frameMatches check_1f943f699e04_2 e = .yes ∧ e.excepted = .no ∧
      found check_1f943f699e04_2 e true = true ∧ found check_1f943f699e04_2 e false = false :=
  support_iff check_1f943f699e04_2 e
example : tests check_1f943f699e04_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十四条（节选）　各级人民政府及有关部门应将教师住房建设纳入城市住宅建设规划，并在城市统建住宅中，向教师提供一定比例的住房；
单字义务词与主语或事项与履行记录
-/
def check_1f943f699e04_24 : Rule :=
  ⟨"各级人民政府及有关部门", .subject, "应将教师住房建设纳入城市住宅建设规划，并在城市统建住宅中，向教师提供一定比例的住房"⟩
theorem rule_1f943f699e04_24 (e : Evidence) :
    review check_1f943f699e04_24 e = .supports ↔ e.scope check_1f943f699e04_24.lead = .yes ∧
      e.subject check_1f943f699e04_24.lead = .yes ∧ frameMatches check_1f943f699e04_24 e = .yes ∧ e.excepted = .no ∧
      found check_1f943f699e04_24 e true = true ∧ found check_1f943f699e04_24 e false = false :=
  support_iff check_1f943f699e04_24 e
example : tests check_1f943f699e04_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十五条（节选）　国家机关、企业事业单位和其他社会组织向职工租赁或出售住房时，职工配偶是教师的，在同等条件下应优先予以照顾。
单字义务词与前件与履行记录
-/
def check_1f943f699e04_25 : Rule :=
  ⟨"国家机关、企业事业单位和其他社会组织向职工租赁或出售住房时，职工配偶是教师的，在同等条件下", .condition, "应优先予以照顾"⟩
theorem rule_1f943f699e04_25 (e : Evidence) :
    review check_1f943f699e04_25 e = .supports ↔ e.scope check_1f943f699e04_25.lead = .yes ∧
      e.subject check_1f943f699e04_25.lead = .yes ∧ frameMatches check_1f943f699e04_25 e = .yes ∧ e.excepted = .no ∧
      found check_1f943f699e04_25 e true = true ∧ found check_1f943f699e04_25 e false = false :=
  support_iff check_1f943f699e04_25 e
example : tests check_1f943f699e04_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十八条（节选）　有条件的乡（镇），应建立国家补助、集体支付工资的教师福利基金。
单字义务词与主语或事项与履行记录
-/
def check_1f943f699e04_28 : Rule :=
  ⟨"有条件的乡（镇），", .subject, "应建立国家补助、集体支付工资的教师福利基金"⟩
theorem rule_1f943f699e04_28 (e : Evidence) :
    review check_1f943f699e04_28 e = .supports ↔ e.scope check_1f943f699e04_28.lead = .yes ∧
      e.subject check_1f943f699e04_28.lead = .yes ∧ frameMatches check_1f943f699e04_28 e = .yes ∧ e.excepted = .no ∧
      found check_1f943f699e04_28 e true = true ∧ found check_1f943f699e04_28 e false = false :=
  support_iff check_1f943f699e04_28 e
example : tests check_1f943f699e04_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十六条（节选）　对正在执行救灾、救护任务并标有红十字标志和紧急救助标志的交通工具，应优先通行，免收路、桥通行费。
单字义务词与主语或事项与履行记录
-/
def check_1a986b50da23_16 : Rule :=
  ⟨"对正在执行救灾、救护任务并标有红十字标志和紧急救助标志的交通工具，", .subject, "应优先通行，免收路、桥通行费"⟩
theorem rule_1a986b50da23_16 (e : Evidence) :
    review check_1a986b50da23_16 e = .supports ↔ e.scope check_1a986b50da23_16.lead = .yes ∧
      e.subject check_1a986b50da23_16.lead = .yes ∧ frameMatches check_1a986b50da23_16 e = .yes ∧ e.excepted = .no ∧
      found check_1a986b50da23_16 e true = true ∧ found check_1a986b50da23_16 e false = false :=
  support_iff check_1a986b50da23_16 e
example : tests check_1a986b50da23_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第九条（节选）　流动人口到达暂住地后，应按照公安机关的规定申领《暂住证》，申报暂住户口登记或者旅客登记。
单字义务词与办理场合与履行记录
-/
def check_b3c01b660b25_9 : Rule :=
  ⟨"流动人口到达暂住地后，", .event, "应按照公安机关的规定申领《暂住证》，申报暂住户口登记或者旅客登记"⟩
theorem rule_b3c01b660b25_9 (e : Evidence) :
    review check_b3c01b660b25_9 e = .supports ↔ e.scope check_b3c01b660b25_9.lead = .yes ∧
      e.subject check_b3c01b660b25_9.lead = .yes ∧ frameMatches check_b3c01b660b25_9 e = .yes ∧ e.excepted = .no ∧
      found check_b3c01b660b25_9 e true = true ∧ found check_b3c01b660b25_9 e false = false :=
  support_iff check_b3c01b660b25_9 e
example : tests check_b3c01b660b25_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第十六条（节选）　雇用流动人口或者出租房屋给流动人口的单位或者个人，有责任监督流动人口的治安、计划生育情况，发现问题应及时向有关部门报告。
单字义务词与主语或事项与履行记录
-/
def check_b3c01b660b25_16 : Rule :=
  ⟨"雇用流动人口或者出租房屋给流动人口的单位或者个人，有责任监督流动人口的治安、计划生育情况，发现问题", .subject, "应及时向有关部门报告"⟩
theorem rule_b3c01b660b25_16 (e : Evidence) :
    review check_b3c01b660b25_16 e = .supports ↔ e.scope check_b3c01b660b25_16.lead = .yes ∧
      e.subject check_b3c01b660b25_16.lead = .yes ∧ frameMatches check_b3c01b660b25_16 e = .yes ∧ e.excepted = .no ∧
      found check_b3c01b660b25_16 e true = true ∧ found check_b3c01b660b25_16 e false = false :=
  support_iff check_b3c01b660b25_16 e
example : tests check_b3c01b660b25_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第十四条（节选）　渔业船舶应按国家渔业船舶检验局颁布的《渔业船舶法定检验规则》的规定，配备防油污设备。
单字义务词与主语或事项与履行记录
-/
def check_31a9e93aeb2b_14 : Rule :=
  ⟨"渔业船舶", .subject, "应按国家渔业船舶检验局颁布的《渔业船舶法定检验规则》的规定，配备防油污设备"⟩
theorem rule_31a9e93aeb2b_14 (e : Evidence) :
    review check_31a9e93aeb2b_14 e = .supports ↔ e.scope check_31a9e93aeb2b_14.lead = .yes ∧
      e.subject check_31a9e93aeb2b_14.lead = .yes ∧ frameMatches check_31a9e93aeb2b_14 e = .yes ∧ e.excepted = .no ∧
      found check_31a9e93aeb2b_14 e true = true ∧ found check_31a9e93aeb2b_14 e false = false :=
  support_iff check_31a9e93aeb2b_14 e
example : tests check_31a9e93aeb2b_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十一条（节选）　已登记的渔船，因故要求停止作业，应分别报告渔政、渔港监督机构，并上交有关证书。
单字义务词与主语或事项与履行记录
-/
def check_4b4d8eff6f11_21 : Rule :=
  ⟨"已登记的渔船，因故要求停止作业，", .subject, "应分别报告渔政、渔港监督机构，并上交有关证书"⟩
theorem rule_4b4d8eff6f11_21 (e : Evidence) :
    review check_4b4d8eff6f11_21 e = .supports ↔ e.scope check_4b4d8eff6f11_21.lead = .yes ∧
      e.subject check_4b4d8eff6f11_21.lead = .yes ∧ frameMatches check_4b4d8eff6f11_21 e = .yes ∧ e.excepted = .no ∧
      found check_4b4d8eff6f11_21 e true = true ∧ found check_4b4d8eff6f11_21 e false = false :=
  support_iff check_4b4d8eff6f11_21 e
example : tests check_4b4d8eff6f11_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十二条（节选）　职务船员应持有相应等级和职务的船员证书。
单字义务词与主语或事项与履行记录
-/
def check_4b4d8eff6f11_22 : Rule :=
  ⟨"职务船员", .subject, "应持有相应等级和职务的船员证书"⟩
theorem rule_4b4d8eff6f11_22 (e : Evidence) :
    review check_4b4d8eff6f11_22 e = .supports ↔ e.scope check_4b4d8eff6f11_22.lead = .yes ∧
      e.subject check_4b4d8eff6f11_22.lead = .yes ∧ frameMatches check_4b4d8eff6f11_22 e = .yes ∧ e.excepted = .no ∧
      found check_4b4d8eff6f11_22 e true = true ∧ found check_4b4d8eff6f11_22 e false = false :=
  support_iff check_4b4d8eff6f11_22 e
example : tests check_4b4d8eff6f11_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十九条（节选）　渔船的防污染设备须按有关的规定配备。
单字义务词与主语或事项与履行记录
-/
def check_4b4d8eff6f11_29 : Rule :=
  ⟨"渔船的防污染设备", .subject, "须按有关的规定配备"⟩
theorem rule_4b4d8eff6f11_29 (e : Evidence) :
    review check_4b4d8eff6f11_29 e = .supports ↔ e.scope check_4b4d8eff6f11_29.lead = .yes ∧
      e.subject check_4b4d8eff6f11_29.lead = .yes ∧ frameMatches check_4b4d8eff6f11_29 e = .yes ∧ e.excepted = .no ∧
      found check_4b4d8eff6f11_29 e true = true ∧ found check_4b4d8eff6f11_29 e false = false :=
  support_iff check_4b4d8eff6f11_29 e
example : tests check_4b4d8eff6f11_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三十六条（节选）　渔船应合理配载，不准搭客和从事载货运输。
单字义务词与主语或事项与履行记录
-/
def check_4b4d8eff6f11_36 : Rule :=
  ⟨"渔船", .subject, "应合理配载，不准搭客和从事载货运输"⟩
theorem rule_4b4d8eff6f11_36 (e : Evidence) :
    review check_4b4d8eff6f11_36 e = .supports ↔ e.scope check_4b4d8eff6f11_36.lead = .yes ∧
      e.subject check_4b4d8eff6f11_36.lead = .yes ∧ frameMatches check_4b4d8eff6f11_36 e = .yes ∧ e.excepted = .no ∧
      found check_4b4d8eff6f11_36 e true = true ∧ found check_4b4d8eff6f11_36 e false = false :=
  support_iff check_4b4d8eff6f11_36 e
example : tests check_4b4d8eff6f11_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第四条（节选）　本省行政区域内的一切单位和个人均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_e67428e3329d_4 : Rule :=
  ⟨"本省行政区域内的一切单位和个人均", .subject, "应遵守本条例"⟩
theorem rule_e67428e3329d_4 (e : Evidence) :
    review check_e67428e3329d_4 e = .supports ↔ e.scope check_e67428e3329d_4.lead = .yes ∧
      e.subject check_e67428e3329d_4.lead = .yes ∧ frameMatches check_e67428e3329d_4 e = .yes ∧ e.excepted = .no ∧
      found check_e67428e3329d_4 e true = true ∧ found check_e67428e3329d_4 e false = false :=
  support_iff check_e67428e3329d_4 e
example : tests check_e67428e3329d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第二十七条（节选）　采矿权人变更矿区范围、主要开采矿种或开采方式的，应到原登记部门重新办理采矿登记。
单字义务词与前件与履行记录
-/
def check_4d35f96b8c0c_27 : Rule :=
  ⟨"采矿权人变更矿区范围、主要开采矿种或开采方式的，", .condition, "应到原登记部门重新办理采矿登记"⟩
theorem rule_4d35f96b8c0c_27 (e : Evidence) :
    review check_4d35f96b8c0c_27 e = .supports ↔ e.scope check_4d35f96b8c0c_27.lead = .yes ∧
      e.subject check_4d35f96b8c0c_27.lead = .yes ∧ frameMatches check_4d35f96b8c0c_27 e = .yes ∧ e.excepted = .no ∧
      found check_4d35f96b8c0c_27 e true = true ∧ found check_4d35f96b8c0c_27 e false = false :=
  support_iff check_4d35f96b8c0c_27 e
example : tests check_4d35f96b8c0c_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第九条（节选）　罢免由县级以上的地方各级人民代表大会选出的代表，在人民代表大会举行会议的时候，须经人民代表大会全体代表的过半数通过；
单字义务词与主语或事项与履行记录
-/
def check_9fd599223f74_9 : Rule :=
  ⟨"罢免由县级以上的地方各级人民代表大会选出的代表，在人民代表大会举行会议的时候，", .subject, "须经人民代表大会全体代表的过半数通过"⟩
theorem rule_9fd599223f74_9 (e : Evidence) :
    review check_9fd599223f74_9 e = .supports ↔ e.scope check_9fd599223f74_9.lead = .yes ∧
      e.subject check_9fd599223f74_9.lead = .yes ∧ frameMatches check_9fd599223f74_9 e = .yes ∧ e.excepted = .no ∧
      found check_9fd599223f74_9 e true = true ∧ found check_9fd599223f74_9 e false = false :=
  support_iff check_9fd599223f74_9 e
example : tests check_9fd599223f74_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二条（节选）　凡在我省行政区域内从事计量活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_f7b27afeea21_2 : Rule :=
  ⟨"凡在我省行政区域内从事计量活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_f7b27afeea21_2 (e : Evidence) :
    review check_f7b27afeea21_2 e = .supports ↔ e.scope check_f7b27afeea21_2.lead = .yes ∧
      e.subject check_f7b27afeea21_2.lead = .yes ∧ frameMatches check_f7b27afeea21_2 e = .yes ∧ e.excepted = .no ∧
      found check_f7b27afeea21_2 e true = true ∧ found check_f7b27afeea21_2 e false = false :=
  support_iff check_f7b27afeea21_2 e
example : tests check_f7b27afeea21_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第二条（节选）　一切机关、团体、学校、部队、企业、事业单位和城乡居民以及国内外旅游者，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_0fb4fa168b77_2 : Rule :=
  ⟨"一切机关、团体、学校、部队、企业、事业单位和城乡居民以及国内外旅游者，均", .subject, "须遵守本条例"⟩
theorem rule_0fb4fa168b77_2 (e : Evidence) :
    review check_0fb4fa168b77_2 e = .supports ↔ e.scope check_0fb4fa168b77_2.lead = .yes ∧
      e.subject check_0fb4fa168b77_2.lead = .yes ∧ frameMatches check_0fb4fa168b77_2 e = .yes ∧ e.excepted = .no ∧
      found check_0fb4fa168b77_2 e true = true ∧ found check_0fb4fa168b77_2 e false = false :=
  support_iff check_0fb4fa168b77_2 e
example : tests check_0fb4fa168b77_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十条（节选）　所有风景名胜区均须编制开发建设规划，并依据规划有计划地进行建设和管理。
单字义务词与主语或事项与履行记录
-/
def check_0fb4fa168b77_10 : Rule :=
  ⟨"所有风景名胜区均", .subject, "须编制开发建设规划，并依据规划有计划地进行建设和管理"⟩
theorem rule_0fb4fa168b77_10 (e : Evidence) :
    review check_0fb4fa168b77_10 e = .supports ↔ e.scope check_0fb4fa168b77_10.lead = .yes ∧
      e.subject check_0fb4fa168b77_10.lead = .yes ∧ frameMatches check_0fb4fa168b77_10 e = .yes ∧ e.excepted = .no ∧
      found check_0fb4fa168b77_10 e true = true ∧ found check_0fb4fa168b77_10 e false = false :=
  support_iff check_0fb4fa168b77_10 e
example : tests check_0fb4fa168b77_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
