import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第二十一条（节选）　市医疗保障部门应当建立符合中医药特点的基本医疗保险支付制度，
首项明确行为的履行义务
-/
def check_45fd5cbb52ca_21 : Rule :=
  ⟨"本条适用范围与共同条件", "市医疗保障部门", "", "建立符合中医药特点的基本医疗保险支付制度", .duty⟩
theorem rule_45fd5cbb52ca_21 (e : Evidence) :
    review check_45fd5cbb52ca_21 e = outcome check_45fd5cbb52ca_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_45fd5cbb52ca_21.context = .yes ∧ e.party check_45fd5cbb52ca_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45fd5cbb52ca_21.action = .yes ∧ qualification check_45fd5cbb52ca_21 e = .yes :=
  review_iff check_45fd5cbb52ca_21 e
example : tests check_45fd5cbb52ca_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第四十一条（节选）　在北京城市副中心、中关村科学城、怀柔科学城、未来科学城、北京经济技术开发区及其他有条件的区域，政府及有关部门编制详细规划或者土地一级开发阶段应当同步开展环境、水、交通、地震、地质、压覆矿产、考古等区域评估，
首项明确行为的履行义务
-/
def check_00d0640f5c72_41 : Rule :=
  ⟨"在北京城市副中心、中关村科学城、怀柔科学城、未来科学城、北京经济技术开发区及其他有条件的区域，政府及有关部门编制详细规划或者土地一级开发阶段", "本分句依上下文确定的适用主体", "同步", "开展环境、水、交通、地震、地质、压覆矿产、考古等区域评估", .duty⟩
theorem rule_00d0640f5c72_41 (e : Evidence) :
    review check_00d0640f5c72_41 e = outcome check_00d0640f5c72_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d0640f5c72_41.context = .yes ∧ e.party check_00d0640f5c72_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d0640f5c72_41.action = .yes ∧ qualification check_00d0640f5c72_41 e = .yes :=
  review_iff check_00d0640f5c72_41 e
example : tests check_00d0640f5c72_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第七十条（节选）　需要在特定区域或者时段，对监管对象实施不同监管部门多项监管内容检查的，应当采用联合检查的方式，
首项明确行为的履行义务
-/
def check_00d0640f5c72_70 : Rule :=
  ⟨"需要在特定区域或者时段，对监管对象实施不同监管部门多项监管内容检查的，", "本分句依上下文确定的适用主体", "", "采用联合检查的方式", .duty⟩
theorem rule_00d0640f5c72_70 (e : Evidence) :
    review check_00d0640f5c72_70 e = outcome check_00d0640f5c72_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d0640f5c72_70.context = .yes ∧ e.party check_00d0640f5c72_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d0640f5c72_70.action = .yes ∧ qualification check_00d0640f5c72_70 e = .yes :=
  review_iff check_00d0640f5c72_70 e
example : tests check_00d0640f5c72_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第三十二条（节选）　区、乡镇人民政府应当根据本地区实际情况支持村史馆、文化广场等设施建设，
首项明确行为的履行义务
-/
def check_70b7445c1a91_32 : Rule :=
  ⟨"本条适用范围与共同条件", "区、乡镇人民政府", "", "根据本地区实际情况支持村史馆、文化广场等设施建设", .duty⟩
theorem rule_70b7445c1a91_32 (e : Evidence) :
    review check_70b7445c1a91_32 e = outcome check_70b7445c1a91_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_70b7445c1a91_32.context = .yes ∧ e.party check_70b7445c1a91_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70b7445c1a91_32.action = .yes ∧ qualification check_70b7445c1a91_32 e = .yes :=
  review_iff check_70b7445c1a91_32 e
example : tests check_70b7445c1a91_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第五十条（节选）　对列入国家危险废物名录中的危险废物，国家规定的豁免环节符合豁免条件的，可以按照豁免内容进行管理，
首项明确行为的选择办理
-/
def check_e7a45bffd17e_50 : Rule :=
  ⟨"对列入国家危险废物名录中的危险废物，国家规定的豁免环节符合豁免条件的，", "本分句依上下文确定的适用主体", "", "按照豁免内容进行管理", .choice⟩
theorem rule_e7a45bffd17e_50 (e : Evidence) :
    review check_e7a45bffd17e_50 e = outcome check_e7a45bffd17e_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7a45bffd17e_50.context = .yes ∧ e.party check_e7a45bffd17e_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7a45bffd17e_50.action = .yes ∧ qualification check_e7a45bffd17e_50 e = .yes :=
  review_iff check_e7a45bffd17e_50 e
example : tests check_e7a45bffd17e_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十八条（节选）　图书馆应当做好文献信息资料的保护工作，
首项明确行为的履行义务
-/
def check_f4d13b260f20_38 : Rule :=
  ⟨"图书馆", "本分句依上下文确定的适用主体", "", "做好文献信息资料的保护工作", .duty⟩
theorem rule_f4d13b260f20_38 (e : Evidence) :
    review check_f4d13b260f20_38 e = outcome check_f4d13b260f20_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4d13b260f20_38.context = .yes ∧ e.party check_f4d13b260f20_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4d13b260f20_38.action = .yes ∧ qualification check_f4d13b260f20_38 e = .yes :=
  review_iff check_f4d13b260f20_38 e
example : tests check_f4d13b260f20_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十六条（节选）　本市空间利用应当坚持先地下后地上、地上与地下相协调、平战结合与平灾结合并重的原则，
首项明确行为的履行义务
-/
def check_6265f046b122_16 : Rule :=
  ⟨"本市空间利用", "本分句依上下文确定的适用主体", "", "坚持先地下后地上、地上与地下相协调、平战结合与平灾结合并重的原则", .duty⟩
theorem rule_6265f046b122_16 (e : Evidence) :
    review check_6265f046b122_16 e = outcome check_6265f046b122_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6265f046b122_16.context = .yes ∧ e.party check_6265f046b122_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6265f046b122_16.action = .yes ∧ qualification check_6265f046b122_16 e = .yes :=
  review_iff check_6265f046b122_16 e
example : tests check_6265f046b122_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第五十三条（节选）　本市各类城乡规划经过修改后应当通过固定场所或者公共媒体重新向社会公布，
首项明确行为的履行义务
-/
def check_6265f046b122_53 : Rule :=
  ⟨"本市各类城乡规划经过修改后", "本分句依上下文确定的适用主体", "", "通过固定场所或者公共媒体重新向社会公布", .duty⟩
theorem rule_6265f046b122_53 (e : Evidence) :
    review check_6265f046b122_53 e = outcome check_6265f046b122_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_6265f046b122_53.context = .yes ∧ e.party check_6265f046b122_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6265f046b122_53.action = .yes ∧ qualification check_6265f046b122_53 e = .yes :=
  review_iff check_6265f046b122_53 e
example : tests check_6265f046b122_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第二十五条（节选）　生产经营单位对存在较大危险因素的设备、设施应当设置明显的安全警示标志，
首项明确行为的履行义务
-/
def check_714a6aeecc12_25 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位对存在较大危险因素的设备、设施", "", "设置明显的安全警示标志", .duty⟩
theorem rule_714a6aeecc12_25 (e : Evidence) :
    review check_714a6aeecc12_25 e = outcome check_714a6aeecc12_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_714a6aeecc12_25.context = .yes ∧ e.party check_714a6aeecc12_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_714a6aeecc12_25.action = .yes ∧ qualification check_714a6aeecc12_25 e = .yes :=
  review_iff check_714a6aeecc12_25 e
example : tests check_714a6aeecc12_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第二十三条（节选）　农业技术推广机构可以结合技术推广开展经营服务，
首项明确行为的选择办理
-/
def check_d0c79d6bb059_23 : Rule :=
  ⟨"本条适用范围与共同条件", "农业技术推广机构", "", "结合技术推广开展经营服务", .choice⟩
theorem rule_d0c79d6bb059_23 (e : Evidence) :
    review check_d0c79d6bb059_23 e = outcome check_d0c79d6bb059_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0c79d6bb059_23.context = .yes ∧ e.party check_d0c79d6bb059_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0c79d6bb059_23.action = .yes ∧ qualification check_d0c79d6bb059_23 e = .yes :=
  review_iff check_d0c79d6bb059_23 e
example : tests check_d0c79d6bb059_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第十四条（节选）　林业经营者应当履行森林防火主体责任，
首项明确行为的履行义务
-/
def check_663cc1b16af1_14 : Rule :=
  ⟨"本条适用范围与共同条件", "林业经营者", "", "履行森林防火主体责任", .duty⟩
theorem rule_663cc1b16af1_14 (e : Evidence) :
    review check_663cc1b16af1_14 e = outcome check_663cc1b16af1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_663cc1b16af1_14.context = .yes ∧ e.party check_663cc1b16af1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_663cc1b16af1_14.action = .yes ∧ qualification check_663cc1b16af1_14 e = .yes :=
  review_iff check_663cc1b16af1_14 e
example : tests check_663cc1b16af1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二十一条（节选）　公共交通工具的经营、管理单位应当制定具体应急预案，
首项明确行为的履行义务
-/
def check_c747a087ce4a_21 : Rule :=
  ⟨"本条适用范围与共同条件", "公共交通工具的经营、管理单位", "", "制定具体应急预案", .duty⟩
theorem rule_c747a087ce4a_21 (e : Evidence) :
    review check_c747a087ce4a_21 e = outcome check_c747a087ce4a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c747a087ce4a_21.context = .yes ∧ e.party check_c747a087ce4a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c747a087ce4a_21.action = .yes ∧ qualification check_c747a087ce4a_21 e = .yes :=
  review_iff check_c747a087ce4a_21 e
example : tests check_c747a087ce4a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第十九条（节选）　电动自行车、人力三轮车、残疾人机动轮椅车和其他应当登记的非机动车，
首项明确行为的履行义务
-/
def check_b63be49b9f98_19 : Rule :=
  ⟨"电动自行车、人力三轮车、残疾人机动轮椅车和其他", "本分句依上下文确定的适用主体", "", "登记的非机动车", .duty⟩
theorem rule_b63be49b9f98_19 (e : Evidence) :
    review check_b63be49b9f98_19 e = outcome check_b63be49b9f98_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_19.context = .yes ∧ e.party check_b63be49b9f98_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_19.action = .yes ∧ qualification check_b63be49b9f98_19 e = .yes :=
  review_iff check_b63be49b9f98_19 e
example : tests check_b63be49b9f98_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十七条（节选）　公安机关交通管理部门根据检验、鉴定的需要，可以收集交通事故车辆、嫌疑车辆、机动车驾驶证、机动车行驶证以及其他与交通事故有关的证据，
首项明确行为的选择办理
-/
def check_b63be49b9f98_67 : Rule :=
  ⟨"公安机关交通管理部门根据检验、鉴定的需要，", "本分句依上下文确定的适用主体", "", "收集交通事故车辆、嫌疑车辆、机动车驾驶证、机动车行驶证以及其他与交通事故有关的证据", .choice⟩
theorem rule_b63be49b9f98_67 (e : Evidence) :
    review check_b63be49b9f98_67 e = outcome check_b63be49b9f98_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_67.context = .yes ∧ e.party check_b63be49b9f98_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_67.action = .yes ∧ qualification check_b63be49b9f98_67 e = .yes :=
  review_iff check_b63be49b9f98_67 e
example : tests check_b63be49b9f98_67 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第七十三条（节选）　国家机关工作人员不得违反规定插手干预工程建设，
首项明确行为的禁止行为
-/
def check_635dcb8af2d1_73 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关工作人员", "", "违反规定插手干预工程建设", .ban⟩
theorem rule_635dcb8af2d1_73 (e : Evidence) :
    review check_635dcb8af2d1_73 e = outcome check_635dcb8af2d1_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_635dcb8af2d1_73.context = .yes ∧ e.party check_635dcb8af2d1_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_635dcb8af2d1_73.action = .yes ∧ qualification check_635dcb8af2d1_73 e = .yes :=
  review_iff check_635dcb8af2d1_73 e
example : tests check_635dcb8af2d1_73 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第九条（节选）　招标人应当有进行招标项目的相应资金或者资金来源已经落实，
首项明确行为的履行义务
-/
def check_2acedd4bc502_9 : Rule :=
  ⟨"招标人", "本分句依上下文确定的适用主体", "", "有进行招标项目的相应资金或者资金来源已经落实", .duty⟩
theorem rule_2acedd4bc502_9 (e : Evidence) :
    review check_2acedd4bc502_9 e = outcome check_2acedd4bc502_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2acedd4bc502_9.context = .yes ∧ e.party check_2acedd4bc502_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2acedd4bc502_9.action = .yes ∧ qualification check_2acedd4bc502_9 e = .yes :=
  review_iff check_2acedd4bc502_9 e
example : tests check_2acedd4bc502_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第三十五条（节选）　网络产品和服务提供者应当建立健全未成年人保护机制和网络合规制度，
首项明确行为的履行义务
-/
def check_1885527c062b_35 : Rule :=
  ⟨"网络产品和服务提供者", "本分句依上下文确定的适用主体", "", "建立健全未成年人保护机制和网络合规制度", .duty⟩
theorem rule_1885527c062b_35 (e : Evidence) :
    review check_1885527c062b_35 e = outcome check_1885527c062b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_35.context = .yes ∧ e.party check_1885527c062b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_35.action = .yes ∧ qualification check_1885527c062b_35 e = .yes :=
  review_iff check_1885527c062b_35 e
example : tests check_1885527c062b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第三十三条（节选）　专有部分的燃气设施需要维修、安装、改装、移动或者拆除的，接受委托的管道燃气供应企业应当按照规范实施作业，
首项明确行为的履行义务
-/
def check_5f15951357a5_33 : Rule :=
  ⟨"专有部分的燃气设施需要维修、安装、改装、移动或者拆除的", "接受委托的管道燃气供应企业", "", "按照规范实施作业", .duty⟩
theorem rule_5f15951357a5_33 (e : Evidence) :
    review check_5f15951357a5_33 e = outcome check_5f15951357a5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f15951357a5_33.context = .yes ∧ e.party check_5f15951357a5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f15951357a5_33.action = .yes ∧ qualification check_5f15951357a5_33 e = .yes :=
  review_iff check_5f15951357a5_33 e
example : tests check_5f15951357a5_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第十七条（节选）　公安机关和园林绿化、农业农村、规划和自然资源、水务等部门，以及街道办事处、乡镇人民政府应当加强对林地、河道、农用地等的日常巡查，
首项明确行为的履行义务
-/
def check_ea0d759128f0_17 : Rule :=
  ⟨"公安机关和园林绿化、农业农村、规划和自然资源、水务等部门", "以及街道办事处、乡镇人民政府", "", "加强对林地、河道、农用地等的日常巡查", .duty⟩
theorem rule_ea0d759128f0_17 (e : Evidence) :
    review check_ea0d759128f0_17 e = outcome check_ea0d759128f0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_17.context = .yes ∧ e.party check_ea0d759128f0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_17.action = .yes ∧ qualification check_ea0d759128f0_17 e = .yes :=
  review_iff check_ea0d759128f0_17 e
example : tests check_ea0d759128f0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十三条（节选）　物流寄递企业应当对从业人员开展禁毒培训，
首项明确行为的履行义务
-/
def check_ea0d759128f0_23 : Rule :=
  ⟨"本条适用范围与共同条件", "物流寄递企业", "", "对从业人员开展禁毒培训", .duty⟩
theorem rule_ea0d759128f0_23 (e : Evidence) :
    review check_ea0d759128f0_23 e = outcome check_ea0d759128f0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_23.context = .yes ∧ e.party check_ea0d759128f0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_23.action = .yes ∧ qualification check_ea0d759128f0_23 e = .yes :=
  review_iff check_ea0d759128f0_23 e
example : tests check_ea0d759128f0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十四条（节选）　网络运营者应当加强对用户信息发布的管理，
首项明确行为的履行义务
-/
def check_ea0d759128f0_24 : Rule :=
  ⟨"网络运营者", "本分句依上下文确定的适用主体", "", "加强对用户信息发布的管理", .duty⟩
theorem rule_ea0d759128f0_24 (e : Evidence) :
    review check_ea0d759128f0_24 e = outcome check_ea0d759128f0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_24.context = .yes ∧ e.party check_ea0d759128f0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_24.action = .yes ∧ qualification check_ea0d759128f0_24 e = .yes :=
  review_iff check_ea0d759128f0_24 e
example : tests check_ea0d759128f0_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第三十九条（节选）　本市应当加强禁毒信息化建设和应用，
首项明确行为的履行义务
-/
def check_ea0d759128f0_39 : Rule :=
  ⟨"本市", "本分句依上下文确定的适用主体", "", "加强禁毒信息化建设和应用", .duty⟩
theorem rule_ea0d759128f0_39 (e : Evidence) :
    review check_ea0d759128f0_39 e = outcome check_ea0d759128f0_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_39.context = .yes ∧ e.party check_ea0d759128f0_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_39.action = .yes ∧ qualification check_ea0d759128f0_39 e = .yes :=
  review_iff check_ea0d759128f0_39 e
example : tests check_ea0d759128f0_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第十一条（节选）　市卫生健康部门应当会同外事、科技等部门建立国际交流合作渠道，
首项明确行为的履行义务
-/
def check_d0d3c410d074_11 : Rule :=
  ⟨"本条适用范围与共同条件", "市卫生健康部门", "", "会同外事、科技等部门建立国际交流合作渠道", .duty⟩
theorem rule_d0d3c410d074_11 (e : Evidence) :
    review check_d0d3c410d074_11 e = outcome check_d0d3c410d074_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_11.context = .yes ∧ e.party check_d0d3c410d074_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_11.action = .yes ∧ qualification check_d0d3c410d074_11 e = .yes :=
  review_iff check_d0d3c410d074_11 e
example : tests check_d0d3c410d074_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十五条（节选）　在本市行政区域内居住、工作、生活、学习、旅游以及从事其他活动的境内外人员，应当配合国家和本市依法采取的突发公共卫生事件应对措施，
首项明确行为的履行义务
-/
def check_d0d3c410d074_45 : Rule :=
  ⟨"在本市行政区域内居住、工作、生活、学习、旅游以及从事其他活动的境内外人员，", "本分句依上下文确定的适用主体", "", "配合国家和本市依法采取的突发公共卫生事件应对措施", .duty⟩
theorem rule_d0d3c410d074_45 (e : Evidence) :
    review check_d0d3c410d074_45 e = outcome check_d0d3c410d074_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_45.context = .yes ∧ e.party check_d0d3c410d074_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_45.action = .yes ∧ qualification check_d0d3c410d074_45 e = .yes :=
  review_iff check_d0d3c410d074_45 e
example : tests check_d0d3c410d074_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
