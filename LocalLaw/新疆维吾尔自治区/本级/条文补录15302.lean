import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第十七条（节选）　天山自然遗产地保护规划一经批准不得擅自修改；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ad033b7f82c_17 : Rule :=
  ⟨"天山自然遗产地保护规划一经批准", "本分句依上下文确定的适用主体", "", "擅自修改", .ban⟩
theorem rule_9ad033b7f82c_17 (e : Evidence) :
    review check_9ad033b7f82c_17 e = outcome check_9ad033b7f82c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ad033b7f82c_17.context = .yes ∧ e.party check_9ad033b7f82c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ad033b7f82c_17.action = .yes ∧ qualification check_9ad033b7f82c_17 e = .yes :=
  review_iff check_9ad033b7f82c_17 e
example : tests check_9ad033b7f82c_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十二条（节选）　对检验结果有异议的，可以委托具有相应资质的检验机构对留样的生鲜乳进行检测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_501be4bbe817_22 : Rule :=
  ⟨"对检验结果有异议的，", "本分句依上下文确定的适用主体", "", "委托具有相应资质的检验机构对留样的生鲜乳进行检测", .choice⟩
theorem rule_501be4bbe817_22 (e : Evidence) :
    review check_501be4bbe817_22 e = outcome check_501be4bbe817_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_22.context = .yes ∧ e.party check_501be4bbe817_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_22.action = .yes ∧ qualification check_501be4bbe817_22 e = .yes :=
  review_iff check_501be4bbe817_22 e
example : tests check_501be4bbe817_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十四条（节选）　地铁、公交、车站、机场、商场、娱乐场所、旅游景区等人员聚集和流动的公共场所，应当建立对性骚扰等侵犯妇女权益行为的防范和干预机制，及时处理有关投诉，协助相关案件调查工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f3e0f6994b1_14 : Rule :=
  ⟨"地铁、公交、车站、机场、商场、娱乐场所、旅游景区等人员聚集和流动的公共场所，", "本分句依上下文确定的适用主体", "", "建立对性骚扰等侵犯妇女权益行为的防范和干预机制，及时处理有关投诉，协助相关案件调查工作", .duty⟩
theorem rule_6f3e0f6994b1_14 (e : Evidence) :
    review check_6f3e0f6994b1_14 e = outcome check_6f3e0f6994b1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_14.context = .yes ∧ e.party check_6f3e0f6994b1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_14.action = .yes ∧ qualification check_6f3e0f6994b1_14 e = .yes :=
  review_iff check_6f3e0f6994b1_14 e
example : tests check_6f3e0f6994b1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十五条（节选）　文化娱乐及住宿场所的经营者、管理者、房屋出租人发现可能侵害妇女权益的违法犯罪行为，应当及时向公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f3e0f6994b1_15 : Rule :=
  ⟨"文化娱乐及住宿场所的经营者、管理者、房屋出租人发现可能侵害妇女权益的违法犯罪行为，", "本分句依上下文确定的适用主体", "及时", "向公安机关报告", .duty⟩
theorem rule_6f3e0f6994b1_15 (e : Evidence) :
    review check_6f3e0f6994b1_15 e = outcome check_6f3e0f6994b1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_15.context = .yes ∧ e.party check_6f3e0f6994b1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_15.action = .yes ∧ qualification check_6f3e0f6994b1_15 e = .yes :=
  review_iff check_6f3e0f6994b1_15 e
example : tests check_6f3e0f6994b1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十六条（节选）　父母或者其他监护人以及负有监护、收养、帮教、看护、教育、医疗职责的组织及其工作人员，应当依法履行相关职责，保护女性未成年人和智力残疾、患有精神疾病等妇女的人身安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f3e0f6994b1_16 : Rule :=
  ⟨"父母或者其他监护人以及负有监护、收养、帮教、看护、教育、医疗职责的组织及其工作人员，", "本分句依上下文确定的适用主体", "依法", "履行相关职责，保护女性未成年人和智力残疾、患有精神疾病等妇女的人身安全", .duty⟩
theorem rule_6f3e0f6994b1_16 (e : Evidence) :
    review check_6f3e0f6994b1_16 e = outcome check_6f3e0f6994b1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_16.context = .yes ∧ e.party check_6f3e0f6994b1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_16.action = .yes ∧ qualification check_6f3e0f6994b1_16 e = .yes :=
  review_iff check_6f3e0f6994b1_16 e
example : tests check_6f3e0f6994b1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十五条（节选）　生产经营单位可以聘用具有国家规定相关专业技术资格的工程技术人员，或者具备相应安全生产管理服务能力的安全生产管理人员，提供安全生产管理服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_15 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "聘用具有国家规定相关专业技术资格的工程技术人员，或者具备相应安全生产管理服务能力的安全生产管理人员，提供安全生产管理服务", .choice⟩
theorem rule_f852ae56985f_15 (e : Evidence) :
    review check_f852ae56985f_15 e = outcome check_f852ae56985f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_15.context = .yes ∧ e.party check_f852ae56985f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_15.action = .yes ∧ qualification check_f852ae56985f_15 e = .yes :=
  review_iff check_f852ae56985f_15 e
example : tests check_f852ae56985f_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十七条（节选）　对离岗六个月以上重新上岗的从业人员，应当重新进行安全生产教育和培训；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_17 : Rule :=
  ⟨"对离岗六个月以上重新上岗的从业人员，", "本分句依上下文确定的适用主体", "", "重新进行安全生产教育和培训", .duty⟩
theorem rule_f852ae56985f_17 (e : Evidence) :
    review check_f852ae56985f_17 e = outcome check_f852ae56985f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_17.context = .yes ∧ e.party check_f852ae56985f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_17.action = .yes ∧ qualification check_f852ae56985f_17 e = .yes :=
  review_iff check_f852ae56985f_17 e
example : tests check_f852ae56985f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十八条（节选）　矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目，应当按照国家有关规定进行安全评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_18 : Rule :=
  ⟨"矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目，", "本分句依上下文确定的适用主体", "", "按照国家有关规定进行安全评价", .duty⟩
theorem rule_f852ae56985f_18 (e : Evidence) :
    review check_f852ae56985f_18 e = outcome check_f852ae56985f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_18.context = .yes ∧ e.party check_f852ae56985f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_18.action = .yes ∧ qualification check_f852ae56985f_18 e = .yes :=
  review_iff check_f852ae56985f_18 e
example : tests check_f852ae56985f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十条（节选）　新建、改建、扩建危险物品的生产、经营、储存场所，或者使用数量构成重大危险源的设施，应当与居民区（楼）、学校、医院、文化娱乐场所、集贸市场以及其他人员密集场所保持国家规定的安全距离；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_20 : Rule :=
  ⟨"新建、改建、扩建危险物品的生产、经营、储存场所，或者使用数量构成重大危险源的设施，", "本分句依上下文确定的适用主体", "", "与居民区（楼）、学校、医院、文化娱乐场所、集贸市场以及其他人员密集场所保持国家规定的安全距离", .duty⟩
theorem rule_f852ae56985f_20 (e : Evidence) :
    review check_f852ae56985f_20 e = outcome check_f852ae56985f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_20.context = .yes ∧ e.party check_f852ae56985f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_20.action = .yes ∧ qualification check_f852ae56985f_20 e = .yes :=
  review_iff check_f852ae56985f_20 e
example : tests check_f852ae56985f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十一条（节选）　生产经营单位应当按照国家有关规定将本单位重大危险源以及有关安全措施、应急措施报负有安全生产监督管理职责的部门备案，并按要求提供有关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_21 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "按照国家有关规定将本单位重大危险源以及有关安全措施、应急措施报负有安全生产监督管理职责的部门备案，并按要求提供有关信息", .duty⟩
theorem rule_f852ae56985f_21 (e : Evidence) :
    review check_f852ae56985f_21 e = outcome check_f852ae56985f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_21.context = .yes ∧ e.party check_f852ae56985f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_21.action = .yes ∧ qualification check_f852ae56985f_21 e = .yes :=
  review_iff check_f852ae56985f_21 e
example : tests check_f852ae56985f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十三条（节选）　生产经营单位应当为从业人员提供符合国家标准或者行业标准的劳动防护用品，并监督、教育从业人员按照使用规则佩戴、使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_23 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "为从业人员提供符合国家标准或者行业标准的劳动防护用品，并监督、教育从业人员按照使用规则佩戴、使用", .duty⟩
theorem rule_f852ae56985f_23 (e : Evidence) :
    review check_f852ae56985f_23 e = outcome check_f852ae56985f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_23.context = .yes ∧ e.party check_f852ae56985f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_23.action = .yes ∧ qualification check_f852ae56985f_23 e = .yes :=
  review_iff check_f852ae56985f_23 e
example : tests check_f852ae56985f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十三条（节选）　县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门在安全生产监督检查中发现事故隐患的，应当责令生产经营单位采取处置措施立即排除；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_33 : Rule :=
  ⟨"县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门在安全生产监督检查中发现事故隐患的，", "本分句依上下文确定的适用主体", "", "责令生产经营单位采取处置措施立即排除", .duty⟩
theorem rule_f852ae56985f_33 (e : Evidence) :
    review check_f852ae56985f_33 e = outcome check_f852ae56985f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_33.context = .yes ∧ e.party check_f852ae56985f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_33.action = .yes ∧ qualification check_f852ae56985f_33 e = .yes :=
  review_iff check_f852ae56985f_33 e
example : tests check_f852ae56985f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四十三条（节选）　生产安全事故发生后，县级以上人民政府及有关部门应当按照国家、自治区关于事故等级和管辖权限的有关规定开展事故调查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_43 : Rule :=
  ⟨"生产安全事故发生后", "县级以上人民政府及有关部门", "", "按照国家、自治区关于事故等级和管辖权限的有关规定开展事故调查", .duty⟩
theorem rule_f852ae56985f_43 (e : Evidence) :
    review check_f852ae56985f_43 e = outcome check_f852ae56985f_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_43.context = .yes ∧ e.party check_f852ae56985f_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_43.action = .yes ∧ qualification check_f852ae56985f_43 e = .yes :=
  review_iff check_f852ae56985f_43 e
example : tests check_f852ae56985f_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四十四条（节选）　生产安全事故发生单位应当及时按照县级以上人民政府的批复，全面落实防范和整改措施，对本单位负有事故责任的人员进行处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f852ae56985f_44 : Rule :=
  ⟨"生产安全事故发生单位", "生产安全事故发生单位", "及时", "按照县级以上人民政府的批复，全面落实防范和整改措施，对本单位负有事故责任的人员进行处理", .duty⟩
theorem rule_f852ae56985f_44 (e : Evidence) :
    review check_f852ae56985f_44 e = outcome check_f852ae56985f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_44.context = .yes ∧ e.party check_f852ae56985f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_44.action = .yes ∧ qualification check_f852ae56985f_44 e = .yes :=
  review_iff check_f852ae56985f_44 e
example : tests check_f852ae56985f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员与境外宗教组织和宗教人士开展友好往来或者进行宗教文化学术交流活动，应当遵守国家相关法律、法规、规章，在平等友好、相互尊重、互不干涉的基础上进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bffa01816302_6 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所、宗教教职人员与境外宗教组织和宗教人士开展友好往来或者进行宗教文化学术交流活动，", "本分句依上下文确定的适用主体", "", "遵守国家相关法律、法规、规章，在平等友好、相互尊重、互不干涉的基础上进行", .duty⟩
theorem rule_bffa01816302_6 (e : Evidence) :
    review check_bffa01816302_6 e = outcome check_bffa01816302_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_6.context = .yes ∧ e.party check_bffa01816302_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_6.action = .yes ∧ qualification check_bffa01816302_6 e = .yes :=
  review_iff check_bffa01816302_6 e
example : tests check_bffa01816302_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十条（节选）　公路上发生交通事故造成公路及其附属设施损坏时，公安机关交通管理部门应当及时通知公路管理机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abedd4760fa5_20 : Rule :=
  ⟨"公路上发生交通事故造成公路及其附属设施损坏时", "公安机关交通管理部门", "及时", "通知公路管理机构", .duty⟩
theorem rule_abedd4760fa5_20 (e : Evidence) :
    review check_abedd4760fa5_20 e = outcome check_abedd4760fa5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_abedd4760fa5_20.context = .yes ∧ e.party check_abedd4760fa5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abedd4760fa5_20.action = .yes ∧ qualification check_abedd4760fa5_20 e = .yes :=
  review_iff check_abedd4760fa5_20 e
example : tests check_abedd4760fa5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十四条（节选）　公路管理机构在监督检查中发现车辆超过公路、桥梁、隧道或者汽车渡船的限载、限高、限宽、限长标准的，应当就近引导至公路超限检测站进行处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abedd4760fa5_24 : Rule :=
  ⟨"公路管理机构在监督检查中发现车辆超过公路、桥梁、隧道或者汽车渡船的限载、限高、限宽、限长标准的，", "本分句依上下文确定的适用主体", "", "就近引导至公路超限检测站进行处理", .duty⟩
theorem rule_abedd4760fa5_24 (e : Evidence) :
    review check_abedd4760fa5_24 e = outcome check_abedd4760fa5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_abedd4760fa5_24.context = .yes ∧ e.party check_abedd4760fa5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abedd4760fa5_24.action = .yes ∧ qualification check_abedd4760fa5_24 e = .yes :=
  review_iff check_abedd4760fa5_24 e
example : tests check_abedd4760fa5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第十条（节选）　任何组织和个人不得强制农业劳动者应用农业技术。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66632dc0095a_10 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "强制农业劳动者应用农业技术", .ban⟩
theorem rule_66632dc0095a_10 (e : Evidence) :
    review check_66632dc0095a_10 e = outcome check_66632dc0095a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_66632dc0095a_10.context = .yes ∧ e.party check_66632dc0095a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66632dc0095a_10.action = .yes ∧ qualification check_66632dc0095a_10 e = .yes :=
  review_iff check_66632dc0095a_10 e
example : tests check_66632dc0095a_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十条（节选）　以印制、粘贴、喷绘、附着等方式直接在农产品上标识、标码的，所使用的材料应当符合食品安全卫生的法律、法规和有关标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45f2a7fda67e_20 : Rule :=
  ⟨"以印制、粘贴、喷绘、附着等方式直接在农产品上标识、标码的", "所使用的材料", "", "符合食品安全卫生的法律、法规和有关标准", .duty⟩
theorem rule_45f2a7fda67e_20 (e : Evidence) :
    review check_45f2a7fda67e_20 e = outcome check_45f2a7fda67e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_45f2a7fda67e_20.context = .yes ∧ e.party check_45f2a7fda67e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45f2a7fda67e_20.action = .yes ∧ qualification check_45f2a7fda67e_20 e = .yes :=
  review_iff check_45f2a7fda67e_20 e
example : tests check_45f2a7fda67e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十五条（节选）　宾馆、饭店及机关、学校、医院等单位开办的食堂采购农产品的，应当向农产品经营者索取有效票据，并实行进货台帐登记制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45f2a7fda67e_25 : Rule :=
  ⟨"宾馆、饭店及机关、学校、医院等单位开办的食堂采购农产品的，", "本分句依上下文确定的适用主体", "", "向农产品经营者索取有效票据，并实行进货台帐登记制度", .duty⟩
theorem rule_45f2a7fda67e_25 (e : Evidence) :
    review check_45f2a7fda67e_25 e = outcome check_45f2a7fda67e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_45f2a7fda67e_25.context = .yes ∧ e.party check_45f2a7fda67e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45f2a7fda67e_25.action = .yes ∧ qualification check_45f2a7fda67e_25 e = .yes :=
  review_iff check_45f2a7fda67e_25 e
example : tests check_45f2a7fda67e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十三条（节选）　公安机关应当对报案人的信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52977c5b15ff_13 : Rule :=
  ⟨"公安机关", "公安机关", "", "对报案人的信息予以保密", .duty⟩
theorem rule_52977c5b15ff_13 (e : Evidence) :
    review check_52977c5b15ff_13 e = outcome check_52977c5b15ff_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_13.context = .yes ∧ e.party check_52977c5b15ff_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_13.action = .yes ∧ qualification check_52977c5b15ff_13 e = .yes :=
  review_iff check_52977c5b15ff_13 e
example : tests check_52977c5b15ff_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十一条（节选）　人身安全保护令由人民法院执行，公安机关以及村民委员会、居民委员会、申请人和被申请人所在单位等应当协助执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52977c5b15ff_31 : Rule :=
  ⟨"人身安全保护令由人民法院执行，公安机关以及村民委员会、居民委员会、申请人和被申请人所在单位等", "本分句依上下文确定的适用主体", "", "协助执行", .duty⟩
theorem rule_52977c5b15ff_31 (e : Evidence) :
    review check_52977c5b15ff_31 e = outcome check_52977c5b15ff_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_31.context = .yes ∧ e.party check_52977c5b15ff_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_31.action = .yes ∧ qualification check_52977c5b15ff_31 e = .yes :=
  review_iff check_52977c5b15ff_31 e
example : tests check_52977c5b15ff_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十五条（节选）　县级以上人民政府应当保护和合理利用土地、森林、冰川、矿产、草地、水流、野生动植物等自然资源，保证资源能源充足、稳定和可持续供应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3eae60db6476_15 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "保护和合理利用土地、森林、冰川、矿产、草地、水流、野生动植物等自然资源，保证资源能源充足、稳定和可持续供应", .duty⟩
theorem rule_3eae60db6476_15 (e : Evidence) :
    review check_3eae60db6476_15 e = outcome check_3eae60db6476_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eae60db6476_15.context = .yes ∧ e.party check_3eae60db6476_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eae60db6476_15.action = .yes ∧ qualification check_3eae60db6476_15 e = .yes :=
  review_iff check_3eae60db6476_15 e
example : tests check_3eae60db6476_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十五条（节选）　自治区应当推进平安新疆建设，加强和创新社会治理，预防和化解社会矛盾，整治社会治安，预防和减少违法犯罪，提升社会风险管控能力，保障社会和谐稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3eae60db6476_25 : Rule :=
  ⟨"自治区", "本分句依上下文确定的适用主体", "", "推进平安新疆建设，加强和创新社会治理，预防和化解社会矛盾，整治社会治安，预防和减少违法犯罪，提升社会风险管控能力，保障社会和谐稳定", .duty⟩
theorem rule_3eae60db6476_25 (e : Evidence) :
    review check_3eae60db6476_25 e = outcome check_3eae60db6476_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eae60db6476_25.context = .yes ∧ e.party check_3eae60db6476_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eae60db6476_25.action = .yes ∧ qualification check_3eae60db6476_25 e = .yes :=
  review_iff check_3eae60db6476_25 e
example : tests check_3eae60db6476_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十二条（节选）　有关部门和单位应当根据情报信息预警做好应对措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3eae60db6476_32 : Rule :=
  ⟨"有关部门和单位", "有关部门和单位", "", "根据情报信息预警做好应对措施", .duty⟩
theorem rule_3eae60db6476_32 (e : Evidence) :
    review check_3eae60db6476_32 e = outcome check_3eae60db6476_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eae60db6476_32.context = .yes ∧ e.party check_3eae60db6476_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eae60db6476_32.action = .yes ∧ qualification check_3eae60db6476_32 e = .yes :=
  review_iff check_3eae60db6476_32 e
example : tests check_3eae60db6476_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十一条（节选）　经依法批准并公布的国土空间总体规划，必须严格执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07312b78c923_11 : Rule :=
  ⟨"经依法批准并公布的国土空间总体规划，", "本分句依上下文确定的适用主体", "", "严格执行", .duty⟩
theorem rule_07312b78c923_11 (e : Evidence) :
    review check_07312b78c923_11 e = outcome check_07312b78c923_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_07312b78c923_11.context = .yes ∧ e.party check_07312b78c923_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07312b78c923_11.action = .yes ∧ qualification check_07312b78c923_11 e = .yes :=
  review_iff check_07312b78c923_11 e
example : tests check_07312b78c923_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十三条（节选）　各级人民政府应当依法加强土地利用年度计划管理，实行建设用地总量控制，统筹安排建设项目用地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07312b78c923_13 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "依法", "加强土地利用年度计划管理，实行建设用地总量控制，统筹安排建设项目用地", .duty⟩
theorem rule_07312b78c923_13 (e : Evidence) :
    review check_07312b78c923_13 e = outcome check_07312b78c923_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_07312b78c923_13.context = .yes ∧ e.party check_07312b78c923_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07312b78c923_13.action = .yes ∧ qualification check_07312b78c923_13 e = .yes :=
  review_iff check_07312b78c923_13 e
example : tests check_07312b78c923_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二条（节选）　自治区行政区域内的城市、镇、乡、村庄和城乡规划区以外的边境口岸和工矿农林牧场区等居民聚集的区域，制定和实施城乡规划，在规划区内进行建设活动，应当遵守本办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_751548831eca_2 : Rule :=
  ⟨"自治区行政区域内的城市、镇、乡、村庄和城乡规划区以外的边境口岸和工矿农林牧场区等居民聚集的区域，制定和实施城乡规划，在规划区内进行建设活动，", "本分句依上下文确定的适用主体", "", "遵守本办法", .duty⟩
theorem rule_751548831eca_2 (e : Evidence) :
    review check_751548831eca_2 e = outcome check_751548831eca_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_751548831eca_2.context = .yes ∧ e.party check_751548831eca_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751548831eca_2.action = .yes ∧ qualification check_751548831eca_2 e = .yes :=
  review_iff check_751548831eca_2 e
example : tests check_751548831eca_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第六十三条（节选）　城乡规划行政主管部门作出责令停止建设或者限期拆除违法建设工程、临时建筑的决定后，当事人不停止建设或者逾期不拆除的，县级以上人民政府可以责成行政执法、城乡规划等有关部门采取查封施工现场、强制拆除违法建设工程、临时建筑等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_751548831eca_63 : Rule :=
  ⟨"城乡规划行政主管部门作出责令停止建设或者限期拆除违法建设工程、临时建筑的决定后，当事人不停止建设或者逾期不拆除的", "县级以上人民政府", "", "责成行政执法、城乡规划等有关部门采取查封施工现场、强制拆除违法建设工程、临时建筑等措施", .choice⟩
theorem rule_751548831eca_63 (e : Evidence) :
    review check_751548831eca_63 e = outcome check_751548831eca_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_751548831eca_63.context = .yes ∧ e.party check_751548831eca_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751548831eca_63.action = .yes ∧ qualification check_751548831eca_63 e = .yes :=
  review_iff check_751548831eca_63 e
example : tests check_751548831eca_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第七条（节选）　高等学校、职业学校（技工院校）应当根据经济社会发展需要和产业发展趋势，调整学科和专业结构，优化人才培养结构，将就业和创业指导作为必修课纳入教学计划，加强就业观教育，帮助学生了解就业政策，增强创业意识，提高就业竞争能力和创业能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b55d1ba6d076_7 : Rule :=
  ⟨"高等学校、职业学校（技工院校）", "本分句依上下文确定的适用主体", "", "根据经济社会发展需要和产业发展趋势，调整学科和专业结构，优化人才培养结构，将就业和创业指导作为必修课纳入教学计划，加强就业观教育，帮助学生了解就业政策，增强创业意识，提高就业竞争能力和创业能力", .duty⟩
theorem rule_b55d1ba6d076_7 (e : Evidence) :
    review check_b55d1ba6d076_7 e = outcome check_b55d1ba6d076_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b55d1ba6d076_7.context = .yes ∧ e.party check_b55d1ba6d076_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b55d1ba6d076_7.action = .yes ∧ qualification check_b55d1ba6d076_7 e = .yes :=
  review_iff check_b55d1ba6d076_7 e
example : tests check_b55d1ba6d076_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十三条（节选）　工会应当重视维护少数民族职工和女职工的劳动权益，协助企业、事业单位做好对少数民族职工和女职工的各项业务培训工作，培养各种经营管理专业人才和技术工人，提高劳动者的素质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f78c1d920c4d_23 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "重视维护少数民族职工和女职工的劳动权益，协助企业、事业单位做好对少数民族职工和女职工的各项业务培训工作，培养各种经营管理专业人才和技术工人，提高劳动者的素质", .duty⟩
theorem rule_f78c1d920c4d_23 (e : Evidence) :
    review check_f78c1d920c4d_23 e = outcome check_f78c1d920c4d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f78c1d920c4d_23.context = .yes ∧ e.party check_f78c1d920c4d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f78c1d920c4d_23.action = .yes ∧ qualification check_f78c1d920c4d_23 e = .yes :=
  review_iff check_f78c1d920c4d_23 e
example : tests check_f78c1d920c4d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十八条（节选）　经批准在自治区定居的华侨，定居地的公安部门应当及时为其办理落户手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd8a871ed4fa_18 : Rule :=
  ⟨"经批准在自治区定居的华侨", "定居地的公安部门", "及时", "为其办理落户手续", .duty⟩
theorem rule_cd8a871ed4fa_18 (e : Evidence) :
    review check_cd8a871ed4fa_18 e = outcome check_cd8a871ed4fa_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8a871ed4fa_18.context = .yes ∧ e.party check_cd8a871ed4fa_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8a871ed4fa_18.action = .yes ∧ qualification check_cd8a871ed4fa_18 e = .yes :=
  review_iff check_cd8a871ed4fa_18 e
example : tests check_cd8a871ed4fa_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十三条（节选）　在文物保护单位建设控制地带内，应严格控制建设项目，不得修建对文物构成危害及破坏文物环境风貌的建筑物和构筑物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65f87b0c8753_13 : Rule :=
  ⟨"在文物保护单位建设控制地带内，应严格控制建设项目，", "本分句依上下文确定的适用主体", "", "修建对文物构成危害及破坏文物环境风貌的建筑物和构筑物", .ban⟩
theorem rule_65f87b0c8753_13 (e : Evidence) :
    review check_65f87b0c8753_13 e = outcome check_65f87b0c8753_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f87b0c8753_13.context = .yes ∧ e.party check_65f87b0c8753_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f87b0c8753_13.action = .yes ∧ qualification check_65f87b0c8753_13 e = .yes :=
  review_iff check_65f87b0c8753_13 e
example : tests check_65f87b0c8753_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十四条（节选）　因重大活动、突发事件应对工作需要专门设立的临时机构，应当指定专人负责本机构档案的收集、整理、保管和移交，接受同级档案主管部门的监督和指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a95932082e7_14 : Rule :=
  ⟨"因重大活动、突发事件应对工作需要专门设立的临时机构，", "本分句依上下文确定的适用主体", "", "指定专人负责本机构档案的收集、整理、保管和移交，接受同级档案主管部门的监督和指导", .duty⟩
theorem rule_0a95932082e7_14 (e : Evidence) :
    review check_0a95932082e7_14 e = outcome check_0a95932082e7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a95932082e7_14.context = .yes ∧ e.party check_0a95932082e7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a95932082e7_14.action = .yes ∧ qualification check_0a95932082e7_14 e = .yes :=
  review_iff check_0a95932082e7_14 e
example : tests check_0a95932082e7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当按照国家和自治区有关规定，建立完善档案数字资源的检测、备份、迁移、恢复等工作机制，强化安全保障能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a95932082e7_32 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "档案馆和机关、团体、企业事业单位以及其他组织", "", "按照国家和自治区有关规定，建立完善档案数字资源的检测、备份、迁移、恢复等工作机制，强化安全保障能力", .duty⟩
theorem rule_0a95932082e7_32 (e : Evidence) :
    review check_0a95932082e7_32 e = outcome check_0a95932082e7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a95932082e7_32.context = .yes ∧ e.party check_0a95932082e7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a95932082e7_32.action = .yes ∧ qualification check_0a95932082e7_32 e = .yes :=
  review_iff check_0a95932082e7_32 e
example : tests check_0a95932082e7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十八条（节选）　任何单位和个人不得擅自公布自治区重要地理信息数据。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b95d4548d2d_28 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "公布自治区重要地理信息数据", .ban⟩
theorem rule_4b95d4548d2d_28 (e : Evidence) :
    review check_4b95d4548d2d_28 e = outcome check_4b95d4548d2d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_28.context = .yes ∧ e.party check_4b95d4548d2d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_28.action = .yes ∧ qualification check_4b95d4548d2d_28 e = .yes :=
  review_iff check_4b95d4548d2d_28 e
example : tests check_4b95d4548d2d_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十二条（节选）　建设卫星导航定位基准站的，建设单位应当按照国家有关规定备案，并纳入自治区卫星导航定位基准服务系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b95d4548d2d_32 : Rule :=
  ⟨"建设卫星导航定位基准站的", "建设单位", "", "按照国家有关规定备案，并纳入自治区卫星导航定位基准服务系统", .duty⟩
theorem rule_4b95d4548d2d_32 (e : Evidence) :
    review check_4b95d4548d2d_32 e = outcome check_4b95d4548d2d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_32.context = .yes ∧ e.party check_4b95d4548d2d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_32.action = .yes ∧ qualification check_4b95d4548d2d_32 e = .yes :=
  review_iff check_4b95d4548d2d_32 e
example : tests check_4b95d4548d2d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十四条（节选）　有关部门在规划、审批可能影响已建的测绘基础设施用地和使用效能的项目前，应当征求本级人民政府自然资源主管部门的意见；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b95d4548d2d_34 : Rule :=
  ⟨"有关部门在规划、审批可能影响已建的测绘基础设施用地和使用效能的项目前，", "本分句依上下文确定的适用主体", "", "征求本级人民政府自然资源主管部门的意见", .duty⟩
theorem rule_4b95d4548d2d_34 (e : Evidence) :
    review check_4b95d4548d2d_34 e = outcome check_4b95d4548d2d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_34.context = .yes ∧ e.party check_4b95d4548d2d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_34.action = .yes ∧ qualification check_4b95d4548d2d_34 e = .yes :=
  review_iff check_4b95d4548d2d_34 e
example : tests check_4b95d4548d2d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十五条（节选）　工程建设应当避开永久性测量标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b95d4548d2d_35 : Rule :=
  ⟨"工程建设", "工程建设", "", "避开永久性测量标志", .duty⟩
theorem rule_4b95d4548d2d_35 (e : Evidence) :
    review check_4b95d4548d2d_35 e = outcome check_4b95d4548d2d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_35.context = .yes ∧ e.party check_4b95d4548d2d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_35.action = .yes ∧ qualification check_4b95d4548d2d_35 e = .yes :=
  review_iff check_4b95d4548d2d_35 e
example : tests check_4b95d4548d2d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第二条（节选）　在自治区行政区域内的河流、湖泊、水库、池塘等水域和滩涂，从事养殖和捕捞水生动物、水生植物等渔业生产活动的单位和个人，必须遵守《渔业法》和本办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_671a464ead47_2 : Rule :=
  ⟨"在自治区行政区域内的河流、湖泊、水库、池塘等水域和滩涂，从事养殖和捕捞水生动物、水生植物等渔业生产活动的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守《渔业法》和本办法", .duty⟩
theorem rule_671a464ead47_2 (e : Evidence) :
    review check_671a464ead47_2 e = outcome check_671a464ead47_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_671a464ead47_2.context = .yes ∧ e.party check_671a464ead47_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_671a464ead47_2.action = .yes ∧ qualification check_671a464ead47_2 e = .yes :=
  review_iff check_671a464ead47_2 e
example : tests check_671a464ead47_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十二条（节选）　县级以上人民政府渔业行政主管部门及其所属的渔政监督管理机构应当对饵料、渔用饲料及饲料添加剂使用进行检查，防止对养殖生产和人体健康造成危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_671a464ead47_12 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门及其所属的渔政监督管理机构", "县级以上人民政府渔业行政主管部门及其所属的渔政监督管理机构", "", "对饵料、渔用饲料及饲料添加剂使用进行检查，防止对养殖生产和人体健康造成危害", .duty⟩
theorem rule_671a464ead47_12 (e : Evidence) :
    review check_671a464ead47_12 e = outcome check_671a464ead47_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_671a464ead47_12.context = .yes ∧ e.party check_671a464ead47_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_671a464ead47_12.action = .yes ∧ qualification check_671a464ead47_12 e = .yes :=
  review_iff check_671a464ead47_12 e
example : tests check_671a464ead47_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十四条（节选）　煤矿企业进行采矿作业，不得超越批准的开采范围越层、越界开采；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c204dc3959b8_14 : Rule :=
  ⟨"煤矿企业进行采矿作业，", "本分句依上下文确定的适用主体", "", "超越批准的开采范围越层、越界开采", .ban⟩
theorem rule_c204dc3959b8_14 (e : Evidence) :
    review check_c204dc3959b8_14 e = outcome check_c204dc3959b8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c204dc3959b8_14.context = .yes ∧ e.party check_c204dc3959b8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c204dc3959b8_14.action = .yes ∧ qualification check_c204dc3959b8_14 e = .yes :=
  review_iff check_c204dc3959b8_14 e
example : tests check_c204dc3959b8_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第六条（节选）　储备的种子主要用于发生灾害时的生产需要及余缺调剂，保障农业和林草业生产安全，对储备的种子应当定期检验和更新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d2536d2ddb1_6 : Rule :=
  ⟨"储备的种子主要用于发生灾害时的生产需要及余缺调剂，保障农业和林草业生产安全，对储备的种子", "本分句依上下文确定的适用主体", "定期", "检验和更新", .duty⟩
theorem rule_4d2536d2ddb1_6 (e : Evidence) :
    review check_4d2536d2ddb1_6 e = outcome check_4d2536d2ddb1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_6.context = .yes ∧ e.party check_4d2536d2ddb1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_6.action = .yes ∧ qualification check_4d2536d2ddb1_6 e = .yes :=
  review_iff check_4d2536d2ddb1_6 e
example : tests check_4d2536d2ddb1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第八条（节选）　种子生产经营者依法成立的种子行业协会，应当加强行业自律管理，充分发挥协调、服务、维权作用，维护成员合法权益，组织种子企业共同制定团体标准，为成员和行业发展提供信息交流、技术培训、信用建设、市场营销和咨询等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d2536d2ddb1_8 : Rule :=
  ⟨"种子生产经营者依法成立的种子行业协会，", "本分句依上下文确定的适用主体", "", "加强行业自律管理，充分发挥协调、服务、维权作用，维护成员合法权益，组织种子企业共同制定团体标准，为成员和行业发展提供信息交流、技术培训、信用建设、市场营销和咨询等服务", .duty⟩
theorem rule_4d2536d2ddb1_8 (e : Evidence) :
    review check_4d2536d2ddb1_8 e = outcome check_4d2536d2ddb1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_8.context = .yes ∧ e.party check_4d2536d2ddb1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_8.action = .yes ∧ qualification check_4d2536d2ddb1_8 e = .yes :=
  review_iff check_4d2536d2ddb1_8 e
example : tests check_4d2536d2ddb1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十六条（节选）　任何单位和个人不得接受无种子生产经营许可证的单位和个人委托，为其生产或者代销种子。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d2536d2ddb1_26 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "接受无种子生产经营许可证的单位和个人委托，为其生产或者代销种子", .ban⟩
theorem rule_4d2536d2ddb1_26 (e : Evidence) :
    review check_4d2536d2ddb1_26 e = outcome check_4d2536d2ddb1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_26.context = .yes ∧ e.party check_4d2536d2ddb1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_26.action = .yes ∧ qualification check_4d2536d2ddb1_26 e = .yes :=
  review_iff check_4d2536d2ddb1_26 e
example : tests check_4d2536d2ddb1_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十七条（节选）　通过农业生产订单形式向农民供种的，提供的种子应当符合有关法律、法规的规定，并向当地县级人民政府农业农村、林业草原主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d2536d2ddb1_27 : Rule :=
  ⟨"通过农业生产订单形式向农民供种的，提供的种子", "本分句依上下文确定的适用主体", "", "符合有关法律、法规的规定，并向当地县级人民政府农业农村、林业草原主管部门备案", .duty⟩
theorem rule_4d2536d2ddb1_27 (e : Evidence) :
    review check_4d2536d2ddb1_27 e = outcome check_4d2536d2ddb1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_27.context = .yes ∧ e.party check_4d2536d2ddb1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_27.action = .yes ∧ qualification check_4d2536d2ddb1_27 e = .yes :=
  review_iff check_4d2536d2ddb1_27 e
example : tests check_4d2536d2ddb1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十五条（节选）　发生种子质量纠纷的，当事人可以向当地农业农村、林业草原主管部门申请调解或者依法提起诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d2536d2ddb1_35 : Rule :=
  ⟨"发生种子质量纠纷的", "当事人", "", "向当地农业农村、林业草原主管部门申请调解或者依法提起诉讼", .choice⟩
theorem rule_4d2536d2ddb1_35 (e : Evidence) :
    review check_4d2536d2ddb1_35 e = outcome check_4d2536d2ddb1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_35.context = .yes ∧ e.party check_4d2536d2ddb1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_35.action = .yes ∧ qualification check_4d2536d2ddb1_35 e = .yes :=
  review_iff check_4d2536d2ddb1_35 e
example : tests check_4d2536d2ddb1_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七条（节选）　尚未注册登记的机动车，需要临时上道路行驶的，应当取得临时行驶车号牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_7 : Rule :=
  ⟨"尚未注册登记的机动车，需要临时上道路行驶的，", "本分句依上下文确定的适用主体", "", "取得临时行驶车号牌", .duty⟩
theorem rule_bed1f4886268_7 (e : Evidence) :
    review check_bed1f4886268_7 e = outcome check_bed1f4886268_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_7.context = .yes ∧ e.party check_bed1f4886268_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_7.action = .yes ∧ qualification check_bed1f4886268_7 e = .yes :=
  review_iff check_bed1f4886268_7 e
example : tests check_bed1f4886268_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十五条（节选）　设置限速标志，应当根据道路的危险程度及路段环境情况，进行科学论证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_15 : Rule :=
  ⟨"设置限速标志，", "本分句依上下文确定的适用主体", "", "根据道路的危险程度及路段环境情况，进行科学论证", .duty⟩
theorem rule_bed1f4886268_15 (e : Evidence) :
    review check_bed1f4886268_15 e = outcome check_bed1f4886268_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_15.context = .yes ∧ e.party check_bed1f4886268_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_15.action = .yes ∧ qualification check_bed1f4886268_15 e = .yes :=
  review_iff check_bed1f4886268_15 e
example : tests check_bed1f4886268_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十一条（节选）　在城市道路沿线建设加油站、停车场等公共服务设施的，城市规划部门应当事先征求公安机关交通管理部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_21 : Rule :=
  ⟨"在城市道路沿线建设加油站、停车场等公共服务设施的", "城市规划部门", "事先", "征求公安机关交通管理部门的意见", .duty⟩
theorem rule_bed1f4886268_21 (e : Evidence) :
    review check_bed1f4886268_21 e = outcome check_bed1f4886268_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_21.context = .yes ∧ e.party check_bed1f4886268_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_21.action = .yes ∧ qualification check_bed1f4886268_21 e = .yes :=
  review_iff check_bed1f4886268_21 e
example : tests check_bed1f4886268_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十四条（节选）　开辟或者调整公共汽车、长途营运客车在城市道路上的行驶路线、站点的，有关部门在批准前应当征求公安机关交通管理部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_24 : Rule :=
  ⟨"开辟或者调整公共汽车、长途营运客车在城市道路上的行驶路线、站点的，有关部门在批准前", "本分句依上下文确定的适用主体", "", "征求公安机关交通管理部门的意见", .duty⟩
theorem rule_bed1f4886268_24 (e : Evidence) :
    review check_bed1f4886268_24 e = outcome check_bed1f4886268_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_24.context = .yes ∧ e.party check_bed1f4886268_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_24.action = .yes ∧ qualification check_bed1f4886268_24 e = .yes :=
  review_iff check_bed1f4886268_24 e
example : tests check_bed1f4886268_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十二条（节选）　车辆在道路上发生故障或者发生交通事故，需要排除故障、等候处理的，驾驶人应当立即开启危险报警闪光灯，并在来车方向设置符合国家标准的故障车反光警告标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_32 : Rule :=
  ⟨"车辆在道路上发生故障或者发生交通事故，需要排除故障、等候处理的，驾驶人", "本分句依上下文确定的适用主体", "立即", "开启危险报警闪光灯，并在来车方向设置符合国家标准的故障车反光警告标志", .duty⟩
theorem rule_bed1f4886268_32 (e : Evidence) :
    review check_bed1f4886268_32 e = outcome check_bed1f4886268_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_32.context = .yes ∧ e.party check_bed1f4886268_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_32.action = .yes ∧ qualification check_bed1f4886268_32 e = .yes :=
  review_iff check_bed1f4886268_32 e
example : tests check_bed1f4886268_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十五条（节选）　机动车在单位院内、居民居住区内行驶，应当按照限速标志行驶，避让行人；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_35 : Rule :=
  ⟨"机动车在单位院内、居民居住区内行驶，", "本分句依上下文确定的适用主体", "", "按照限速标志行驶，避让行人", .duty⟩
theorem rule_bed1f4886268_35 (e : Evidence) :
    review check_bed1f4886268_35 e = outcome check_bed1f4886268_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_35.context = .yes ∧ e.party check_bed1f4886268_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_35.action = .yes ∧ qualification check_bed1f4886268_35 e = .yes :=
  review_iff check_bed1f4886268_35 e
example : tests check_bed1f4886268_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十二条（节选）　高速公路救援车、清障车、养护车辆应当按照标准安装示警灯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_42 : Rule :=
  ⟨"高速公路救援车、清障车、养护车辆", "本分句依上下文确定的适用主体", "", "按照标准安装示警灯", .duty⟩
theorem rule_bed1f4886268_42 (e : Evidence) :
    review check_bed1f4886268_42 e = outcome check_bed1f4886268_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_42.context = .yes ∧ e.party check_bed1f4886268_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_42.action = .yes ∧ qualification check_bed1f4886268_42 e = .yes :=
  review_iff check_bed1f4886268_42 e
example : tests check_bed1f4886268_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十八条（节选）　接到报告的人民政府应当立即组织公安、交通、安全生产监督、环保、卫生等部门相关人员迅速赶赴现场实施紧急处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_48 : Rule :=
  ⟨"接到报告的人民政府", "接到报告的人民政府", "立即", "组织公安、交通、安全生产监督、环保、卫生等部门相关人员迅速赶赴现场实施紧急处置", .duty⟩
theorem rule_bed1f4886268_48 (e : Evidence) :
    review check_bed1f4886268_48 e = outcome check_bed1f4886268_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_48.context = .yes ∧ e.party check_bed1f4886268_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_48.action = .yes ∧ qualification check_bed1f4886268_48 e = .yes :=
  review_iff check_bed1f4886268_48 e
example : tests check_bed1f4886268_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十条（节选）　驾驶人发生交通事故逃逸的，乘车人、车籍单位负责人、车辆所有人、经营管理人或者车辆修理、车辆零部件销售单位、医疗机构等其他知情人员，应当及时报告公安机关交通管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_50 : Rule :=
  ⟨"驾驶人发生交通事故逃逸的，乘车人、车籍单位负责人、车辆所有人、经营管理人或者车辆修理、车辆零部件销售单位、医疗机构等其他知情人员，", "本分句依上下文确定的适用主体", "及时", "报告公安机关交通管理部门", .duty⟩
theorem rule_bed1f4886268_50 (e : Evidence) :
    review check_bed1f4886268_50 e = outcome check_bed1f4886268_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_50.context = .yes ∧ e.party check_bed1f4886268_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_50.action = .yes ∧ qualification check_bed1f4886268_50 e = .yes :=
  review_iff check_bed1f4886268_50 e
example : tests check_bed1f4886268_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十二条（节选）　交通事故现场勘查完毕后，当事人应当在公安机关交通管理部门的组织下，按照要求及时将车辆移至不妨碍交通的地方。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_52 : Rule :=
  ⟨"交通事故现场勘查完毕后", "当事人", "", "在公安机关交通管理部门的组织下，按照要求及时将车辆移至不妨碍交通的地方", .duty⟩
theorem rule_bed1f4886268_52 (e : Evidence) :
    review check_bed1f4886268_52 e = outcome check_bed1f4886268_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_52.context = .yes ∧ e.party check_bed1f4886268_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_52.action = .yes ∧ qualification check_bed1f4886268_52 e = .yes :=
  review_iff check_bed1f4886268_52 e
example : tests check_bed1f4886268_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十三条（节选）　当事人依照规定自行协商处理的未造成人身伤亡的交通事故或者仅造成自身车辆损失的单方交通事故，物损价值在2000元以下的，应当即行撤离现场，并向保险公司报告和申请定损。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_53 : Rule :=
  ⟨"当事人依照规定自行协商处理的未造成人身伤亡的交通事故或者仅造成自身车辆损失的单方交通事故，物损价值在2000元以下的，", "本分句依上下文确定的适用主体", "", "即行撤离现场，并向保险公司报告和申请定损", .duty⟩
theorem rule_bed1f4886268_53 (e : Evidence) :
    review check_bed1f4886268_53 e = outcome check_bed1f4886268_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_53.context = .yes ∧ e.party check_bed1f4886268_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_53.action = .yes ∧ qualification check_bed1f4886268_53 e = .yes :=
  review_iff check_bed1f4886268_53 e
example : tests check_bed1f4886268_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十七条（节选）　公安机关交通管理部门及其交通警察，应当依法履行职责，严格、公正、文明执法，模范遵守道路交通安全法律、法规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed1f4886268_57 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察，", "本分句依上下文确定的适用主体", "依法", "履行职责，严格、公正、文明执法，模范遵守道路交通安全法律、法规", .duty⟩
theorem rule_bed1f4886268_57 (e : Evidence) :
    review check_bed1f4886268_57 e = outcome check_bed1f4886268_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_57.context = .yes ∧ e.party check_bed1f4886268_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_57.action = .yes ∧ qualification check_bed1f4886268_57 e = .yes :=
  review_iff check_bed1f4886268_57 e
example : tests check_bed1f4886268_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第八条（节选）　各级人民政府应当加强野生动物保护的宣传教育和科学知识普及工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_8 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强野生动物保护的宣传教育和科学知识普及工作", .duty⟩
theorem rule_305ee87dcfeb_8 (e : Evidence) :
    review check_305ee87dcfeb_8 e = outcome check_305ee87dcfeb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_8.context = .yes ∧ e.party check_305ee87dcfeb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_8.action = .yes ∧ qualification check_305ee87dcfeb_8 e = .yes :=
  review_iff check_305ee87dcfeb_8 e
example : tests check_305ee87dcfeb_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十条（节选）　县级以上人民政府及其野生动物保护主管部门应当加强对野生动物栖息地环境的保护、修复和改善。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_10 : Rule :=
  ⟨"县级以上人民政府及其野生动物保护主管部门", "县级以上人民政府及其野生动物保护主管部门", "", "加强对野生动物栖息地环境的保护、修复和改善", .duty⟩
theorem rule_305ee87dcfeb_10 (e : Evidence) :
    review check_305ee87dcfeb_10 e = outcome check_305ee87dcfeb_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_10.context = .yes ∧ e.party check_305ee87dcfeb_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_10.action = .yes ∧ qualification check_305ee87dcfeb_10 e = .yes :=
  review_iff check_305ee87dcfeb_10 e
example : tests check_305ee87dcfeb_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十一条（节选）　野外观察、拍摄野生动物不得惊扰其正常栖息。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_11 : Rule :=
  ⟨"野外观察、拍摄野生动物", "本分句依上下文确定的适用主体", "", "惊扰其正常栖息", .ban⟩
theorem rule_305ee87dcfeb_11 (e : Evidence) :
    review check_305ee87dcfeb_11 e = outcome check_305ee87dcfeb_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_11.context = .yes ∧ e.party check_305ee87dcfeb_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_11.action = .yes ∧ qualification check_305ee87dcfeb_11 e = .yes :=
  review_iff check_305ee87dcfeb_11 e
example : tests check_305ee87dcfeb_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十二条（节选）　县级以上人民政府野生动物保护主管部门应当按照国家有关规定科学合理开展野生动物的收容救护工作，公布野生动物收容救护机构名称、地址、联系方式、网络平台等相关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_12 : Rule :=
  ⟨"县级以上人民政府野生动物保护主管部门", "县级以上人民政府野生动物保护主管部门", "", "按照国家有关规定科学合理开展野生动物的收容救护工作，公布野生动物收容救护机构名称、地址、联系方式、网络平台等相关信息", .duty⟩
theorem rule_305ee87dcfeb_12 (e : Evidence) :
    review check_305ee87dcfeb_12 e = outcome check_305ee87dcfeb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_12.context = .yes ∧ e.party check_305ee87dcfeb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_12.action = .yes ∧ qualification check_305ee87dcfeb_12 e = .yes :=
  review_iff check_305ee87dcfeb_12 e
example : tests check_305ee87dcfeb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十四条（节选）　县级以上人民政府野生动物保护主管部门根据野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过环境容量的物种，可以采取迁地保护、猎捕等种群调控措施，减少对农业生产和人身财产安全的损害；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_14 : Rule :=
  ⟨"县级以上人民政府野生动物保护主管部门根据野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过环境容量的物种，", "本分句依上下文确定的适用主体", "", "采取迁地保护、猎捕等种群调控措施，减少对农业生产和人身财产安全的损害", .choice⟩
theorem rule_305ee87dcfeb_14 (e : Evidence) :
    review check_305ee87dcfeb_14 e = outcome check_305ee87dcfeb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_14.context = .yes ∧ e.party check_305ee87dcfeb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_14.action = .yes ∧ qualification check_305ee87dcfeb_14 e = .yes :=
  review_iff check_305ee87dcfeb_14 e
example : tests check_305ee87dcfeb_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十五条（节选）　击伤、击毙的野生动物应当依法处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_15 : Rule :=
  ⟨"击伤、击毙的野生动物", "本分句依上下文确定的适用主体", "", "依法处置", .duty⟩
theorem rule_305ee87dcfeb_15 (e : Evidence) :
    review check_305ee87dcfeb_15 e = outcome check_305ee87dcfeb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_15.context = .yes ∧ e.party check_305ee87dcfeb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_15.action = .yes ∧ qualification check_305ee87dcfeb_15 e = .yes :=
  review_iff check_305ee87dcfeb_15 e
example : tests check_305ee87dcfeb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十七条（节选）　需要猎捕自治区重点保护野生动物的，应当依法取得自治区人民政府野生动物保护主管部门核发的狩猎证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_17 : Rule :=
  ⟨"需要猎捕自治区重点保护野生动物的，", "本分句依上下文确定的适用主体", "依法", "取得自治区人民政府野生动物保护主管部门核发的狩猎证", .duty⟩
theorem rule_305ee87dcfeb_17 (e : Evidence) :
    review check_305ee87dcfeb_17 e = outcome check_305ee87dcfeb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_17.context = .yes ∧ e.party check_305ee87dcfeb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_17.action = .yes ∧ qualification check_305ee87dcfeb_17 e = .yes :=
  review_iff check_305ee87dcfeb_17 e
example : tests check_305ee87dcfeb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第十八条（节选）　猎捕者应当严格按照特许猎捕证、狩猎证规定的种类、数量或者限额、地点、工具、方法和期限进行猎捕。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_18 : Rule :=
  ⟨"猎捕者", "本分句依上下文确定的适用主体", "", "严格按照特许猎捕证、狩猎证规定的种类、数量或者限额、地点、工具、方法和期限进行猎捕", .duty⟩
theorem rule_305ee87dcfeb_18 (e : Evidence) :
    review check_305ee87dcfeb_18 e = outcome check_305ee87dcfeb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_18.context = .yes ∧ e.party check_305ee87dcfeb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_18.action = .yes ∧ qualification check_305ee87dcfeb_18 e = .yes :=
  review_iff check_305ee87dcfeb_18 e
example : tests check_305ee87dcfeb_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二十二条（节选）　任何组织和个人不得非法运输、携带、寄递野生动物及其制品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_22 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "非法运输、携带、寄递野生动物及其制品", .ban⟩
theorem rule_305ee87dcfeb_22 (e : Evidence) :
    review check_305ee87dcfeb_22 e = outcome check_305ee87dcfeb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_22.context = .yes ∧ e.party check_305ee87dcfeb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_22.action = .yes ∧ qualification check_305ee87dcfeb_22 e = .yes :=
  review_iff check_305ee87dcfeb_22 e
example : tests check_305ee87dcfeb_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二十三条（节选）　网络交易平台经营者发现平台存在非法野生动物交易行为的，应当立即向所在地县级人民政府野生动物保护主管部门或者市场监督管理、公安等有关部门报告，并保存相关记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_23 : Rule :=
  ⟨"网络交易平台经营者发现平台存在非法野生动物交易行为的，", "本分句依上下文确定的适用主体", "立即", "向所在地县级人民政府野生动物保护主管部门或者市场监督管理、公安等有关部门报告，并保存相关记录", .duty⟩
theorem rule_305ee87dcfeb_23 (e : Evidence) :
    review check_305ee87dcfeb_23 e = outcome check_305ee87dcfeb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_23.context = .yes ∧ e.party check_305ee87dcfeb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_23.action = .yes ∧ qualification check_305ee87dcfeb_23 e = .yes :=
  review_iff check_305ee87dcfeb_23 e
example : tests check_305ee87dcfeb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二十四条（节选）　县级以上人民政府野生动物保护主管部门应当结合实际，建立健全野生动物保护巡查巡护制度，组织开展野生动物保护巡查巡护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_24 : Rule :=
  ⟨"县级以上人民政府野生动物保护主管部门", "县级以上人民政府野生动物保护主管部门", "", "结合实际，建立健全野生动物保护巡查巡护制度，组织开展野生动物保护巡查巡护工作", .duty⟩
theorem rule_305ee87dcfeb_24 (e : Evidence) :
    review check_305ee87dcfeb_24 e = outcome check_305ee87dcfeb_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_24.context = .yes ∧ e.party check_305ee87dcfeb_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_24.action = .yes ∧ qualification check_305ee87dcfeb_24 e = .yes :=
  review_iff check_305ee87dcfeb_24 e
example : tests check_305ee87dcfeb_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二十五条（节选）　有关部门接到投诉举报后，应当依法及时处理，并对投诉举报人的相关信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_305ee87dcfeb_25 : Rule :=
  ⟨"有关部门接到投诉举报后，", "本分句依上下文确定的适用主体", "依法及时", "处理，并对投诉举报人的相关信息予以保密", .duty⟩
theorem rule_305ee87dcfeb_25 (e : Evidence) :
    review check_305ee87dcfeb_25 e = outcome check_305ee87dcfeb_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_25.context = .yes ∧ e.party check_305ee87dcfeb_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_25.action = .yes ∧ qualification check_305ee87dcfeb_25 e = .yes :=
  review_iff check_305ee87dcfeb_25 e
example : tests check_305ee87dcfeb_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第八条（节选）　县级以上宣传、统战、社会工作、网信等部门和县级以上人民政府公安、民政、司法行政、人力资源和社会保障、文化和旅游、卫生健康、市场监督管理、广播电视、体育、新闻出版等部门应当按照各自职责做好家庭教育工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc88c3d63b66_8 : Rule :=
  ⟨"县级以上宣传、统战、社会工作、网信等部门和县级以上人民政府公安、民政、司法行政、人力资源和社会保障、文化和旅游、卫生健康、市场监督管理、广播电视、体育、新闻出版等部门", "县级以上宣传、统战、社会工作、网信等部门和县级以上人民政府公安、民政、司法行政、人力资源和社会保障、文化和旅游、卫生健康、市场监督管理、广播电视、体育、新闻出版等部门", "", "按照各自职责做好家庭教育工作", .duty⟩
theorem rule_fc88c3d63b66_8 (e : Evidence) :
    review check_fc88c3d63b66_8 e = outcome check_fc88c3d63b66_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc88c3d63b66_8.context = .yes ∧ e.party check_fc88c3d63b66_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc88c3d63b66_8.action = .yes ∧ qualification check_fc88c3d63b66_8 e = .yes :=
  review_iff check_fc88c3d63b66_8 e
example : tests check_fc88c3d63b66_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十七条（节选）　公安机关、人民检察院、人民法院在办理涉未成年人案件过程中，发现未成年人的父母或者其他监护人存在监护教育不当或者失管失教问题，尚未导致未成年人行为偏差或者遭受侵害后果的，应当予以批评教育，引导其改善家庭教育理念、方式和方法，并提供必要的家庭教育指导和帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc88c3d63b66_27 : Rule :=
  ⟨"公安机关、人民检察院、人民法院在办理涉未成年人案件过程中，发现未成年人的父母或者其他监护人存在监护教育不当或者失管失教问题，尚未导致未成年人行为偏差或者遭受侵害后果的，", "本分句依上下文确定的适用主体", "", "予以批评教育，引导其改善家庭教育理念、方式和方法，并提供必要的家庭教育指导和帮助", .duty⟩
theorem rule_fc88c3d63b66_27 (e : Evidence) :
    review check_fc88c3d63b66_27 e = outcome check_fc88c3d63b66_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc88c3d63b66_27.context = .yes ∧ e.party check_fc88c3d63b66_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc88c3d63b66_27.action = .yes ∧ qualification check_fc88c3d63b66_27 e = .yes :=
  review_iff check_fc88c3d63b66_27 e
example : tests check_fc88c3d63b66_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第七条（节选）　人民法院、人民检察院、公安机关、国家安全机关，司法行政部门应当在平安建设中发挥专门机关作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3daff42bd4b6_7 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、国家安全机关", "司法行政部门", "", "在平安建设中发挥专门机关作用", .duty⟩
theorem rule_3daff42bd4b6_7 (e : Evidence) :
    review check_3daff42bd4b6_7 e = outcome check_3daff42bd4b6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_7.context = .yes ∧ e.party check_3daff42bd4b6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_7.action = .yes ∧ qualification check_3daff42bd4b6_7 e = .yes :=
  review_iff check_3daff42bd4b6_7 e
example : tests check_3daff42bd4b6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十二条（节选）　成员单位应当建立健全本单位平安建设工作制度，制定工作计划并组织实施，履行相应的工作职责，指导、督促、检查、考核本行业、本系统平安建设工作，并按照规定向同级平安建设组织协调机构报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3daff42bd4b6_12 : Rule :=
  ⟨"成员单位", "成员单位", "", "建立健全本单位平安建设工作制度，制定工作计划并组织实施，履行相应的工作职责，指导、督促、检查、考核本行业、本系统平安建设工作，并按照规定向同级平安建设组织协调机构报告", .duty⟩
theorem rule_3daff42bd4b6_12 (e : Evidence) :
    review check_3daff42bd4b6_12 e = outcome check_3daff42bd4b6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_12.context = .yes ∧ e.party check_3daff42bd4b6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_12.action = .yes ∧ qualification check_3daff42bd4b6_12 e = .yes :=
  review_iff check_3daff42bd4b6_12 e
example : tests check_3daff42bd4b6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十三条（节选）　各单位的平安建设工作，应当执行上级主管部门的安排部署，接受所在地平安建设组织协调机构的指导、督促和检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3daff42bd4b6_13 : Rule :=
  ⟨"各单位的平安建设工作，", "本分句依上下文确定的适用主体", "", "执行上级主管部门的安排部署，接受所在地平安建设组织协调机构的指导、督促和检查", .duty⟩
theorem rule_3daff42bd4b6_13 (e : Evidence) :
    review check_3daff42bd4b6_13 e = outcome check_3daff42bd4b6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_13.context = .yes ∧ e.party check_3daff42bd4b6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_13.action = .yes ∧ qualification check_3daff42bd4b6_13 e = .yes :=
  review_iff check_3daff42bd4b6_13 e
example : tests check_3daff42bd4b6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十四条（节选）　社会治安综合治理中心（网格化服务中心）应当根据工作需要，配备必要的办公场所和人员，建立分拨、流转、协同工作机制，及时处置有关问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3daff42bd4b6_14 : Rule :=
  ⟨"社会治安综合治理中心（网格化服务中心）", "本分句依上下文确定的适用主体", "", "根据工作需要，配备必要的办公场所和人员，建立分拨、流转、协同工作机制，及时处置有关问题", .duty⟩
theorem rule_3daff42bd4b6_14 (e : Evidence) :
    review check_3daff42bd4b6_14 e = outcome check_3daff42bd4b6_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_14.context = .yes ∧ e.party check_3daff42bd4b6_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_14.action = .yes ∧ qualification check_3daff42bd4b6_14 e = .yes :=
  review_iff check_3daff42bd4b6_14 e
example : tests check_3daff42bd4b6_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十九条（节选）　各级人民政府应当加强公共安全形势分析研判和监测预警，完善公共安全责任制度，构建统一指挥、专常兼备、反应灵敏、上下联动的应急管理体制，完善公共突发事件预警机制，制定应急处突工作预案，加强应急力量建设，定期组织演练，依法处置各类公共突发事件，维护社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3daff42bd4b6_19 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强公共安全形势分析研判和监测预警，完善公共安全责任制度，构建统一指挥、专常兼备、反应灵敏、上下联动的应急管理体制，完善公共突发事件预警机制，制定应急处突工作预案，加强应急力量建设，定期组织演练，依法处置各类公共突发事件，维护社会稳定", .duty⟩
theorem rule_3daff42bd4b6_19 (e : Evidence) :
    review check_3daff42bd4b6_19 e = outcome check_3daff42bd4b6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_19.context = .yes ∧ e.party check_3daff42bd4b6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_19.action = .yes ∧ qualification check_3daff42bd4b6_19 e = .yes :=
  review_iff check_3daff42bd4b6_19 e
example : tests check_3daff42bd4b6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十四条（节选）　相关生产、进出口、运输、储存、销售企业应当实行经营许可、经营备案、流向示踪、销售购买人员登记、失窃被抢和可疑情况报告等制度，做好内部安全管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3daff42bd4b6_24 : Rule :=
  ⟨"相关生产、进出口、运输、储存、销售企业", "相关生产、进出口、运输、储存、销售企业", "", "实行经营许可、经营备案、流向示踪、销售购买人员登记、失窃被抢和可疑情况报告等制度，做好内部安全管理工作", .duty⟩
theorem rule_3daff42bd4b6_24 (e : Evidence) :
    review check_3daff42bd4b6_24 e = outcome check_3daff42bd4b6_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_24.context = .yes ∧ e.party check_3daff42bd4b6_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_24.action = .yes ∧ qualification check_3daff42bd4b6_24 e = .yes :=
  review_iff check_3daff42bd4b6_24 e
example : tests check_3daff42bd4b6_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十六条（节选）　卫生健康、民政等有关部门应当建立对生活失意、心态失衡、行为失常人群的经常性社会心理服务疏导和危机预警干预机制，加强心理辅导、心理危机干预、跟踪帮扶，防范和降低社会风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3daff42bd4b6_26 : Rule :=
  ⟨"卫生健康、民政等有关部门", "卫生健康、民政等有关部门", "", "建立对生活失意、心态失衡、行为失常人群的经常性社会心理服务疏导和危机预警干预机制，加强心理辅导、心理危机干预、跟踪帮扶，防范和降低社会风险", .duty⟩
theorem rule_3daff42bd4b6_26 (e : Evidence) :
    review check_3daff42bd4b6_26 e = outcome check_3daff42bd4b6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_26.context = .yes ∧ e.party check_3daff42bd4b6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_26.action = .yes ∧ qualification check_3daff42bd4b6_26 e = .yes :=
  review_iff check_3daff42bd4b6_26 e
example : tests check_3daff42bd4b6_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十五条（节选）　各级人民政府应当将平安建设相关法律法规纳入法治宣传教育规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3daff42bd4b6_35 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "将平安建设相关法律法规纳入法治宣传教育规划", .duty⟩
theorem rule_3daff42bd4b6_35 (e : Evidence) :
    review check_3daff42bd4b6_35 e = outcome check_3daff42bd4b6_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_35.context = .yes ∧ e.party check_3daff42bd4b6_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_35.action = .yes ∧ qualification check_3daff42bd4b6_35 e = .yes :=
  review_iff check_3daff42bd4b6_35 e
example : tests check_3daff42bd4b6_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十六条（节选）　建筑工程承包方应当采取措施控制因施工引起的噪声及其他环境污染和危害，保护施工现场范围内的公共设施和毗邻建筑物、构筑物的安全，所需费用由建设单位承担。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ed6fe051900_36 : Rule :=
  ⟨"建筑工程承包方", "建筑工程承包方", "", "采取措施控制因施工引起的噪声及其他环境污染和危害，保护施工现场范围内的公共设施和毗邻建筑物、构筑物的安全，所需费用由建设单位承担", .duty⟩
theorem rule_3ed6fe051900_36 (e : Evidence) :
    review check_3ed6fe051900_36 e = outcome check_3ed6fe051900_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_36.context = .yes ∧ e.party check_3ed6fe051900_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_36.action = .yes ∧ qualification check_3ed6fe051900_36 e = .yes :=
  review_iff check_3ed6fe051900_36 e
example : tests check_3ed6fe051900_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十七条（节选）　自治区人民政府及有关部门应当完善数据产业技术创新体系和共性基础技术供给体系，推进数据领域技术进步和成果转化，推动人工智能、量子科技等先进技术产业化应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f1dadf24251_47 : Rule :=
  ⟨"自治区人民政府及有关部门", "自治区人民政府及有关部门", "", "完善数据产业技术创新体系和共性基础技术供给体系，推进数据领域技术进步和成果转化，推动人工智能、量子科技等先进技术产业化应用", .duty⟩
theorem rule_2f1dadf24251_47 (e : Evidence) :
    review check_2f1dadf24251_47 e = outcome check_2f1dadf24251_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f1dadf24251_47.context = .yes ∧ e.party check_2f1dadf24251_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f1dadf24251_47.action = .yes ∧ qualification check_2f1dadf24251_47 e = .yes :=
  review_iff check_2f1dadf24251_47 e
example : tests check_2f1dadf24251_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十三条（节选）　县级以上人民政府应当借助援疆优势，推动完善旅游规划、开发旅游产品、拓宽市场营销、加强人才培养，建立交流共享机制，开拓旅游客源市场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75d03c0d81c4_23 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "借助援疆优势，推动完善旅游规划、开发旅游产品、拓宽市场营销、加强人才培养，建立交流共享机制，开拓旅游客源市场", .duty⟩
theorem rule_75d03c0d81c4_23 (e : Evidence) :
    review check_75d03c0d81c4_23 e = outcome check_75d03c0d81c4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d03c0d81c4_23.context = .yes ∧ e.party check_75d03c0d81c4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d03c0d81c4_23.action = .yes ∧ qualification check_75d03c0d81c4_23 e = .yes :=
  review_iff check_75d03c0d81c4_23 e
example : tests check_75d03c0d81c4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十四条（节选）　学校应当按照国家规定采集学生个人信息及其家庭信息，并告知学生及其家长；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5206f77c34a1_14 : Rule :=
  ⟨"学校", "学校", "", "按照国家规定采集学生个人信息及其家庭信息，并告知学生及其家长", .duty⟩
theorem rule_5206f77c34a1_14 (e : Evidence) :
    review check_5206f77c34a1_14 e = outcome check_5206f77c34a1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_14.context = .yes ∧ e.party check_5206f77c34a1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_14.action = .yes ∧ qualification check_5206f77c34a1_14 e = .yes :=
  review_iff check_5206f77c34a1_14 e
example : tests check_5206f77c34a1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十条（节选）　学校、幼儿园应当为未成年人提供必要的卫生保健条件，定期进行体检，建立健康档案，做好疾病预防工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5206f77c34a1_20 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "为未成年人提供必要的卫生保健条件，定期进行体检，建立健康档案，做好疾病预防工作", .duty⟩
theorem rule_5206f77c34a1_20 (e : Evidence) :
    review check_5206f77c34a1_20 e = outcome check_5206f77c34a1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_20.context = .yes ∧ e.party check_5206f77c34a1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_20.action = .yes ∧ qualification check_5206f77c34a1_20 e = .yes :=
  review_iff check_5206f77c34a1_20 e
example : tests check_5206f77c34a1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十九条（节选）　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等有关部门检举、控告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5206f77c34a1_29 : Rule :=
  ⟨"国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "本分句依上下文确定的适用主体", "立即", "向公安、民政、教育等有关部门检举、控告", .duty⟩
theorem rule_5206f77c34a1_29 (e : Evidence) :
    review check_5206f77c34a1_29 e = outcome check_5206f77c34a1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_29.context = .yes ∧ e.party check_5206f77c34a1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_29.action = .yes ∧ qualification check_5206f77c34a1_29 e = .yes :=
  review_iff check_5206f77c34a1_29 e
example : tests check_5206f77c34a1_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十一条（节选）　教育行政部门应当加强未成年人的心理健康教育，指导学校规范开展学生心理健康状况评估与监测工作，做到早期发现和及时干预。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5206f77c34a1_41 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "", "加强未成年人的心理健康教育，指导学校规范开展学生心理健康状况评估与监测工作，做到早期发现和及时干预", .duty⟩
theorem rule_5206f77c34a1_41 (e : Evidence) :
    review check_5206f77c34a1_41 e = outcome check_5206f77c34a1_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_41.context = .yes ∧ e.party check_5206f77c34a1_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_41.action = .yes ∧ qualification check_5206f77c34a1_41 e = .yes :=
  review_iff check_5206f77c34a1_41 e
example : tests check_5206f77c34a1_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十七条（节选）　已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dbf913d3f972_17 : Rule :=
  ⟨"已在户籍所在村或者居住村登记参加选举的村民，", "本分句依上下文确定的适用主体", "", "再参加其他地方村民委员会的选举", .ban⟩
theorem rule_dbf913d3f972_17 (e : Evidence) :
    review check_dbf913d3f972_17 e = outcome check_dbf913d3f972_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf913d3f972_17.context = .yes ∧ e.party check_dbf913d3f972_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf913d3f972_17.action = .yes ∧ qualification check_dbf913d3f972_17 e = .yes :=
  review_iff check_dbf913d3f972_17 e
example : tests check_dbf913d3f972_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十七条（节选）　申请棉花公证检验的棉花生产经营者应当将棉花存入专业监管仓库。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f236b964ad48_17 : Rule :=
  ⟨"申请棉花公证检验的棉花生产经营者", "申请棉花公证检验的棉花生产经营者", "", "将棉花存入专业监管仓库", .duty⟩
theorem rule_f236b964ad48_17 (e : Evidence) :
    review check_f236b964ad48_17 e = outcome check_f236b964ad48_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f236b964ad48_17.context = .yes ∧ e.party check_f236b964ad48_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f236b964ad48_17.action = .yes ∧ qualification check_f236b964ad48_17 e = .yes :=
  review_iff check_f236b964ad48_17 e
example : tests check_f236b964ad48_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十一条（节选）　高等学校可以根据产业发展状况和棉花企业、科研机构的需要，优化棉花加工、检验等相关专业设置，为棉花产业高质量发展提供人才支撑与智力保障。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f236b964ad48_21 : Rule :=
  ⟨"高等学校", "高等学校", "", "根据产业发展状况和棉花企业、科研机构的需要，优化棉花加工、检验等相关专业设置，为棉花产业高质量发展提供人才支撑与智力保障", .choice⟩
theorem rule_f236b964ad48_21 (e : Evidence) :
    review check_f236b964ad48_21 e = outcome check_f236b964ad48_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f236b964ad48_21.context = .yes ∧ e.party check_f236b964ad48_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f236b964ad48_21.action = .yes ∧ qualification check_f236b964ad48_21 e = .yes :=
  review_iff check_f236b964ad48_21 e
example : tests check_f236b964ad48_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十三条（节选）　各级国家机关应当大力培养少数民族干部。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a20a2d4bd7c_13 : Rule :=
  ⟨"各级国家机关", "各级国家机关", "", "大力培养少数民族干部", .duty⟩
theorem rule_8a20a2d4bd7c_13 (e : Evidence) :
    review check_8a20a2d4bd7c_13 e = outcome check_8a20a2d4bd7c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_13.context = .yes ∧ e.party check_8a20a2d4bd7c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_13.action = .yes ∧ qualification check_8a20a2d4bd7c_13 e = .yes :=
  review_iff check_8a20a2d4bd7c_13 e
example : tests check_8a20a2d4bd7c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十五条（节选）　扶贫、民政、卫生计生等部门应当落实精准扶贫工作机制，整村推进、定点帮扶、社保衔接，帮助贫困群众精准脱贫；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a20a2d4bd7c_25 : Rule :=
  ⟨"扶贫、民政、卫生计生等部门", "扶贫、民政、卫生计生等部门", "", "落实精准扶贫工作机制，整村推进、定点帮扶、社保衔接，帮助贫困群众精准脱贫", .duty⟩
theorem rule_8a20a2d4bd7c_25 (e : Evidence) :
    review check_8a20a2d4bd7c_25 e = outcome check_8a20a2d4bd7c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_25.context = .yes ∧ e.party check_8a20a2d4bd7c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_25.action = .yes ∧ qualification check_8a20a2d4bd7c_25 e = .yes :=
  review_iff check_8a20a2d4bd7c_25 e
example : tests check_8a20a2d4bd7c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十四条（节选）　任何组织和个人不得在图书、报刊、音像制品、影视、网络等载体以及地域名称、企业名称、品牌商标、广告发布和其他商业性活动中出现侵犯民族风俗习惯、损害民族尊严、伤害民族感情的内容和行为。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a20a2d4bd7c_44 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "在图书、报刊、音像制品、影视、网络等载体以及地域名称、企业名称、品牌商标、广告发布和其他商业性活动中出现侵犯民族风俗习惯、损害民族尊严、伤害民族感情的内容和行为", .ban⟩
theorem rule_8a20a2d4bd7c_44 (e : Evidence) :
    review check_8a20a2d4bd7c_44 e = outcome check_8a20a2d4bd7c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_44.context = .yes ∧ e.party check_8a20a2d4bd7c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_44.action = .yes ∧ qualification check_8a20a2d4bd7c_44 e = .yes :=
  review_iff check_8a20a2d4bd7c_44 e
example : tests check_8a20a2d4bd7c_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第六条（节选）　民族团结进步模范区创建，应当以铸牢中华民族共同体意识为主线，以社会主义核心价值观为引领，以中华民族一家亲、同心共筑中国梦为目标，将中华民族共同体意识教育纳入国民教育、干部教育、青少年教育、社会教育，教育引导各族群众树立正确的国家观、历史观、民族观、文化观、宗教观，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进各民族和睦相处、和衷共济、和谐发展，让中华民族共同体意识根植心灵深处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4959a571f2ad_6 : Rule :=
  ⟨"民族团结进步模范区创建，", "本分句依上下文确定的适用主体", "", "以铸牢中华民族共同体意识为主线，以社会主义核心价值观为引领，以中华民族一家亲、同心共筑中国梦为目标，将中华民族共同体意识教育纳入国民教育、干部教育、青少年教育、社会教育，教育引导各族群众树立正确的国家观、历史观、民族观、文化观、宗教观，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进各民族和睦相处、和衷共济、和谐发展，让中华民族共同体意识根植心灵深处", .duty⟩
theorem rule_4959a571f2ad_6 (e : Evidence) :
    review check_4959a571f2ad_6 e = outcome check_4959a571f2ad_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4959a571f2ad_6.context = .yes ∧ e.party check_4959a571f2ad_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4959a571f2ad_6.action = .yes ∧ qualification check_4959a571f2ad_6 e = .yes :=
  review_iff check_4959a571f2ad_6 e
example : tests check_4959a571f2ad_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第十三条（节选）　收集、处理、存储、传输和发布气候资源探测资料应当遵守国家有关权限、标准、技术规范和保密、档案等法律、法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_23e9330b4222_13 : Rule :=
  ⟨"收集、处理、存储、传输和发布气候资源探测资料", "收集、处理、存储、传输和发布气候资源探测资料", "", "遵守国家有关权限、标准、技术规范和保密、档案等法律、法规的规定", .duty⟩
theorem rule_23e9330b4222_13 (e : Evidence) :
    review check_23e9330b4222_13 e = outcome check_23e9330b4222_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_23e9330b4222_13.context = .yes ∧ e.party check_23e9330b4222_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23e9330b4222_13.action = .yes ∧ qualification check_23e9330b4222_13 e = .yes :=
  review_iff check_23e9330b4222_13 e
example : tests check_23e9330b4222_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十六条（节选）　举办大型活动的，组织者、承办者、场所管理者应当联系当地气象主管机构，及时获取气象预报和气象灾害预警信息，将气象灾害预防纳入应急预案，适时调整活动方案或者采取安全保障措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be94c747ad50_16 : Rule :=
  ⟨"举办大型活动的，组织者、承办者、场所管理者", "本分句依上下文确定的适用主体", "", "联系当地气象主管机构，及时获取气象预报和气象灾害预警信息，将气象灾害预防纳入应急预案，适时调整活动方案或者采取安全保障措施", .duty⟩
theorem rule_be94c747ad50_16 (e : Evidence) :
    review check_be94c747ad50_16 e = outcome check_be94c747ad50_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_16.context = .yes ∧ e.party check_be94c747ad50_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_16.action = .yes ∧ qualification check_be94c747ad50_16 e = .yes :=
  review_iff check_be94c747ad50_16 e
example : tests check_be94c747ad50_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十三条（节选）　新建、扩建、改建建筑物、构筑物、场所、设施安装雷电防护装置，应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be94c747ad50_23 : Rule :=
  ⟨"新建、扩建、改建建筑物、构筑物、场所、设施安装雷电防护装置，", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_be94c747ad50_23 (e : Evidence) :
    review check_be94c747ad50_23 e = outcome check_be94c747ad50_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_23.context = .yes ∧ e.party check_be94c747ad50_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_23.action = .yes ∧ qualification check_be94c747ad50_23 e = .yes :=
  review_iff check_be94c747ad50_23 e
example : tests check_be94c747ad50_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十七条（节选）　县级以上气象主管机构所属气象台站应当按照相关规定向社会统一发布灾害性天气预报和气象灾害预警信号。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be94c747ad50_27 : Rule :=
  ⟨"县级以上气象主管机构所属气象台站", "本分句依上下文确定的适用主体", "", "按照相关规定向社会统一发布灾害性天气预报和气象灾害预警信号", .duty⟩
theorem rule_be94c747ad50_27 (e : Evidence) :
    review check_be94c747ad50_27 e = outcome check_be94c747ad50_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_27.context = .yes ∧ e.party check_be94c747ad50_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_27.action = .yes ∧ qualification check_be94c747ad50_27 e = .yes :=
  review_iff check_be94c747ad50_27 e
example : tests check_be94c747ad50_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十八条（节选）　广播、电视、报纸、互联网等媒体和通信运营企业，应当及时、准确、无偿地向公众播发或者刊登当地气象主管机构所属气象台站提供的实时灾害性天气预报和气象灾害预警信号。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be94c747ad50_28 : Rule :=
  ⟨"广播、电视、报纸、互联网等媒体和通信运营企业，", "本分句依上下文确定的适用主体", "", "及时、准确、无偿地向公众播发或者刊登当地气象主管机构所属气象台站提供的实时灾害性天气预报和气象灾害预警信号", .duty⟩
theorem rule_be94c747ad50_28 (e : Evidence) :
    review check_be94c747ad50_28 e = outcome check_be94c747ad50_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_28.context = .yes ∧ e.party check_be94c747ad50_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_28.action = .yes ∧ qualification check_be94c747ad50_28 e = .yes :=
  review_iff check_be94c747ad50_28 e
example : tests check_be94c747ad50_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
