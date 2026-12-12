import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第五条（节选）　企业、机构和个人必须遵守中华人民共和国法律、法规和本条例的有关规定。
遵守执行核对
-/
def check_de36b2fe3259_5 : Rule := ⟨"企业、机构和个人", none, .observe, "中华人民共和国法律、法规和本条例的有关规定",
    "中华人民共和国法律、法规和本条例的有关规定", [], none⟩
theorem rule_de36b2fe3259_5 (e : Evidence) :
    review check_de36b2fe3259_5 e = .unmet ↔ gap check_de36b2fe3259_5 e :=
  gap_iff check_de36b2fe3259_5 e
example : tests check_de36b2fe3259_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三条（节选）　全域治水应当坚持科学规划、系统治理、空间均衡、全民参与的原则。
原则适用核对
-/
def check_7b43cc60864e_3 : Rule := ⟨"全域治水", none, .principle, "科学规划、系统治理、空间均衡、全民参与的原则",
    "科学规划、系统治理、空间均衡、全民参与的原则", [], none⟩
theorem rule_7b43cc60864e_3 (e : Evidence) :
    review check_7b43cc60864e_3 e = .unmet ↔ gap check_7b43cc60864e_3 e :=
  gap_iff check_7b43cc60864e_3 e
example : tests check_7b43cc60864e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十四条（节选）　实行饮用水水源保护区制度，任何单位和个人应当遵守饮用水水源保护区的保护规定。
遵守执行核对
-/
def check_7b43cc60864e_24 : Rule := ⟨"实行饮用水水源保护区制度，任何单位和个人", none, .observe, "饮用水水源保护区的保护规定",
    "饮用水水源保护区的保护规定", [], none⟩
theorem rule_7b43cc60864e_24 (e : Evidence) :
    review check_7b43cc60864e_24 e = .unmet ↔ gap check_7b43cc60864e_24 e :=
  gap_iff check_7b43cc60864e_24 e
example : tests check_7b43cc60864e_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第八条（节选）　农业技术推广应当遵循农业技术推广机构、科技人员和农业劳动者相结合的原则。
原则适用核对
-/
def check_10ebe3a58610_8 : Rule := ⟨"农业技术推广", none, .principle, "农业技术推广机构、科技人员和农业劳动者相结合的原则",
    "农业技术推广机构、科技人员和农业劳动者相结合的原则", [], none⟩
theorem rule_10ebe3a58610_8 (e : Evidence) :
    review check_10ebe3a58610_8 e = .unmet ↔ gap check_10ebe3a58610_8 e :=
  gap_iff check_10ebe3a58610_8 e
example : tests check_10ebe3a58610_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第五条（节选）　市文物、文化和旅游、发展和改革、财政、住房保障和房产管理、城市管理、生态环境、教育、民政、民族与宗教等有关主管部门和园林部门、消防救援机构，应当按照各自职责，协同实施本条例。
依规办理核对
-/
def check_25f57fdafde8_5 : Rule := ⟨"市文物、文化和旅游、发展和改革、财政、住房保障和房产管理、城市管理、生态环境、教育、民政、民族与宗教等有关主管部门和园林部门、消防救援机构，", none, .applyRule, "各自职责",
    "各自职责", [], some "协同实施本条例"⟩
theorem rule_25f57fdafde8_5 (e : Evidence) :
    review check_25f57fdafde8_5 e = .unmet ↔ gap check_25f57fdafde8_5 e :=
  gap_iff check_25f57fdafde8_5 e
example : tests check_25f57fdafde8_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第四条（节选）　古树名木保护管理应当遵循政府主导、属地管理、社会参与、原地保护、科学管护、合理利用的原则。
原则适用核对
-/
def check_b3096f3b2d62_4 : Rule := ⟨"古树名木保护管理", none, .principle, "政府主导、属地管理、社会参与、原地保护、科学管护、合理利用的原则",
    "政府主导、属地管理、社会参与、原地保护、科学管护、合理利用的原则", [], none⟩
theorem rule_b3096f3b2d62_4 (e : Evidence) :
    review check_b3096f3b2d62_4 e = .unmet ↔ gap check_b3096f3b2d62_4 e :=
  gap_iff check_b3096f3b2d62_4 e
example : tests check_b3096f3b2d62_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第二条（节选）　凡在福州市城区勘查、开采、取用温泉以及在温泉保护区内进行建设、施工的单位和个人，必须遵守本办法。
遵守执行核对
-/
def check_dd06532b5e90_2 : Rule := ⟨"凡在福州市城区勘查、开采、取用温泉以及在温泉保护区内进行建设、施工的单位和个人，", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_dd06532b5e90_2 (e : Evidence) :
    review check_dd06532b5e90_2 e = .unmet ↔ gap check_dd06532b5e90_2 e :=
  gap_iff check_dd06532b5e90_2 e
example : tests check_dd06532b5e90_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二条（节选）　在本市行政区域内的城市供水、用水和管理活动，应当遵守本办法。
遵守执行核对
-/
def check_d57f67a8d2c5_2 : Rule := ⟨"在本市行政区域内的城市供水、用水和管理活动，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_d57f67a8d2c5_2 (e : Evidence) :
    review check_d57f67a8d2c5_2 e = .unmet ↔ gap check_d57f67a8d2c5_2 e :=
  gap_iff check_d57f67a8d2c5_2 e
example : tests check_d57f67a8d2c5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第三条（节选）　城市养犬管理活动应当遵循政府依法管理、养犬人自觉、社会组织自律、基层组织参与、社会公众监督相结合的原则。
原则适用核对
-/
def check_a9d12d9a9870_3 : Rule := ⟨"城市养犬管理活动", none, .principle, "政府依法管理、养犬人自觉、社会组织自律、基层组织参与、社会公众监督相结合的原则",
    "政府依法管理、养犬人自觉、社会组织自律、基层组织参与、社会公众监督相结合的原则", [], none⟩
theorem rule_a9d12d9a9870_3 (e : Evidence) :
    review check_a9d12d9a9870_3 e = .unmet ↔ gap check_a9d12d9a9870_3 e :=
  gap_iff check_a9d12d9a9870_3 e
example : tests check_a9d12d9a9870_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第十条（节选）　市、县（市、区）人民政府每年应当依据重点大气污染物排放总量控制指标，控制或者削减大气污染物排放总量。
依规办理核对
-/
def check_d6b2df6b6a33_10 : Rule := ⟨"市、县（市、区）人民政府每年", none, .applyRule, "重点大气污染物排放总量控制指标",
    "重点大气污染物排放总量控制指标", [], some "控制或者削减大气污染物排放总量"⟩
theorem rule_d6b2df6b6a33_10 (e : Evidence) :
    review check_d6b2df6b6a33_10 e = .unmet ↔ gap check_d6b2df6b6a33_10 e :=
  gap_iff check_d6b2df6b6a33_10 e
example : tests check_d6b2df6b6a33_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二条（节选）　在本市城市范围内，一切单位和个人必须遵守本办法。
遵守执行核对
-/
def check_37220ab34002_2 : Rule := ⟨"在本市城市范围内，一切单位和个人", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_37220ab34002_2 (e : Evidence) :
    review check_37220ab34002_2 e = .unmet ↔ gap check_37220ab34002_2 e :=
  gap_iff check_37220ab34002_2 e
example : tests check_37220ab34002_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第二条（节选）　在本市中心城区从事建筑垃圾运输、消纳以及相关监督管理等活动，应当遵守本规定。
遵守执行核对
-/
def check_f4ed72f05a64_2 : Rule := ⟨"在本市中心城区从事建筑垃圾运输、消纳以及相关监督管理等活动，", none, .observe, "本规定",
    "本规定", [], none⟩
theorem rule_f4ed72f05a64_2 (e : Evidence) :
    review check_f4ed72f05a64_2 e = .unmet ↔ gap check_f4ed72f05a64_2 e :=
  gap_iff check_f4ed72f05a64_2 e
example : tests check_f4ed72f05a64_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第四条（节选）　摩崖石刻保护应当坚持保护第一、加强管理、挖掘价值、有效利用的原则。
原则适用核对
-/
def check_f727615c6232_4 : Rule := ⟨"摩崖石刻保护", none, .principle, "保护第一、加强管理、挖掘价值、有效利用的原则",
    "保护第一", ["加强管理", "挖掘价值", "有效利用"], none⟩
theorem rule_f727615c6232_4 (e : Evidence) :
    review check_f727615c6232_4 e = .unmet ↔ gap check_f727615c6232_4 e :=
  gap_iff check_f727615c6232_4 e
example : tests check_f727615c6232_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三条（节选）　海上交通安全管理应当坚持安全第一、预防为主、便利通行、依法管理的原则。
原则适用核对
-/
def check_229fb5a4feb6_3 : Rule := ⟨"海上交通安全管理", none, .principle, "安全第一、预防为主、便利通行、依法管理的原则",
    "安全第一、预防为主、便利通行、依法管理的原则", [], none⟩
theorem rule_229fb5a4feb6_3 (e : Evidence) :
    review check_229fb5a4feb6_3 e = .unmet ↔ gap check_229fb5a4feb6_3 e :=
  gap_iff check_229fb5a4feb6_3 e
example : tests check_229fb5a4feb6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三条（节选）　凡在本市行政区域内从事生产、储存、输配、销售、使用燃气和进行燃气工程的设计、施工，以及燃气设施、器具的销售、安装、维修等活动的单位和个人，必须遵守本办法。
遵守执行核对
-/
def check_101afdfa5aa6_3 : Rule := ⟨"凡在本市行政区域内从事生产、储存、输配、销售、使用燃气和进行燃气工程的设计、施工，以及燃气设施、器具的销售、安装、维修等活动的单位和个人，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_101afdfa5aa6_3 (e : Evidence) :
    review check_101afdfa5aa6_3 e = .unmet ↔ gap check_101afdfa5aa6_3 e :=
  gap_iff check_101afdfa5aa6_3 e
example : tests check_101afdfa5aa6_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第二条（节选）　在本市行政区域内的单位和个人，应当遵守本规定。
遵守执行核对
-/
def check_64e94754a8af_2 : Rule := ⟨"在本市行政区域内的单位和个人，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_64e94754a8af_2 (e : Evidence) :
    review check_64e94754a8af_2 e = .unmet ↔ gap check_64e94754a8af_2 e :=
  gap_iff check_64e94754a8af_2 e
example : tests check_64e94754a8af_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第九条（节选）　开发区内任何单位和个人，必须遵守中华人民共和国法律、法规和本条例。
遵守执行核对
-/
def check_de5e858c9b1f_9 : Rule := ⟨"开发区内任何单位和个人，", none, .observe, "中华人民共和国法律、法规和本条例",
    "中华人民共和国法律、法规和本条例", [], none⟩
theorem rule_de5e858c9b1f_9 (e : Evidence) :
    review check_de5e858c9b1f_9 e = .unmet ↔ gap check_de5e858c9b1f_9 e :=
  gap_iff check_de5e858c9b1f_9 e
example : tests check_de5e858c9b1f_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十四条（节选）　轨道交通规划、建设应当符合环境保护、文物保护和土地集约化利用的要求。
符合要求核对
-/
def check_c1c8ed7b74ac_14 : Rule := ⟨"轨道交通规划、建设", none, .matchRule, "环境保护、文物保护和土地集约化利用的要求",
    "环境保护、文物保护和土地集约化利用的要求", [], none⟩
theorem rule_c1c8ed7b74ac_14 (e : Evidence) :
    review check_c1c8ed7b74ac_14 e = .unmet ↔ gap check_c1c8ed7b74ac_14 e :=
  gap_iff check_c1c8ed7b74ac_14 e
example : tests check_c1c8ed7b74ac_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十七条（节选）　原有的有碍景观的设施，应当按照规划要求进行美化、改造或者拆除。
依规办理核对
-/
def check_f0449ff03fe0_17 : Rule := ⟨"原有的有碍景观的设施，", none, .applyRule, "规划要求",
    "规划要求", [], some "进行美化、改造或者拆除"⟩
theorem rule_f0449ff03fe0_17 (e : Evidence) :
    review check_f0449ff03fe0_17 e = .unmet ↔ gap check_f0449ff03fe0_17 e :=
  gap_iff check_f0449ff03fe0_17 e
example : tests check_f0449ff03fe0_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第三条（节选）　在本市行政区域范围内从事食用农产品生产、加工、经营的单位和个人必须遵守本办法。
遵守执行核对
-/
def check_f6bc89bb9f93_3 : Rule := ⟨"在本市行政区域范围内从事食用农产品生产、加工、经营的单位和个人", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_f6bc89bb9f93_3 (e : Evidence) :
    review check_f6bc89bb9f93_3 e = .unmet ↔ gap check_f6bc89bb9f93_3 e :=
  gap_iff check_f6bc89bb9f93_3 e
example : tests check_f6bc89bb9f93_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第九条（节选）　开发区内的单位和个人，必须遵守中华人民共和国的法律、法规和本条例。
遵守执行核对
-/
def check_30687452a989_9 : Rule := ⟨"开发区内的单位和个人，", none, .observe, "中华人民共和国的法律、法规和本条例",
    "中华人民共和国的法律、法规和本条例", [], none⟩
theorem rule_30687452a989_9 (e : Evidence) :
    review check_30687452a989_9 e = .unmet ↔ gap check_30687452a989_9 e :=
  gap_iff check_30687452a989_9 e
example : tests check_30687452a989_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
