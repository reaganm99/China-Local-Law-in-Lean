import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第七条（节选）　传统村落所在地村（居）民委员会引导村（居）民自主参与传统村落的保护与利用，依法开展下列工作：（一）参与传统村落保护与利用规划的编制和实施；（二）将传统村落保护与利用的具体要求纳入村规民约（居民公约），宣传、指导、督促村（居）民合理使用传统建筑；（三）收集、保护已经坍塌、散落的传统建筑构件，对有损毁危险的传统建筑、不可移动文物及时登记并向乡（镇）人民政府、街道办事处报告；（四）完善消防制度，落实消防安全责任，建立健全群众性消防组织；（五）组织村（居）民开展传统民俗文化活动；（六）对违反传统村落保护与利用规定的行为进行劝阻和制止，并向乡（镇）人民政府、街道办事处报告；（七）做好传统村落保护与利用的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_1a9fd1a0ccfc_7 : Rule :=
  ⟨"传统村落所在地村（居）民委员会引导村（居）民自主参与传统村落的保护与利用，依法开展下列工作：", .candidate, ["参与传统村落保护与利用规划的编制和实施", "将传统村落保护与利用的具体要求纳入村规民约（居民公约），宣传、指导、督促村（居）民合理使用传统建筑", "收集、保护已经坍塌、散落的传统建筑构件，对有损毁危险的传统建筑、不可移动文物及时登记并向乡（镇）人民政府、街道办事处报告", "完善消防制度，落实消防安全责任，建立健全群众性消防组织", "组织村（居）民开展传统民俗文化活动", "对违反传统村落保护与利用规定的行为进行劝阻和制止，并向乡（镇）人民政府、街道办事处报告", "做好传统村落保护与利用的其他工作"]⟩
theorem rule_1a9fd1a0ccfc_7 (e : Evidence) :
    confirmed check_1a9fd1a0ccfc_7 e = true ↔ e.sameCase = true ∧ e.common check_1a9fd1a0ccfc_7.head = .yes ∧
      (∃ s ∈ check_1a9fd1a0ccfc_7.items, matched check_1a9fd1a0ccfc_7 e s = true) ∧
      (requiresAll check_1a9fd1a0ccfc_7.mode = true → ∀ s ∈ check_1a9fd1a0ccfc_7.items, accounted check_1a9fd1a0ccfc_7 e s = true) :=
  confirmed_iff check_1a9fd1a0ccfc_7 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第九条（节选）　遵守下列民族团结文明行为规范：（一）自觉把铸牢中华民族共同体意识融入家庭、家教、家风，抵制民族歧视、民族侮辱、民族分裂和危害国家统一的言行；（二）尊重民族传统、民族语言、民族习惯，参与民族团结进家庭等活动；（三）保护传承非物质文化遗产，参加民族传统文化节庆等活动；（四）其他应当遵守的民族团结文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_dbdef0fec394_9 : Rule :=
  ⟨"遵守下列民族团结文明行为规范：", .candidate, ["自觉把铸牢中华民族共同体意识融入家庭、家教、家风，抵制民族歧视、民族侮辱、民族分裂和危害国家统一的言行", "尊重民族传统、民族语言、民族习惯，参与民族团结进家庭等活动", "保护传承非物质文化遗产，参加民族传统文化节庆等活动", "其他应当遵守的民族团结文明行为规范"]⟩
theorem rule_dbdef0fec394_9 (e : Evidence) :
    confirmed check_dbdef0fec394_9 e = true ↔ e.sameCase = true ∧ e.common check_dbdef0fec394_9.head = .yes ∧
      (∃ s ∈ check_dbdef0fec394_9.items, matched check_dbdef0fec394_9 e s = true) ∧
      (requiresAll check_dbdef0fec394_9.mode = true → ∀ s ∈ check_dbdef0fec394_9.items, accounted check_dbdef0fec394_9 e s = true) :=
  confirmed_iff check_dbdef0fec394_9 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十一条（节选）　遵守下列乡风文明行为规范：（一）办理婚庆事宜不铺张浪费，不互相攀比，不索要高价彩礼；（二）厚养薄葬，节俭办理丧事，诵经的人数、时间适度；（三）文明祭祀，不随意焚烧、抛洒祭奠物品；（四）不在禁止区域、场所和公共设施设备上悬挂经幡；（五）摒弃陈规陋习，不参与封建迷信及其他低俗活动；（六）其他应当遵守的乡风文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_dbdef0fec394_11 : Rule :=
  ⟨"遵守下列乡风文明行为规范：", .candidate, ["办理婚庆事宜不铺张浪费，不互相攀比，不索要高价彩礼", "厚养薄葬，节俭办理丧事，诵经的人数、时间适度", "文明祭祀，不随意焚烧、抛洒祭奠物品", "不在禁止区域、场所和公共设施设备上悬挂经幡", "摒弃陈规陋习，不参与封建迷信及其他低俗活动", "其他应当遵守的乡风文明行为规范"]⟩
theorem rule_dbdef0fec394_11 (e : Evidence) :
    confirmed check_dbdef0fec394_11 e = true ↔ e.sameCase = true ∧ e.common check_dbdef0fec394_11.head = .yes ∧
      (∃ s ∈ check_dbdef0fec394_11.items, matched check_dbdef0fec394_11 e s = true) ∧
      (requiresAll check_dbdef0fec394_11.mode = true → ∀ s ∈ check_dbdef0fec394_11.items, accounted check_dbdef0fec394_11 e s = true) :=
  confirmed_iff check_dbdef0fec394_11 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十二条（节选）　遵守下列公共秩序文明行为规范：（一）着装整洁得体，言行举止文明；（二）自觉排队，文明礼让；（三）爱护公共设施、花草树木等；（四）遵守噪声污染防治相关规定，避免噪声扰民，不大声喧哗；（五）观看展演或者比赛时应当服从现场管理，注重观看礼仪，文明助威喝彩；（六）携犬出户，使用束犬链（绳）牵引，主动避让路人，及时清理粪便；（七）不乱摆摊点，不违法占道经营；（八）其他应当遵守的公共秩序文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_dbdef0fec394_12 : Rule :=
  ⟨"遵守下列公共秩序文明行为规范：", .candidate, ["着装整洁得体，言行举止文明", "自觉排队，文明礼让", "爱护公共设施、花草树木等", "遵守噪声污染防治相关规定，避免噪声扰民，不大声喧哗", "观看展演或者比赛时应当服从现场管理，注重观看礼仪，文明助威喝彩", "携犬出户，使用束犬链（绳）牵引，主动避让路人，及时清理粪便", "不乱摆摊点，不违法占道经营", "其他应当遵守的公共秩序文明行为规范"]⟩
theorem rule_dbdef0fec394_12 (e : Evidence) :
    confirmed check_dbdef0fec394_12 e = true ↔ e.sameCase = true ∧ e.common check_dbdef0fec394_12.head = .yes ∧
      (∃ s ∈ check_dbdef0fec394_12.items, matched check_dbdef0fec394_12 e s = true) ∧
      (requiresAll check_dbdef0fec394_12.mode = true → ∀ s ∈ check_dbdef0fec394_12.items, accounted check_dbdef0fec394_12 e s = true) :=
  confirmed_iff check_dbdef0fec394_12 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十五条（节选）　遵守下列绿色健康生活文明行为规范：（一）节约资源，使用可循环利用产品，减少使用一次性消费用品和过度包装产品；（二）节约用水、用电、用气，及时关闭电器电源，鼓励支持无纸化办公，双面利用纸张；（三）优先选择步行、骑行或者公共交通、共享交通工具等方式出行；（四）文明用餐，理性消费，使用公勺公筷，践行“光盘行动”，不劝酒、酗酒；（五）加强体育锻炼，提高身体素质，培养阅读兴趣，积极参与“书香甘孜·全民阅读”活动；（六）其他应当遵守的绿色健康生活文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_dbdef0fec394_15 : Rule :=
  ⟨"遵守下列绿色健康生活文明行为规范：", .candidate, ["节约资源，使用可循环利用产品，减少使用一次性消费用品和过度包装产品", "节约用水、用电、用气，及时关闭电器电源，鼓励支持无纸化办公，双面利用纸张", "优先选择步行、骑行或者公共交通、共享交通工具等方式出行", "文明用餐，理性消费，使用公勺公筷，践行“光盘行动”，不劝酒、酗酒", "加强体育锻炼，提高身体素质，培养阅读兴趣，积极参与“书香甘孜·全民阅读”活动", "其他应当遵守的绿色健康生活文明行为规范"]⟩
theorem rule_dbdef0fec394_15 (e : Evidence) :
    confirmed check_dbdef0fec394_15 e = true ↔ e.sameCase = true ∧ e.common check_dbdef0fec394_15.head = .yes ∧
      (∃ s ∈ check_dbdef0fec394_15.items, matched check_dbdef0fec394_15 e s = true) ∧
      (requiresAll check_dbdef0fec394_15.mode = true → ∀ s ∈ check_dbdef0fec394_15.items, accounted check_dbdef0fec394_15 e s = true) :=
  confirmed_iff check_dbdef0fec394_15 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十六条（节选）　遵守下列旅游文明行为规范：（一）尊重当地传统文化、风俗习惯和宗教信仰，服从管理引导，按照规定使用录音、摄影、摄像等器材；（二）爱护旅游服务设施和红色文化、文物古迹、风景名胜等旅游资源；（三）旅游经营者和从业人员应当遵守职业道德，规范文明用语，热情优质服务，不向旅游者提供违背社会公序良俗的商品和服务项目；（四）开展攀登海拔3500米以上山峰、穿越无人区等户外体育、探险活动应当遵守相关规定；（五）其他应当遵守的旅游文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_dbdef0fec394_16 : Rule :=
  ⟨"遵守下列旅游文明行为规范：", .candidate, ["尊重当地传统文化、风俗习惯和宗教信仰，服从管理引导，按照规定使用录音、摄影、摄像等器材", "爱护旅游服务设施和红色文化、文物古迹、风景名胜等旅游资源", "旅游经营者和从业人员应当遵守职业道德，规范文明用语，热情优质服务，不向旅游者提供违背社会公序良俗的商品和服务项目", "开展攀登海拔3500米以上山峰、穿越无人区等户外体育、探险活动应当遵守相关规定", "其他应当遵守的旅游文明行为规范"]⟩
theorem rule_dbdef0fec394_16 (e : Evidence) :
    confirmed check_dbdef0fec394_16 e = true ↔ e.sameCase = true ∧ e.common check_dbdef0fec394_16.head = .yes ∧
      (∃ s ∈ check_dbdef0fec394_16.items, matched check_dbdef0fec394_16 e s = true) ∧
      (requiresAll check_dbdef0fec394_16.mode = true → ∀ s ∈ check_dbdef0fec394_16.items, accounted check_dbdef0fec394_16 e s = true) :=
  confirmed_iff check_dbdef0fec394_16 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十六条（节选）　自治州、县（市）人民政府及有关部门应当科学规划、建设完善下列公共服务设施：（一）公交站亭、停车位、交通标志标线、信号灯等交通设施；（二）非机动车道、人行道、过街通道、充电桩、绿化照明等市政设施；（三）商场、超市、农贸市场等经营场所的服务设施；（四）公共厕所、分类垃圾桶及垃圾污水收集处理等环卫设施；（五）图书馆、博物馆、文化馆、影剧院、体育场（馆）等公共文化体育设施；（六）文旅驿站、交旅融合服务区、旅游厕所等旅游服务设施；（七）公园、广场等场所的休闲娱乐设施；（八）公共宣传屏（栏）等公益宣传设施；（九）盲道、缘石坡道、直升电梯等无障碍设施；（十）道路、居住小区、楼宇、门牌等地名指位设施；（十一）其他与文明行为促进有关的设施。
连续编号分项核对·列举事项的分项归属
-/
def check_dbdef0fec394_26 : Rule :=
  ⟨"自治州、县（市）人民政府及有关部门应当科学规划、建设完善下列公共服务设施：", .candidate, ["公交站亭、停车位、交通标志标线、信号灯等交通设施", "非机动车道、人行道、过街通道、充电桩、绿化照明等市政设施", "商场、超市、农贸市场等经营场所的服务设施", "公共厕所、分类垃圾桶及垃圾污水收集处理等环卫设施", "图书馆、博物馆、文化馆、影剧院、体育场（馆）等公共文化体育设施", "文旅驿站、交旅融合服务区、旅游厕所等旅游服务设施", "公园、广场等场所的休闲娱乐设施", "公共宣传屏（栏）等公益宣传设施", "盲道、缘石坡道、直升电梯等无障碍设施", "道路、居住小区、楼宇、门牌等地名指位设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_dbdef0fec394_26 (e : Evidence) :
    confirmed check_dbdef0fec394_26 e = true ↔ e.sameCase = true ∧ e.common check_dbdef0fec394_26.head = .yes ∧
      (∃ s ∈ check_dbdef0fec394_26.items, matched check_dbdef0fec394_26 e s = true) ∧
      (requiresAll check_dbdef0fec394_26.mode = true → ∀ s ∈ check_dbdef0fec394_26.items, accounted check_dbdef0fec394_26 e s = true) :=
  confirmed_iff check_dbdef0fec394_26 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
