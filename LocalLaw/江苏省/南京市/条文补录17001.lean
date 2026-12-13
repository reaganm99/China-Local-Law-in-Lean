import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第十六条（节选）　提供疾病预防控制和健康教育、妇幼保健、精神卫生、院前急救等公共卫生服务的机构，应当合理配置中医药专业技术人员，采用中医药理论和技术方法开展公共卫生服务。
同一主体整组行为的履行义务
-/
def check_afaf7c9fd468_16 : Rule :=
  ⟨"本条适用范围与共同条件", "提供疾病预防控制和健康教育、妇幼保健、精神卫生、院前急救等公共卫生服务的机构", "", "合理配置中医药专业技术人员，采用中医药理论和技术方法开展公共卫生服务", .duty⟩
theorem rule_afaf7c9fd468_16 (e : Evidence) :
    review check_afaf7c9fd468_16 e = outcome check_afaf7c9fd468_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_afaf7c9fd468_16.context = .yes ∧ e.party check_afaf7c9fd468_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afaf7c9fd468_16.action = .yes ∧ qualification check_afaf7c9fd468_16 e = .yes :=
  review_iff check_afaf7c9fd468_16 e
example : tests check_afaf7c9fd468_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第四条（节选）　工商行政管理、商贸、公安、园林、财政等部门应当按照各自的职责，协助兽医主管部门做好动物强制免疫工作。
同一主体整组行为的履行义务
-/
def check_7d869faea8dd_4 : Rule :=
  ⟨"本条适用范围与共同条件", "工商行政管理、商贸、公安、园林、财政等部门", "", "按照各自的职责，协助兽医主管部门做好动物强制免疫工作", .duty⟩
theorem rule_7d869faea8dd_4 (e : Evidence) :
    review check_7d869faea8dd_4 e = outcome check_7d869faea8dd_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d869faea8dd_4.context = .yes ∧ e.party check_7d869faea8dd_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d869faea8dd_4.action = .yes ∧ qualification check_7d869faea8dd_4 e = .yes :=
  review_iff check_7d869faea8dd_4 e
example : tests check_7d869faea8dd_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第三十条（节选）　市、区人民政府应当根据保护饮用水水源地的实际需要，对与饮用水水源地保护区相邻的公路或者航道采取必要的防护措施，防止运输危险化学物品的车辆和船舶发生事故污染饮用水水源地。
同一主体整组行为的履行义务
-/
def check_ef787242ea2c_30 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府", "", "根据保护饮用水水源地的实际需要，对与饮用水水源地保护区相邻的公路或者航道采取必要的防护措施，防止运输危险化学物品的车辆和船舶发生事故污染饮用水水源地", .duty⟩
theorem rule_ef787242ea2c_30 (e : Evidence) :
    review check_ef787242ea2c_30 e = outcome check_ef787242ea2c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef787242ea2c_30.context = .yes ∧ e.party check_ef787242ea2c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef787242ea2c_30.action = .yes ∧ qualification check_ef787242ea2c_30 e = .yes :=
  review_iff check_ef787242ea2c_30 e
example : tests check_ef787242ea2c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第四十五条（节选）　市、区人民政府和江北新区管理机构应当制定应对自然灾害、恶劣气象、重大交通安全事故，以及其他突发事件的道路交通安全应急救援预案，并组织演练。
同一主体整组行为的履行义务
-/
def check_e3b6f3942ad4_45 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府和江北新区管理机构", "", "制定应对自然灾害、恶劣气象、重大交通安全事故，以及其他突发事件的道路交通安全应急救援预案，并组织演练", .duty⟩
theorem rule_e3b6f3942ad4_45 (e : Evidence) :
    review check_e3b6f3942ad4_45 e = outcome check_e3b6f3942ad4_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3b6f3942ad4_45.context = .yes ∧ e.party check_e3b6f3942ad4_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3b6f3942ad4_45.action = .yes ∧ qualification check_e3b6f3942ad4_45 e = .yes :=
  review_iff check_e3b6f3942ad4_45 e
example : tests check_e3b6f3942ad4_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十二条（节选）　长江江豚、长吻鮠和铜鱼的生存安全受到威胁的，市、沿江各区人民政府和江北新区管理机构及其有关部门应当按照规定职责及时开展应急救护，并根据物种特性和受威胁程度，落实就地保护、迁地保护或者种质资源保护等措施。
同一主体整组行为的履行义务
-/
def check_44474dc3f795_32 : Rule :=
  ⟨"长江江豚、长吻鮠和铜鱼的生存安全受到威胁的", "市、沿江各区人民政府和江北新区管理机构及其有关部门", "", "按照规定职责及时开展应急救护，并根据物种特性和受威胁程度，落实就地保护、迁地保护或者种质资源保护等措施", .duty⟩
theorem rule_44474dc3f795_32 (e : Evidence) :
    review check_44474dc3f795_32 e = outcome check_44474dc3f795_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_44474dc3f795_32.context = .yes ∧ e.party check_44474dc3f795_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44474dc3f795_32.action = .yes ∧ qualification check_44474dc3f795_32 e = .yes :=
  review_iff check_44474dc3f795_32 e
example : tests check_44474dc3f795_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
