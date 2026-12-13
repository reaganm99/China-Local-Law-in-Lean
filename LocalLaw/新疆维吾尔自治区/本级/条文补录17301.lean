import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二条（节选）　本条例所称新疆塔城重点开发开放试验区是指经国务院批准，实行特殊经济政策的特定区域，包括塔城市以及额敏县、乌苏市、沙湾市、和布克赛尔蒙古自治县、托里县、裕民县部分区域（城市、工业园区所在乡镇和农牧业、旅游业发展重点乡镇）和新疆生产建设兵团第九师部分团场。
地方用语在完整释义下的个案归类
-/
def check_8f1bbb8eef54_2 : Rule :=
  ⟨"新疆塔城重点开发开放试验区", "经国务院批准，实行特殊经济政策的特定区域，包括塔城市以及额敏县、乌苏市、沙湾市、和布克赛尔蒙古自治县、托里县、裕民县部分区域（城市、工业园区所在乡镇和农牧业、旅游业发展重点乡镇）和新疆生产建设兵团第九师部分团场"⟩
theorem rule_8f1bbb8eef54_2 (e : Review) :
    assess check_8f1bbb8eef54_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8f1bbb8eef54_2.term = .yes ∧
      ((e.description check_8f1bbb8eef54_2.meaning = .yes ∧ e.usage check_8f1bbb8eef54_2.term = .no) ∨
       (e.description check_8f1bbb8eef54_2.meaning = .no ∧ e.usage check_8f1bbb8eef54_2.term = .yes)) :=
  conflict_iff check_8f1bbb8eef54_2 e
example : tests check_8f1bbb8eef54_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第三条（节选）　本条例所称专业技术人员继续教育（以下简称继续教育），是指对专业技术人员进行的以补充、更新、拓展和完善相关专业知识，提高专业技术和管理水平，增强创新能力为目的的培训教育。
地方用语在完整释义下的个案归类
-/
def check_57e0f1838940_3 : Rule :=
  ⟨"专业技术人员继续教育（以下简称继续教育）", "对专业技术人员进行的以补充、更新、拓展和完善相关专业知识，提高专业技术和管理水平，增强创新能力为目的的培训教育"⟩
theorem rule_57e0f1838940_3 (e : Review) :
    assess check_57e0f1838940_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_57e0f1838940_3.term = .yes ∧
      ((e.description check_57e0f1838940_3.meaning = .yes ∧ e.usage check_57e0f1838940_3.term = .no) ∨
       (e.description check_57e0f1838940_3.meaning = .no ∧ e.usage check_57e0f1838940_3.term = .yes)) :=
  conflict_iff check_57e0f1838940_3 e
example : tests check_57e0f1838940_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三条（节选）　本条例所称中医药，是指包括汉族和少数民族在内的我国各民族医药的统称。
地方用语在完整释义下的个案归类
-/
def check_731d4972a73f_3 : Rule :=
  ⟨"中医药", "包括汉族和少数民族在内的我国各民族医药的统称"⟩
theorem rule_731d4972a73f_3 (e : Review) :
    assess check_731d4972a73f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_731d4972a73f_3.term = .yes ∧
      ((e.description check_731d4972a73f_3.meaning = .yes ∧ e.usage check_731d4972a73f_3.term = .no) ∨
       (e.description check_731d4972a73f_3.meaning = .no ∧ e.usage check_731d4972a73f_3.term = .yes)) :=
  conflict_iff check_731d4972a73f_3 e
example : tests check_731d4972a73f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二条（节选）　本条例所称产品是指经过加工、制作，用于销售的产品。
地方用语在完整释义下的个案归类
-/
def check_8cdc854803cc_2 : Rule :=
  ⟨"产品", "经过加工、制作，用于销售的产品"⟩
theorem rule_8cdc854803cc_2 (e : Review) :
    assess check_8cdc854803cc_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8cdc854803cc_2.term = .yes ∧
      ((e.description check_8cdc854803cc_2.meaning = .yes ∧ e.usage check_8cdc854803cc_2.term = .no) ∨
       (e.description check_8cdc854803cc_2.meaning = .no ∧ e.usage check_8cdc854803cc_2.term = .yes)) :=
  conflict_iff check_8cdc854803cc_2 e
example : tests check_8cdc854803cc_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第四十七条（节选）　本条例所称信息工程，是指信息化建设中的信息网络系统、信息资源系统、信息技术应用系统、自动控制与自动监测系统以及软件工程。
地方用语在完整释义下的个案归类
-/
def check_1ac8ba9c4060_47 : Rule :=
  ⟨"信息工程", "信息化建设中的信息网络系统、信息资源系统、信息技术应用系统、自动控制与自动监测系统以及软件工程"⟩
theorem rule_1ac8ba9c4060_47 (e : Review) :
    assess check_1ac8ba9c4060_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1ac8ba9c4060_47.term = .yes ∧
      ((e.description check_1ac8ba9c4060_47.meaning = .yes ∧ e.usage check_1ac8ba9c4060_47.term = .no) ∨
       (e.description check_1ac8ba9c4060_47.meaning = .no ∧ e.usage check_1ac8ba9c4060_47.term = .yes)) :=
  conflict_iff check_1ac8ba9c4060_47 e
example : tests check_1ac8ba9c4060_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十一条（节选）　本条例所称农业机械事故（以下简称“农机事故”），是指农业机械在作业或者转移等过程中造成人身伤亡、财产损失的事件。
地方用语在完整释义下的个案归类
-/
def check_b1ab13f06661_21 : Rule :=
  ⟨"农业机械事故（以下简称“农机事故”）", "农业机械在作业或者转移等过程中造成人身伤亡、财产损失的事件"⟩
theorem rule_b1ab13f06661_21 (e : Review) :
    assess check_b1ab13f06661_21 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b1ab13f06661_21.term = .yes ∧
      ((e.description check_b1ab13f06661_21.meaning = .yes ∧ e.usage check_b1ab13f06661_21.term = .no) ∨
       (e.description check_b1ab13f06661_21.meaning = .no ∧ e.usage check_b1ab13f06661_21.term = .yes)) :=
  conflict_iff check_b1ab13f06661_21 e
example : tests check_b1ab13f06661_21 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第三条（节选）　本条例所称天山自然遗产地，是指天山托木尔群峰、博格达群峰、天山中段山脉中按照法定程序划出并公布的自然景观、生态系统、物种栖息地和自然遗产地区域。
地方用语在完整释义下的个案归类
-/
def check_9ad033b7f82c_3 : Rule :=
  ⟨"天山自然遗产地", "天山托木尔群峰、博格达群峰、天山中段山脉中按照法定程序划出并公布的自然景观、生态系统、物种栖息地和自然遗产地区域"⟩
theorem rule_9ad033b7f82c_3 (e : Review) :
    assess check_9ad033b7f82c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9ad033b7f82c_3.term = .yes ∧
      ((e.description check_9ad033b7f82c_3.meaning = .yes ∧ e.usage check_9ad033b7f82c_3.term = .no) ∨
       (e.description check_9ad033b7f82c_3.meaning = .no ∧ e.usage check_9ad033b7f82c_3.term = .yes)) :=
  conflict_iff check_9ad033b7f82c_3 e
example : tests check_9ad033b7f82c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二条（节选）　本条例所称奶业，是指从事奶畜养殖，生鲜乳生产、收购、储存、运输，以及乳制品生产、包装、销售等相关活动的产业。
地方用语在完整释义下的个案归类
-/
def check_501be4bbe817_2 : Rule :=
  ⟨"奶业", "从事奶畜养殖，生鲜乳生产、收购、储存、运输，以及乳制品生产、包装、销售等相关活动的产业"⟩
theorem rule_501be4bbe817_2 (e : Review) :
    assess check_501be4bbe817_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_501be4bbe817_2.term = .yes ∧
      ((e.description check_501be4bbe817_2.meaning = .yes ∧ e.usage check_501be4bbe817_2.term = .no) ∨
       (e.description check_501be4bbe817_2.meaning = .no ∧ e.usage check_501be4bbe817_2.term = .yes)) :=
  conflict_iff check_501be4bbe817_2 e
example : tests check_501be4bbe817_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第二条（节选）　本办法所称农业技术推广，是指通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业生产产前、产中、产后全过程的活动。
地方用语在完整释义下的个案归类
-/
def check_66632dc0095a_2 : Rule :=
  ⟨"农业技术推广", "通过试验、示范、培训、指导以及咨询服务等，把农业技术普及应用于农业生产产前、产中、产后全过程的活动"⟩
theorem rule_66632dc0095a_2 (e : Review) :
    assess check_66632dc0095a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_66632dc0095a_2.term = .yes ∧
      ((e.description check_66632dc0095a_2.meaning = .yes ∧ e.usage check_66632dc0095a_2.term = .no) ∨
       (e.description check_66632dc0095a_2.meaning = .no ∧ e.usage check_66632dc0095a_2.term = .yes)) :=
  conflict_iff check_66632dc0095a_2 e
example : tests check_66632dc0095a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三条（节选）　本办法所称职工，是指各类企业、事业单位、机关中以工资收入或其他合法劳动收入为主要生活来源的体力劳动者和脑力劳动者，包括已订立劳动合同及未订立劳动合同但形成事实劳动关系的劳动者。
地方用语在完整释义下的个案归类
-/
def check_f78c1d920c4d_3 : Rule :=
  ⟨"职工", "各类企业、事业单位、机关中以工资收入或其他合法劳动收入为主要生活来源的体力劳动者和脑力劳动者，包括已订立劳动合同及未订立劳动合同但形成事实劳动关系的劳动者"⟩
theorem rule_f78c1d920c4d_3 (e : Review) :
    assess check_f78c1d920c4d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f78c1d920c4d_3.term = .yes ∧
      ((e.description check_f78c1d920c4d_3.meaning = .yes ∧ e.usage check_f78c1d920c4d_3.term = .no) ∨
       (e.description check_f78c1d920c4d_3.meaning = .no ∧ e.usage check_f78c1d920c4d_3.term = .yes)) :=
  conflict_iff check_f78c1d920c4d_3 e
example : tests check_f78c1d920c4d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四条（节选）　本条例所称平安建设，是指组织和动员全社会力量，开展平安创建活动，加强和创新社会治理，预防和化解社会矛盾，整治社会治安，预防和减少违法犯罪，维护国家安全和公共安全，提升社会风险管控能力，保障社会和谐稳定。
地方用语在完整释义下的个案归类
-/
def check_3daff42bd4b6_4 : Rule :=
  ⟨"平安建设", "组织和动员全社会力量，开展平安创建活动，加强和创新社会治理，预防和化解社会矛盾，整治社会治安，预防和减少违法犯罪，维护国家安全和公共安全，提升社会风险管控能力，保障社会和谐稳定"⟩
theorem rule_3daff42bd4b6_4 (e : Review) :
    assess check_3daff42bd4b6_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3daff42bd4b6_4.term = .yes ∧
      ((e.description check_3daff42bd4b6_4.meaning = .yes ∧ e.usage check_3daff42bd4b6_4.term = .no) ∨
       (e.description check_3daff42bd4b6_4.meaning = .no ∧ e.usage check_3daff42bd4b6_4.term = .yes)) :=
  conflict_iff check_3daff42bd4b6_4 e
example : tests check_3daff42bd4b6_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三条（节选）　本条例所称流动人口，是指离开常住户口所在地进入自治区行政区域居住或者在自治区行政区域内跨县级行政区域居住的人员，设区的市所辖各区跨区居住的人员除外。
地方用语在完整释义下的个案归类
-/
def check_d4995dd07292_3 : Rule :=
  ⟨"流动人口", "离开常住户口所在地进入自治区行政区域居住或者在自治区行政区域内跨县级行政区域居住的人员，设区的市所辖各区跨区居住的人员除外"⟩
theorem rule_d4995dd07292_3 (e : Review) :
    assess check_d4995dd07292_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d4995dd07292_3.term = .yes ∧
      ((e.description check_d4995dd07292_3.meaning = .yes ∧ e.usage check_d4995dd07292_3.term = .no) ∨
       (e.description check_d4995dd07292_3.meaning = .no ∧ e.usage check_d4995dd07292_3.term = .yes)) :=
  conflict_iff check_d4995dd07292_3 e
example : tests check_d4995dd07292_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第二条（节选）　本条例所称清真食品，是指按食用清真食品民族的饮食习惯生产、加工、储运、销售（以下简称生产经营）的食品、副食品及调味品。
地方用语在完整释义下的个案归类
-/
def check_570a15be391c_2 : Rule :=
  ⟨"清真食品", "按食用清真食品民族的饮食习惯生产、加工、储运、销售（以下简称生产经营）的食品、副食品及调味品"⟩
theorem rule_570a15be391c_2 (e : Review) :
    assess check_570a15be391c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_570a15be391c_2.term = .yes ∧
      ((e.description check_570a15be391c_2.meaning = .yes ∧ e.usage check_570a15be391c_2.term = .no) ∨
       (e.description check_570a15be391c_2.meaning = .no ∧ e.usage check_570a15be391c_2.term = .yes)) :=
  conflict_iff check_570a15be391c_2 e
example : tests check_570a15be391c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普），是指采用公众易于理解、接受和参与的方式，普及自然科学和社会科学知识、倡导科学方法、传播科学思想和弘扬科学精神，推广科学技术知识应用的活动。
地方用语在完整释义下的个案归类
-/
def check_48693efb5448_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "采用公众易于理解、接受和参与的方式，普及自然科学和社会科学知识、倡导科学方法、传播科学思想和弘扬科学精神，推广科学技术知识应用的活动"⟩
theorem rule_48693efb5448_2 (e : Review) :
    assess check_48693efb5448_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_48693efb5448_2.term = .yes ∧
      ((e.description check_48693efb5448_2.meaning = .yes ∧ e.usage check_48693efb5448_2.term = .no) ∨
       (e.description check_48693efb5448_2.meaning = .no ∧ e.usage check_48693efb5448_2.term = .yes)) :=
  conflict_iff check_48693efb5448_2 e
example : tests check_48693efb5448_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三条（节选）　本条例所称警务辅助人员（以下简称辅警），是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_9287342dd5f6_3 : Rule :=
  ⟨"警务辅助人员（以下简称辅警）", "根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_9287342dd5f6_3 (e : Review) :
    assess check_9287342dd5f6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9287342dd5f6_3.term = .yes ∧
      ((e.description check_9287342dd5f6_3.meaning = .yes ∧ e.usage check_9287342dd5f6_3.term = .no) ∨
       (e.description check_9287342dd5f6_3.meaning = .no ∧ e.usage check_9287342dd5f6_3.term = .yes)) :=
  conflict_iff check_9287342dd5f6_3 e
example : tests check_9287342dd5f6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
