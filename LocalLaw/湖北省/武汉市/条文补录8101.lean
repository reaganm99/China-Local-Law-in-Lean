import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十七条（节选）　公积金管理中心应当为单位和职工提供咨询服务，
为字限定与同案行为核对
-/
def check_e181b4e11718_27 : Rule :=
  ⟨"公积金管理中心", false, .forParty, "单位和职工", "提供", "咨询服务"⟩
theorem rule_e181b4e11718_27 (e : Evidence) :
    review check_e181b4e11718_27 e = .matched ↔ confirmed check_e181b4e11718_27 e :=
  matched_iff check_e181b4e11718_27 e
example : tests check_e181b4e11718_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第三十条（节选）　公积金管理中心可以与其他城市公积金管理中心签订合作协议，
与字限定与同案行为核对
-/
def check_e181b4e11718_30 : Rule :=
  ⟨"公积金管理中心", true, .withParty, "其他城市公积金管理中心", "签订", "合作协议"⟩
theorem rule_e181b4e11718_30 (e : Evidence) :
    review check_e181b4e11718_30 e = .matched ↔ confirmed check_e181b4e11718_30 e :=
  matched_iff check_e181b4e11718_30 e
example : tests check_e181b4e11718_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第三十五条（节选）　公积金管理中心接到有关公积金缴存的举报、投诉后，应当对被举报、投诉单位的缴存情况进行检查，
对字限定与同案行为核对
-/
def check_e181b4e11718_35 : Rule :=
  ⟨"公积金管理中心接到有关公积金缴存的举报、投诉后，", false, .regarding, "被举报、投诉单位的缴存情况", "进行", "检查"⟩
theorem rule_e181b4e11718_35 (e : Evidence) :
    review check_e181b4e11718_35 e = .matched ↔ confirmed check_e181b4e11718_35 e :=
  matched_iff check_e181b4e11718_35 e
example : tests check_e181b4e11718_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五十七条（节选）　市人民代表大会常务委员会工作机构可以对地方性法规的有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_e5f148387d01_57 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", true, .regarding, "地方性法规的有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_e5f148387d01_57 (e : Evidence) :
    review check_e5f148387d01_57 e = .matched ↔ confirmed check_e5f148387d01_57 e :=
  matched_iff check_e5f148387d01_57 e
example : tests check_e5f148387d01_57 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第九条（节选）　市、区人民政府和司法行政部门及有关单位，应当对作出显著成绩的人民调解委员会和人民调解员进行表彰奖励。
对字限定与同案行为核对
-/
def check_48547aa4c076_9 : Rule :=
  ⟨"市、区人民政府和司法行政部门及有关单位，", false, .regarding, "作出显著成绩的人民调解委员会和人民调解员", "进行", "表彰奖励"⟩
theorem rule_48547aa4c076_9 (e : Evidence) :
    review check_48547aa4c076_9 e = .matched ↔ confirmed check_48547aa4c076_9 e :=
  matched_iff check_48547aa4c076_9 e
example : tests check_48547aa4c076_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第二十七条（节选）　市、区人民政府应当与同级人民法院建立企业破产工作协调联动机制，
与字限定与同案行为核对
-/
def check_eea03cf3f952_27 : Rule :=
  ⟨"市、区人民政府", false, .withParty, "同级人民法院", "建立", "企业破产工作协调联动机制"⟩
theorem rule_eea03cf3f952_27 (e : Evidence) :
    review check_eea03cf3f952_27 e = .matched ↔ confirmed check_eea03cf3f952_27 e :=
  matched_iff check_eea03cf3f952_27 e
example : tests check_eea03cf3f952_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第十五条（节选）　公共供水工程竣工验收合格之日起三个月内，建设单位应当将工程档案资料移交城市建设档案管理机构和供水单位。
将字限定与同案行为核对
-/
def check_91bbf04d9f30_15 : Rule :=
  ⟨"公共供水工程竣工验收合格之日起三个月内，建设单位", false, .object, "工程档案资料", "移交", "城市建设档案管理机构和供水单位"⟩
theorem rule_91bbf04d9f30_15 (e : Evidence) :
    review check_91bbf04d9f30_15 e = .matched ↔ confirmed check_91bbf04d9f30_15 e :=
  matched_iff check_91bbf04d9f30_15 e
example : tests check_91bbf04d9f30_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第九条（节选）　人大街道工委应当与区人民代表大会专门委员会、常委会办事机构和工作机构加强联系，
与字限定与同案行为核对
-/
def check_e756dbbe1a81_9 : Rule :=
  ⟨"人大街道工委", false, .withParty, "区人民代表大会专门委员会、常委会办事机构和工作机构", "加强", "联系"⟩
theorem rule_e756dbbe1a81_9 (e : Evidence) :
    review check_e756dbbe1a81_9 e = .matched ↔ confirmed check_e756dbbe1a81_9 e :=
  matched_iff check_e756dbbe1a81_9 e
example : tests check_e756dbbe1a81_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十四条（节选）　公园应当为游客提供优美、舒适的休憩场所，
为字限定与同案行为核对
-/
def check_2312fd1bb6b7_14 : Rule :=
  ⟨"公园", false, .forParty, "游客", "提供", "优美、舒适的休憩场所"⟩
theorem rule_2312fd1bb6b7_14 (e : Evidence) :
    review check_2312fd1bb6b7_14 e = .matched ↔ confirmed check_2312fd1bb6b7_14 e :=
  matched_iff check_2312fd1bb6b7_14 e
example : tests check_2312fd1bb6b7_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第二十三条（节选）　养护人应当在城市桥梁、隧道显著位置公示城市桥梁、隧道的养护人、管理机构、联系方式、安全保护区范围等与安全管理密切相关的信息。
在字限定与同案行为核对
-/
def check_3bfa5491c2b0_23 : Rule :=
  ⟨"养护人", false, .setting, "城市桥梁、隧道显著位置", "公示", "城市桥梁、隧道的养护人、管理机构、联系方式、安全保护区范围等与安全管理密切相关的信息"⟩
theorem rule_3bfa5491c2b0_23 (e : Evidence) :
    review check_3bfa5491c2b0_23 e = .matched ↔ confirmed check_3bfa5491c2b0_23 e :=
  matched_iff check_3bfa5491c2b0_23 e
example : tests check_3bfa5491c2b0_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第十八条（节选）　在主要道路及其他公共场所设置建筑小品、雕塑等建筑景观的，应当与城市风貌及周围景观相协调，
与字限定与同案行为核对
-/
def check_9ac0f760eb03_18 : Rule :=
  ⟨"在主要道路及其他公共场所设置建筑小品、雕塑等建筑景观的，", false, .withParty, "城市风貌及周围景观", "相协调", ""⟩
theorem rule_9ac0f760eb03_18 (e : Evidence) :
    review check_9ac0f760eb03_18 e = .matched ↔ confirmed check_9ac0f760eb03_18 e :=
  matched_iff check_9ac0f760eb03_18 e
example : tests check_9ac0f760eb03_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第四十条（节选）　市、区人民政府有关部门应当与孝感市、随州市人民政府有关部门建立健全府澴河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，
与字限定与同案行为核对
-/
def check_adeab8e113c9_40 : Rule :=
  ⟨"市、区人民政府有关部门", false, .withParty, "孝感市、随州市人民政府有关部门", "建立", "健全府澴河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统"⟩
theorem rule_adeab8e113c9_40 (e : Evidence) :
    review check_adeab8e113c9_40 e = .matched ↔ confirmed check_adeab8e113c9_40 e :=
  matched_iff check_adeab8e113c9_40 e
example : tests check_adeab8e113c9_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第十条（节选）　国家机关、企事业单位、社会团体和其他社会组织应当将控制吸烟工作纳入本单位日常管理，
将字限定与同案行为核对
-/
def check_a55396d5dbd2_10 : Rule :=
  ⟨"国家机关、企事业单位、社会团体和其他社会组织", false, .object, "控制吸烟工作", "纳入", "本单位日常管理"⟩
theorem rule_a55396d5dbd2_10 (e : Evidence) :
    review check_a55396d5dbd2_10 e = .matched ↔ confirmed check_a55396d5dbd2_10 e :=
  matched_iff check_a55396d5dbd2_10 e
example : tests check_a55396d5dbd2_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十七条（节选）　文物行政主管部门或者管委会应当对使用情况实施监督，
对字限定与同案行为核对
-/
def check_11341d9b6433_17 : Rule :=
  ⟨"文物行政主管部门或者管委会", false, .regarding, "使用情况", "实施", "监督"⟩
theorem rule_11341d9b6433_17 (e : Evidence) :
    review check_11341d9b6433_17 e = .matched ↔ confirmed check_11341d9b6433_17 e :=
  matched_iff check_11341d9b6433_17 e
example : tests check_11341d9b6433_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第三十一条（节选）　市场监督管理部门应当对机动车排放检验机构的收费项目和收费标准执行情况实施监督检查，
对字限定与同案行为核对
-/
def check_3e1c0df76e8c_31 : Rule :=
  ⟨"市场监督管理部门", false, .regarding, "机动车排放检验机构的收费项目和收费标准执行情况", "实施", "监督检查"⟩
theorem rule_3e1c0df76e8c_31 (e : Evidence) :
    review check_3e1c0df76e8c_31 e = .matched ↔ confirmed check_3e1c0df76e8c_31 e :=
  matched_iff check_3e1c0df76e8c_31 e
example : tests check_3e1c0df76e8c_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第十七条（节选）　城市公共交通、公路运输、物流、邮政、快递等经营单位应当在其经营场所的显著位置设立禁毒警示标志，
在字限定与同案行为核对
-/
def check_88dc54c14d2b_17 : Rule :=
  ⟨"城市公共交通、公路运输、物流、邮政、快递等经营单位", false, .setting, "其经营场所的显著位置", "设立", "禁毒警示标志"⟩
theorem rule_88dc54c14d2b_17 (e : Evidence) :
    review check_88dc54c14d2b_17 e = .matched ↔ confirmed check_88dc54c14d2b_17 e :=
  matched_iff check_88dc54c14d2b_17 e
example : tests check_88dc54c14d2b_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第十八条（节选）　酒店旅馆、歌舞娱乐、游艺娱乐、酒吧、桑拿、足浴、互联网上网服务等营业场所的经营者或者管理者应当对场所从业人员进行禁毒宣传教育，
对字限定与同案行为核对
-/
def check_88dc54c14d2b_18 : Rule :=
  ⟨"酒店旅馆、歌舞娱乐、游艺娱乐、酒吧、桑拿、足浴、互联网上网服务等营业场所的经营者或者管理者", false, .regarding, "场所从业人员", "进行", "禁毒宣传教育"⟩
theorem rule_88dc54c14d2b_18 (e : Evidence) :
    review check_88dc54c14d2b_18 e = .matched ↔ confirmed check_88dc54c14d2b_18 e :=
  matched_iff check_88dc54c14d2b_18 e
example : tests check_88dc54c14d2b_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第二十七条（节选）　市、区科学技术主管部门应当为公民、法人和其他组织查询有关促进科技创新的政策、措施提供服务。
为字限定与同案行为核对
-/
def check_7255433f243b_27 : Rule :=
  ⟨"市、区科学技术主管部门", false, .forParty, "公民、法人和其他组织查询有关促进科技创新的政策、措施", "提供", "服务"⟩
theorem rule_7255433f243b_27 (e : Evidence) :
    review check_7255433f243b_27 e = .matched ↔ confirmed check_7255433f243b_27 e :=
  matched_iff check_7255433f243b_27 e
example : tests check_7255433f243b_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十一条（节选）　市科学技术主管部门应当对获得本市财政性资金资助的科学技术中介服务机构进行年度考核，
对字限定与同案行为核对
-/
def check_7255433f243b_31 : Rule :=
  ⟨"市科学技术主管部门", false, .regarding, "获得本市财政性资金资助的科学技术中介服务机构", "进行", "年度考核"⟩
theorem rule_7255433f243b_31 (e : Evidence) :
    review check_7255433f243b_31 e = .matched ↔ confirmed check_7255433f243b_31 e :=
  matched_iff check_7255433f243b_31 e
example : tests check_7255433f243b_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第二十四条（节选）　老年大学、开放大学、社区教育机构应当为老年人提供合适的学习资源和服务，
为字限定与同案行为核对
-/
def check_f4d256f462ea_24 : Rule :=
  ⟨"老年大学、开放大学、社区教育机构", false, .forParty, "老年人", "提供", "合适的学习资源和服务"⟩
theorem rule_f4d256f462ea_24 (e : Evidence) :
    review check_f4d256f462ea_24 e = .matched ↔ confirmed check_f4d256f462ea_24 e :=
  matched_iff check_f4d256f462ea_24 e
example : tests check_f4d256f462ea_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第五条（节选）　本市台湾同胞投资企业协会，应当为会员提供有关法律、法规、政策及经济信息等方面的咨询服务，
为字限定与同案行为核对
-/
def check_22888001b60e_5 : Rule :=
  ⟨"本市台湾同胞投资企业协会，", false, .forParty, "会员", "提供", "有关法律、法规、政策及经济信息等方面的咨询服务"⟩
theorem rule_22888001b60e_5 (e : Evidence) :
    review check_22888001b60e_5 e = .matched ↔ confirmed check_22888001b60e_5 e :=
  matched_iff check_22888001b60e_5 e
example : tests check_22888001b60e_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
