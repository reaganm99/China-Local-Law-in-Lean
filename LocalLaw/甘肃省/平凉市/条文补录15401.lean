import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第九条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）不违规摆摊设点、占道经营；（二）开展娱乐、健身、宣传、经营等活动，合理使用场地、设施，不扰邻；（三）不在公共场所酗酒滋事，大声喧哗；（四）不在禁止吸烟场所（区域）吸烟；（五）不高空抛物，防止高空坠物；（六）恪尽监护责任，避免未成年人在公共场所影响他人；（七）购买商品或者等候服务时，依次排队，不得插队；（八）参加集会，观看文艺演出、体育比赛、各类展览等，服从现场管理，不影响他人和公共秩序；（九）在公共场所着装得体，言行举止文明；（十）乘坐电梯先出后进、上下楼梯靠右侧通行；（十一）遵守就医秩序和医疗场所有关规章制度，服从医护人员的引导和管理，通过合法途径处理医患矛盾、医疗纠纷，不得侮辱、谩骂、威胁、殴打医务人员，不得在医疗场所聚众闹事；（十二）其他维护公共场所秩序的行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_b9227ab85a19_9 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定：", .duty, ["不违规摆摊设点、占道经营", "开展娱乐、健身、宣传、经营等活动，合理使用场地、设施，不扰邻", "不在公共场所酗酒滋事，大声喧哗", "不在禁止吸烟场所（区域）吸烟", "不高空抛物，防止高空坠物", "恪尽监护责任，避免未成年人在公共场所影响他人", "购买商品或者等候服务时，依次排队，不得插队", "参加集会，观看文艺演出、体育比赛、各类展览等，服从现场管理，不影响他人和公共秩序", "在公共场所着装得体，言行举止文明", "乘坐电梯先出后进、上下楼梯靠右侧通行", "遵守就医秩序和医疗场所有关规章制度，服从医护人员的引导和管理，通过合法途径处理医患矛盾、医疗纠纷，不得侮辱、谩骂、威胁、殴打医务人员，不得在医疗场所聚众闹事", "其他维护公共场所秩序的行为规范"]⟩
theorem rule_b9227ab85a19_9 (e : Evidence) :
    confirmed check_b9227ab85a19_9 e = true ↔ e.sameCase = true ∧ e.common check_b9227ab85a19_9.head = .yes ∧
      (∃ s ∈ check_b9227ab85a19_9.items, matched check_b9227ab85a19_9 e s = true) ∧
      (requiresAll check_b9227ab85a19_9.mode = true → ∀ s ∈ check_b9227ab85a19_9.items, accounted check_b9227ab85a19_9 e s = true) :=
  confirmed_iff check_b9227ab85a19_9 e
set_option maxRecDepth 4096 in
example : tests check_b9227ab85a19_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第十四条（节选）　公民应当维护乡村文明，自觉遵守下列规定：（一）遵守村规民约，摒弃陈规陋习，推动移风易俗；（二）保持室内院落、房前屋后干净整洁，按照规定圈养家禽家畜，保持养殖区卫生，不得影响周边环境；（三）不得在公路上晾晒农作物、农产品或者堆放柴草、农家肥等杂物；（四）不得随意倾倒污水，露天焚烧秸秆荒草、废旧农膜、垃圾，合理使用化肥农药；（五）其他维护乡村文明的行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_b9227ab85a19_14 : Rule :=
  ⟨"公民应当维护乡村文明，自觉遵守下列规定：", .duty, ["遵守村规民约，摒弃陈规陋习，推动移风易俗", "保持室内院落、房前屋后干净整洁，按照规定圈养家禽家畜，保持养殖区卫生，不得影响周边环境", "不得在公路上晾晒农作物、农产品或者堆放柴草、农家肥等杂物", "不得随意倾倒污水，露天焚烧秸秆荒草、废旧农膜、垃圾，合理使用化肥农药", "其他维护乡村文明的行为规范"]⟩
theorem rule_b9227ab85a19_14 (e : Evidence) :
    confirmed check_b9227ab85a19_14 e = true ↔ e.sameCase = true ∧ e.common check_b9227ab85a19_14.head = .yes ∧
      (∃ s ∈ check_b9227ab85a19_14.items, matched check_b9227ab85a19_14 e s = true) ∧
      (requiresAll check_b9227ab85a19_14.mode = true → ∀ s ∈ check_b9227ab85a19_14.items, accounted check_b9227ab85a19_14 e s = true) :=
  confirmed_iff check_b9227ab85a19_14 e
set_option maxRecDepth 4096 in
example : tests check_b9227ab85a19_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第十七条（节选）　公民应当培养绿色健康生活方式，倡导下列行为：（一）推行分餐制，使用公筷公勺，节约用餐；（二）节约水、电、油、气等资源，减少使用塑料购物袋等一次性生活用品；（三）绿色低碳出行，优先选择步行、骑行和公共交通工具或者新能源交通工具出行；（四）移风易俗，婚事新办、丧事简办，自觉抵制高价彩礼、大操大办、相互攀比、铺张浪费等不良风气；（五）其他践行绿色环保生活方式的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_b9227ab85a19_17 : Rule :=
  ⟨"公民应当培养绿色健康生活方式，倡导下列行为：", .candidate, ["推行分餐制，使用公筷公勺，节约用餐", "节约水、电、油、气等资源，减少使用塑料购物袋等一次性生活用品", "绿色低碳出行，优先选择步行、骑行和公共交通工具或者新能源交通工具出行", "移风易俗，婚事新办、丧事简办，自觉抵制高价彩礼、大操大办、相互攀比、铺张浪费等不良风气", "其他践行绿色环保生活方式的行为"]⟩
theorem rule_b9227ab85a19_17 (e : Evidence) :
    confirmed check_b9227ab85a19_17 e = true ↔ e.sameCase = true ∧ e.common check_b9227ab85a19_17.head = .yes ∧
      (∃ s ∈ check_b9227ab85a19_17.items, matched check_b9227ab85a19_17 e s = true) ∧
      (requiresAll check_b9227ab85a19_17.mode = true → ∀ s ∈ check_b9227ab85a19_17.items, accounted check_b9227ab85a19_17 e s = true) :=
  confirmed_iff check_b9227ab85a19_17 e
set_option maxRecDepth 4096 in
example : tests check_b9227ab85a19_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十四条（节选）　市、县（市、区）人民政府及有关部门应当加强下列基础设施的规划、建设和管理，为促进文明行为提供保障：（一）道路、桥梁（隧道）、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位、公共充电桩、消防栓等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）公共卫生间，垃圾分类投放、中转和处理站，污水处理厂等环卫设施；（五）体育场（馆）、图书馆、影剧院等公共文化设施；（六）公园、广场等休闲健身文化娱乐设施；（七）居住小区、街道、楼宇、门牌等地名指位设施；（八）社会主义核心价值观主题景观、宣传牌、信息发布栏等广告宣传设施；（九）其他与文明行为促进有关的基础设施。
连续编号分项核对·列举事项的分项归属
-/
def check_b9227ab85a19_24 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门应当加强下列基础设施的规划、建设和管理，为促进文明行为提供保障：", .candidate, ["道路、桥梁（隧道）、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位、公共充电桩、消防栓等市政设施", "盲道、坡道、电梯等无障碍设施", "公共卫生间，垃圾分类投放、中转和处理站，污水处理厂等环卫设施", "体育场（馆）、图书馆、影剧院等公共文化设施", "公园、广场等休闲健身文化娱乐设施", "居住小区、街道、楼宇、门牌等地名指位设施", "社会主义核心价值观主题景观、宣传牌、信息发布栏等广告宣传设施", "其他与文明行为促进有关的基础设施"]⟩
theorem rule_b9227ab85a19_24 (e : Evidence) :
    confirmed check_b9227ab85a19_24 e = true ↔ e.sameCase = true ∧ e.common check_b9227ab85a19_24.head = .yes ∧
      (∃ s ∈ check_b9227ab85a19_24.items, matched check_b9227ab85a19_24 e s = true) ∧
      (requiresAll check_b9227ab85a19_24.mode = true → ∀ s ∈ check_b9227ab85a19_24.items, accounted check_b9227ab85a19_24 e s = true) :=
  confirmed_iff check_b9227ab85a19_24 e
set_option maxRecDepth 4096 in
example : tests check_b9227ab85a19_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十二条（节选）　新建、改建、扩建项目，应当按照下列要求配套海绵城市设施：（一）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高雨水积存和滞蓄能力；（二）道路与广场建设应当改变雨水快排、直排方式，在绿化带中建设生物滞留、雨水调蓄等设施，在非机动车道、人行道、停车场、广场等使用透水铺装、生态树池等设施，提高雨水收集、净化和利用水平；（三）公园和绿地建设应当采取雨水花园、下沉式绿地、植被缓冲带、雨水塘、生态护岸、雨水调蓄等海绵城市措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，为周边区域雨水提供滞蓄空间；（四）排水防涝设施建设应当消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流管建设和改造应当控制渗漏和污水溢流；（五）河沟水系建设应当尊重区域内自然生态本底，通过截污、疏浚、水系连通、径流污染治理、生态护岸、植被缓冲带、生态修复、水体净化等措施，增强城市水系在雨洪调蓄、径流污染削减、水体净化、生物多样性保护等方面的功能；（六）流域区域治理应当保护山体自然风貌，恢复山体原有植被，修复河流、沟道和湿地等水体，保护现有雨洪调蓄空间，提高水资源涵养、蓄积、净化能力。
连续编号分项核对·列举事项的分项归属
-/
def check_472b7fc01d59_12 : Rule :=
  ⟨"新建、改建、扩建项目，应当按照下列要求配套海绵城市设施：", .candidate, ["建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高雨水积存和滞蓄能力", "道路与广场建设应当改变雨水快排、直排方式，在绿化带中建设生物滞留、雨水调蓄等设施，在非机动车道、人行道、停车场、广场等使用透水铺装、生态树池等设施，提高雨水收集、净化和利用水平", "公园和绿地建设应当采取雨水花园、下沉式绿地、植被缓冲带、雨水塘、生态护岸、雨水调蓄等海绵城市措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，为周边区域雨水提供滞蓄空间", "排水防涝设施建设应当消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流管建设和改造应当控制渗漏和污水溢流", "河沟水系建设应当尊重区域内自然生态本底，通过截污、疏浚、水系连通、径流污染治理、生态护岸、植被缓冲带、生态修复、水体净化等措施，增强城市水系在雨洪调蓄、径流污染削减、水体净化、生物多样性保护等方面的功能", "流域区域治理应当保护山体自然风貌，恢复山体原有植被，修复河流、沟道和湿地等水体，保护现有雨洪调蓄空间，提高水资源涵养、蓄积、净化能力"]⟩
theorem rule_472b7fc01d59_12 (e : Evidence) :
    confirmed check_472b7fc01d59_12 e = true ↔ e.sameCase = true ∧ e.common check_472b7fc01d59_12.head = .yes ∧
      (∃ s ∈ check_472b7fc01d59_12.items, matched check_472b7fc01d59_12 e s = true) ∧
      (requiresAll check_472b7fc01d59_12.mode = true → ∀ s ∈ check_472b7fc01d59_12.items, accounted check_472b7fc01d59_12 e s = true) :=
  confirmed_iff check_472b7fc01d59_12 e
set_option maxRecDepth 4096 in
example : tests check_472b7fc01d59_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
