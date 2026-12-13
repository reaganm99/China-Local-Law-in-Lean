import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第二十三条（节选）　县（市、区）人民政府应当在常住人口较少、居住分散的行政村，采取设立中心卫生室、与相邻行政村联合设置村卫生室或者开展巡回医疗的方式，为村民提供便捷的医疗卫生服务。
明示主体的整句履行义务
-/
def check_1f56b77b9fd0_23 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "在常住人口较少、居住分散的行政村，采取设立中心卫生室、与相邻行政村联合设置村卫生室或者开展巡回医疗的方式，为村民提供便捷的医疗卫生服务", .duty⟩
theorem rule_1f56b77b9fd0_23 (e : Evidence) :
    review check_1f56b77b9fd0_23 e = outcome check_1f56b77b9fd0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f56b77b9fd0_23.context = .yes ∧ e.party check_1f56b77b9fd0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f56b77b9fd0_23.action = .yes ∧ qualification check_1f56b77b9fd0_23 e = .yes :=
  review_iff check_1f56b77b9fd0_23 e
example : tests check_1f56b77b9fd0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第二十五条（节选）　县级人民政府和有关部门、乡（镇）人民政府、街道办事处应当完善城乡社区养老服务，引导、支持养老服务企业和社会组织在城乡社区开办日间照料中心、老年餐桌等养老服务项目，为老年人提供餐饮服务、生活照料、文化娱乐、精神慰藉、医疗康复、交通接送等服务。
明示主体的整句履行义务
-/
def check_d192356ce639_25 : Rule :=
  ⟨"县级人民政府和有关部门、乡（镇）人民政府、街道办事处", "县级人民政府和有关部门、乡（镇）人民政府、街道办事处", "", "完善城乡社区养老服务，引导、支持养老服务企业和社会组织在城乡社区开办日间照料中心、老年餐桌等养老服务项目，为老年人提供餐饮服务、生活照料、文化娱乐、精神慰藉、医疗康复、交通接送等服务", .duty⟩
theorem rule_d192356ce639_25 (e : Evidence) :
    review check_d192356ce639_25 e = outcome check_d192356ce639_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d192356ce639_25.context = .yes ∧ e.party check_d192356ce639_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d192356ce639_25.action = .yes ∧ qualification check_d192356ce639_25 e = .yes :=
  review_iff check_d192356ce639_25 e
example : tests check_d192356ce639_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第八条（节选）　县级以上综合医院或者专门医疗机构应当协助残疾人联合会开展残疾评定工作。
明示主体的整句履行义务
-/
def check_1f7b732711b3_8 : Rule :=
  ⟨"县级以上综合医院或者专门医疗机构", "县级以上综合医院或者专门医疗机构", "", "协助残疾人联合会开展残疾评定工作", .duty⟩
theorem rule_1f7b732711b3_8 (e : Evidence) :
    review check_1f7b732711b3_8 e = outcome check_1f7b732711b3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f7b732711b3_8.context = .yes ∧ e.party check_1f7b732711b3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f7b732711b3_8.action = .yes ∧ qualification check_1f7b732711b3_8 e = .yes :=
  review_iff check_1f7b732711b3_8 e
example : tests check_1f7b732711b3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第二十五条（节选）　有关单位和个人应当配合人民政府实施应急处置措施，服从人民政府的指挥和安排。
明示主体的整句履行义务
-/
def check_19e7972f0834_25 : Rule :=
  ⟨"有关单位和个人", "有关单位和个人", "", "配合人民政府实施应急处置措施，服从人民政府的指挥和安排", .duty⟩
theorem rule_19e7972f0834_25 (e : Evidence) :
    review check_19e7972f0834_25 e = outcome check_19e7972f0834_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_19e7972f0834_25.context = .yes ∧ e.party check_19e7972f0834_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19e7972f0834_25.action = .yes ∧ qualification check_19e7972f0834_25 e = .yes :=
  review_iff check_19e7972f0834_25 e
example : tests check_19e7972f0834_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第六条（节选）　人民法院、人民检察院、公安机关应当在各自职责范围内保障当事人依法获得法律援助，为法律援助机构和法律援助人员开展工作提供便利和支持。
明示主体的整句履行义务
-/
def check_5b0efa5aada2_6 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "在各自职责范围内保障当事人依法获得法律援助，为法律援助机构和法律援助人员开展工作提供便利和支持", .duty⟩
theorem rule_5b0efa5aada2_6 (e : Evidence) :
    review check_5b0efa5aada2_6 e = outcome check_5b0efa5aada2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b0efa5aada2_6.context = .yes ∧ e.party check_5b0efa5aada2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b0efa5aada2_6.action = .yes ∧ qualification check_5b0efa5aada2_6 e = .yes :=
  review_iff check_5b0efa5aada2_6 e
example : tests check_5b0efa5aada2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第十五条（节选）　人民法院、人民检察院、公安机关应当依法为值班律师了解案件有关情况、阅卷、会见等提供便利。
明示主体的整句履行义务
-/
def check_5b0efa5aada2_15 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "依法为值班律师了解案件有关情况、阅卷、会见等提供便利", .duty⟩
theorem rule_5b0efa5aada2_15 (e : Evidence) :
    review check_5b0efa5aada2_15 e = outcome check_5b0efa5aada2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b0efa5aada2_15.context = .yes ∧ e.party check_5b0efa5aada2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b0efa5aada2_15.action = .yes ∧ qualification check_5b0efa5aada2_15 e = .yes :=
  review_iff check_5b0efa5aada2_15 e
example : tests check_5b0efa5aada2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第六条（节选）　开发区管理机构、风景名胜区管理机构应当做好管理区域内的消防安全工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。
明示主体的整句履行义务
-/
def check_926a84e4ae54_6 : Rule :=
  ⟨"开发区管理机构、风景名胜区管理机构", "开发区管理机构、风景名胜区管理机构", "", "做好管理区域内的消防安全工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责", .duty⟩
theorem rule_926a84e4ae54_6 (e : Evidence) :
    review check_926a84e4ae54_6 e = outcome check_926a84e4ae54_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_926a84e4ae54_6.context = .yes ∧ e.party check_926a84e4ae54_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_926a84e4ae54_6.action = .yes ∧ qualification check_926a84e4ae54_6 e = .yes :=
  review_iff check_926a84e4ae54_6 e
example : tests check_926a84e4ae54_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第八条（节选）　工会、共青团、妇联和红十字会等社会组织应当动员、组织社会力量开展应急服务，协助人民政府做好突发事件应对工作。
明示主体的整句履行义务
-/
def check_3b529a425401_8 : Rule :=
  ⟨"工会、共青团、妇联和红十字会等社会组织", "工会、共青团、妇联和红十字会等社会组织", "", "动员、组织社会力量开展应急服务，协助人民政府做好突发事件应对工作", .duty⟩
theorem rule_3b529a425401_8 (e : Evidence) :
    review check_3b529a425401_8 e = outcome check_3b529a425401_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b529a425401_8.context = .yes ∧ e.party check_3b529a425401_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b529a425401_8.action = .yes ∧ qualification check_3b529a425401_8 e = .yes :=
  review_iff check_3b529a425401_8 e
example : tests check_3b529a425401_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第二十一条（节选）　网信部门应当会同教育、公安、民政、文化和旅游、卫生健康、市场监督管理、新闻出版、电影、广播电视、通信管理等部门建立未成年人网络保护工作机制，依法加强对从事网络游戏、网络直播、网络音视频、网络社交、网络借贷等网络服务业态的监督管理，依法筛查和处置有害未成年人身心健康的网络内容。
明示主体的整句履行义务
-/
def check_e2e5ce352c7f_21 : Rule :=
  ⟨"网信部门", "网信部门", "", "会同教育、公安、民政、文化和旅游、卫生健康、市场监督管理、新闻出版、电影、广播电视、通信管理等部门建立未成年人网络保护工作机制，依法加强对从事网络游戏、网络直播、网络音视频、网络社交、网络借贷等网络服务业态的监督管理，依法筛查和处置有害未成年人身心健康的网络内容", .duty⟩
theorem rule_e2e5ce352c7f_21 (e : Evidence) :
    review check_e2e5ce352c7f_21 e = outcome check_e2e5ce352c7f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2e5ce352c7f_21.context = .yes ∧ e.party check_e2e5ce352c7f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2e5ce352c7f_21.action = .yes ∧ qualification check_e2e5ce352c7f_21 e = .yes :=
  review_iff check_e2e5ce352c7f_21 e
example : tests check_e2e5ce352c7f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第五十三条（节选）　省人民政府交通运输主管部门、省公安机关交通管理部门、高速公路经营者应当联合建立交通安全隐患排查、治理、验收、评估机制。
明示主体的整句履行义务
-/
def check_bc3d1024eb4a_53 : Rule :=
  ⟨"省人民政府交通运输主管部门、省公安机关交通管理部门、高速公路经营者", "省人民政府交通运输主管部门、省公安机关交通管理部门、高速公路经营者", "", "联合建立交通安全隐患排查、治理、验收、评估机制", .duty⟩
theorem rule_bc3d1024eb4a_53 (e : Evidence) :
    review check_bc3d1024eb4a_53 e = outcome check_bc3d1024eb4a_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3d1024eb4a_53.context = .yes ∧ e.party check_bc3d1024eb4a_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3d1024eb4a_53.action = .yes ∧ qualification check_bc3d1024eb4a_53 e = .yes :=
  review_iff check_bc3d1024eb4a_53 e
example : tests check_bc3d1024eb4a_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
