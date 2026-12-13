import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第六十五条（节选）　本条例所称乡村公共设施，是指主要为村民生产生活提供公共服务的道路、桥梁、广场、市场、停车站场、码头、物流、水利、供电、公共照明、供气、邮电、通信、教育、医疗卫生、广播电视、文化、体育、绿化、生活垃圾分类和收运处理、污水处理、公共厕所、公共墓地等设施。
地方用语在完整释义下的个案归类
-/
def check_0506156c8070_65 : Rule :=
  ⟨"乡村公共设施", "主要为村民生产生活提供公共服务的道路、桥梁、广场、市场、停车站场、码头、物流、水利、供电、公共照明、供气、邮电、通信、教育、医疗卫生、广播电视、文化、体育、绿化、生活垃圾分类和收运处理、污水处理、公共厕所、公共墓地等设施"⟩
theorem rule_0506156c8070_65 (e : Review) :
    assess check_0506156c8070_65 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0506156c8070_65.term = .yes ∧
      ((e.description check_0506156c8070_65.meaning = .yes ∧ e.usage check_0506156c8070_65.term = .no) ∨
       (e.description check_0506156c8070_65.meaning = .no ∧ e.usage check_0506156c8070_65.term = .yes)) :=
  conflict_iff check_0506156c8070_65 e
example : tests check_0506156c8070_65 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三条（节选）　本条例所称公安机关警务辅助人员，是指公安机关根据社会治安形势发展和实际工作需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员，分为文职警务辅助人员和勤务警务辅助人员。
地方用语在完整释义下的个案归类
-/
def check_0725ff15442c_3 : Rule :=
  ⟨"公安机关警务辅助人员", "公安机关根据社会治安形势发展和实际工作需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员，分为文职警务辅助人员和勤务警务辅助人员"⟩
theorem rule_0725ff15442c_3 (e : Review) :
    assess check_0725ff15442c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0725ff15442c_3.term = .yes ∧
      ((e.description check_0725ff15442c_3.meaning = .yes ∧ e.usage check_0725ff15442c_3.term = .no) ∨
       (e.description check_0725ff15442c_3.meaning = .no ∧ e.usage check_0725ff15442c_3.term = .yes)) :=
  conflict_iff check_0725ff15442c_3 e
example : tests check_0725ff15442c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二条（节选）　本条例所称农业环境保护，是指对影响农业发展的农业用地、农业用水、大气及农业生物等的保护。
地方用语在完整释义下的个案归类
-/
def check_38c2bb4ab0e1_2 : Rule :=
  ⟨"农业环境保护", "对影响农业发展的农业用地、农业用水、大气及农业生物等的保护"⟩
theorem rule_38c2bb4ab0e1_2 (e : Review) :
    assess check_38c2bb4ab0e1_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_38c2bb4ab0e1_2.term = .yes ∧
      ((e.description check_38c2bb4ab0e1_2.meaning = .yes ∧ e.usage check_38c2bb4ab0e1_2.term = .no) ∨
       (e.description check_38c2bb4ab0e1_2.meaning = .no ∧ e.usage check_38c2bb4ab0e1_2.term = .yes)) :=
  conflict_iff check_38c2bb4ab0e1_2 e
example : tests check_38c2bb4ab0e1_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第二条（节选）　本条例所称执法检查，是指自治区各级人民代表大会常务委员会（以下简称常委会）对法律、行政法规、地方性法规或者相关法律法规制度在本行政区域内的实施情况进行检查的活动。
地方用语在完整释义下的个案归类
-/
def check_8472b5f24357_2 : Rule :=
  ⟨"执法检查", "自治区各级人民代表大会常务委员会（以下简称常委会）对法律、行政法规、地方性法规或者相关法律法规制度在本行政区域内的实施情况进行检查的活动"⟩
theorem rule_8472b5f24357_2 (e : Review) :
    assess check_8472b5f24357_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8472b5f24357_2.term = .yes ∧
      ((e.description check_8472b5f24357_2.meaning = .yes ∧ e.usage check_8472b5f24357_2.term = .no) ∨
       (e.description check_8472b5f24357_2.meaning = .no ∧ e.usage check_8472b5f24357_2.term = .yes)) :=
  conflict_iff check_8472b5f24357_2 e
example : tests check_8472b5f24357_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第三条（节选）　本办法所称农业技术推广，是指通过试验、示范、培训、指导、咨询服务等方式，把农业技术普及应用于农业生产产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_6397d64f1279_3 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、培训、指导、咨询服务等方式，把农业技术普及应用于农业生产产前、产中、产后全过程的活动"⟩
theorem rule_6397d64f1279_3 (e : Review) :
    assess check_6397d64f1279_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6397d64f1279_3.term = .yes ∧
      ((e.description check_6397d64f1279_3.meaning = .yes ∧ e.usage check_6397d64f1279_3.term = .no) ∨
       (e.description check_6397d64f1279_3.meaning = .no ∧ e.usage check_6397d64f1279_3.term = .yes)) :=
  conflict_iff check_6397d64f1279_3 e
example : tests check_6397d64f1279_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二条（节选）　本办法所称收据，是指国家机关、社会团体、事业单位依照法律、法规和具有法律效力的规章的规定，收取行政事业性收费、政府性基金（资金、附加）、集资、单位内部往来款、罚没等非经营服务性收入，以及接受捐赠、赞助时使用的财政票据，包括行政性收费收据、事业性收费收据和专用收据、行政事业单位的一般收款收据、单位内部结算收据以及罚没收据。
地方用语在完整释义下的个案归类
-/
def check_a4b86dedb239_2 : Rule :=
  ⟨"收据", "国家机关、社会团体、事业单位依照法律、法规和具有法律效力的规章的规定，收取行政事业性收费、政府性基金（资金、附加）、集资、单位内部往来款、罚没等非经营服务性收入，以及接受捐赠、赞助时使用的财政票据，包括行政性收费收据、事业性收费收据和专用收据、行政事业单位的一般收款收据、单位内部结算收据以及罚没收据"⟩
theorem rule_a4b86dedb239_2 (e : Review) :
    assess check_a4b86dedb239_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a4b86dedb239_2.term = .yes ∧
      ((e.description check_a4b86dedb239_2.meaning = .yes ∧ e.usage check_a4b86dedb239_2.term = .no) ∨
       (e.description check_a4b86dedb239_2.meaning = .no ∧ e.usage check_a4b86dedb239_2.term = .yes)) :=
  conflict_iff check_a4b86dedb239_2 e
example : tests check_a4b86dedb239_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三条（节选）　本条例所称湿地，是指自然或者人工形成的沼泽、湖泊、河流、滨海、库塘等常年或者季节性积水、适宜野生生物生长、具有重要生态功能的潮湿地域。
地方用语在完整释义下的个案归类
-/
def check_36065208b626_3 : Rule :=
  ⟨"湿地", "自然或者人工形成的沼泽、湖泊、河流、滨海、库塘等常年或者季节性积水、适宜野生生物生长、具有重要生态功能的潮湿地域"⟩
theorem rule_36065208b626_3 (e : Review) :
    assess check_36065208b626_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36065208b626_3.term = .yes ∧
      ((e.description check_36065208b626_3.meaning = .yes ∧ e.usage check_36065208b626_3.term = .no) ∨
       (e.description check_36065208b626_3.meaning = .no ∧ e.usage check_36065208b626_3.term = .yes)) :=
  conflict_iff check_36065208b626_3 e
example : tests check_36065208b626_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第二条（节选）　本条例所称社会保障卡居民服务一卡通（以下简称一卡通），是指以社会保障卡为载体，在人力资源、社会保障、医疗健康、待遇补贴发放、金融服务、交通出行、旅游观光、文化体验等领域实现一卡通用。
地方用语在完整释义下的个案归类
-/
def check_65ff37285e87_2 : Rule :=
  ⟨"社会保障卡居民服务一卡通（以下简称一卡通）", "以社会保障卡为载体，在人力资源、社会保障、医疗健康、待遇补贴发放、金融服务、交通出行、旅游观光、文化体验等领域实现一卡通用"⟩
theorem rule_65ff37285e87_2 (e : Review) :
    assess check_65ff37285e87_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_65ff37285e87_2.term = .yes ∧
      ((e.description check_65ff37285e87_2.meaning = .yes ∧ e.usage check_65ff37285e87_2.term = .no) ∨
       (e.description check_65ff37285e87_2.meaning = .no ∧ e.usage check_65ff37285e87_2.term = .yes)) :=
  conflict_iff check_65ff37285e87_2 e
example : tests check_65ff37285e87_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第四十五条（节选）　本条例所称精神卫生医疗机构，是指开展精神障碍诊断、治疗活动的精神专科医院和其他设有精神科的医疗卫生机构。
地方用语在完整释义下的个案归类
-/
def check_84890e31113d_45 : Rule :=
  ⟨"精神卫生医疗机构", "开展精神障碍诊断、治疗活动的精神专科医院和其他设有精神科的医疗卫生机构"⟩
theorem rule_84890e31113d_45 (e : Review) :
    assess check_84890e31113d_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_84890e31113d_45.term = .yes ∧
      ((e.description check_84890e31113d_45.meaning = .yes ∧ e.usage check_84890e31113d_45.term = .no) ∨
       (e.description check_84890e31113d_45.meaning = .no ∧ e.usage check_84890e31113d_45.term = .yes)) :=
  conflict_iff check_84890e31113d_45 e
example : tests check_84890e31113d_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二条（节选）　本条例所称的高新技术产业开发区（以下简称高新区），是指在本自治区行政区域内由国务院或者自治区人民政府批准设立的，实行体制机制改革、集聚科技创新要素、发展高新技术和战略性新兴产业、辐射带动区域发展的特定区域。
地方用语在完整释义下的个案归类
-/
def check_11b5f0992d8d_2 : Rule :=
  ⟨"高新技术产业开发区（以下简称高新区）", "在本自治区行政区域内由国务院或者自治区人民政府批准设立的，实行体制机制改革、集聚科技创新要素、发展高新技术和战略性新兴产业、辐射带动区域发展的特定区域"⟩
theorem rule_11b5f0992d8d_2 (e : Review) :
    assess check_11b5f0992d8d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_11b5f0992d8d_2.term = .yes ∧
      ((e.description check_11b5f0992d8d_2.meaning = .yes ∧ e.usage check_11b5f0992d8d_2.term = .no) ∨
       (e.description check_11b5f0992d8d_2.meaning = .no ∧ e.usage check_11b5f0992d8d_2.term = .yes)) :=
  conflict_iff check_11b5f0992d8d_2 e
example : tests check_11b5f0992d8d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十九条（节选）　本条例所称高速公路连接线，是指高速公路收费站站口与国省道、县乡道及专用公路、城市（区）主干道及重要交通吸引源（如规模以上工业园区、自治区级及以上大型工矿所在地、国家级风景名胜区等）之间的连接公路。
地方用语在完整释义下的个案归类
-/
def check_a940fc36abe8_49 : Rule :=
  ⟨"高速公路连接线", "高速公路收费站站口与国省道、县乡道及专用公路、城市（区）主干道及重要交通吸引源（如规模以上工业园区、自治区级及以上大型工矿所在地、国家级风景名胜区等）之间的连接公路"⟩
theorem rule_a940fc36abe8_49 (e : Review) :
    assess check_a940fc36abe8_49 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a940fc36abe8_49.term = .yes ∧
      ((e.description check_a940fc36abe8_49.meaning = .yes ∧ e.usage check_a940fc36abe8_49.term = .no) ∨
       (e.description check_a940fc36abe8_49.meaning = .no ∧ e.usage check_a940fc36abe8_49.term = .yes)) :=
  conflict_iff check_a940fc36abe8_49 e
example : tests check_a940fc36abe8_49 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
