import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第二十四条（节选）　禁止携带犬只进入下列场所：（一）党政机关、事业单位等办公场所；（二）学校、幼儿园和医院等教育和医疗场所；（三）博物馆、展览馆、美术馆、图书馆、科技馆、影剧院和体育场馆等文化体育场所；（四）青少年宫、妇女儿童活动中心、老年活动中心、工人文化宫等活动场所；（五）烈士陵园、革命教育基地等场所；（六）法律、法规规定的其他场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_5e5821c84c33_24 : Rule :=
  ⟨"禁止携带犬只进入下列场所：", .prohibited, ["党政机关、事业单位等办公场所", "学校、幼儿园和医院等教育和医疗场所", "博物馆、展览馆、美术馆、图书馆、科技馆、影剧院和体育场馆等文化体育场所", "青少年宫、妇女儿童活动中心、老年活动中心、工人文化宫等活动场所", "烈士陵园、革命教育基地等场所", "法律、法规规定的其他场所"]⟩
theorem rule_5e5821c84c33_24 (e : Evidence) :
    confirmed check_5e5821c84c33_24 e = true ↔ e.sameCase = true ∧ e.common check_5e5821c84c33_24.head = .yes ∧
      (∃ s ∈ check_5e5821c84c33_24.items, matched check_5e5821c84c33_24 e s = true) ∧
      (requiresAll check_5e5821c84c33_24.mode = true → ∀ s ∈ check_5e5821c84c33_24.items, accounted check_5e5821c84c33_24 e s = true) :=
  confirmed_iff check_5e5821c84c33_24 e
set_option maxRecDepth 4096 in
example : tests check_5e5821c84c33_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第二十五条（节选）　下列场所，除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携犬进入：（一）集贸市场、商场、宾馆和餐厅等经营场所；（二）候车室、候机室等场所；（三）法律、法规规定的其他场所。
连续编号分项核对·列举事项的分项归属
-/
def check_5e5821c84c33_25 : Rule :=
  ⟨"下列场所，除专门为犬只提供服务或者开设专门的犬只服务区域外，禁止携犬进入：", .candidate, ["集贸市场、商场、宾馆和餐厅等经营场所", "候车室、候机室等场所", "法律、法规规定的其他场所"]⟩
theorem rule_5e5821c84c33_25 (e : Evidence) :
    confirmed check_5e5821c84c33_25 e = true ↔ e.sameCase = true ∧ e.common check_5e5821c84c33_25.head = .yes ∧
      (∃ s ∈ check_5e5821c84c33_25.items, matched check_5e5821c84c33_25 e s = true) ∧
      (requiresAll check_5e5821c84c33_25.mode = true → ∀ s ∈ check_5e5821c84c33_25.items, accounted check_5e5821c84c33_25 e s = true) :=
  confirmed_iff check_5e5821c84c33_25 e
set_option maxRecDepth 4096 in
example : tests check_5e5821c84c33_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第二十五条（节选）　大型户外广告、门头牌匾、LED屏、亮化设施的设置应当征得各区城市管理综合执法部门同意，按照有关规定办理审批手续，并符合下列要求：（一）户外广告设置不得损害建筑物、街景和城市轮廓线的重要特征，不得影响所依附载体的使用功能和安全；（二）门头牌匾设置应当保持外型美观、功能完好，按规定亮化，体现书法城特色，以规范汉字为基本文字，根据需要，可以同时使用蒙古文；（三）LED屏、亮化设施应当与周围环境相协调，不得妨碍城市公共设施功能，不得影响公共交通和市民生活；（四）应当定期检修、维护，确保安全，避免造成他人人身伤害和财产损失。
连续编号分项核对·列举事项的分项归属
-/
def check_86381279d0c8_25 : Rule :=
  ⟨"大型户外广告、门头牌匾、LED屏、亮化设施的设置应当征得各区城市管理综合执法部门同意，按照有关规定办理审批手续，并符合下列要求：", .candidate, ["户外广告设置不得损害建筑物、街景和城市轮廓线的重要特征，不得影响所依附载体的使用功能和安全", "门头牌匾设置应当保持外型美观、功能完好，按规定亮化，体现书法城特色，以规范汉字为基本文字，根据需要，可以同时使用蒙古文", "LED屏、亮化设施应当与周围环境相协调，不得妨碍城市公共设施功能，不得影响公共交通和市民生活", "应当定期检修、维护，确保安全，避免造成他人人身伤害和财产损失"]⟩
theorem rule_86381279d0c8_25 (e : Evidence) :
    confirmed check_86381279d0c8_25 e = true ↔ e.sameCase = true ∧ e.common check_86381279d0c8_25.head = .yes ∧
      (∃ s ∈ check_86381279d0c8_25.items, matched check_86381279d0c8_25 e s = true) ∧
      (requiresAll check_86381279d0c8_25.mode = true → ∀ s ∈ check_86381279d0c8_25.items, accounted check_86381279d0c8_25 e s = true) :=
  confirmed_iff check_86381279d0c8_25 e
set_option maxRecDepth 4096 in
example : tests check_86381279d0c8_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第三十条（节选）　市、区人民政府公安、自然资源、生态环境、水行政、商务、应急管理、市场监督管理、能源等有关部门依照各自职责对矿山企业及洗煤、仓储贸易（配煤、储煤）等相关行业企业，进行监督检查时可以采取下列措施：（一）进入生产经营场所实施现场检查；（二）查阅、复制有关合同、票据、账簿以及其他相关资料；（三）查封、扣押原料、产品及设施、设备、场所、工具、物品等。
连续编号分项核对·列举事项的分项归属
-/
def check_57ba10c74ad3_30 : Rule :=
  ⟨"市、区人民政府公安、自然资源、生态环境、水行政、商务、应急管理、市场监督管理、能源等有关部门依照各自职责对矿山企业及洗煤、仓储贸易（配煤、储煤）等相关行业企业，进行监督检查时可以采取下列措施：", .candidate, ["进入生产经营场所实施现场检查", "查阅、复制有关合同、票据、账簿以及其他相关资料", "查封、扣押原料、产品及设施、设备、场所、工具、物品等"]⟩
theorem rule_57ba10c74ad3_30 (e : Evidence) :
    confirmed check_57ba10c74ad3_30 e = true ↔ e.sameCase = true ∧ e.common check_57ba10c74ad3_30.head = .yes ∧
      (∃ s ∈ check_57ba10c74ad3_30.items, matched check_57ba10c74ad3_30 e s = true) ∧
      (requiresAll check_57ba10c74ad3_30.mode = true → ∀ s ∈ check_57ba10c74ad3_30.items, accounted check_57ba10c74ad3_30 e s = true) :=
  confirmed_iff check_57ba10c74ad3_30 e
set_option maxRecDepth 4096 in
example : tests check_57ba10c74ad3_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
