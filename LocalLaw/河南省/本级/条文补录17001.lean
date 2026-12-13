import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三十六条（节选）　卫生健康、生态环境、环境卫生、交通运输等部门应当协同配合，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_044d9136fc0b_36 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、环境卫生、交通运输等部门", "", "协同配合，依法履行应急处置职责", .duty⟩
theorem rule_044d9136fc0b_36 (e : Evidence) :
    review check_044d9136fc0b_36 e = outcome check_044d9136fc0b_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_044d9136fc0b_36.context = .yes ∧ e.party check_044d9136fc0b_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_044d9136fc0b_36.action = .yes ∧ qualification check_044d9136fc0b_36 e = .yes :=
  review_iff check_044d9136fc0b_36 e
example : tests check_044d9136fc0b_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第三条（节选）　公民、法人或者其他组织应当支持、协助国家安全机关开展国家安全技术保卫工作。
同一主体整组行为的履行义务
-/
def check_5dacc0773899_3 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人或者其他组织", "", "支持、协助国家安全机关开展国家安全技术保卫工作", .duty⟩
theorem rule_5dacc0773899_3 (e : Evidence) :
    review check_5dacc0773899_3 e = outcome check_5dacc0773899_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dacc0773899_3.context = .yes ∧ e.party check_5dacc0773899_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dacc0773899_3.action = .yes ∧ qualification check_5dacc0773899_3 e = .yes :=
  review_iff check_5dacc0773899_3 e
example : tests check_5dacc0773899_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第二十三条（节选）　从事加油站经营、油品贮存、油品运输等活动的单位和个人，从事车船修理、保养、清洗等活动的单位和个人，以及其他从事化学品贮存经营活动的单位和个人，应当采取相应措施，防止油品、溶剂等化学品挥发、遗撒、泄漏造成土壤污染。
同一主体整组行为的履行义务
-/
def check_e299141fd178_23 : Rule :=
  ⟨"从事加油站经营、油品贮存、油品运输等活动的单位和个人，从事车船修理、保养、清洗等活动的单位和个人", "以及其他从事化学品贮存经营活动的单位和个人", "", "采取相应措施，防止油品、溶剂等化学品挥发、遗撒、泄漏造成土壤污染", .duty⟩
theorem rule_e299141fd178_23 (e : Evidence) :
    review check_e299141fd178_23 e = outcome check_e299141fd178_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e299141fd178_23.context = .yes ∧ e.party check_e299141fd178_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e299141fd178_23.action = .yes ∧ qualification check_e299141fd178_23 e = .yes :=
  review_iff check_e299141fd178_23 e
example : tests check_e299141fd178_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第五十条（节选）　矿山、金属冶炼、建筑施工、城市轨道交通运营单位，人员密集场所和危险物品的生产、经营、储存、废弃处置以及使用危险物品的数量构成重大危险源的单位应当建立应急救援组织，配备应急救援人员；
同一主体整组行为的履行义务
-/
def check_7112b0c8b543_50 : Rule :=
  ⟨"矿山、金属冶炼、建筑施工、城市轨道交通运营单位", "人员密集场所和危险物品的生产、经营、储存、废弃处置以及使用危险物品的数量构成重大危险源的单位", "", "建立应急救援组织，配备应急救援人员", .duty⟩
theorem rule_7112b0c8b543_50 (e : Evidence) :
    review check_7112b0c8b543_50 e = outcome check_7112b0c8b543_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_50.context = .yes ∧ e.party check_7112b0c8b543_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_50.action = .yes ∧ qualification check_7112b0c8b543_50 e = .yes :=
  review_iff check_7112b0c8b543_50 e
example : tests check_7112b0c8b543_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第三十四条（节选）　未成年人的父母或者其他监护人应当提高自身网络素养，规范自身使用网络的行为，引导、教育、监督未成年人科学、文明、安全、合理使用网络。
同一主体整组行为的履行义务
-/
def check_fdb00678f43a_34 : Rule :=
  ⟨"本条适用范围与共同条件", "未成年人的父母或者其他监护人", "", "提高自身网络素养，规范自身使用网络的行为，引导、教育、监督未成年人科学、文明、安全、合理使用网络", .duty⟩
theorem rule_fdb00678f43a_34 (e : Evidence) :
    review check_fdb00678f43a_34 e = outcome check_fdb00678f43a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_34.context = .yes ∧ e.party check_fdb00678f43a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_34.action = .yes ∧ qualification check_fdb00678f43a_34 e = .yes :=
  review_iff check_fdb00678f43a_34 e
example : tests check_fdb00678f43a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第十六条（节选）　县级以上人民政府应当加强血站建设，配备与血站履行工作职责相适应的人员、设施和设备，加强经费保障，保证采供血工作正常运行。
同一主体整组行为的履行义务
-/
def check_0b11df94ac09_16 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强血站建设，配备与血站履行工作职责相适应的人员、设施和设备，加强经费保障，保证采供血工作正常运行", .duty⟩
theorem rule_0b11df94ac09_16 (e : Evidence) :
    review check_0b11df94ac09_16 e = outcome check_0b11df94ac09_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b11df94ac09_16.context = .yes ∧ e.party check_0b11df94ac09_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b11df94ac09_16.action = .yes ∧ qualification check_0b11df94ac09_16 e = .yes :=
  review_iff check_0b11df94ac09_16 e
example : tests check_0b11df94ac09_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十条（节选）　生产、销售、存储、运输、使用上述物品的单位应当依法严格管理，防止丢失、被盗和流散。
同一主体整组行为的履行义务
-/
def check_e3c15382db1c_10 : Rule :=
  ⟨"本条适用范围与共同条件", "生产、销售、存储、运输、使用上述物品的单位", "", "依法严格管理，防止丢失、被盗和流散", .duty⟩
theorem rule_e3c15382db1c_10 (e : Evidence) :
    review check_e3c15382db1c_10 e = outcome check_e3c15382db1c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3c15382db1c_10.context = .yes ∧ e.party check_e3c15382db1c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3c15382db1c_10.action = .yes ∧ qualification check_e3c15382db1c_10 e = .yes :=
  review_iff check_e3c15382db1c_10 e
example : tests check_e3c15382db1c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第十三条（节选）　工会、共产主义青年团、妇女联合会等人民团体应当结合各自工作的特点，组织开展禁毒宣传教育活动。
同一主体整组行为的履行义务
-/
def check_cfdbd5f9f651_13 : Rule :=
  ⟨"本条适用范围与共同条件", "工会、共产主义青年团、妇女联合会等人民团体", "", "结合各自工作的特点，组织开展禁毒宣传教育活动", .duty⟩
theorem rule_cfdbd5f9f651_13 (e : Evidence) :
    review check_cfdbd5f9f651_13 e = outcome check_cfdbd5f9f651_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdbd5f9f651_13.context = .yes ∧ e.party check_cfdbd5f9f651_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdbd5f9f651_13.action = .yes ∧ qualification check_cfdbd5f9f651_13 e = .yes :=
  review_iff check_cfdbd5f9f651_13 e
example : tests check_cfdbd5f9f651_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十五条（节选）　互联网服务提供者以及网络空间创建者、管理者，应当采取有效措施，防止他人利用互联网、网络空间进行涉毒违法活动或者传播涉毒违法有害信息；
同一主体整组行为的履行义务
-/
def check_cfdbd5f9f651_25 : Rule :=
  ⟨"本条适用范围与共同条件", "互联网服务提供者以及网络空间创建者、管理者", "", "采取有效措施，防止他人利用互联网、网络空间进行涉毒违法活动或者传播涉毒违法有害信息", .duty⟩
theorem rule_cfdbd5f9f651_25 (e : Evidence) :
    review check_cfdbd5f9f651_25 e = outcome check_cfdbd5f9f651_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdbd5f9f651_25.context = .yes ∧ e.party check_cfdbd5f9f651_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdbd5f9f651_25.action = .yes ∧ qualification check_cfdbd5f9f651_25 e = .yes :=
  review_iff check_cfdbd5f9f651_25 e
example : tests check_cfdbd5f9f651_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第三十二条（节选）　有条件的设区的市人民政府应当设立专门收治病残强制隔离戒毒人员的场所。
同一主体整组行为的履行义务
-/
def check_cfdbd5f9f651_32 : Rule :=
  ⟨"本条适用范围与共同条件", "有条件的设区的市人民政府", "", "设立专门收治病残强制隔离戒毒人员的场所", .duty⟩
theorem rule_cfdbd5f9f651_32 (e : Evidence) :
    review check_cfdbd5f9f651_32 e = outcome check_cfdbd5f9f651_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdbd5f9f651_32.context = .yes ∧ e.party check_cfdbd5f9f651_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdbd5f9f651_32.action = .yes ∧ qualification check_cfdbd5f9f651_32 e = .yes :=
  review_iff check_cfdbd5f9f651_32 e
example : tests check_cfdbd5f9f651_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第三十四条（节选）　公安机关、司法行政部门应当建立强制隔离戒毒人员出所衔接机制。
同一主体整组行为的履行义务
-/
def check_cfdbd5f9f651_34 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门", "", "建立强制隔离戒毒人员出所衔接机制", .duty⟩
theorem rule_cfdbd5f9f651_34 (e : Evidence) :
    review check_cfdbd5f9f651_34 e = outcome check_cfdbd5f9f651_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdbd5f9f651_34.context = .yes ∧ e.party check_cfdbd5f9f651_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdbd5f9f651_34.action = .yes ∧ qualification check_cfdbd5f9f651_34 e = .yes :=
  review_iff check_cfdbd5f9f651_34 e
example : tests check_cfdbd5f9f651_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
