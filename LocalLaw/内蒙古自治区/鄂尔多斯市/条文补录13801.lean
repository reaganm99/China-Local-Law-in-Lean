import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第二十六条（节选）　中小学校、幼儿园校门面向公路或者城市主要道路，车流量较大的，应当根据需要在该路段修建过街天桥或者地下通道。
适用语境与履行义务
-/
def check_b76a7efce8a9_26 : Rule :=
  ⟨"中小学校、幼儿园校门面向公路或者城市主要道路，车流量较大的", "中小学校、幼儿园校门面向公路或者城市主要道路，车流量较大的", "", "根据需要在该路段修建过街天桥或者地下通道", .duty⟩
theorem rule_b76a7efce8a9_26 (e : Evidence) :
    review check_b76a7efce8a9_26 e = outcome check_b76a7efce8a9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b76a7efce8a9_26.context = .yes ∧ e.party check_b76a7efce8a9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b76a7efce8a9_26.action = .yes ∧ qualification check_b76a7efce8a9_26 e = .yes :=
  review_iff check_b76a7efce8a9_26 e
example : tests check_b76a7efce8a9_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第十一条（节选）　化工园区及其周边区域应当按照确保安全的原则实施规划控制。
适用语境与履行义务
-/
def check_7a0f5ab5fc11_11 : Rule :=
  ⟨"化工园区及其周边区域", "化工园区及其周边区域", "", "按照确保安全的原则实施规划控制", .duty⟩
theorem rule_7a0f5ab5fc11_11 (e : Evidence) :
    review check_7a0f5ab5fc11_11 e = outcome check_7a0f5ab5fc11_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a0f5ab5fc11_11.context = .yes ∧ e.party check_7a0f5ab5fc11_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a0f5ab5fc11_11.action = .yes ∧ qualification check_7a0f5ab5fc11_11 e = .yes :=
  review_iff check_7a0f5ab5fc11_11 e
example : tests check_7a0f5ab5fc11_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第十五条（节选）　建设、勘察、设计、施工、总承包、工程监理单位以及其他与建设项目安全生产有关的单位应当保证建设项目施工安全生产，依法承担项目建设安全生产法律责任。
适用语境与履行义务
-/
def check_7a0f5ab5fc11_15 : Rule :=
  ⟨"建设、勘察、设计、施工、总承包、工程监理单位以及其他与建设项目安全生产有关的单位", "建设、勘察、设计、施工、总承包、工程监理单位以及其他与建设项目安全生产有关的单位", "", "保证建设项目施工安全生产，依法承担项目建设安全生产法律责任", .duty⟩
theorem rule_7a0f5ab5fc11_15 (e : Evidence) :
    review check_7a0f5ab5fc11_15 e = outcome check_7a0f5ab5fc11_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a0f5ab5fc11_15.context = .yes ∧ e.party check_7a0f5ab5fc11_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a0f5ab5fc11_15.action = .yes ∧ qualification check_7a0f5ab5fc11_15 e = .yes :=
  review_iff check_7a0f5ab5fc11_15 e
example : tests check_7a0f5ab5fc11_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第二十七条（节选）　同一作业区域应当减少、控制多工种、多层次交叉作业，最大限度避免交叉作业。
适用语境与履行义务
-/
def check_7a0f5ab5fc11_27 : Rule :=
  ⟨"同一作业区域", "同一作业区域", "", "减少、控制多工种、多层次交叉作业，最大限度避免交叉作业", .duty⟩
theorem rule_7a0f5ab5fc11_27 (e : Evidence) :
    review check_7a0f5ab5fc11_27 e = outcome check_7a0f5ab5fc11_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a0f5ab5fc11_27.context = .yes ∧ e.party check_7a0f5ab5fc11_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a0f5ab5fc11_27.action = .yes ∧ qualification check_7a0f5ab5fc11_27 e = .yes :=
  review_iff check_7a0f5ab5fc11_27 e
example : tests check_7a0f5ab5fc11_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第二十五条（节选）　市、旗区人民政府应当加强对安全生产工作的领导，建立健全安全生产工作协调机制，支持、督促有关部门依法履行安全生产监督管理职责，及时协调、解决安全生产监督管理中存在的重大问题。
适用语境与履行义务
-/
def check_3d709e33ad1e_25 : Rule :=
  ⟨"市、旗区人民政府", "市、旗区人民政府", "", "加强对安全生产工作的领导，建立健全安全生产工作协调机制，支持、督促有关部门依法履行安全生产监督管理职责，及时协调、解决安全生产监督管理中存在的重大问题", .duty⟩
theorem rule_3d709e33ad1e_25 (e : Evidence) :
    review check_3d709e33ad1e_25 e = outcome check_3d709e33ad1e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d709e33ad1e_25.context = .yes ∧ e.party check_3d709e33ad1e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d709e33ad1e_25.action = .yes ∧ qualification check_3d709e33ad1e_25 e = .yes :=
  review_iff check_3d709e33ad1e_25 e
example : tests check_3d709e33ad1e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第九条（节选）　治理库布其沙漠应当按照“消灭东段、南部围堵、西部封禁、北缘锁边、中部切割”的治理思路，实施锁边林草带与穿沙公路分割治沙、光伏项目治沙等工程，发展林草沙产业集群，实现生态治理与产业发展双重效益。
适用语境与履行义务
-/
def check_d1405020d9d6_9 : Rule :=
  ⟨"治理库布其沙漠", "治理库布其沙漠", "", "按照“消灭东段、南部围堵、西部封禁、北缘锁边、中部切割”的治理思路，实施锁边林草带与穿沙公路分割治沙、光伏项目治沙等工程，发展林草沙产业集群，实现生态治理与产业发展双重效益", .duty⟩
theorem rule_d1405020d9d6_9 (e : Evidence) :
    review check_d1405020d9d6_9 e = outcome check_d1405020d9d6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1405020d9d6_9.context = .yes ∧ e.party check_d1405020d9d6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1405020d9d6_9.action = .yes ∧ qualification check_d1405020d9d6_9 e = .yes :=
  review_iff check_d1405020d9d6_9 e
example : tests check_d1405020d9d6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十条（节选）　治理毛乌素沙地应当按照“东部提质、南部兴沙、西部阻隔、北部巩固”的治理思路，科学划分治理区域，采取与治理区域特点相适应的沙障固沙、林草锁沙、围栏封育等治理方法，系统推进生态修复和产业发展，构建集高效农业、红色旅游、绿色产业于一体的产业体系。
适用语境与履行义务
-/
def check_d1405020d9d6_10 : Rule :=
  ⟨"治理毛乌素沙地", "治理毛乌素沙地", "", "按照“东部提质、南部兴沙、西部阻隔、北部巩固”的治理思路，科学划分治理区域，采取与治理区域特点相适应的沙障固沙、林草锁沙、围栏封育等治理方法，系统推进生态修复和产业发展，构建集高效农业、红色旅游、绿色产业于一体的产业体系", .duty⟩
theorem rule_d1405020d9d6_10 (e : Evidence) :
    review check_d1405020d9d6_10 e = outcome check_d1405020d9d6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1405020d9d6_10.context = .yes ∧ e.party check_d1405020d9d6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1405020d9d6_10.action = .yes ∧ qualification check_d1405020d9d6_10 e = .yes :=
  review_iff check_d1405020d9d6_10 e
example : tests check_d1405020d9d6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二十条（节选）　开展道路测试、示范应用和商业化运营的智能网联汽车的应用主体以及功能型无人车的应用主体，应当将相关运行数据接入智能网联汽车服务管理平台。
适用语境与履行义务
-/
def check_f34818534d4b_20 : Rule :=
  ⟨"开展道路测试、示范应用和商业化运营的智能网联汽车的应用主体以及功能型无人车的应用主体", "开展道路测试、示范应用和商业化运营的智能网联汽车的应用主体以及功能型无人车的应用主体", "", "将相关运行数据接入智能网联汽车服务管理平台", .duty⟩
theorem rule_f34818534d4b_20 (e : Evidence) :
    review check_f34818534d4b_20 e = outcome check_f34818534d4b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f34818534d4b_20.context = .yes ∧ e.party check_f34818534d4b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f34818534d4b_20.action = .yes ∧ qualification check_f34818534d4b_20 e = .yes :=
  review_iff check_f34818534d4b_20 e
example : tests check_f34818534d4b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二十七条（节选）　临时行驶车号牌有效期届满的，可以凭有效的安全性自我声明和其他相关材料，申领新的临时行驶车号牌。
适用语境与选择办理
-/
def check_f34818534d4b_27 : Rule :=
  ⟨"临时行驶车号牌有效期届满的", "临时行驶车号牌有效期届满的", "", "凭有效的安全性自我声明和其他相关材料，申领新的临时行驶车号牌", .choice⟩
theorem rule_f34818534d4b_27 (e : Evidence) :
    review check_f34818534d4b_27 e = outcome check_f34818534d4b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f34818534d4b_27.context = .yes ∧ e.party check_f34818534d4b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f34818534d4b_27.action = .yes ∧ qualification check_f34818534d4b_27 e = .yes :=
  review_iff check_f34818534d4b_27 e
example : tests check_f34818534d4b_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三十四条（节选）　智能网联汽车以及功能型无人车的应用主体应当建立健全安全员的招录、培训、考核和管理制度。
适用语境与履行义务
-/
def check_f34818534d4b_34 : Rule :=
  ⟨"智能网联汽车以及功能型无人车的应用主体", "智能网联汽车以及功能型无人车的应用主体", "", "建立健全安全员的招录、培训、考核和管理制度", .duty⟩
theorem rule_f34818534d4b_34 (e : Evidence) :
    review check_f34818534d4b_34 e = outcome check_f34818534d4b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f34818534d4b_34.context = .yes ∧ e.party check_f34818534d4b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f34818534d4b_34.action = .yes ∧ qualification check_f34818534d4b_34 e = .yes :=
  review_iff check_f34818534d4b_34 e
example : tests check_f34818534d4b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第二十三条（节选）　煤炭、石油、天然气开发单位应当使用先进的技术、工艺、设备、材料和产品，实行清洁生产。
适用语境与履行义务
-/
def check_acf0f3999ed2_23 : Rule :=
  ⟨"煤炭、石油、天然气开发单位", "煤炭、石油、天然气开发单位", "", "使用先进的技术、工艺、设备、材料和产品，实行清洁生产", .duty⟩
theorem rule_acf0f3999ed2_23 (e : Evidence) :
    review check_acf0f3999ed2_23 e = outcome check_acf0f3999ed2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_acf0f3999ed2_23.context = .yes ∧ e.party check_acf0f3999ed2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acf0f3999ed2_23.action = .yes ∧ qualification check_acf0f3999ed2_23 e = .yes :=
  review_iff check_acf0f3999ed2_23 e
example : tests check_acf0f3999ed2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第九条（节选）　保种场应当开展阿尔巴斯绒山羊保种、选育提高工作，确保保种群体的数量和质量，加强核心技术攻关和成果转化，提高保种和供种能力。
适用语境与履行义务
-/
def check_64b1d751ff19_9 : Rule :=
  ⟨"保种场", "保种场", "", "开展阿尔巴斯绒山羊保种、选育提高工作，确保保种群体的数量和质量，加强核心技术攻关和成果转化，提高保种和供种能力", .duty⟩
theorem rule_64b1d751ff19_9 (e : Evidence) :
    review check_64b1d751ff19_9 e = outcome check_64b1d751ff19_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_64b1d751ff19_9.context = .yes ∧ e.party check_64b1d751ff19_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64b1d751ff19_9.action = .yes ∧ qualification check_64b1d751ff19_9 e = .yes :=
  review_iff check_64b1d751ff19_9 e
example : tests check_64b1d751ff19_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第二十一条（节选）　黄河滩区土地利用、基础设施建设和生态保护与修复应当满足河道行洪需要，发挥滩区滞洪、沉沙功能。
适用语境与履行义务
-/
def check_149fc2916d13_21 : Rule :=
  ⟨"黄河滩区土地利用、基础设施建设和生态保护与修复", "黄河滩区土地利用、基础设施建设和生态保护与修复", "", "满足河道行洪需要，发挥滩区滞洪、沉沙功能", .duty⟩
theorem rule_149fc2916d13_21 (e : Evidence) :
    review check_149fc2916d13_21 e = outcome check_149fc2916d13_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_149fc2916d13_21.context = .yes ∧ e.party check_149fc2916d13_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_149fc2916d13_21.action = .yes ∧ qualification check_149fc2916d13_21 e = .yes :=
  review_iff check_149fc2916d13_21 e
example : tests check_149fc2916d13_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
