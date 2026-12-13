import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第四十一条（节选）　旅游、公安、生态环境、交通运输、应急管理、市场监督管理等部门应当按照各自职责加强监督检查，督促、指导旅游经营者加强对其从业人员的安全教育和培训，提供规范化、标准化服务，保障安全运营，提高旅游服务质量和水平。
明示主体的整句履行义务
-/
def check_3a54d505a63c_41 : Rule :=
  ⟨"旅游、公安、生态环境、交通运输、应急管理、市场监督管理等部门", "旅游、公安、生态环境、交通运输、应急管理、市场监督管理等部门", "", "按照各自职责加强监督检查，督促、指导旅游经营者加强对其从业人员的安全教育和培训，提供规范化、标准化服务，保障安全运营，提高旅游服务质量和水平", .duty⟩
theorem rule_3a54d505a63c_41 (e : Evidence) :
    review check_3a54d505a63c_41 e = outcome check_3a54d505a63c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a54d505a63c_41.context = .yes ∧ e.party check_3a54d505a63c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a54d505a63c_41.action = .yes ∧ qualification check_3a54d505a63c_41 e = .yes :=
  review_iff check_3a54d505a63c_41 e
example : tests check_3a54d505a63c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当根据经济社会发展情况和历史文化街区保护规划要求，采取小规模、渐进式、微改造等方式，组织建设和完善历史文化街区基础设施和公共服务设施，加强多种形式应急力量建设，提升历史文化街区防灾减灾救灾能力，改善居民生活环境。
明示主体的整句履行义务
-/
def check_341b2698eb44_24 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "根据经济社会发展情况和历史文化街区保护规划要求，采取小规模、渐进式、微改造等方式，组织建设和完善历史文化街区基础设施和公共服务设施，加强多种形式应急力量建设，提升历史文化街区防灾减灾救灾能力，改善居民生活环境", .duty⟩
theorem rule_341b2698eb44_24 (e : Evidence) :
    review check_341b2698eb44_24 e = outcome check_341b2698eb44_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_341b2698eb44_24.context = .yes ∧ e.party check_341b2698eb44_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_341b2698eb44_24.action = .yes ∧ qualification check_341b2698eb44_24 e = .yes :=
  review_iff check_341b2698eb44_24 e
example : tests check_341b2698eb44_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第八条（节选）　城乡容貌环境卫生行政主管部门和农业、教育、卫生、文化等部门以及商业场所、机场、车站、码头、旅游景点等公共场所的所有权人或者管理人应当加强城乡容貌和环境卫生的公益性宣传和教育，培养和增强公民维护城乡容貌和环境卫生的意识。
明示主体的整句履行义务
-/
def check_51533e75f860_8 : Rule :=
  ⟨"城乡容貌环境卫生行政主管部门和农业、教育、卫生、文化等部门以及商业场所、机场、车站、码头、旅游景点等公共场所的所有权人或者管理人", "城乡容貌环境卫生行政主管部门和农业、教育、卫生、文化等部门以及商业场所、机场、车站、码头、旅游景点等公共场所的所有权人或者管理人", "", "加强城乡容貌和环境卫生的公益性宣传和教育，培养和增强公民维护城乡容貌和环境卫生的意识", .duty⟩
theorem rule_51533e75f860_8 (e : Evidence) :
    review check_51533e75f860_8 e = outcome check_51533e75f860_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_51533e75f860_8.context = .yes ∧ e.party check_51533e75f860_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51533e75f860_8.action = .yes ∧ qualification check_51533e75f860_8 e = .yes :=
  review_iff check_51533e75f860_8 e
example : tests check_51533e75f860_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第二十一条（节选）　城市轨道交通建设、运营单位应当在保护区内城市轨道交通设施容易遭到破坏或者有较大危险因素的区域设置明显的边界标志或者安全警示标志。
明示主体的整句履行义务
-/
def check_809b243de5be_21 : Rule :=
  ⟨"城市轨道交通建设、运营单位", "城市轨道交通建设、运营单位", "", "在保护区内城市轨道交通设施容易遭到破坏或者有较大危险因素的区域设置明显的边界标志或者安全警示标志", .duty⟩
theorem rule_809b243de5be_21 (e : Evidence) :
    review check_809b243de5be_21 e = outcome check_809b243de5be_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_809b243de5be_21.context = .yes ∧ e.party check_809b243de5be_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_809b243de5be_21.action = .yes ∧ qualification check_809b243de5be_21 e = .yes :=
  review_iff check_809b243de5be_21 e
example : tests check_809b243de5be_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第六条（节选）　市、县（市、区）社会治安综治统筹部门应当常态化开展慰问、扶助和抚恤见义勇为人员及其家庭的活动，为见义勇为人员做好服务工作。
明示主体的整句履行义务
-/
def check_d3a0b07802f0_6 : Rule :=
  ⟨"市、县（市、区）社会治安综治统筹部门", "市、县（市、区）社会治安综治统筹部门", "", "常态化开展慰问、扶助和抚恤见义勇为人员及其家庭的活动，为见义勇为人员做好服务工作", .duty⟩
theorem rule_d3a0b07802f0_6 (e : Evidence) :
    review check_d3a0b07802f0_6 e = outcome check_d3a0b07802f0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3a0b07802f0_6.context = .yes ∧ e.party check_d3a0b07802f0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3a0b07802f0_6.action = .yes ∧ qualification check_d3a0b07802f0_6 e = .yes :=
  review_iff check_d3a0b07802f0_6 e
example : tests check_d3a0b07802f0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十四条（节选）　市、县（市、区）人民政府卫生健康、民政等部门应当探索建立医疗卫生机构与养老服务机构之间规范转换机制。
明示主体的整句履行义务
-/
def check_ee41caa27c41_14 : Rule :=
  ⟨"市、县（市、区）人民政府卫生健康、民政等部门", "市、县（市、区）人民政府卫生健康、民政等部门", "", "探索建立医疗卫生机构与养老服务机构之间规范转换机制", .duty⟩
theorem rule_ee41caa27c41_14 (e : Evidence) :
    review check_ee41caa27c41_14 e = outcome check_ee41caa27c41_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee41caa27c41_14.context = .yes ∧ e.party check_ee41caa27c41_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee41caa27c41_14.action = .yes ∧ qualification check_ee41caa27c41_14 e = .yes :=
  review_iff check_ee41caa27c41_14 e
example : tests check_ee41caa27c41_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二十三条（节选）　古镇保护范围内的单位和个人应当按照消防安全要求做好消防安全工作。
明示主体的整句履行义务
-/
def check_7983f969d207_23 : Rule :=
  ⟨"古镇保护范围内的单位和个人", "古镇保护范围内的单位和个人", "", "按照消防安全要求做好消防安全工作", .duty⟩
theorem rule_7983f969d207_23 (e : Evidence) :
    review check_7983f969d207_23 e = outcome check_7983f969d207_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7983f969d207_23.context = .yes ∧ e.party check_7983f969d207_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7983f969d207_23.action = .yes ∧ qualification check_7983f969d207_23 e = .yes :=
  review_iff check_7983f969d207_23 e
example : tests check_7983f969d207_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
