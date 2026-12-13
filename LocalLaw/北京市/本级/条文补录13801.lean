import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第十四条（节选）　北京中轴线保护管理规划应当以北京城市总体规划、首都功能核心区控制性详细规划为依据，纳入北京历史文化名城保护规划体系，明确北京中轴线的保护对象、保护要求、保护措施、保护目标以及在展示、利用、监测、研究等方面的要求。
适用语境与履行义务
-/
def check_b7cac74d8305_14 : Rule :=
  ⟨"北京中轴线保护管理规划", "北京中轴线保护管理规划", "", "以北京城市总体规划、首都功能核心区控制性详细规划为依据，纳入北京历史文化名城保护规划体系，明确北京中轴线的保护对象、保护要求、保护措施、保护目标以及在展示、利用、监测、研究等方面的要求", .duty⟩
theorem rule_b7cac74d8305_14 (e : Evidence) :
    review check_b7cac74d8305_14 e = outcome check_b7cac74d8305_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7cac74d8305_14.context = .yes ∧ e.party check_b7cac74d8305_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7cac74d8305_14.action = .yes ∧ qualification check_b7cac74d8305_14 e = .yes :=
  review_iff check_b7cac74d8305_14 e
example : tests check_b7cac74d8305_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十九条（节选）　城市副中心应当分区分类制定产业促进政策措施，完善各产业功能区配套服务，强化场景供需对接，培育推广应用场景，促进多业态、全链条产业项目集聚，发展特色化、专业化产业集群。
适用语境与履行义务
-/
def check_a6bfe7439702_29 : Rule :=
  ⟨"城市副中心", "城市副中心", "", "分区分类制定产业促进政策措施，完善各产业功能区配套服务，强化场景供需对接，培育推广应用场景，促进多业态、全链条产业项目集聚，发展特色化、专业化产业集群", .duty⟩
theorem rule_a6bfe7439702_29 (e : Evidence) :
    review check_a6bfe7439702_29 e = outcome check_a6bfe7439702_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6bfe7439702_29.context = .yes ∧ e.party check_a6bfe7439702_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6bfe7439702_29.action = .yes ∧ qualification check_a6bfe7439702_29 e = .yes :=
  review_iff check_a6bfe7439702_29 e
example : tests check_a6bfe7439702_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十一条（节选）　城市副中心应当加强生态环境治理统筹，制定实施更严格的移动源排放管理等大气污染防治措施，强化流域水污染防治，推进土壤污染防治，改善声环境质量。
适用语境与履行义务
-/
def check_a6bfe7439702_41 : Rule :=
  ⟨"城市副中心", "城市副中心", "", "加强生态环境治理统筹，制定实施更严格的移动源排放管理等大气污染防治措施，强化流域水污染防治，推进土壤污染防治，改善声环境质量", .duty⟩
theorem rule_a6bfe7439702_41 (e : Evidence) :
    review check_a6bfe7439702_41 e = outcome check_a6bfe7439702_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6bfe7439702_41.context = .yes ∧ e.party check_a6bfe7439702_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6bfe7439702_41.action = .yes ∧ qualification check_a6bfe7439702_41 e = .yes :=
  review_iff check_a6bfe7439702_41 e
example : tests check_a6bfe7439702_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第五十七条（节选）　市、涉农区、乡镇人民政府应当严守耕地和永久基本农田保护红线，加强耕地用途管制，健全占用耕地补偿和补充耕地质量验收等制度，将永久基本农田建设成为高标准农田。
适用语境与履行义务
-/
def check_9233738b5baf_57 : Rule :=
  ⟨"市、涉农区、乡镇人民政府", "市、涉农区、乡镇人民政府", "", "严守耕地和永久基本农田保护红线，加强耕地用途管制，健全占用耕地补偿和补充耕地质量验收等制度，将永久基本农田建设成为高标准农田", .duty⟩
theorem rule_9233738b5baf_57 (e : Evidence) :
    review check_9233738b5baf_57 e = outcome check_9233738b5baf_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_9233738b5baf_57.context = .yes ∧ e.party check_9233738b5baf_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9233738b5baf_57.action = .yes ∧ qualification check_9233738b5baf_57 e = .yes :=
  review_iff check_9233738b5baf_57 e
example : tests check_9233738b5baf_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
原文节选
第十二条（节选）　凡属规定不应公开的内容，不得以任何方式传播。
适用语境与禁止行为
-/
def check_bca6aa589918_12 : Rule :=
  ⟨"凡属规定不应公开的内容", "凡属规定不应公开的内容", "", "以任何方式传播", .ban⟩
theorem rule_bca6aa589918_12 (e : Evidence) :
    review check_bca6aa589918_12 e = outcome check_bca6aa589918_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bca6aa589918_12.context = .yes ∧ e.party check_bca6aa589918_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bca6aa589918_12.action = .yes ∧ qualification check_bca6aa589918_12 e = .yes :=
  review_iff check_bca6aa589918_12 e
example : tests check_bca6aa589918_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第八条（节选）　（五）应当由市人大常委会任免的其他人员。
适用语境与履行义务
-/
def check_95b0e28bf0f0_8 : Rule :=
  ⟨"（五）", "（五）", "", "由市人大常委会任免的其他人员", .duty⟩
theorem rule_95b0e28bf0f0_8 (e : Evidence) :
    review check_95b0e28bf0f0_8 e = outcome check_95b0e28bf0f0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_95b0e28bf0f0_8.context = .yes ∧ e.party check_95b0e28bf0f0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95b0e28bf0f0_8.action = .yes ∧ qualification check_95b0e28bf0f0_8 e = .yes :=
  review_iff check_95b0e28bf0f0_8 e
example : tests check_95b0e28bf0f0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第九条（节选）　（四）应当由市人大常委会任免的其他人员。
适用语境与履行义务
-/
def check_95b0e28bf0f0_9 : Rule :=
  ⟨"（四）", "（四）", "", "由市人大常委会任免的其他人员", .duty⟩
theorem rule_95b0e28bf0f0_9 (e : Evidence) :
    review check_95b0e28bf0f0_9 e = outcome check_95b0e28bf0f0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_95b0e28bf0f0_9.context = .yes ∧ e.party check_95b0e28bf0f0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95b0e28bf0f0_9.action = .yes ∧ qualification check_95b0e28bf0f0_9 e = .yes :=
  review_iff check_95b0e28bf0f0_9 e
example : tests check_95b0e28bf0f0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，以经营主体需求为导向，以政府职能转变为核心，构建以告知承诺为基础的审批制度、以信用为基础的监管制度、以标准化为基础的政务服务制度、以新一代信息技术为基础的数据共享和业务协同制度，以法治为基础的政策保障制度，切实降低制度性交易成本，激发经营主体活力，充分发挥市场在资源配置中的决定性作用，打造“北京服务”，建设稳定、公平、透明、可预期的国际一流营商环境。
适用语境与履行义务
-/
def check_00d0640f5c72_2 : Rule :=
  ⟨"优化营商环境", "优化营商环境", "", "坚持市场化、法治化、国际化原则，以经营主体需求为导向，以政府职能转变为核心，构建以告知承诺为基础的审批制度、以信用为基础的监管制度、以标准化为基础的政务服务制度、以新一代信息技术为基础的数据共享和业务协同制度，以法治为基础的政策保障制度，切实降低制度性交易成本，激发经营主体活力，充分发挥市场在资源配置中的决定性作用，打造“北京服务”，建设稳定、公平、透明、可预期的国际一流营商环境", .duty⟩
theorem rule_00d0640f5c72_2 (e : Evidence) :
    review check_00d0640f5c72_2 e = outcome check_00d0640f5c72_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d0640f5c72_2.context = .yes ∧ e.party check_00d0640f5c72_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d0640f5c72_2.action = .yes ∧ qualification check_00d0640f5c72_2 e = .yes :=
  review_iff check_00d0640f5c72_2 e
example : tests check_00d0640f5c72_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第二十三条（节选）　单位承租住房供本单位职工居住的，单位应当建立相应的管理制度，履行安全管理责任。
适用语境与履行义务
-/
def check_22d355d9b812_23 : Rule :=
  ⟨"单位承租住房供本单位职工居住的", "单位", "", "建立相应的管理制度，履行安全管理责任", .duty⟩
theorem rule_22d355d9b812_23 (e : Evidence) :
    review check_22d355d9b812_23 e = outcome check_22d355d9b812_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_22d355d9b812_23.context = .yes ∧ e.party check_22d355d9b812_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22d355d9b812_23.action = .yes ∧ qualification check_22d355d9b812_23 e = .yes :=
  review_iff check_22d355d9b812_23 e
example : tests check_22d355d9b812_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第十七条（节选）　企业的注册资本不得少于3万元人民币。
适用语境与禁止行为
-/
def check_60370634f57d_17 : Rule :=
  ⟨"企业的注册资本", "企业的注册资本", "", "少于3万元人民币", .ban⟩
theorem rule_60370634f57d_17 (e : Evidence) :
    review check_60370634f57d_17 e = outcome check_60370634f57d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_60370634f57d_17.context = .yes ∧ e.party check_60370634f57d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60370634f57d_17.action = .yes ∧ qualification check_60370634f57d_17 e = .yes :=
  review_iff check_60370634f57d_17 e
example : tests check_60370634f57d_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十三条（节选）　在符合规范要求、保障安全的基础上，可以经依法批准后合理利用厂房内部空间进行加层改造。
适用语境与选择办理
-/
def check_491eeed24ef3_33 : Rule :=
  ⟨"在符合规范要求、保障安全的基础上", "在符合规范要求、保障安全的基础上", "", "经依法批准后合理利用厂房内部空间进行加层改造", .choice⟩
theorem rule_491eeed24ef3_33 (e : Evidence) :
    review check_491eeed24ef3_33 e = outcome check_491eeed24ef3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_491eeed24ef3_33.context = .yes ∧ e.party check_491eeed24ef3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_491eeed24ef3_33.action = .yes ∧ qualification check_491eeed24ef3_33 e = .yes :=
  review_iff check_491eeed24ef3_33 e
example : tests check_491eeed24ef3_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第六条（节选）　确定基本农田面积，必须从实际出发，对本市国民经济和社会发展以及人口增长对耕地的需求进行科学预测。
适用语境与履行义务
-/
def check_afff081e271e_6 : Rule :=
  ⟨"确定基本农田面积", "确定基本农田面积", "", "从实际出发，对本市国民经济和社会发展以及人口增长对耕地的需求进行科学预测", .duty⟩
theorem rule_afff081e271e_6 (e : Evidence) :
    review check_afff081e271e_6 e = outcome check_afff081e271e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_afff081e271e_6.context = .yes ∧ e.party check_afff081e271e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afff081e271e_6.action = .yes ∧ qualification check_afff081e271e_6 e = .yes :=
  review_iff check_afff081e271e_6 e
example : tests check_afff081e271e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_714a6aeecc12_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_714a6aeecc12_3 (e : Evidence) :
    review check_714a6aeecc12_3 e = outcome check_714a6aeecc12_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_714a6aeecc12_3.context = .yes ∧ e.party check_714a6aeecc12_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_714a6aeecc12_3.action = .yes ∧ qualification check_714a6aeecc12_3 e = .yes :=
  review_iff check_714a6aeecc12_3 e
example : tests check_714a6aeecc12_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第三条（节选）　本市各级人民代表大会代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_c2c574d595ee_3 : Rule :=
  ⟨"本市各级人民代表大会代表", "本市各级人民代表大会代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_c2c574d595ee_3 (e : Evidence) :
    review check_c2c574d595ee_3 e = outcome check_c2c574d595ee_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c574d595ee_3.context = .yes ∧ e.party check_c2c574d595ee_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c574d595ee_3.action = .yes ∧ qualification check_c2c574d595ee_3 e = .yes :=
  review_iff check_c2c574d595ee_3 e
example : tests check_c2c574d595ee_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第二十八条（节选）　在农村土地承包期内，任何组织或者个人不得因妇女结婚、离婚或者丧偶，收回或者侵占其已经取得的承包地。
适用语境与禁止行为
-/
def check_608c67bfe4b5_28 : Rule :=
  ⟨"在农村土地承包期内", "任何组织或者个人", "", "因妇女结婚、离婚或者丧偶，收回或者侵占其已经取得的承包地", .ban⟩
theorem rule_608c67bfe4b5_28 (e : Evidence) :
    review check_608c67bfe4b5_28 e = outcome check_608c67bfe4b5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_608c67bfe4b5_28.context = .yes ∧ e.party check_608c67bfe4b5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_608c67bfe4b5_28.action = .yes ∧ qualification check_608c67bfe4b5_28 e = .yes :=
  review_iff check_608c67bfe4b5_28 e
example : tests check_608c67bfe4b5_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十五条（节选）　妇女对夫妻共有财产享有知情权，女方有权了解由男方管理的共有财产的状况。
适用语境与行使权利
-/
def check_608c67bfe4b5_35 : Rule :=
  ⟨"妇女对夫妻共有财产享有知情权", "女方", "", "了解由男方管理的共有财产的状况", .right⟩
theorem rule_608c67bfe4b5_35 (e : Evidence) :
    review check_608c67bfe4b5_35 e = outcome check_608c67bfe4b5_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_608c67bfe4b5_35.context = .yes ∧ e.party check_608c67bfe4b5_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_608c67bfe4b5_35.action = .yes ∧ qualification check_608c67bfe4b5_35 e = .yes :=
  review_iff check_608c67bfe4b5_35 e
example : tests check_608c67bfe4b5_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十八条（节选）　向档案馆移交、捐赠、寄存档案的单位和个人，对其档案享有优先利用权，并可对其档案中不宜向社会开放的部分提出限制利用的意见，档案馆应当维护他们的合法权益。
适用语境与履行义务
-/
def check_0a6927abf77a_28 : Rule :=
  ⟨"向档案馆移交、捐赠、寄存档案的单位和个人，对其档案享有优先利用权，并可对其档案中不宜向社会开放的部分提出限制利用的意见", "档案馆", "", "维护他们的合法权益", .duty⟩
theorem rule_0a6927abf77a_28 (e : Evidence) :
    review check_0a6927abf77a_28 e = outcome check_0a6927abf77a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a6927abf77a_28.context = .yes ∧ e.party check_0a6927abf77a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a6927abf77a_28.action = .yes ∧ qualification check_0a6927abf77a_28 e = .yes :=
  review_iff check_0a6927abf77a_28 e
example : tests check_0a6927abf77a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第九条（节选）　经营者提供的商品或者服务存在质量问题，消费者因修理、更换、退货以及为解决纠纷耽误时间的，经营者应当给予赔偿。
适用语境与履行义务
-/
def check_6a7f1ac0321c_9 : Rule :=
  ⟨"经营者提供的商品或者服务存在质量问题，消费者因修理、更换、退货以及为解决纠纷耽误时间的", "经营者", "", "给予赔偿", .duty⟩
theorem rule_6a7f1ac0321c_9 (e : Evidence) :
    review check_6a7f1ac0321c_9 e = outcome check_6a7f1ac0321c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a7f1ac0321c_9.context = .yes ∧ e.party check_6a7f1ac0321c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a7f1ac0321c_9.action = .yes ∧ qualification check_6a7f1ac0321c_9 e = .yes :=
  review_iff check_6a7f1ac0321c_9 e
example : tests check_6a7f1ac0321c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第三十二条（节选）　在道路及其他公共场所设置的各类设施，应当协调美观。
适用语境与履行义务
-/
def check_eece1816ecf7_32 : Rule :=
  ⟨"在道路及其他公共场所设置的各类设施", "在道路及其他公共场所设置的各类设施", "", "协调美观", .duty⟩
theorem rule_eece1816ecf7_32 (e : Evidence) :
    review check_eece1816ecf7_32 e = outcome check_eece1816ecf7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_eece1816ecf7_32.context = .yes ∧ e.party check_eece1816ecf7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eece1816ecf7_32.action = .yes ∧ qualification check_eece1816ecf7_32 e = .yes :=
  review_iff check_eece1816ecf7_32 e
example : tests check_eece1816ecf7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十一条（节选）　有关部门应当密切协作，加强信息互通共享，根据实际开展联合执法、专项检查等行动，优化未成年人成长环境。
适用语境与履行义务
-/
def check_1885527c062b_51 : Rule :=
  ⟨"有关部门", "有关部门", "", "密切协作，加强信息互通共享，根据实际开展联合执法、专项检查等行动，优化未成年人成长环境", .duty⟩
theorem rule_1885527c062b_51 (e : Evidence) :
    review check_1885527c062b_51 e = outcome check_1885527c062b_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_51.context = .yes ∧ e.party check_1885527c062b_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_51.action = .yes ∧ qualification check_1885527c062b_51 e = .yes :=
  review_iff check_1885527c062b_51 e
example : tests check_1885527c062b_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十五条（节选）　办理涉及未成年人案件，应当考虑未成年人身心特点和健康成长的需要，使用未成年人能够理解的语言和表达方式，听取未成年人的意见，保障未成年人的合法权益，依法提供法律援助或者司法救助。
适用语境与履行义务
-/
def check_1885527c062b_55 : Rule :=
  ⟨"办理涉及未成年人案件", "办理涉及未成年人案件", "", "考虑未成年人身心特点和健康成长的需要，使用未成年人能够理解的语言和表达方式，听取未成年人的意见，保障未成年人的合法权益，依法提供法律援助或者司法救助", .duty⟩
theorem rule_1885527c062b_55 (e : Evidence) :
    review check_1885527c062b_55 e = outcome check_1885527c062b_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_55.context = .yes ∧ e.party check_1885527c062b_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_55.action = .yes ∧ qualification check_1885527c062b_55 e = .yes :=
  review_iff check_1885527c062b_55 e
example : tests check_1885527c062b_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十六条（节选）　一站式综合办案中心可以委托社会工作者、心理咨询师、律师等专业人员，驻场协助开展心理疏导、风险评估、法律咨询帮助等服务。
适用语境与选择办理
-/
def check_1885527c062b_56 : Rule :=
  ⟨"一站式综合办案中心", "一站式综合办案中心", "", "委托社会工作者、心理咨询师、律师等专业人员，驻场协助开展心理疏导、风险评估、法律咨询帮助等服务", .choice⟩
theorem rule_1885527c062b_56 (e : Evidence) :
    review check_1885527c062b_56 e = outcome check_1885527c062b_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_56.context = .yes ∧ e.party check_1885527c062b_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_56.action = .yes ∧ qualification check_1885527c062b_56 e = .yes :=
  review_iff check_1885527c062b_56 e
example : tests check_1885527c062b_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第四十一条（节选）　园林绿化、水务等部门应当根据气象灾害防御规划，通过植树造林、增加绿地和水体面积、保护河湖、恢复湿地等措施，避免和减轻高温灾害造成的影响。
适用语境与履行义务
-/
def check_3672cad15814_41 : Rule :=
  ⟨"园林绿化、水务等部门", "园林绿化、水务等部门", "", "根据气象灾害防御规划，通过植树造林、增加绿地和水体面积、保护河湖、恢复湿地等措施，避免和减轻高温灾害造成的影响", .duty⟩
theorem rule_3672cad15814_41 (e : Evidence) :
    review check_3672cad15814_41 e = outcome check_3672cad15814_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_3672cad15814_41.context = .yes ∧ e.party check_3672cad15814_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3672cad15814_41.action = .yes ∧ qualification check_3672cad15814_41 e = .yes :=
  review_iff check_3672cad15814_41 e
example : tests check_3672cad15814_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第二十八条（节选）　加油站等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染。
适用语境与履行义务
-/
def check_c07088b7d566_28 : Rule :=
  ⟨"加油站等的地下油罐", "加油站等的地下油罐", "", "使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染", .duty⟩
theorem rule_c07088b7d566_28 (e : Evidence) :
    review check_c07088b7d566_28 e = outcome check_c07088b7d566_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c07088b7d566_28.context = .yes ∧ e.party check_c07088b7d566_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c07088b7d566_28.action = .yes ∧ qualification check_c07088b7d566_28 e = .yes :=
  review_iff check_c07088b7d566_28 e
example : tests check_c07088b7d566_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第九条（节选）　本市应当不断更新和完善测绘系统。
适用语境与履行义务
-/
def check_c48ba73bd3a9_9 : Rule :=
  ⟨"本市", "本市", "", "不断更新和完善测绘系统", .duty⟩
theorem rule_c48ba73bd3a9_9 (e : Evidence) :
    review check_c48ba73bd3a9_9 e = outcome check_c48ba73bd3a9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c48ba73bd3a9_9.context = .yes ∧ e.party check_c48ba73bd3a9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c48ba73bd3a9_9.action = .yes ∧ qualification check_c48ba73bd3a9_9 e = .yes :=
  review_iff check_c48ba73bd3a9_9 e
example : tests check_c48ba73bd3a9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第三十条（节选）　测绘成果的保管单位，应当采取措施保障测绘成果的完整和安全，并按照国家和本市有关规定向社会公开和提供使用。
适用语境与履行义务
-/
def check_c48ba73bd3a9_30 : Rule :=
  ⟨"测绘成果的保管单位", "测绘成果的保管单位", "", "采取措施保障测绘成果的完整和安全，并按照国家和本市有关规定向社会公开和提供使用", .duty⟩
theorem rule_c48ba73bd3a9_30 (e : Evidence) :
    review check_c48ba73bd3a9_30 e = outcome check_c48ba73bd3a9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c48ba73bd3a9_30.context = .yes ∧ e.party check_c48ba73bd3a9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c48ba73bd3a9_30.action = .yes ∧ qualification check_c48ba73bd3a9_30 e = .yes :=
  review_iff check_c48ba73bd3a9_30 e
example : tests check_c48ba73bd3a9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第四十条（节选）　城市轨道交通工程建设、装饰装修应当使用符合耐火等级规定的建筑材料。
适用语境与履行义务
-/
def check_e9ae54ac125c_40 : Rule :=
  ⟨"城市轨道交通工程建设、装饰装修", "城市轨道交通工程建设、装饰装修", "", "使用符合耐火等级规定的建筑材料", .duty⟩
theorem rule_e9ae54ac125c_40 (e : Evidence) :
    review check_e9ae54ac125c_40 e = outcome check_e9ae54ac125c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_40.context = .yes ∧ e.party check_e9ae54ac125c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_40.action = .yes ∧ qualification check_e9ae54ac125c_40 e = .yes :=
  review_iff check_e9ae54ac125c_40 e
example : tests check_e9ae54ac125c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第四十四条（节选）　违反本条例规定占用湿地、改变湿地用途、破坏湿地和保护标志的，湿地管理机构、责任单位或者湿地所有权人、使用人有权要求侵权人停止侵害、恢复原状或者赔偿损失。
适用语境与行使权利
-/
def check_89753a224609_44 : Rule :=
  ⟨"违反本条例规定占用湿地、改变湿地用途、破坏湿地和保护标志的", "湿地管理机构、责任单位或者湿地所有权人、使用人", "", "要求侵权人停止侵害、恢复原状或者赔偿损失", .right⟩
theorem rule_89753a224609_44 (e : Evidence) :
    review check_89753a224609_44 e = outcome check_89753a224609_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_89753a224609_44.context = .yes ∧ e.party check_89753a224609_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89753a224609_44.action = .yes ∧ qualification check_89753a224609_44 e = .yes :=
  review_iff check_89753a224609_44 e
example : tests check_89753a224609_44 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第六条（节选）　居民、村民和业主应当遵守公约。
适用语境与履行义务
-/
def check_5f1c931419f0_6 : Rule :=
  ⟨"居民、村民和业主", "居民、村民和业主", "", "遵守公约", .duty⟩
theorem rule_5f1c931419f0_6 (e : Evidence) :
    review check_5f1c931419f0_6 e = outcome check_5f1c931419f0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f1c931419f0_6.context = .yes ∧ e.party check_5f1c931419f0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f1c931419f0_6.action = .yes ∧ qualification check_5f1c931419f0_6 e = .yes :=
  review_iff check_5f1c931419f0_6 e
example : tests check_5f1c931419f0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十条（节选）　销售储存场所的设置应当符合规定的安全条件。
适用语境与履行义务
-/
def check_5f1c931419f0_10 : Rule :=
  ⟨"销售储存场所的设置", "销售储存场所的设置", "", "符合规定的安全条件", .duty⟩
theorem rule_5f1c931419f0_10 (e : Evidence) :
    review check_5f1c931419f0_10 e = outcome check_5f1c931419f0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f1c931419f0_10.context = .yes ∧ e.party check_5f1c931419f0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f1c931419f0_10.action = .yes ∧ qualification check_5f1c931419f0_10 e = .yes :=
  review_iff check_5f1c931419f0_10 e
example : tests check_5f1c931419f0_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三条（节选）　生态涵养区应当坚持新发展理念，保持战略定力，避免不合理的开发利用，实施山水林田湖草系统治理，扩大生态环境容量，提高生态环境质量，推进绿色发展，增强内生动力，建设展现北京美丽自然山水和历史文化的典范区、生态文明建设的引领区、宜居宜业宜游的绿色发展示范区。
适用语境与履行义务
-/
def check_3c0366df0d92_3 : Rule :=
  ⟨"生态涵养区", "生态涵养区", "", "坚持新发展理念，保持战略定力，避免不合理的开发利用，实施山水林田湖草系统治理，扩大生态环境容量，提高生态环境质量，推进绿色发展，增强内生动力，建设展现北京美丽自然山水和历史文化的典范区、生态文明建设的引领区、宜居宜业宜游的绿色发展示范区", .duty⟩
theorem rule_3c0366df0d92_3 (e : Evidence) :
    review check_3c0366df0d92_3 e = outcome check_3c0366df0d92_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0366df0d92_3.context = .yes ∧ e.party check_3c0366df0d92_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0366df0d92_3.action = .yes ∧ qualification check_3c0366df0d92_3 e = .yes :=
  review_iff check_3c0366df0d92_3 e
example : tests check_3c0366df0d92_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第九条（节选）　任何公民都有权对赌博活动进行检举、揭发。
适用语境与行使权利
-/
def check_2b21dabd7d8d_9 : Rule :=
  ⟨"任何公民都", "任何公民都", "", "对赌博活动进行检举、揭发", .right⟩
theorem rule_2b21dabd7d8d_9 (e : Evidence) :
    review check_2b21dabd7d8d_9 e = outcome check_2b21dabd7d8d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b21dabd7d8d_9.context = .yes ∧ e.party check_2b21dabd7d8d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b21dabd7d8d_9.action = .yes ∧ qualification check_2b21dabd7d8d_9 e = .yes :=
  review_iff check_2b21dabd7d8d_9 e
example : tests check_2b21dabd7d8d_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二十八条（节选）　引种品种被原审定部门撤销审定的，市农业农村部门或者园林绿化部门应当根据主动备案清理工作要求或者引种者申请，撤销引进品种备案，并向社会发布公告。
适用语境与履行义务
-/
def check_ea7d5f1b9db0_28 : Rule :=
  ⟨"引种品种被原审定部门撤销审定的", "市农业农村部门或者园林绿化部门", "", "根据主动备案清理工作要求或者引种者申请，撤销引进品种备案，并向社会发布公告", .duty⟩
theorem rule_ea7d5f1b9db0_28 (e : Evidence) :
    review check_ea7d5f1b9db0_28 e = outcome check_ea7d5f1b9db0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea7d5f1b9db0_28.context = .yes ∧ e.party check_ea7d5f1b9db0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea7d5f1b9db0_28.action = .yes ∧ qualification check_ea7d5f1b9db0_28 e = .yes :=
  review_iff check_ea7d5f1b9db0_28 e
example : tests check_ea7d5f1b9db0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第十五条（节选）　看守所、劳动教养场所、监狱应当对被监管人员加强精神卫生知识的宣传和教育，针对不同类型的被监管人员，提供心理咨询服务。
适用语境与履行义务
-/
def check_20a816d10e6c_15 : Rule :=
  ⟨"看守所、劳动教养场所、监狱", "看守所、劳动教养场所、监狱", "", "对被监管人员加强精神卫生知识的宣传和教育，针对不同类型的被监管人员，提供心理咨询服务", .duty⟩
theorem rule_20a816d10e6c_15 (e : Evidence) :
    review check_20a816d10e6c_15 e = outcome check_20a816d10e6c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a816d10e6c_15.context = .yes ∧ e.party check_20a816d10e6c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a816d10e6c_15.action = .yes ∧ qualification check_20a816d10e6c_15 e = .yes :=
  review_iff check_20a816d10e6c_15 e
example : tests check_20a816d10e6c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第三十七条（节选）　对企业事业单位、其他组织、个体工商户和个人违反统计法律法规的行为，应当纳入社会信用信息系统。
适用语境与履行义务
-/
def check_a87a2afb3323_37 : Rule :=
  ⟨"对企业事业单位、其他组织、个体工商户和个人违反统计法律法规的行为", "对企业事业单位、其他组织、个体工商户和个人违反统计法律法规的行为", "", "纳入社会信用信息系统", .duty⟩
theorem rule_a87a2afb3323_37 (e : Evidence) :
    review check_a87a2afb3323_37 e = outcome check_a87a2afb3323_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a87a2afb3323_37.context = .yes ∧ e.party check_a87a2afb3323_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a87a2afb3323_37.action = .yes ∧ qualification check_a87a2afb3323_37 e = .yes :=
  review_iff check_a87a2afb3323_37 e
example : tests check_a87a2afb3323_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十七条（节选）　市人民政府根据本市智慧交通发展规划和自动驾驶汽车发展规划，统筹确定和调整自动驾驶汽车可以通行的区域、道路。
适用语境与选择办理
-/
def check_ef82b6b0f7fb_17 : Rule :=
  ⟨"市人民政府根据本市智慧交通发展规划和自动驾驶汽车发展规划", "统筹确定和调整自动驾驶汽车", "", "通行的区域、道路", .choice⟩
theorem rule_ef82b6b0f7fb_17 (e : Evidence) :
    review check_ef82b6b0f7fb_17 e = outcome check_ef82b6b0f7fb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef82b6b0f7fb_17.context = .yes ∧ e.party check_ef82b6b0f7fb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef82b6b0f7fb_17.action = .yes ∧ qualification check_ef82b6b0f7fb_17 e = .yes :=
  review_iff check_ef82b6b0f7fb_17 e
example : tests check_ef82b6b0f7fb_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十八条（节选）　本市自动驾驶智能化路侧基础设施建设可以通过改造现有路侧基础设施的方式推进。
适用语境与选择办理
-/
def check_ef82b6b0f7fb_18 : Rule :=
  ⟨"本市自动驾驶智能化路侧基础设施建设", "本市自动驾驶智能化路侧基础设施建设", "", "通过改造现有路侧基础设施的方式推进", .choice⟩
theorem rule_ef82b6b0f7fb_18 (e : Evidence) :
    review check_ef82b6b0f7fb_18 e = outcome check_ef82b6b0f7fb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef82b6b0f7fb_18.context = .yes ∧ e.party check_ef82b6b0f7fb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef82b6b0f7fb_18.action = .yes ∧ qualification check_ef82b6b0f7fb_18 e = .yes :=
  review_iff check_ef82b6b0f7fb_18 e
example : tests check_ef82b6b0f7fb_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十六条（节选）　通过安全评估的，可以按照有关规定申领自动驾驶车辆号牌，申请开展道路应用试点。
适用语境与选择办理
-/
def check_ef82b6b0f7fb_26 : Rule :=
  ⟨"通过安全评估的", "通过安全评估的", "", "按照有关规定申领自动驾驶车辆号牌，申请开展道路应用试点", .choice⟩
theorem rule_ef82b6b0f7fb_26 (e : Evidence) :
    review check_ef82b6b0f7fb_26 e = outcome check_ef82b6b0f7fb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef82b6b0f7fb_26.context = .yes ∧ e.party check_ef82b6b0f7fb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef82b6b0f7fb_26.action = .yes ∧ qualification check_ef82b6b0f7fb_26 e = .yes :=
  review_iff check_ef82b6b0f7fb_26 e
example : tests check_ef82b6b0f7fb_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第三十六条（节选）　道路应用试点主体应当依法履行安全生产主体责任，建立健全车辆、人员等运营安全管理制度，具备自动驾驶汽车运营安全监测平台，实时动态监测车辆、人员、网络等运营情况，加强事前、事中、事后全流程监管，提升车辆安全运行能力。
适用语境与履行义务
-/
def check_ef82b6b0f7fb_36 : Rule :=
  ⟨"道路应用试点主体", "道路应用试点主体", "", "依法履行安全生产主体责任，建立健全车辆、人员等运营安全管理制度，具备自动驾驶汽车运营安全监测平台，实时动态监测车辆、人员、网络等运营情况，加强事前、事中、事后全流程监管，提升车辆安全运行能力", .duty⟩
theorem rule_ef82b6b0f7fb_36 (e : Evidence) :
    review check_ef82b6b0f7fb_36 e = outcome check_ef82b6b0f7fb_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef82b6b0f7fb_36.context = .yes ∧ e.party check_ef82b6b0f7fb_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef82b6b0f7fb_36.action = .yes ∧ qualification check_ef82b6b0f7fb_36 e = .yes :=
  review_iff check_ef82b6b0f7fb_36 e
example : tests check_ef82b6b0f7fb_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第五十六条（节选）　水务部门应当公布举报电话、信箱或者电子邮件地址，受理举报。
适用语境与履行义务
-/
def check_a06122e15e49_56 : Rule :=
  ⟨"水务部门", "水务部门", "", "公布举报电话、信箱或者电子邮件地址，受理举报", .duty⟩
theorem rule_a06122e15e49_56 (e : Evidence) :
    review check_a06122e15e49_56 e = outcome check_a06122e15e49_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_a06122e15e49_56.context = .yes ∧ e.party check_a06122e15e49_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a06122e15e49_56.action = .yes ∧ qualification check_a06122e15e49_56 e = .yes :=
  review_iff check_a06122e15e49_56 e
example : tests check_a06122e15e49_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十三条（节选）　街道办事处应当完善公共法律服务，指导和依靠居民委员会，了解、预防、排查、化解社区、家庭以及邻里之间等矛盾和纠纷，发挥人民调解作用，就地解决涉及居民切身利益的问题。
适用语境与履行义务
-/
def check_bb64a57ec8c1_33 : Rule :=
  ⟨"街道办事处", "街道办事处", "", "完善公共法律服务，指导和依靠居民委员会，了解、预防、排查、化解社区、家庭以及邻里之间等矛盾和纠纷，发挥人民调解作用，就地解决涉及居民切身利益的问题", .duty⟩
theorem rule_bb64a57ec8c1_33 (e : Evidence) :
    review check_bb64a57ec8c1_33 e = outcome check_bb64a57ec8c1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb64a57ec8c1_33.context = .yes ∧ e.party check_bb64a57ec8c1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb64a57ec8c1_33.action = .yes ∧ qualification check_bb64a57ec8c1_33 e = .yes :=
  review_iff check_bb64a57ec8c1_33 e
example : tests check_bb64a57ec8c1_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第八条（节选）　新建、改建轨道交通项目的规划、设计应当合理连通周边大型居住区、商业区公用设施等建筑，保障出入口的数量和功能，满足紧急疏散的安全需求。
适用语境与履行义务
-/
def check_74c873796ae2_8 : Rule :=
  ⟨"新建、改建轨道交通项目的规划、设计", "新建、改建轨道交通项目的规划、设计", "", "合理连通周边大型居住区、商业区公用设施等建筑，保障出入口的数量和功能，满足紧急疏散的安全需求", .duty⟩
theorem rule_74c873796ae2_8 (e : Evidence) :
    review check_74c873796ae2_8 e = outcome check_74c873796ae2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_74c873796ae2_8.context = .yes ∧ e.party check_74c873796ae2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74c873796ae2_8.action = .yes ∧ qualification check_74c873796ae2_8 e = .yes :=
  review_iff check_74c873796ae2_8 e
example : tests check_74c873796ae2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第四十条（节选）　集体合同一经生效，集体合同双方应当履行。
适用语境与履行义务
-/
def check_6c4a53bd9021_40 : Rule :=
  ⟨"集体合同一经生效", "集体合同双方", "", "履行", .duty⟩
theorem rule_6c4a53bd9021_40 (e : Evidence) :
    review check_6c4a53bd9021_40 e = outcome check_6c4a53bd9021_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c4a53bd9021_40.context = .yes ∧ e.party check_6c4a53bd9021_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c4a53bd9021_40.action = .yes ∧ qualification check_6c4a53bd9021_40 e = .yes :=
  review_iff check_6c4a53bd9021_40 e
example : tests check_6c4a53bd9021_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第二十一条（节选）　畜力车不得在城市道路上行驶。
适用语境与禁止行为
-/
def check_3b6d4c5db074_21 : Rule :=
  ⟨"畜力车", "畜力车", "", "在城市道路上行驶", .ban⟩
theorem rule_3b6d4c5db074_21 (e : Evidence) :
    review check_3b6d4c5db074_21 e = outcome check_3b6d4c5db074_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b6d4c5db074_21.context = .yes ∧ e.party check_3b6d4c5db074_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b6d4c5db074_21.action = .yes ∧ qualification check_3b6d4c5db074_21 e = .yes :=
  review_iff check_3b6d4c5db074_21 e
example : tests check_3b6d4c5db074_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
