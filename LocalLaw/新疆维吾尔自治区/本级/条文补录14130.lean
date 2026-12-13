import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十三条（节选）　县级以上人民政府畜牧兽医行政主管部门应当制定并组织实施奶畜良种繁育推广计划，指导奶畜养殖者采用人工授精和胚胎移植等技术措施，优化奶畜群体结构，提高奶畜单产水平。
适用语境与履行义务
-/
def check_501be4bbe817_13 : Rule :=
  ⟨"县级以上人民政府畜牧兽医行政主管部门", "县级以上人民政府畜牧兽医行政主管部门", "", "制定并组织实施奶畜良种繁育推广计划，指导奶畜养殖者采用人工授精和胚胎移植等技术措施，优化奶畜群体结构，提高奶畜单产水平", .duty⟩
theorem rule_501be4bbe817_13 (e : Evidence) :
    review check_501be4bbe817_13 e = outcome check_501be4bbe817_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_13.context = .yes ∧ e.party check_501be4bbe817_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_13.action = .yes ∧ qualification check_501be4bbe817_13 e = .yes :=
  review_iff check_501be4bbe817_13 e
example : tests check_501be4bbe817_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十七条（节选）　生鲜乳收购应当在县级以上人民政府畜牧兽医行政主管部门核定的区域内进行。
适用语境与履行义务
-/
def check_501be4bbe817_17 : Rule :=
  ⟨"生鲜乳收购", "生鲜乳收购", "", "在县级以上人民政府畜牧兽医行政主管部门核定的区域内进行", .duty⟩
theorem rule_501be4bbe817_17 (e : Evidence) :
    review check_501be4bbe817_17 e = outcome check_501be4bbe817_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_17.context = .yes ∧ e.party check_501be4bbe817_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_17.action = .yes ∧ qualification check_501be4bbe817_17 e = .yes :=
  review_iff check_501be4bbe817_17 e
example : tests check_501be4bbe817_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十四条（节选）　运输生鲜乳应当随车携带生鲜乳交接单。
适用语境与履行义务
-/
def check_501be4bbe817_24 : Rule :=
  ⟨"运输生鲜乳", "运输生鲜乳", "", "随车携带生鲜乳交接单", .duty⟩
theorem rule_501be4bbe817_24 (e : Evidence) :
    review check_501be4bbe817_24 e = outcome check_501be4bbe817_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_24.context = .yes ∧ e.party check_501be4bbe817_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_24.action = .yes ∧ qualification check_501be4bbe817_24 e = .yes :=
  review_iff check_501be4bbe817_24 e
example : tests check_501be4bbe817_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十八条（节选）　从事乳制品生产活动，应当依法取得质量技术监督部门颁发的食品生产许可证。
限定方式与履行义务
-/
def check_501be4bbe817_28 : Rule :=
  ⟨"从事乳制品生产活动", "从事乳制品生产活动", "依法", "取得质量技术监督部门颁发的食品生产许可证", .duty⟩
theorem rule_501be4bbe817_28 (e : Evidence) :
    review check_501be4bbe817_28 e = outcome check_501be4bbe817_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_28.context = .yes ∧ e.party check_501be4bbe817_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_28.action = .yes ∧ qualification check_501be4bbe817_28 e = .yes :=
  review_iff check_501be4bbe817_28 e
example : tests check_501be4bbe817_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十六条（节选）　县级以上人民政府价格主管部门应当加强对生鲜乳购销过程中价格违法行为的监督检查。
适用语境与履行义务
-/
def check_501be4bbe817_36 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "县级以上人民政府价格主管部门", "", "加强对生鲜乳购销过程中价格违法行为的监督检查", .duty⟩
theorem rule_501be4bbe817_36 (e : Evidence) :
    review check_501be4bbe817_36 e = outcome check_501be4bbe817_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_36.context = .yes ∧ e.party check_501be4bbe817_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_36.action = .yes ∧ qualification check_501be4bbe817_36 e = .yes :=
  review_iff check_501be4bbe817_36 e
example : tests check_501be4bbe817_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第七条（节选）　自治区各级人民代表大会的代表中，应当有适当数量的妇女代表，并逐步提高妇女代表的比例。
适用语境与履行义务
-/
def check_6f3e0f6994b1_7 : Rule :=
  ⟨"自治区各级人民代表大会的代表中", "自治区各级人民代表大会的代表中", "", "有适当数量的妇女代表，并逐步提高妇女代表的比例", .duty⟩
theorem rule_6f3e0f6994b1_7 (e : Evidence) :
    review check_6f3e0f6994b1_7 e = outcome check_6f3e0f6994b1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_7.context = .yes ∧ e.party check_6f3e0f6994b1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_7.action = .yes ∧ qualification check_6f3e0f6994b1_7 e = .yes :=
  review_iff check_6f3e0f6994b1_7 e
example : tests check_6f3e0f6994b1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十三条（节选）　有关单位和人员应当保护受害人隐私和个人信息，并提供必要的保护措施。
适用语境与履行义务
-/
def check_6f3e0f6994b1_13 : Rule :=
  ⟨"有关单位和人员", "有关单位和人员", "", "保护受害人隐私和个人信息，并提供必要的保护措施", .duty⟩
theorem rule_6f3e0f6994b1_13 (e : Evidence) :
    review check_6f3e0f6994b1_13 e = outcome check_6f3e0f6994b1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_13.context = .yes ∧ e.party check_6f3e0f6994b1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_13.action = .yes ∧ qualification check_6f3e0f6994b1_13 e = .yes :=
  review_iff check_6f3e0f6994b1_13 e
example : tests check_6f3e0f6994b1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四条（节选）　生产经营单位应当依法落实安全生产主体责任。
限定方式与履行义务
-/
def check_f852ae56985f_4 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "落实安全生产主体责任", .duty⟩
theorem rule_f852ae56985f_4 (e : Evidence) :
    review check_f852ae56985f_4 e = outcome check_f852ae56985f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_4.context = .yes ∧ e.party check_f852ae56985f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_4.action = .yes ∧ qualification check_f852ae56985f_4 e = .yes :=
  review_iff check_f852ae56985f_4 e
example : tests check_f852ae56985f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十一条（节选）　县级以上人民政府人力资源和社会保障部门应当将安全生产知识纳入就业技能培训内容，提高劳动者的安全意识和技能。
适用语境与履行义务
-/
def check_f852ae56985f_11 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", "县级以上人民政府人力资源和社会保障部门", "", "将安全生产知识纳入就业技能培训内容，提高劳动者的安全意识和技能", .duty⟩
theorem rule_f852ae56985f_11 (e : Evidence) :
    review check_f852ae56985f_11 e = outcome check_f852ae56985f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_11.context = .yes ∧ e.party check_f852ae56985f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_11.action = .yes ∧ qualification check_f852ae56985f_11 e = .yes :=
  review_iff check_f852ae56985f_11 e
example : tests check_f852ae56985f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十四条（节选）　生产经营单位应当根据实际需要，保证安全生产资金投入，改善安全生产条件。
适用语境与履行义务
-/
def check_f852ae56985f_14 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "根据实际需要，保证安全生产资金投入，改善安全生产条件", .duty⟩
theorem rule_f852ae56985f_14 (e : Evidence) :
    review check_f852ae56985f_14 e = outcome check_f852ae56985f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_14.context = .yes ∧ e.party check_f852ae56985f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_14.action = .yes ∧ qualification check_f852ae56985f_14 e = .yes :=
  review_iff check_f852ae56985f_14 e
example : tests check_f852ae56985f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十六条（节选）　注册安全工程师应当严格执行有关安全生产的法律、法规和强制性标准。
适用语境与履行义务
-/
def check_f852ae56985f_16 : Rule :=
  ⟨"注册安全工程师", "注册安全工程师", "", "严格执行有关安全生产的法律、法规和强制性标准", .duty⟩
theorem rule_f852ae56985f_16 (e : Evidence) :
    review check_f852ae56985f_16 e = outcome check_f852ae56985f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_16.context = .yes ∧ e.party check_f852ae56985f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_16.action = .yes ∧ qualification check_f852ae56985f_16 e = .yes :=
  review_iff check_f852ae56985f_16 e
example : tests check_f852ae56985f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十五条（节选）　生产经营单位不得将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人。
适用语境与禁止行为
-/
def check_f852ae56985f_25 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人", .ban⟩
theorem rule_f852ae56985f_25 (e : Evidence) :
    review check_f852ae56985f_25 e = outcome check_f852ae56985f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_25.context = .yes ∧ e.party check_f852ae56985f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_25.action = .yes ∧ qualification check_f852ae56985f_25 e = .yes :=
  review_iff check_f852ae56985f_25 e
example : tests check_f852ae56985f_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十六条（节选）　生产经营单位对其在临街、临交通道路和公众聚集场所依法设置的户外广告、宣传标牌或者搭建的构筑物，应当进行经常性检查和维护，保障过往行人、车辆的安全。
适用语境与履行义务
-/
def check_f852ae56985f_26 : Rule :=
  ⟨"生产经营单位对其在临街、临交通道路和公众聚集场所依法设置的户外广告、宣传标牌或者搭建的构筑物", "生产经营单位对其在临街、临交通道路和公众聚集场所依法设置的户外广告、宣传标牌或者搭建的构筑物", "", "进行经常性检查和维护，保障过往行人、车辆的安全", .duty⟩
theorem rule_f852ae56985f_26 (e : Evidence) :
    review check_f852ae56985f_26 e = outcome check_f852ae56985f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_26.context = .yes ∧ e.party check_f852ae56985f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_26.action = .yes ∧ qualification check_f852ae56985f_26 e = .yes :=
  review_iff check_f852ae56985f_26 e
example : tests check_f852ae56985f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十七条（节选）　在人员聚集时，应当采取控制和疏散措施，确保参加活动的人员不超过控制数量。
适用语境与履行义务
-/
def check_f852ae56985f_27 : Rule :=
  ⟨"在人员聚集时", "在人员聚集时", "", "采取控制和疏散措施，确保参加活动的人员不超过控制数量", .duty⟩
theorem rule_f852ae56985f_27 (e : Evidence) :
    review check_f852ae56985f_27 e = outcome check_f852ae56985f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_27.context = .yes ∧ e.party check_f852ae56985f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_27.action = .yes ∧ qualification check_f852ae56985f_27 e = .yes :=
  review_iff check_f852ae56985f_27 e
example : tests check_f852ae56985f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十四条（节选）　负有安全生产监督管理职责的部门应当配备与其监督管理工作相适应的执法人员和执法装备，提升安全生产监管执法能力，定期对执法人员开展安全生产技术、管理、法律等方面的培训和考核，提高执法人员队伍业务水平和综合素质。
适用语境与履行义务
-/
def check_f852ae56985f_34 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "配备与其监督管理工作相适应的执法人员和执法装备，提升安全生产监管执法能力，定期对执法人员开展安全生产技术、管理、法律等方面的培训和考核，提高执法人员队伍业务水平和综合素质", .duty⟩
theorem rule_f852ae56985f_34 (e : Evidence) :
    review check_f852ae56985f_34 e = outcome check_f852ae56985f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_34.context = .yes ∧ e.party check_f852ae56985f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_34.action = .yes ∧ qualification check_f852ae56985f_34 e = .yes :=
  review_iff check_f852ae56985f_34 e
example : tests check_f852ae56985f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民应当遵守宪法、法律、法规和规章，践行社会主义核心价值观，坚持我国宗教中国化方向，维护国家统一、民族团结、宗教和睦、社会稳定。
适用语境与履行义务
-/
def check_bffa01816302_5 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民", "宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民", "", "遵守宪法、法律、法规和规章，践行社会主义核心价值观，坚持我国宗教中国化方向，维护国家统一、民族团结、宗教和睦、社会稳定", .duty⟩
theorem rule_bffa01816302_5 (e : Evidence) :
    review check_bffa01816302_5 e = outcome check_bffa01816302_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_5.context = .yes ∧ e.party check_bffa01816302_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_5.action = .yes ∧ qualification check_bffa01816302_5 e = .yes :=
  review_iff check_bffa01816302_5 e
example : tests check_bffa01816302_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十七条（节选）　宗教活动场所管理组织的成员应当遵纪守法、办事公道、具备一定的宗教知识和管理能力。
适用语境与履行义务
-/
def check_bffa01816302_27 : Rule :=
  ⟨"宗教活动场所管理组织的成员", "宗教活动场所管理组织的成员", "", "遵纪守法、办事公道、具备一定的宗教知识和管理能力", .duty⟩
theorem rule_bffa01816302_27 (e : Evidence) :
    review check_bffa01816302_27 e = outcome check_bffa01816302_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_27.context = .yes ∧ e.party check_bffa01816302_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_27.action = .yes ∧ qualification check_bffa01816302_27 e = .yes :=
  review_iff check_bffa01816302_27 e
example : tests check_bffa01816302_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十九条（节选）　宗教活动场所内可以经销宗教用品、宗教艺术品和宗教出版物。
适用语境与选择办理
-/
def check_bffa01816302_29 : Rule :=
  ⟨"宗教活动场所内", "宗教活动场所内", "", "经销宗教用品、宗教艺术品和宗教出版物", .choice⟩
theorem rule_bffa01816302_29 (e : Evidence) :
    review check_bffa01816302_29 e = outcome check_bffa01816302_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_29.context = .yes ∧ e.party check_bffa01816302_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_29.action = .yes ∧ qualification check_bffa01816302_29 e = .yes :=
  review_iff check_bffa01816302_29 e
example : tests check_bffa01816302_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十条（节选）　任何组织或者个人进入宗教活动场所，应当遵守宗教活动场所的管理制度。
适用语境与履行义务
-/
def check_bffa01816302_30 : Rule :=
  ⟨"任何组织或者个人进入宗教活动场所", "任何组织或者个人进入宗教活动场所", "", "遵守宗教活动场所的管理制度", .duty⟩
theorem rule_bffa01816302_30 (e : Evidence) :
    review check_bffa01816302_30 e = outcome check_bffa01816302_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_30.context = .yes ∧ e.party check_bffa01816302_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_30.action = .yes ∧ qualification check_bffa01816302_30 e = .yes :=
  review_iff check_bffa01816302_30 e
example : tests check_bffa01816302_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十七条（节选）　宗教教职人员应当爱国守法，坚守正道，反对极端。
适用语境与履行义务
-/
def check_bffa01816302_37 : Rule :=
  ⟨"宗教教职人员", "宗教教职人员", "", "爱国守法，坚守正道，反对极端", .duty⟩
theorem rule_bffa01816302_37 (e : Evidence) :
    review check_bffa01816302_37 e = outcome check_bffa01816302_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_37.context = .yes ∧ e.party check_bffa01816302_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_37.action = .yes ∧ qualification check_bffa01816302_37 e = .yes :=
  review_iff check_bffa01816302_37 e
example : tests check_bffa01816302_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十六条（节选）　任何组织或者个人不得组织、引诱、强迫未成年人参加宗教活动。
适用语境与禁止行为
-/
def check_bffa01816302_46 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "组织、引诱、强迫未成年人参加宗教活动", .ban⟩
theorem rule_bffa01816302_46 (e : Evidence) :
    review check_bffa01816302_46 e = outcome check_bffa01816302_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_46.context = .yes ∧ e.party check_bffa01816302_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_46.action = .yes ∧ qualification check_bffa01816302_46 e = .yes :=
  review_iff check_bffa01816302_46 e
example : tests check_bffa01816302_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十二条（节选）　互联网宗教信息服务内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
适用语境与履行义务
-/
def check_bffa01816302_52 : Rule :=
  ⟨"互联网宗教信息服务内容", "互联网宗教信息服务内容", "", "符合有关法律、法规、规章和宗教事务管理的相关规定", .duty⟩
theorem rule_bffa01816302_52 (e : Evidence) :
    review check_bffa01816302_52 e = outcome check_bffa01816302_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_bffa01816302_52.context = .yes ∧ e.party check_bffa01816302_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bffa01816302_52.action = .yes ∧ qualification check_bffa01816302_52 e = .yes :=
  review_iff check_bffa01816302_52 e
example : tests check_bffa01816302_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当加大对中小企业法律政策咨询和信息服务，通过政府网站、公众号等多种形式，加强宣传解读，为创业人员免费提供市场监管、财税、金融、生态环境、安全生产、劳动用工、社会保障等方面的服务。
适用语境与履行义务
-/
def check_161f631e2ab9_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "加大对中小企业法律政策咨询和信息服务，通过政府网站、公众号等多种形式，加强宣传解读，为创业人员免费提供市场监管、财税、金融、生态环境、安全生产、劳动用工、社会保障等方面的服务", .duty⟩
theorem rule_161f631e2ab9_27 (e : Evidence) :
    review check_161f631e2ab9_27 e = outcome check_161f631e2ab9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_161f631e2ab9_27.context = .yes ∧ e.party check_161f631e2ab9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_161f631e2ab9_27.action = .yes ∧ qualification check_161f631e2ab9_27 e = .yes :=
  review_iff check_161f631e2ab9_27 e
example : tests check_161f631e2ab9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十条（节选）　鼓励和支持符合条件的高等学校、科研机构等事业单位的科研人员带科研项目和成果创办中小企业，可以采用兼职、离岗在职等方式，并按照规定享受相应的政策待遇。
适用语境与选择办理
-/
def check_161f631e2ab9_30 : Rule :=
  ⟨"鼓励和支持符合条件的高等学校、科研机构等事业单位的科研人员带科研项目和成果创办中小企业", "鼓励和支持符合条件的高等学校、科研机构等事业单位的科研人员带科研项目和成果创办中小企业", "", "采用兼职、离岗在职等方式，并按照规定享受相应的政策待遇", .choice⟩
theorem rule_161f631e2ab9_30 (e : Evidence) :
    review check_161f631e2ab9_30 e = outcome check_161f631e2ab9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_161f631e2ab9_30.context = .yes ∧ e.party check_161f631e2ab9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_161f631e2ab9_30.action = .yes ∧ qualification check_161f631e2ab9_30 e = .yes :=
  review_iff check_161f631e2ab9_30 e
example : tests check_161f631e2ab9_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门应当全面推进公平竞争审查制度，实施市场准入负面清单，反对垄断和不正当竞争，实行统一的市场准入和市场监管制度，为中小企业营造稳定、透明、可预期和公平竞争的营商环境。
适用语境与履行义务
-/
def check_161f631e2ab9_36 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "全面推进公平竞争审查制度，实施市场准入负面清单，反对垄断和不正当竞争，实行统一的市场准入和市场监管制度，为中小企业营造稳定、透明、可预期和公平竞争的营商环境", .duty⟩
theorem rule_161f631e2ab9_36 (e : Evidence) :
    review check_161f631e2ab9_36 e = outcome check_161f631e2ab9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_161f631e2ab9_36.context = .yes ∧ e.party check_161f631e2ab9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_161f631e2ab9_36.action = .yes ∧ qualification check_161f631e2ab9_36 e = .yes :=
  review_iff check_161f631e2ab9_36 e
example : tests check_161f631e2ab9_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十九条（节选）　中小企业有权要求拖欠方支付拖欠款并要求对拖欠造成的损失进行赔偿。
适用语境与行使权利
-/
def check_161f631e2ab9_49 : Rule :=
  ⟨"中小企业", "中小企业", "", "要求拖欠方支付拖欠款并要求对拖欠造成的损失进行赔偿", .right⟩
theorem rule_161f631e2ab9_49 (e : Evidence) :
    review check_161f631e2ab9_49 e = outcome check_161f631e2ab9_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_161f631e2ab9_49.context = .yes ∧ e.party check_161f631e2ab9_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_161f631e2ab9_49.action = .yes ∧ qualification check_161f631e2ab9_49 e = .yes :=
  review_iff check_161f631e2ab9_49 e
example : tests check_161f631e2ab9_49 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第五条（节选）　县级以上人民政府及其有关部门、各类媒体应当普及促进科技成果转化的法律法规和政策，宣传促进科技成果转化的经验做法，为科技成果转化营造良好的社会氛围。
适用语境与履行义务
-/
def check_949a73e321a1_5 : Rule :=
  ⟨"县级以上人民政府及其有关部门、各类媒体", "县级以上人民政府及其有关部门、各类媒体", "", "普及促进科技成果转化的法律法规和政策，宣传促进科技成果转化的经验做法，为科技成果转化营造良好的社会氛围", .duty⟩
theorem rule_949a73e321a1_5 (e : Evidence) :
    review check_949a73e321a1_5 e = outcome check_949a73e321a1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_949a73e321a1_5.context = .yes ∧ e.party check_949a73e321a1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_949a73e321a1_5.action = .yes ∧ qualification check_949a73e321a1_5 e = .yes :=
  review_iff check_949a73e321a1_5 e
example : tests check_949a73e321a1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十条（节选）　自治区应当发挥对口援疆省（市）的科技引导带动作用，利用援疆省（市）科技、人才、管理等方面优势，推动研究开发机构、高等院校、企业与援疆省（市）各类创新主体建立科技成果转化合作关系，拓宽合作领域和渠道，提升自治区科技创新能力和科技成果转化水平。
适用语境与履行义务
-/
def check_949a73e321a1_20 : Rule :=
  ⟨"自治区", "自治区", "", "发挥对口援疆省（市）的科技引导带动作用，利用援疆省（市）科技、人才、管理等方面优势，推动研究开发机构、高等院校、企业与援疆省（市）各类创新主体建立科技成果转化合作关系，拓宽合作领域和渠道，提升自治区科技创新能力和科技成果转化水平", .duty⟩
theorem rule_949a73e321a1_20 (e : Evidence) :
    review check_949a73e321a1_20 e = outcome check_949a73e321a1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_949a73e321a1_20.context = .yes ∧ e.party check_949a73e321a1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_949a73e321a1_20.action = .yes ∧ qualification check_949a73e321a1_20 e = .yes :=
  review_iff check_949a73e321a1_20 e
example : tests check_949a73e321a1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十二条（节选）　自治区应当建立健全以创新质量、绩效、贡献为导向的科技成果评价机制，构建研究开发机构、高等院校、政府、社会组织、企业和投融资机构等共同参与的多元评价体系，开展多层次差别化评价，全面准确评价科技成果的科学、技术、经济、社会、文化价值。
适用语境与履行义务
-/
def check_949a73e321a1_22 : Rule :=
  ⟨"自治区", "自治区", "", "建立健全以创新质量、绩效、贡献为导向的科技成果评价机制，构建研究开发机构、高等院校、政府、社会组织、企业和投融资机构等共同参与的多元评价体系，开展多层次差别化评价，全面准确评价科技成果的科学、技术、经济、社会、文化价值", .duty⟩
theorem rule_949a73e321a1_22 (e : Evidence) :
    review check_949a73e321a1_22 e = outcome check_949a73e321a1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_949a73e321a1_22.context = .yes ∧ e.party check_949a73e321a1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_949a73e321a1_22.action = .yes ∧ qualification check_949a73e321a1_22 e = .yes :=
  review_iff check_949a73e321a1_22 e
example : tests check_949a73e321a1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二条（节选）　在自治区行政区域内从事公路规划、建设、养护、经营、使用和管理的单位和个人，应当遵守本办法。
适用语境与履行义务
-/
def check_abedd4760fa5_2 : Rule :=
  ⟨"在自治区行政区域内从事公路规划、建设、养护、经营、使用和管理的单位和个人", "在自治区行政区域内从事公路规划、建设、养护、经营、使用和管理的单位和个人", "", "遵守本办法", .duty⟩
theorem rule_abedd4760fa5_2 (e : Evidence) :
    review check_abedd4760fa5_2 e = outcome check_abedd4760fa5_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_abedd4760fa5_2.context = .yes ∧ e.party check_abedd4760fa5_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abedd4760fa5_2.action = .yes ∧ qualification check_abedd4760fa5_2 e = .yes :=
  review_iff check_abedd4760fa5_2 e
example : tests check_abedd4760fa5_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第七条（节选）　编制国民经济和社会发展规划、国土空间规划，涉及公路规划的内容，应当征求县级以上人民政府交通运输主管部门意见。
适用语境与履行义务
-/
def check_abedd4760fa5_7 : Rule :=
  ⟨"编制国民经济和社会发展规划、国土空间规划，涉及公路规划的内容", "编制国民经济和社会发展规划、国土空间规划，涉及公路规划的内容", "", "征求县级以上人民政府交通运输主管部门意见", .duty⟩
theorem rule_abedd4760fa5_7 (e : Evidence) :
    review check_abedd4760fa5_7 e = outcome check_abedd4760fa5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_abedd4760fa5_7.context = .yes ∧ e.party check_abedd4760fa5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abedd4760fa5_7.action = .yes ∧ qualification check_abedd4760fa5_7 e = .yes :=
  review_iff check_abedd4760fa5_7 e
example : tests check_abedd4760fa5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第八条（节选）　编制公路建设用地计划应当符合国土空间规划、公路技术等级标准，保证公路用地需要。
适用语境与履行义务
-/
def check_abedd4760fa5_8 : Rule :=
  ⟨"编制公路建设用地计划", "编制公路建设用地计划", "", "符合国土空间规划、公路技术等级标准，保证公路用地需要", .duty⟩
theorem rule_abedd4760fa5_8 (e : Evidence) :
    review check_abedd4760fa5_8 e = outcome check_abedd4760fa5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_abedd4760fa5_8.context = .yes ∧ e.party check_abedd4760fa5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abedd4760fa5_8.action = .yes ∧ qualification check_abedd4760fa5_8 e = .yes :=
  review_iff check_abedd4760fa5_8 e
example : tests check_abedd4760fa5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十五条（节选）　载运不可解体物品的车辆和特殊用途车辆，车货总体的外廓尺寸或者总质量超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准，确需在公路、公路桥梁、公路隧道行驶的，从事运输的单位和个人应当依法向公路管理机构申请公路超限运输许可。
限定方式与履行义务
-/
def check_abedd4760fa5_25 : Rule :=
  ⟨"载运不可解体物品的车辆和特殊用途车辆，车货总体的外廓尺寸或者总质量超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准，确需在公路、公路桥梁、公路隧道行驶的", "从事运输的单位和个人", "依法", "向公路管理机构申请公路超限运输许可", .duty⟩
theorem rule_abedd4760fa5_25 (e : Evidence) :
    review check_abedd4760fa5_25 e = outcome check_abedd4760fa5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_abedd4760fa5_25.context = .yes ∧ e.party check_abedd4760fa5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abedd4760fa5_25.action = .yes ∧ qualification check_abedd4760fa5_25 e = .yes :=
  review_iff check_abedd4760fa5_25 e
example : tests check_abedd4760fa5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第五条（节选）　乡（镇）人民政府应当加强农产品质量安全日常监督，对农产品生产经营活动进行指导、服务。
适用语境与履行义务
-/
def check_45f2a7fda67e_5 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "", "加强农产品质量安全日常监督，对农产品生产经营活动进行指导、服务", .duty⟩
theorem rule_45f2a7fda67e_5 (e : Evidence) :
    review check_45f2a7fda67e_5 e = outcome check_45f2a7fda67e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_45f2a7fda67e_5.context = .yes ∧ e.party check_45f2a7fda67e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45f2a7fda67e_5.action = .yes ∧ qualification check_45f2a7fda67e_5 e = .yes :=
  review_iff check_45f2a7fda67e_5 e
example : tests check_45f2a7fda67e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十条（节选）　县级以上人民政府农产品质量安全监管部门应当会同同级生态环境、自然资源等部门建立健全农产品产地安全监测管理制度，定期对农产品生产区域的环境要素进行调查、监测和评价，编制农产品产地安全状况及发展趋势年度报告，并及时向社会公布。
适用语境与履行义务
-/
def check_45f2a7fda67e_10 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管部门", "县级以上人民政府农产品质量安全监管部门", "", "会同同级生态环境、自然资源等部门建立健全农产品产地安全监测管理制度，定期对农产品生产区域的环境要素进行调查、监测和评价，编制农产品产地安全状况及发展趋势年度报告，并及时向社会公布", .duty⟩
theorem rule_45f2a7fda67e_10 (e : Evidence) :
    review check_45f2a7fda67e_10 e = outcome check_45f2a7fda67e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_45f2a7fda67e_10.context = .yes ∧ e.party check_45f2a7fda67e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45f2a7fda67e_10.action = .yes ∧ qualification check_45f2a7fda67e_10 e = .yes :=
  review_iff check_45f2a7fda67e_10 e
example : tests check_45f2a7fda67e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十四条（节选）　购销台帐保存期限不得少于二年。
适用语境与禁止行为
-/
def check_45f2a7fda67e_14 : Rule :=
  ⟨"购销台帐保存期限", "购销台帐保存期限", "", "少于二年", .ban⟩
theorem rule_45f2a7fda67e_14 (e : Evidence) :
    review check_45f2a7fda67e_14 e = outcome check_45f2a7fda67e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_45f2a7fda67e_14.context = .yes ∧ e.party check_45f2a7fda67e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45f2a7fda67e_14.action = .yes ∧ qualification check_45f2a7fda67e_14 e = .yes :=
  review_iff check_45f2a7fda67e_14 e
example : tests check_45f2a7fda67e_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二条（节选）　在自治区行政区域内从事农村土地承包经营和管理活动的组织和个人，应当遵守本办法。
适用语境与履行义务
-/
def check_1a0bd231b1a7_2 : Rule :=
  ⟨"在自治区行政区域内从事农村土地承包经营和管理活动的组织和个人", "在自治区行政区域内从事农村土地承包经营和管理活动的组织和个人", "", "遵守本办法", .duty⟩
theorem rule_1a0bd231b1a7_2 (e : Evidence) :
    review check_1a0bd231b1a7_2 e = outcome check_1a0bd231b1a7_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0bd231b1a7_2.context = .yes ∧ e.party check_1a0bd231b1a7_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0bd231b1a7_2.action = .yes ∧ qualification check_1a0bd231b1a7_2 e = .yes :=
  review_iff check_1a0bd231b1a7_2 e
example : tests check_1a0bd231b1a7_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第七条（节选）　农村集体经济组织成员有权依法承包由本集体经济组织、村民委员会或者村民小组发包的农村土地。
适用语境与行使权利
-/
def check_1a0bd231b1a7_7 : Rule :=
  ⟨"农村集体经济组织成员", "农村集体经济组织成员", "", "依法承包由本集体经济组织、村民委员会或者村民小组发包的农村土地", .right⟩
theorem rule_1a0bd231b1a7_7 (e : Evidence) :
    review check_1a0bd231b1a7_7 e = outcome check_1a0bd231b1a7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0bd231b1a7_7.context = .yes ∧ e.party check_1a0bd231b1a7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0bd231b1a7_7.action = .yes ∧ qualification check_1a0bd231b1a7_7 e = .yes :=
  review_iff check_1a0bd231b1a7_7 e
example : tests check_1a0bd231b1a7_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十条（节选）　发包方应当与承包方签订书面承包合同。
适用语境与履行义务
-/
def check_1a0bd231b1a7_10 : Rule :=
  ⟨"发包方", "发包方", "", "与承包方签订书面承包合同", .duty⟩
theorem rule_1a0bd231b1a7_10 (e : Evidence) :
    review check_1a0bd231b1a7_10 e = outcome check_1a0bd231b1a7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0bd231b1a7_10.context = .yes ∧ e.party check_1a0bd231b1a7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0bd231b1a7_10.action = .yes ∧ qualification check_1a0bd231b1a7_10 e = .yes :=
  review_iff check_1a0bd231b1a7_10 e
example : tests check_1a0bd231b1a7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十八条（节选）　连片承包地的土地经营权集中流转，个别农户不愿意流转的，经流转当事人双方协商，发包方可以采取土地互换的方式为承包方调整土地。
适用语境与选择办理
-/
def check_1a0bd231b1a7_18 : Rule :=
  ⟨"连片承包地的土地经营权集中流转，个别农户不愿意流转的，经流转当事人双方协商", "发包方", "", "采取土地互换的方式为承包方调整土地", .choice⟩
theorem rule_1a0bd231b1a7_18 (e : Evidence) :
    review check_1a0bd231b1a7_18 e = outcome check_1a0bd231b1a7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0bd231b1a7_18.context = .yes ∧ e.party check_1a0bd231b1a7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0bd231b1a7_18.action = .yes ∧ qualification check_1a0bd231b1a7_18 e = .yes :=
  review_iff check_1a0bd231b1a7_18 e
example : tests check_1a0bd231b1a7_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十九条（节选）　按照当事人双方的约定，集中连片流转的收益，发包方同意统一结算的，由受让方与发包方统一结算，发包方应当将流转收益及时足额发放给承包方。
适用语境与履行义务
-/
def check_1a0bd231b1a7_19 : Rule :=
  ⟨"按照当事人双方的约定，集中连片流转的收益，发包方同意统一结算的，由受让方与发包方统一结算", "发包方", "", "将流转收益及时足额发放给承包方", .duty⟩
theorem rule_1a0bd231b1a7_19 (e : Evidence) :
    review check_1a0bd231b1a7_19 e = outcome check_1a0bd231b1a7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0bd231b1a7_19.context = .yes ∧ e.party check_1a0bd231b1a7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0bd231b1a7_19.action = .yes ∧ qualification check_1a0bd231b1a7_19 e = .yes :=
  review_iff check_1a0bd231b1a7_19 e
example : tests check_1a0bd231b1a7_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十一条（节选）　经承包方同意，受让方可以依法投资改良土壤，建设农业生产附属、配套设施。
适用语境与选择办理
-/
def check_1a0bd231b1a7_21 : Rule :=
  ⟨"经承包方同意", "受让方", "", "依法投资改良土壤，建设农业生产附属、配套设施", .choice⟩
theorem rule_1a0bd231b1a7_21 (e : Evidence) :
    review check_1a0bd231b1a7_21 e = outcome check_1a0bd231b1a7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0bd231b1a7_21.context = .yes ∧ e.party check_1a0bd231b1a7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0bd231b1a7_21.action = .yes ∧ qualification check_1a0bd231b1a7_21 e = .yes :=
  review_iff check_1a0bd231b1a7_21 e
example : tests check_1a0bd231b1a7_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第十八条（节选）　自治区人民政府农业农村主管部门应当会同有关部门，制定和完善农民专业合作社示范社标准体系，分级开展农民专业合作社示范社创建，对农民专业合作社示范社进行定期监测。
适用语境与履行义务
-/
def check_1bb28c7ffae0_18 : Rule :=
  ⟨"自治区人民政府农业农村主管部门", "自治区人民政府农业农村主管部门", "", "会同有关部门，制定和完善农民专业合作社示范社标准体系，分级开展农民专业合作社示范社创建，对农民专业合作社示范社进行定期监测", .duty⟩
theorem rule_1bb28c7ffae0_18 (e : Evidence) :
    review check_1bb28c7ffae0_18 e = outcome check_1bb28c7ffae0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bb28c7ffae0_18.context = .yes ∧ e.party check_1bb28c7ffae0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bb28c7ffae0_18.action = .yes ∧ qualification check_1bb28c7ffae0_18 e = .yes :=
  review_iff check_1bb28c7ffae0_18 e
example : tests check_1bb28c7ffae0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第九条（节选）　常务委员会应当制定年度监督工作计划。
适用语境与履行义务
-/
def check_6b08f83b555a_9 : Rule :=
  ⟨"常务委员会", "常务委员会", "", "制定年度监督工作计划", .duty⟩
theorem rule_6b08f83b555a_9 (e : Evidence) :
    review check_6b08f83b555a_9 e = outcome check_6b08f83b555a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_9.context = .yes ∧ e.party check_6b08f83b555a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_9.action = .yes ∧ qualification check_6b08f83b555a_9 e = .yes :=
  review_iff check_6b08f83b555a_9 e
example : tests check_6b08f83b555a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十七条（节选）　专项工作报告由人民政府、监察委员会、人民法院或者人民检察院的负责人向本级人民代表大会常务委员会报告，人民政府也可以委托有关部门负责人向本级人民代表大会常务委员会报告。
适用语境与选择办理
-/
def check_6b08f83b555a_17 : Rule :=
  ⟨"专项工作报告由人民政府、监察委员会、人民法院或者人民检察院的负责人向本级人民代表大会常务委员会报告", "人民政府也", "", "委托有关部门负责人向本级人民代表大会常务委员会报告", .choice⟩
theorem rule_6b08f83b555a_17 (e : Evidence) :
    review check_6b08f83b555a_17 e = outcome check_6b08f83b555a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_17.context = .yes ∧ e.party check_6b08f83b555a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_17.action = .yes ∧ qualification check_6b08f83b555a_17 e = .yes :=
  review_iff check_6b08f83b555a_17 e
example : tests check_6b08f83b555a_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十九条（节选）　政府债务管理情况报告应当全面反映上一年度政府一般债务和专项债务、政府隐性债务、融资平台公司债务等情况。
适用语境与履行义务
-/
def check_6b08f83b555a_29 : Rule :=
  ⟨"政府债务管理情况报告", "政府债务管理情况报告", "", "全面反映上一年度政府一般债务和专项债务、政府隐性债务、融资平台公司债务等情况", .duty⟩
theorem rule_6b08f83b555a_29 (e : Evidence) :
    review check_6b08f83b555a_29 e = outcome check_6b08f83b555a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_29.context = .yes ∧ e.party check_6b08f83b555a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_29.action = .yes ∧ qualification check_6b08f83b555a_29 e = .yes :=
  review_iff check_6b08f83b555a_29 e
example : tests check_6b08f83b555a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十三条（节选）　人民政府向常务委员会提交上一年度本级决算草案及报告的同时，应当提交审计机关关于上一年度预算执行和其他财政收支的审计工作报告。
适用语境与履行义务
-/
def check_6b08f83b555a_33 : Rule :=
  ⟨"人民政府向常务委员会提交上一年度本级决算草案及报告的同时", "人民政府向常务委员会提交上一年度本级决算草案及报告的同时", "", "提交审计机关关于上一年度预算执行和其他财政收支的审计工作报告", .duty⟩
theorem rule_6b08f83b555a_33 (e : Evidence) :
    review check_6b08f83b555a_33 e = outcome check_6b08f83b555a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_33.context = .yes ∧ e.party check_6b08f83b555a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_33.action = .yes ∧ qualification check_6b08f83b555a_33 e = .yes :=
  review_iff check_6b08f83b555a_33 e
example : tests check_6b08f83b555a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十四条（节选）　审计机关在研究下一年度审计监督重点内容和重点项目时，应当征求本级人民代表大会财政经济委员会或者常务委员会有关工作机构的意见建议。
适用语境与履行义务
-/
def check_6b08f83b555a_34 : Rule :=
  ⟨"审计机关在研究下一年度审计监督重点内容和重点项目时", "审计机关在研究下一年度审计监督重点内容和重点项目时", "", "征求本级人民代表大会财政经济委员会或者常务委员会有关工作机构的意见建议", .duty⟩
theorem rule_6b08f83b555a_34 (e : Evidence) :
    review check_6b08f83b555a_34 e = outcome check_6b08f83b555a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_34.context = .yes ∧ e.party check_6b08f83b555a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_34.action = .yes ∧ qualification check_6b08f83b555a_34 e = .yes :=
  review_iff check_6b08f83b555a_34 e
example : tests check_6b08f83b555a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十九条（节选）　执法检查前，有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
适用语境与选择办理
-/
def check_6b08f83b555a_39 : Rule :=
  ⟨"执法检查前", "有关专门委员会或者常务委员会有关工作机构", "", "对重点问题开展专题调查研究", .choice⟩
theorem rule_6b08f83b555a_39 (e : Evidence) :
    review check_6b08f83b555a_39 e = outcome check_6b08f83b555a_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_39.context = .yes ∧ e.party check_6b08f83b555a_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_39.action = .yes ∧ qualification check_6b08f83b555a_39 e = .yes :=
  review_iff check_6b08f83b555a_39 e
example : tests check_6b08f83b555a_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十三条（节选）　执法检查组可以采取座谈会、实地检查、第三方评估、问卷调查或者抽查等方式，深入了解情况，广泛听取意见。
适用语境与选择办理
-/
def check_6b08f83b555a_43 : Rule :=
  ⟨"执法检查组", "执法检查组", "", "采取座谈会、实地检查、第三方评估、问卷调查或者抽查等方式，深入了解情况，广泛听取意见", .choice⟩
theorem rule_6b08f83b555a_43 (e : Evidence) :
    review check_6b08f83b555a_43 e = outcome check_6b08f83b555a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_43.context = .yes ∧ e.party check_6b08f83b555a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_43.action = .yes ∧ qualification check_6b08f83b555a_43 e = .yes :=
  review_iff check_6b08f83b555a_43 e
example : tests check_6b08f83b555a_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十九条（节选）　常务委员会举行会议时，本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院应当按照常务委员会的要求派有关负责人员到会，听取意见，回答询问。
适用语境与履行义务
-/
def check_6b08f83b555a_49 : Rule :=
  ⟨"常务委员会举行会议时", "本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院", "", "按照常务委员会的要求派有关负责人员到会，听取意见，回答询问", .duty⟩
theorem rule_6b08f83b555a_49 (e : Evidence) :
    review check_6b08f83b555a_49 e = outcome check_6b08f83b555a_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_49.context = .yes ∧ e.party check_6b08f83b555a_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_49.action = .yes ∧ qualification check_6b08f83b555a_49 e = .yes :=
  review_iff check_6b08f83b555a_49 e
example : tests check_6b08f83b555a_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五十三条（节选）　专题询问前，有关专门委员会或者常务委员会有关工作机构应当拟定专题询问方案，提请主任会议审议。
适用语境与履行义务
-/
def check_6b08f83b555a_53 : Rule :=
  ⟨"专题询问前", "有关专门委员会或者常务委员会有关工作机构", "", "拟定专题询问方案，提请主任会议审议", .duty⟩
theorem rule_6b08f83b555a_53 (e : Evidence) :
    review check_6b08f83b555a_53 e = outcome check_6b08f83b555a_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_53.context = .yes ∧ e.party check_6b08f83b555a_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_53.action = .yes ∧ qualification check_6b08f83b555a_53 e = .yes :=
  review_iff check_6b08f83b555a_53 e
example : tests check_6b08f83b555a_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五十五条（节选）　质询案应当写明质询对象、质询的问题和内容。
适用语境与履行义务
-/
def check_6b08f83b555a_55 : Rule :=
  ⟨"质询案", "质询案", "", "写明质询对象、质询的问题和内容", .duty⟩
theorem rule_6b08f83b555a_55 (e : Evidence) :
    review check_6b08f83b555a_55 e = outcome check_6b08f83b555a_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_55.context = .yes ∧ e.party check_6b08f83b555a_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_55.action = .yes ∧ qualification check_6b08f83b555a_55 e = .yes :=
  review_iff check_6b08f83b555a_55 e
example : tests check_6b08f83b555a_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十一条（节选）　与调查的问题有利害关系的常务委员会组成人员和其他人员不得参加特定问题的调查委员会。
适用语境与禁止行为
-/
def check_6b08f83b555a_61 : Rule :=
  ⟨"与调查的问题有利害关系的常务委员会组成人员和其他人员", "与调查的问题有利害关系的常务委员会组成人员和其他人员", "", "参加特定问题的调查委员会", .ban⟩
theorem rule_6b08f83b555a_61 (e : Evidence) :
    review check_6b08f83b555a_61 e = outcome check_6b08f83b555a_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_61.context = .yes ∧ e.party check_6b08f83b555a_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_61.action = .yes ∧ qualification check_6b08f83b555a_61 e = .yes :=
  review_iff check_6b08f83b555a_61 e
example : tests check_6b08f83b555a_61 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十二条（节选）　特定问题的调查委员会在调查中，可以询问有关人员，查阅有关文件材料，组织技术鉴定。
适用语境与选择办理
-/
def check_6b08f83b555a_62 : Rule :=
  ⟨"特定问题的调查委员会在调查中", "特定问题的调查委员会在调查中", "", "询问有关人员，查阅有关文件材料，组织技术鉴定", .choice⟩
theorem rule_6b08f83b555a_62 (e : Evidence) :
    review check_6b08f83b555a_62 e = outcome check_6b08f83b555a_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_62.context = .yes ∧ e.party check_6b08f83b555a_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_62.action = .yes ∧ qualification check_6b08f83b555a_62 e = .yes :=
  review_iff check_6b08f83b555a_62 e
example : tests check_6b08f83b555a_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十四条（节选）　自治区人民代表大会常务委员会可以决定撤销新疆生产建设兵团及其各师监察委员会主任、副主任、委员，自治区高级人民法院新疆生产建设兵团分院及其中级人民法院院长、副院长、庭长、副庭长、审判委员会委员、审判员，新疆生产建设兵团人民检察院及其分院检察长、副检察长、检察委员会委员、检察员的职务。
适用语境与选择办理
-/
def check_6b08f83b555a_64 : Rule :=
  ⟨"自治区人民代表大会常务委员会", "自治区人民代表大会常务委员会", "", "决定撤销新疆生产建设兵团及其各师监察委员会主任、副主任、委员，自治区高级人民法院新疆生产建设兵团分院及其中级人民法院院长、副院长、庭长、副庭长、审判委员会委员、审判员，新疆生产建设兵团人民检察院及其分院检察长、副检察长、检察委员会委员、检察员的职务", .choice⟩
theorem rule_6b08f83b555a_64 (e : Evidence) :
    review check_6b08f83b555a_64 e = outcome check_6b08f83b555a_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_64.context = .yes ∧ e.party check_6b08f83b555a_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_64.action = .yes ∧ qualification check_6b08f83b555a_64 e = .yes :=
  review_iff check_6b08f83b555a_64 e
example : tests check_6b08f83b555a_64 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二条（节选）　在自治区行政区域内从事土地保护、开发利用和监督管理活动，应当遵守本办法。
适用语境与履行义务
-/
def check_07312b78c923_2 : Rule :=
  ⟨"在自治区行政区域内从事土地保护、开发利用和监督管理活动", "在自治区行政区域内从事土地保护、开发利用和监督管理活动", "", "遵守本办法", .duty⟩
theorem rule_07312b78c923_2 (e : Evidence) :
    review check_07312b78c923_2 e = outcome check_07312b78c923_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_07312b78c923_2.context = .yes ∧ e.party check_07312b78c923_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07312b78c923_2.action = .yes ∧ qualification check_07312b78c923_2 e = .yes :=
  review_iff check_07312b78c923_2 e
example : tests check_07312b78c923_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第九条（节选）　国土空间规划是对一定区域国土空间开发保护在空间和时间上作出的安排，是实施用途管制、用地审批、规划许可以及进行各类开发、保护、建设活动的基本依据。
适用语境与选择办理
-/
def check_07312b78c923_9 : Rule :=
  ⟨"国土空间规划是对一定区域国土空间开发保护在空间和时间上作出的安排", "是实施用途管制、用地审批、规划许", "", "及进行各类开发、保护、建设活动的基本依据", .choice⟩
theorem rule_07312b78c923_9 (e : Evidence) :
    review check_07312b78c923_9 e = outcome check_07312b78c923_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_07312b78c923_9.context = .yes ∧ e.party check_07312b78c923_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07312b78c923_9.action = .yes ∧ qualification check_07312b78c923_9 e = .yes :=
  review_iff check_07312b78c923_9 e
example : tests check_07312b78c923_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十条（节选）　经授权批准的县（市）国土空间总体规划，应当报自治区人民政府自然资源主管部门备案。
适用语境与履行义务
-/
def check_07312b78c923_10 : Rule :=
  ⟨"经授权批准的县（市）国土空间总体规划", "经授权批准的县（市）国土空间总体规划", "", "报自治区人民政府自然资源主管部门备案", .duty⟩
theorem rule_07312b78c923_10 (e : Evidence) :
    review check_07312b78c923_10 e = outcome check_07312b78c923_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_07312b78c923_10.context = .yes ∧ e.party check_07312b78c923_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07312b78c923_10.action = .yes ∧ qualification check_07312b78c923_10 e = .yes :=
  review_iff check_07312b78c923_10 e
example : tests check_07312b78c923_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十六条（节选）　永久基本农田不得转为林地、草地、园地等其他农用地及农业设施建设用地。
适用语境与禁止行为
-/
def check_07312b78c923_16 : Rule :=
  ⟨"永久基本农田", "永久基本农田", "", "转为林地、草地、园地等其他农用地及农业设施建设用地", .ban⟩
theorem rule_07312b78c923_16 (e : Evidence) :
    review check_07312b78c923_16 e = outcome check_07312b78c923_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_07312b78c923_16.context = .yes ∧ e.party check_07312b78c923_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07312b78c923_16.action = .yes ∧ qualification check_07312b78c923_16 e = .yes :=
  review_iff check_07312b78c923_16 e
example : tests check_07312b78c923_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十七条（节选）　拟征收土地的所有权人、使用权人应当在征地补偿安置方案公告载明的期限内，持不动产权属证明材料向设区的市、县（市）人民政府指定的部门、机构办理补偿登记。
适用语境与履行义务
-/
def check_07312b78c923_27 : Rule :=
  ⟨"拟征收土地的所有权人、使用权人", "拟征收土地的所有权人、使用权人", "", "在征地补偿安置方案公告载明的期限内，持不动产权属证明材料向设区的市、县（市）人民政府指定的部门、机构办理补偿登记", .duty⟩
theorem rule_07312b78c923_27 (e : Evidence) :
    review check_07312b78c923_27 e = outcome check_07312b78c923_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_07312b78c923_27.context = .yes ∧ e.party check_07312b78c923_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07312b78c923_27.action = .yes ∧ qualification check_07312b78c923_27 e = .yes :=
  review_iff check_07312b78c923_27 e
example : tests check_07312b78c923_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十四条（节选）　国土空间规划应当统筹并合理安排农村集体经营性建设用地布局、总量，并确定地块用途及开发强度等规划条件，节约集约利用农村集体经营性建设用地。
适用语境与履行义务
-/
def check_07312b78c923_44 : Rule :=
  ⟨"国土空间规划", "国土空间规划", "", "统筹并合理安排农村集体经营性建设用地布局、总量，并确定地块用途及开发强度等规划条件，节约集约利用农村集体经营性建设用地", .duty⟩
theorem rule_07312b78c923_44 (e : Evidence) :
    review check_07312b78c923_44 e = outcome check_07312b78c923_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_07312b78c923_44.context = .yes ∧ e.party check_07312b78c923_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07312b78c923_44.action = .yes ∧ qualification check_07312b78c923_44 e = .yes :=
  review_iff check_07312b78c923_44 e
example : tests check_07312b78c923_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十条（节选）　自治区城镇体系规划、区域性城镇体系规划、跨区域专项规划和城市、镇总体规划上报审批前，应当依法组织进行环境影响评价。
限定方式与履行义务
-/
def check_751548831eca_10 : Rule :=
  ⟨"自治区城镇体系规划、区域性城镇体系规划、跨区域专项规划和城市、镇总体规划上报审批前", "自治区城镇体系规划、区域性城镇体系规划、跨区域专项规划和城市、镇总体规划上报审批前", "依法", "组织进行环境影响评价", .duty⟩
theorem rule_751548831eca_10 (e : Evidence) :
    review check_751548831eca_10 e = outcome check_751548831eca_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_751548831eca_10.context = .yes ∧ e.party check_751548831eca_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751548831eca_10.action = .yes ∧ qualification check_751548831eca_10 e = .yes :=
  review_iff check_751548831eca_10 e
example : tests check_751548831eca_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十七条（节选）　城乡规划编制单位编制城乡规划应当遵守国家和自治区有关城乡规划编制的标准、规范，以上一层级城乡规划为依据。
适用语境与履行义务
-/
def check_751548831eca_17 : Rule :=
  ⟨"城乡规划编制单位编制城乡规划", "城乡规划编制单位编制城乡规划", "", "遵守国家和自治区有关城乡规划编制的标准、规范，以上一层级城乡规划为依据", .duty⟩
theorem rule_751548831eca_17 (e : Evidence) :
    review check_751548831eca_17 e = outcome check_751548831eca_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_751548831eca_17.context = .yes ∧ e.party check_751548831eca_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751548831eca_17.action = .yes ∧ qualification check_751548831eca_17 e = .yes :=
  review_iff check_751548831eca_17 e
example : tests check_751548831eca_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十九条（节选）　城乡规划报送审批前，组织编制机关应当组织专家或者委托城乡规划技术审查机构对编制的规划方案进行技术审核。
适用语境与履行义务
-/
def check_751548831eca_19 : Rule :=
  ⟨"城乡规划报送审批前", "组织编制机关", "", "组织专家或者委托城乡规划技术审查机构对编制的规划方案进行技术审核", .duty⟩
theorem rule_751548831eca_19 (e : Evidence) :
    review check_751548831eca_19 e = outcome check_751548831eca_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_751548831eca_19.context = .yes ∧ e.party check_751548831eca_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751548831eca_19.action = .yes ∧ qualification check_751548831eca_19 e = .yes :=
  review_iff check_751548831eca_19 e
example : tests check_751548831eca_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十条（节选）　编制控制性详细规划，应当遵守控制性详细规划编制规范。
适用语境与履行义务
-/
def check_751548831eca_20 : Rule :=
  ⟨"编制控制性详细规划", "编制控制性详细规划", "", "遵守控制性详细规划编制规范", .duty⟩
theorem rule_751548831eca_20 (e : Evidence) :
    review check_751548831eca_20 e = outcome check_751548831eca_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_751548831eca_20.context = .yes ∧ e.party check_751548831eca_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751548831eca_20.action = .yes ∧ qualification check_751548831eca_20 e = .yes :=
  review_iff check_751548831eca_20 e
example : tests check_751548831eca_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十二条（节选）　城市、县人民政府城乡规划行政主管部门或者自治区人民政府确定的镇人民政府在核发规划许可时，可以对建设项目实施时限提出要求。
适用语境与选择办理
-/
def check_751548831eca_42 : Rule :=
  ⟨"城市、县人民政府城乡规划行政主管部门或者自治区人民政府确定的镇人民政府在核发规划许可时", "城市、县人民政府城乡规划行政主管部门或者自治区人民政府确定的镇人民政府在核发规划许可时", "", "对建设项目实施时限提出要求", .choice⟩
theorem rule_751548831eca_42 (e : Evidence) :
    review check_751548831eca_42 e = outcome check_751548831eca_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_751548831eca_42.context = .yes ∧ e.party check_751548831eca_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751548831eca_42.action = .yes ∧ qualification check_751548831eca_42 e = .yes :=
  review_iff check_751548831eca_42 e
example : tests check_751548831eca_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十一条（节选）　居民委员会成员必须遵守宪法、法律、法规和国家政策，维护民族团结，办事公道，热心为各族居民服务。
适用语境与履行义务
-/
def check_e7cb6bfaa6d1_11 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "遵守宪法、法律、法规和国家政策，维护民族团结，办事公道，热心为各族居民服务", .duty⟩
theorem rule_e7cb6bfaa6d1_11 (e : Evidence) :
    review check_e7cb6bfaa6d1_11 e = outcome check_e7cb6bfaa6d1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7cb6bfaa6d1_11.context = .yes ∧ e.party check_e7cb6bfaa6d1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7cb6bfaa6d1_11.action = .yes ∧ qualification check_e7cb6bfaa6d1_11 e = .yes :=
  review_iff check_e7cb6bfaa6d1_11 e
example : tests check_e7cb6bfaa6d1_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十二条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_e7cb6bfaa6d1_12 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_e7cb6bfaa6d1_12 (e : Evidence) :
    review check_e7cb6bfaa6d1_12 e = outcome check_e7cb6bfaa6d1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7cb6bfaa6d1_12.context = .yes ∧ e.party check_e7cb6bfaa6d1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7cb6bfaa6d1_12.action = .yes ∧ qualification check_e7cb6bfaa6d1_12 e = .yes :=
  review_iff check_e7cb6bfaa6d1_12 e
example : tests check_e7cb6bfaa6d1_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十一条（节选）　居民公约不得同宪法、法律、法规和国家政策相抵触，并报镇人民政府、街道办事处备案。
适用语境与禁止行为
-/
def check_e7cb6bfaa6d1_21 : Rule :=
  ⟨"居民公约", "居民公约", "", "同宪法、法律、法规和国家政策相抵触，并报镇人民政府、街道办事处备案", .ban⟩
theorem rule_e7cb6bfaa6d1_21 (e : Evidence) :
    review check_e7cb6bfaa6d1_21 e = outcome check_e7cb6bfaa6d1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7cb6bfaa6d1_21.context = .yes ∧ e.party check_e7cb6bfaa6d1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7cb6bfaa6d1_21.action = .yes ∧ qualification check_e7cb6bfaa6d1_21 e = .yes :=
  review_iff check_e7cb6bfaa6d1_21 e
example : tests check_e7cb6bfaa6d1_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当积极开展有关促进就业法律、法规和政策等的公益宣传，报道促进就业工作中的先进典型。
适用语境与履行义务
-/
def check_b55d1ba6d076_8 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "积极开展有关促进就业法律、法规和政策等的公益宣传，报道促进就业工作中的先进典型", .duty⟩
theorem rule_b55d1ba6d076_8 (e : Evidence) :
    review check_b55d1ba6d076_8 e = outcome check_b55d1ba6d076_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b55d1ba6d076_8.context = .yes ∧ e.party check_b55d1ba6d076_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b55d1ba6d076_8.action = .yes ∧ qualification check_b55d1ba6d076_8 e = .yes :=
  review_iff check_b55d1ba6d076_8 e
example : tests check_b55d1ba6d076_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当制定、完善相关政策，支持有利于扩大就业的各类企业发展，扶持和鼓励民营企业、中小微企业拓展经营、增加就业岗位，完善国有企业考核评价机制，将促进就业工作情况纳入对国有企业及其领导人员的考核评价内容，发挥国有企业吸纳就业的引领示范作用，吸纳带动更多就业。
适用语境与履行义务
-/
def check_b55d1ba6d076_13 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "制定、完善相关政策，支持有利于扩大就业的各类企业发展，扶持和鼓励民营企业、中小微企业拓展经营、增加就业岗位，完善国有企业考核评价机制，将促进就业工作情况纳入对国有企业及其领导人员的考核评价内容，发挥国有企业吸纳就业的引领示范作用，吸纳带动更多就业", .duty⟩
theorem rule_b55d1ba6d076_13 (e : Evidence) :
    review check_b55d1ba6d076_13 e = outcome check_b55d1ba6d076_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b55d1ba6d076_13.context = .yes ∧ e.party check_b55d1ba6d076_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b55d1ba6d076_13.action = .yes ∧ qualification check_b55d1ba6d076_13 e = .yes :=
  review_iff check_b55d1ba6d076_13 e
example : tests check_b55d1ba6d076_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第六条（节选）　自治区总工会在地区设立工作机构，企业职工较多的乡（镇）、城市街道可以建立基层工会组织。
适用语境与选择办理
-/
def check_f78c1d920c4d_6 : Rule :=
  ⟨"自治区总工会在地区设立工作机构", "企业职工较多的乡（镇）、城市街道", "", "建立基层工会组织", .choice⟩
theorem rule_f78c1d920c4d_6 (e : Evidence) :
    review check_f78c1d920c4d_6 e = outcome check_f78c1d920c4d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f78c1d920c4d_6.context = .yes ∧ e.party check_f78c1d920c4d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f78c1d920c4d_6.action = .yes ∧ qualification check_f78c1d920c4d_6 e = .yes :=
  review_iff check_f78c1d920c4d_6 e
example : tests check_f78c1d920c4d_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第九条（节选）　成立或撤销、合并工会组织，应当经会员（代表）大会通过，并报上一级工会批准。
适用语境与履行义务
-/
def check_f78c1d920c4d_9 : Rule :=
  ⟨"成立或撤销、合并工会组织", "成立或撤销、合并工会组织", "", "经会员（代表）大会通过，并报上一级工会批准", .duty⟩
theorem rule_f78c1d920c4d_9 (e : Evidence) :
    review check_f78c1d920c4d_9 e = outcome check_f78c1d920c4d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f78c1d920c4d_9.context = .yes ∧ e.party check_f78c1d920c4d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f78c1d920c4d_9.action = .yes ∧ qualification check_f78c1d920c4d_9 e = .yes :=
  review_iff check_f78c1d920c4d_9 e
example : tests check_f78c1d920c4d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十三条（节选）　工会主席、副主席不得由本企业、事业单位的法定代表人和分管劳动、工资、人事工作的其他负责人兼任。
适用语境与禁止行为
-/
def check_f78c1d920c4d_13 : Rule :=
  ⟨"工会主席、副主席", "工会主席、副主席", "", "由本企业、事业单位的法定代表人和分管劳动、工资、人事工作的其他负责人兼任", .ban⟩
theorem rule_f78c1d920c4d_13 (e : Evidence) :
    review check_f78c1d920c4d_13 e = outcome check_f78c1d920c4d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f78c1d920c4d_13.context = .yes ∧ e.party check_f78c1d920c4d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f78c1d920c4d_13.action = .yes ∧ qualification check_f78c1d920c4d_13 e = .yes :=
  review_iff check_f78c1d920c4d_13 e
example : tests check_f78c1d920c4d_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第五条（节选）　归侨、侨眷依法享有的公民权利，任何组织或者个人不得侵犯。
适用语境与禁止行为
-/
def check_cd8a871ed4fa_5 : Rule :=
  ⟨"归侨、侨眷依法享有的公民权利", "任何组织或者个人", "", "侵犯", .ban⟩
theorem rule_cd8a871ed4fa_5 (e : Evidence) :
    review check_cd8a871ed4fa_5 e = outcome check_cd8a871ed4fa_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8a871ed4fa_5.context = .yes ∧ e.party check_cd8a871ed4fa_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8a871ed4fa_5.action = .yes ∧ qualification check_cd8a871ed4fa_5 e = .yes :=
  review_iff check_cd8a871ed4fa_5 e
example : tests check_cd8a871ed4fa_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第八条（节选）　自治区人民代表大会和归侨、侨眷人数较多的州、市、县（区）、乡（镇）人民代表大会中，应当有适当名额的归侨、侨眷代表。
适用语境与履行义务
-/
def check_cd8a871ed4fa_8 : Rule :=
  ⟨"自治区人民代表大会和归侨、侨眷人数较多的州、市、县（区）、乡（镇）人民代表大会中", "自治区人民代表大会和归侨、侨眷人数较多的州、市、县（区）、乡（镇）人民代表大会中", "", "有适当名额的归侨、侨眷代表", .duty⟩
theorem rule_cd8a871ed4fa_8 (e : Evidence) :
    review check_cd8a871ed4fa_8 e = outcome check_cd8a871ed4fa_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8a871ed4fa_8.context = .yes ∧ e.party check_cd8a871ed4fa_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8a871ed4fa_8.action = .yes ∧ qualification check_cd8a871ed4fa_8 e = .yes :=
  review_iff check_cd8a871ed4fa_8 e
example : tests check_cd8a871ed4fa_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十条（节选）　归侨、侨眷境外亲友捐赠的物资用于国内公益事业的，各级人民政府负责侨务工作的机构应当协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助，并可参与对捐赠财产使用与管理的监督。
适用语境与履行义务
-/
def check_cd8a871ed4fa_10 : Rule :=
  ⟨"归侨、侨眷境外亲友捐赠的物资用于国内公益事业的", "各级人民政府负责侨务工作的机构", "", "协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助，并可参与对捐赠财产使用与管理的监督", .duty⟩
theorem rule_cd8a871ed4fa_10 (e : Evidence) :
    review check_cd8a871ed4fa_10 e = outcome check_cd8a871ed4fa_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8a871ed4fa_10.context = .yes ∧ e.party check_cd8a871ed4fa_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8a871ed4fa_10.action = .yes ∧ qualification check_cd8a871ed4fa_10 e = .yes :=
  review_iff check_cd8a871ed4fa_10 e
example : tests check_cd8a871ed4fa_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第二十二条（节选）　对在保护归侨、侨眷合法权益方面做出显著成绩的单位和个人，各级人民政府及其有关部门、单位应当给予表彰或奖励。
适用语境与履行义务
-/
def check_cd8a871ed4fa_22 : Rule :=
  ⟨"对在保护归侨、侨眷合法权益方面做出显著成绩的单位和个人", "各级人民政府及其有关部门、单位", "", "给予表彰或奖励", .duty⟩
theorem rule_cd8a871ed4fa_22 (e : Evidence) :
    review check_cd8a871ed4fa_22 e = outcome check_cd8a871ed4fa_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8a871ed4fa_22.context = .yes ∧ e.party check_cd8a871ed4fa_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8a871ed4fa_22.action = .yes ∧ qualification check_cd8a871ed4fa_22 e = .yes :=
  review_iff check_cd8a871ed4fa_22 e
example : tests check_cd8a871ed4fa_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第二十四条（节选）　归侨、侨眷在其合法权益受到侵犯时，有权要求有关行政主管部门依法处理或者依法向人民法院提起诉讼。
适用语境与行使权利
-/
def check_cd8a871ed4fa_24 : Rule :=
  ⟨"归侨、侨眷在其合法权益受到侵犯时", "归侨、侨眷在其合法权益受到侵犯时", "", "要求有关行政主管部门依法处理或者依法向人民法院提起诉讼", .right⟩
theorem rule_cd8a871ed4fa_24 (e : Evidence) :
    review check_cd8a871ed4fa_24 e = outcome check_cd8a871ed4fa_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8a871ed4fa_24.context = .yes ∧ e.party check_cd8a871ed4fa_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8a871ed4fa_24.action = .yes ∧ qualification check_cd8a871ed4fa_24 e = .yes :=
  review_iff check_cd8a871ed4fa_24 e
example : tests check_cd8a871ed4fa_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第四条（节选）　教师应当忠诚于人民的教育事业，履行法律规定的义务，遵守职业道德，自觉维护祖国统一和民族团结，反对民族分裂主义和非法宗教活动。
适用语境与履行义务
-/
def check_9ed8dc006024_4 : Rule :=
  ⟨"教师", "教师", "", "忠诚于人民的教育事业，履行法律规定的义务，遵守职业道德，自觉维护祖国统一和民族团结，反对民族分裂主义和非法宗教活动", .duty⟩
theorem rule_9ed8dc006024_4 (e : Evidence) :
    review check_9ed8dc006024_4 e = outcome check_9ed8dc006024_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ed8dc006024_4.context = .yes ∧ e.party check_9ed8dc006024_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ed8dc006024_4.action = .yes ∧ qualification check_9ed8dc006024_4 e = .yes :=
  review_iff check_9ed8dc006024_4 e
example : tests check_9ed8dc006024_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第六条（节选）　各级文物行政部门和文化、教育、科技、新闻出版、广播电视等部门，应当做好文物保护的宣传教育工作，增强各族群众的文物保护意识。
适用语境与履行义务
-/
def check_65f87b0c8753_6 : Rule :=
  ⟨"各级文物行政部门和文化、教育、科技、新闻出版、广播电视等部门", "各级文物行政部门和文化、教育、科技、新闻出版、广播电视等部门", "", "做好文物保护的宣传教育工作，增强各族群众的文物保护意识", .duty⟩
theorem rule_65f87b0c8753_6 (e : Evidence) :
    review check_65f87b0c8753_6 e = outcome check_65f87b0c8753_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f87b0c8753_6.context = .yes ∧ e.party check_65f87b0c8753_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f87b0c8753_6.action = .yes ∧ qualification check_65f87b0c8753_6 e = .yes :=
  review_iff check_65f87b0c8753_6 e
example : tests check_65f87b0c8753_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十六条（节选）　不可移动文物尚未设置专门管理机构的，所在地县级人民政府或者其文物行政部门可以根据实际情况，组织建立群众性保护组织或者聘请文物监护员，进行巡查、看护，并对文物监护员给予适当补助。
适用语境与选择办理
-/
def check_65f87b0c8753_16 : Rule :=
  ⟨"不可移动文物尚未设置专门管理机构的", "所在地县级人民政府或者其文物行政部门", "", "根据实际情况，组织建立群众性保护组织或者聘请文物监护员，进行巡查、看护，并对文物监护员给予适当补助", .choice⟩
theorem rule_65f87b0c8753_16 (e : Evidence) :
    review check_65f87b0c8753_16 e = outcome check_65f87b0c8753_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f87b0c8753_16.context = .yes ∧ e.party check_65f87b0c8753_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f87b0c8753_16.action = .yes ∧ qualification check_65f87b0c8753_16 e = .yes :=
  review_iff check_65f87b0c8753_16 e
example : tests check_65f87b0c8753_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十九条（节选）　未开放的文物保护单位，禁止参观、旅游、探险。
适用语境与禁止行为
-/
def check_65f87b0c8753_19 : Rule :=
  ⟨"未开放的文物保护单位", "未开放的文物保护单位", "", "参观、旅游、探险", .ban⟩
theorem rule_65f87b0c8753_19 (e : Evidence) :
    review check_65f87b0c8753_19 e = outcome check_65f87b0c8753_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f87b0c8753_19.context = .yes ∧ e.party check_65f87b0c8753_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f87b0c8753_19.action = .yes ∧ qualification check_65f87b0c8753_19 e = .yes :=
  review_iff check_65f87b0c8753_19 e
example : tests check_65f87b0c8753_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十条（节选）　国有不可移动文物不得租赁、转让、抵押。
适用语境与禁止行为
-/
def check_65f87b0c8753_20 : Rule :=
  ⟨"国有不可移动文物", "国有不可移动文物", "", "租赁、转让、抵押", .ban⟩
theorem rule_65f87b0c8753_20 (e : Evidence) :
    review check_65f87b0c8753_20 e = outcome check_65f87b0c8753_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f87b0c8753_20.context = .yes ∧ e.party check_65f87b0c8753_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f87b0c8753_20.action = .yes ∧ qualification check_65f87b0c8753_20 e = .yes :=
  review_iff check_65f87b0c8753_20 e
example : tests check_65f87b0c8753_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第三十三条（节选）　销售标识不得伪造、涂改、毁损、挪用或者更换。
适用语境与禁止行为
-/
def check_65f87b0c8753_33 : Rule :=
  ⟨"销售标识", "销售标识", "", "伪造、涂改、毁损、挪用或者更换", .ban⟩
theorem rule_65f87b0c8753_33 (e : Evidence) :
    review check_65f87b0c8753_33 e = outcome check_65f87b0c8753_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f87b0c8753_33.context = .yes ∧ e.party check_65f87b0c8753_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f87b0c8753_33.action = .yes ∧ qualification check_65f87b0c8753_33 e = .yes :=
  review_iff check_65f87b0c8753_33 e
example : tests check_65f87b0c8753_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第五条（节选）　村民委员会成员可以兼任下属委员会成员。
适用语境与选择办理
-/
def check_e86281f5d44d_5 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会成员", .choice⟩
theorem rule_e86281f5d44d_5 (e : Evidence) :
    review check_e86281f5d44d_5 e = outcome check_e86281f5d44d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e86281f5d44d_5.context = .yes ∧ e.party check_e86281f5d44d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e86281f5d44d_5.action = .yes ∧ qualification check_e86281f5d44d_5 e = .yes :=
  review_iff check_e86281f5d44d_5 e
example : tests check_e86281f5d44d_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十六条（节选）　村民小组会议讨论的事项、作出的决定及实施情况应当及时向村民公示。
限定方式与履行义务
-/
def check_e86281f5d44d_16 : Rule :=
  ⟨"村民小组会议讨论的事项、作出的决定及实施情况", "村民小组会议讨论的事项、作出的决定及实施情况", "及时", "向村民公示", .duty⟩
theorem rule_e86281f5d44d_16 (e : Evidence) :
    review check_e86281f5d44d_16 e = outcome check_e86281f5d44d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e86281f5d44d_16.context = .yes ∧ e.party check_e86281f5d44d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e86281f5d44d_16.action = .yes ∧ qualification check_e86281f5d44d_16 e = .yes :=
  review_iff check_e86281f5d44d_16 e
example : tests check_e86281f5d44d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十八条（节选）　村民会议、村民代表会议或者村民小组会议讨论决定的事项应当形成会议记录。
适用语境与履行义务
-/
def check_e86281f5d44d_18 : Rule :=
  ⟨"村民会议、村民代表会议或者村民小组会议讨论决定的事项", "村民会议、村民代表会议或者村民小组会议讨论决定的事项", "", "形成会议记录", .duty⟩
theorem rule_e86281f5d44d_18 (e : Evidence) :
    review check_e86281f5d44d_18 e = outcome check_e86281f5d44d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e86281f5d44d_18.context = .yes ∧ e.party check_e86281f5d44d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e86281f5d44d_18.action = .yes ∧ qualification check_e86281f5d44d_18 e = .yes :=
  review_iff check_e86281f5d44d_18 e
example : tests check_e86281f5d44d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十八条（节选）　国家档案馆应当建立完善档案利用制度和档案信息共享联动机制，推进线上线下融合，拓展异地跨馆档案利用，提供便捷、优质、高效服务。
适用语境与履行义务
-/
def check_0a95932082e7_28 : Rule :=
  ⟨"国家档案馆", "国家档案馆", "", "建立完善档案利用制度和档案信息共享联动机制，推进线上线下融合，拓展异地跨馆档案利用，提供便捷、优质、高效服务", .duty⟩
theorem rule_0a95932082e7_28 (e : Evidence) :
    review check_0a95932082e7_28 e = outcome check_0a95932082e7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a95932082e7_28.context = .yes ∧ e.party check_0a95932082e7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a95932082e7_28.action = .yes ∧ qualification check_0a95932082e7_28 e = .yes :=
  review_iff check_0a95932082e7_28 e
example : tests check_0a95932082e7_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十三条（节选）　对符合要求的档案数字化副本，档案馆不得拒绝接收。
适用语境与禁止行为
-/
def check_0a95932082e7_33 : Rule :=
  ⟨"对符合要求的档案数字化副本", "档案馆", "", "拒绝接收", .ban⟩
theorem rule_0a95932082e7_33 (e : Evidence) :
    review check_0a95932082e7_33 e = outcome check_0a95932082e7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a95932082e7_33.context = .yes ∧ e.party check_0a95932082e7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a95932082e7_33.action = .yes ∧ qualification check_0a95932082e7_33 e = .yes :=
  review_iff check_0a95932082e7_33 e
example : tests check_0a95932082e7_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二条（节选）　在自治区行政区域内从事水土保持活动，应当遵守本办法。
适用语境与履行义务
-/
def check_8e3612cdba1d_2 : Rule :=
  ⟨"在自治区行政区域内从事水土保持活动", "在自治区行政区域内从事水土保持活动", "", "遵守本办法", .duty⟩
theorem rule_8e3612cdba1d_2 (e : Evidence) :
    review check_8e3612cdba1d_2 e = outcome check_8e3612cdba1d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e3612cdba1d_2.context = .yes ∧ e.party check_8e3612cdba1d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e3612cdba1d_2.action = .yes ∧ qualification check_8e3612cdba1d_2 e = .yes :=
  review_iff check_8e3612cdba1d_2 e
example : tests check_8e3612cdba1d_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十三条（节选）　有关基础设施建设、矿产资源开发、城镇建设、工业园区建设、公共服务设施建设、农牧业生产及旅游开发等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中设立水土保持专门章节，提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
适用语境与履行义务
-/
def check_8e3612cdba1d_13 : Rule :=
  ⟨"有关基础设施建设、矿产资源开发、城镇建设、工业园区建设、公共服务设施建设、农牧业生产及旅游开发等方面的规划，在实施过程中可能造成水土流失的", "规划的组织编制机关", "", "在规划中设立水土保持专门章节，提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见", .duty⟩
theorem rule_8e3612cdba1d_13 (e : Evidence) :
    review check_8e3612cdba1d_13 e = outcome check_8e3612cdba1d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e3612cdba1d_13.context = .yes ∧ e.party check_8e3612cdba1d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e3612cdba1d_13.action = .yes ∧ qualification check_8e3612cdba1d_13 e = .yes :=
  review_iff check_8e3612cdba1d_13 e
example : tests check_8e3612cdba1d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十五条（节选）　县级以上人民政府水行政主管部门应当建立健全水土保持监测网络体系，科学设置水土保持监测站点，开展水土流失动态监测，每年发布水土保持公告。
适用语境与履行义务
-/
def check_8e3612cdba1d_15 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "县级以上人民政府水行政主管部门", "", "建立健全水土保持监测网络体系，科学设置水土保持监测站点，开展水土流失动态监测，每年发布水土保持公告", .duty⟩
theorem rule_8e3612cdba1d_15 (e : Evidence) :
    review check_8e3612cdba1d_15 e = outcome check_8e3612cdba1d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e3612cdba1d_15.context = .yes ∧ e.party check_8e3612cdba1d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e3612cdba1d_15.action = .yes ∧ qualification check_8e3612cdba1d_15 e = .yes :=
  review_iff check_8e3612cdba1d_15 e
example : tests check_8e3612cdba1d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十三条（节选）　分期建设、分期投产使用的生产建设项目，其水土保持设施应当分期进行验收。
适用语境与履行义务
-/
def check_8e3612cdba1d_23 : Rule :=
  ⟨"分期建设、分期投产使用的生产建设项目", "其水土保持设施", "", "分期进行验收", .duty⟩
theorem rule_8e3612cdba1d_23 (e : Evidence) :
    review check_8e3612cdba1d_23 e = outcome check_8e3612cdba1d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e3612cdba1d_23.context = .yes ∧ e.party check_8e3612cdba1d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e3612cdba1d_23.action = .yes ∧ qualification check_8e3612cdba1d_23 e = .yes :=
  review_iff check_8e3612cdba1d_23 e
example : tests check_8e3612cdba1d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十四条（节选）　生产建设单位应当定期向项目所在地的水行政主管部门报送监测情况。
限定方式与履行义务
-/
def check_8e3612cdba1d_24 : Rule :=
  ⟨"生产建设单位", "生产建设单位", "定期", "向项目所在地的水行政主管部门报送监测情况", .duty⟩
theorem rule_8e3612cdba1d_24 (e : Evidence) :
    review check_8e3612cdba1d_24 e = outcome check_8e3612cdba1d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e3612cdba1d_24.context = .yes ∧ e.party check_8e3612cdba1d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e3612cdba1d_24.action = .yes ∧ qualification check_8e3612cdba1d_24 e = .yes :=
  review_iff check_8e3612cdba1d_24 e
example : tests check_8e3612cdba1d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十条（节选）　编制水资源规划，开发利用水资源，应当根据流域或区域生态环境状况和生态用水需求，确定生态用水比例，维持河流的合理流量和湖泊、地下水的合理水位，保护生态环境。
适用语境与履行义务
-/
def check_c4b4ccb13a8e_10 : Rule :=
  ⟨"编制水资源规划，开发利用水资源", "编制水资源规划，开发利用水资源", "", "根据流域或区域生态环境状况和生态用水需求，确定生态用水比例，维持河流的合理流量和湖泊、地下水的合理水位，保护生态环境", .duty⟩
theorem rule_c4b4ccb13a8e_10 (e : Evidence) :
    review check_c4b4ccb13a8e_10 e = outcome check_c4b4ccb13a8e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4b4ccb13a8e_10.context = .yes ∧ e.party check_c4b4ccb13a8e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4b4ccb13a8e_10.action = .yes ∧ qualification check_c4b4ccb13a8e_10 e = .yes :=
  review_iff check_c4b4ccb13a8e_10 e
example : tests check_c4b4ccb13a8e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十一条（节选）　未经审查或者经审查不符合水资源规划的建设项目，有关部门不得批准。
适用语境与禁止行为
-/
def check_c4b4ccb13a8e_11 : Rule :=
  ⟨"未经审查或者经审查不符合水资源规划的建设项目", "有关部门", "", "批准", .ban⟩
theorem rule_c4b4ccb13a8e_11 (e : Evidence) :
    review check_c4b4ccb13a8e_11 e = outcome check_c4b4ccb13a8e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4b4ccb13a8e_11.context = .yes ∧ e.party check_c4b4ccb13a8e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4b4ccb13a8e_11.action = .yes ∧ qualification check_c4b4ccb13a8e_11 e = .yes :=
  review_iff check_c4b4ccb13a8e_11 e
example : tests check_c4b4ccb13a8e_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十七条（节选）　有管辖权的水行政主管部门或者流域管理机构应当进行监测和监督。
适用语境与履行义务
-/
def check_c4b4ccb13a8e_17 : Rule :=
  ⟨"有管辖权的水行政主管部门或者流域管理机构", "有管辖权的水行政主管部门或者流域管理机构", "", "进行监测和监督", .duty⟩
theorem rule_c4b4ccb13a8e_17 (e : Evidence) :
    review check_c4b4ccb13a8e_17 e = outcome check_c4b4ccb13a8e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4b4ccb13a8e_17.context = .yes ∧ e.party check_c4b4ccb13a8e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4b4ccb13a8e_17.action = .yes ∧ qualification check_c4b4ccb13a8e_17 e = .yes :=
  review_iff check_c4b4ccb13a8e_17 e
example : tests check_c4b4ccb13a8e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十条（节选）　利用河流、湖泊等水域从事旅游开发和养殖等经营活动，应当在有管辖权的水行政主管部门或者流域管理机构规定的区域内进行，并采取措施对废水、固体废弃物等污染物进行处理，达到水功能区划和水资源保护的要求，防止对水体的污染。
适用语境与履行义务
-/
def check_c4b4ccb13a8e_20 : Rule :=
  ⟨"利用河流、湖泊等水域从事旅游开发和养殖等经营活动", "利用河流、湖泊等水域从事旅游开发和养殖等经营活动", "", "在有管辖权的水行政主管部门或者流域管理机构规定的区域内进行，并采取措施对废水、固体废弃物等污染物进行处理，达到水功能区划和水资源保护的要求，防止对水体的污染", .duty⟩
theorem rule_c4b4ccb13a8e_20 (e : Evidence) :
    review check_c4b4ccb13a8e_20 e = outcome check_c4b4ccb13a8e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4b4ccb13a8e_20.context = .yes ∧ e.party check_c4b4ccb13a8e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4b4ccb13a8e_20.action = .yes ∧ qualification check_c4b4ccb13a8e_20 e = .yes :=
  review_iff check_c4b4ccb13a8e_20 e
example : tests check_c4b4ccb13a8e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
