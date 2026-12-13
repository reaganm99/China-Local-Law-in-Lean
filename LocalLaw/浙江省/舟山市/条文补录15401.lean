import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第二十五条（节选）　下列场所禁止携带犬只进入：（一）党政机关、医院、养老院、幼儿园、学校校园；（二）青少年宫（儿童活动中心）、博物馆（纪念馆）、展览馆、科技馆、文化馆、美术馆、图书馆以及影剧院、体育场馆、游乐场、歌舞厅、网吧等；（三）候车室、候机室；（四）文物保护、宗教活动场所；（五）餐饮场所、商场、农贸市场等；（六）法律、法规规定的其他公共场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_771c48d5516c_25 : Rule :=
  ⟨"下列场所禁止携带犬只进入：", .prohibited, ["党政机关、医院、养老院、幼儿园、学校校园", "青少年宫（儿童活动中心）、博物馆（纪念馆）、展览馆、科技馆、文化馆、美术馆、图书馆以及影剧院、体育场馆、游乐场、歌舞厅、网吧等", "候车室、候机室", "文物保护、宗教活动场所", "餐饮场所、商场、农贸市场等", "法律、法规规定的其他公共场所"]⟩
theorem rule_771c48d5516c_25 (e : Evidence) :
    confirmed check_771c48d5516c_25 e = true ↔ e.sameCase = true ∧ e.common check_771c48d5516c_25.head = .yes ∧
      (∃ s ∈ check_771c48d5516c_25.items, matched check_771c48d5516c_25 e s = true) ∧
      (requiresAll check_771c48d5516c_25.mode = true → ∀ s ∈ check_771c48d5516c_25.items, accounted check_771c48d5516c_25 e s = true) :=
  confirmed_iff check_771c48d5516c_25 e
set_option maxRecDepth 4096 in
example : tests check_771c48d5516c_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第十八条（节选）　出租汽车驾驶员应当文明行车、优质服务，并遵守下列规定：（一）做好车辆例行检查，遵守道路交通安全法律法规，安全行车；（二）接受电话召车任务、网络预约后，按照承诺提供预约服务；（三）提醒乘客保管和携带好随身物品、行李，对遗失在车辆上的物品应当及时归还或者上交公安机关、所在经营企业；（四）在机场、车站、码头、旅游景区等公共场所，服从调度和管理，按照规定上下客、候客；（五）配合有关执法部门接受检查、调查；（六）按照规定使用出租汽车专用设备，不得遮挡、损坏、屏蔽出租汽车专用设备；（七）不得无故拒载、途中甩客、故意绕道、强行拼载；（八）网约车驾驶员不得巡游揽客、站点候客；（九）法律、法规规定的其他要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_f6201bbfb285_18 : Rule :=
  ⟨"出租汽车驾驶员应当文明行车、优质服务，并遵守下列规定：", .duty, ["做好车辆例行检查，遵守道路交通安全法律法规，安全行车", "接受电话召车任务、网络预约后，按照承诺提供预约服务", "提醒乘客保管和携带好随身物品、行李，对遗失在车辆上的物品应当及时归还或者上交公安机关、所在经营企业", "在机场、车站、码头、旅游景区等公共场所，服从调度和管理，按照规定上下客、候客", "配合有关执法部门接受检查、调查", "按照规定使用出租汽车专用设备，不得遮挡、损坏、屏蔽出租汽车专用设备", "不得无故拒载、途中甩客、故意绕道、强行拼载", "网约车驾驶员不得巡游揽客、站点候客", "法律、法规规定的其他要求"]⟩
theorem rule_f6201bbfb285_18 (e : Evidence) :
    confirmed check_f6201bbfb285_18 e = true ↔ e.sameCase = true ∧ e.common check_f6201bbfb285_18.head = .yes ∧
      (∃ s ∈ check_f6201bbfb285_18.items, matched check_f6201bbfb285_18 e s = true) ∧
      (requiresAll check_f6201bbfb285_18.mode = true → ∀ s ∈ check_f6201bbfb285_18.items, accounted check_f6201bbfb285_18 e s = true) :=
  confirmed_iff check_f6201bbfb285_18 e
set_option maxRecDepth 4096 in
example : tests check_f6201bbfb285_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第三十四条（节选）　市、县(区)人民政府应当制定并落实下列居家养老服务激励政策:(一)以购买服务等形式,支持居家养老服务团队的建设与发展;(二)对招用就业困难人员的居家养老服务机构、康养联合体等给予补贴;(三)对进入居家养老服务机构、康养联合体工作的大专院校、职业(技工)院校毕业生给予入职奖励和补贴;(四)支持本市职业(技工)院校开设养老护理专业;(五)鼓励有条件的社会福利机构、大专院校、职业(技工)院校和培训机构建立居家养老服务实训基地;(六)组织开展居家养老服务从业人员职业技能培训,健全职业技能等级认定制度;(七)对照顾老年人的亲属或者聘用的家政人员,提供免费护理知识培训;(八)鼓励执业医师、注册护士到居家养老服务机构设置的医疗机构、康养联合体多点执业,对有相关专业特长的医师以及其他专业人员在居家养老服务机构开展疾病预防、养生指导等非治疗行为康养服务的给予奖励。
连续编号分项核对·逐项要求的履行记录
-/
def check_85b183fcd6e9_34 : Rule :=
  ⟨"市、县(区)人民政府应当制定并落实下列居家养老服务激励政策:", .duty, ["以购买服务等形式,支持居家养老服务团队的建设与发展", "对招用就业困难人员的居家养老服务机构、康养联合体等给予补贴", "对进入居家养老服务机构、康养联合体工作的大专院校、职业(技工)院校毕业生给予入职奖励和补贴", "支持本市职业(技工)院校开设养老护理专业", "鼓励有条件的社会福利机构、大专院校、职业(技工)院校和培训机构建立居家养老服务实训基地", "组织开展居家养老服务从业人员职业技能培训,健全职业技能等级认定制度", "对照顾老年人的亲属或者聘用的家政人员,提供免费护理知识培训", "鼓励执业医师、注册护士到居家养老服务机构设置的医疗机构、康养联合体多点执业,对有相关专业特长的医师以及其他专业人员在居家养老服务机构开展疾病预防、养生指导等非治疗行为康养服务的给予奖励"]⟩
theorem rule_85b183fcd6e9_34 (e : Evidence) :
    confirmed check_85b183fcd6e9_34 e = true ↔ e.sameCase = true ∧ e.common check_85b183fcd6e9_34.head = .yes ∧
      (∃ s ∈ check_85b183fcd6e9_34.items, matched check_85b183fcd6e9_34 e s = true) ∧
      (requiresAll check_85b183fcd6e9_34.mode = true → ∀ s ∈ check_85b183fcd6e9_34.items, accounted check_85b183fcd6e9_34 e s = true) :=
  confirmed_iff check_85b183fcd6e9_34 e
set_option maxRecDepth 4096 in
example : tests check_85b183fcd6e9_34 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第十九条（节选）　风景区内禁止下列活动:(一)危害文物安全、改变文物原状和周边环境;(二)以刻划涂污、钉挂和绑扎等方式损害景物或者设施;(三)开山、开荒、开矿、采石、采砂、修坟立碑等破坏景观、植被和地形地貌的活动;(四)在殡葬设施区外的公共区域或者野外放置骨灰容器;(五)烧荒或者在禁火区吸烟、燃香、烧纸、点烛等违法用火行为;(六)违反禁飞、限飞相关规定放飞低空飞行器;(七)擅自猎捕野生动物或者采集重点保护野生植物;(八)擅自引进、释放或者丢弃外来物种;(九)法律、法规规定的其他破坏风景名胜资源的活动。
连续编号分项核对·列举禁令的行为命中
-/
def check_c9b5e131215f_19 : Rule :=
  ⟨"风景区内禁止下列活动:", .prohibited, ["危害文物安全、改变文物原状和周边环境", "以刻划涂污、钉挂和绑扎等方式损害景物或者设施", "开山、开荒、开矿、采石、采砂、修坟立碑等破坏景观、植被和地形地貌的活动", "在殡葬设施区外的公共区域或者野外放置骨灰容器", "烧荒或者在禁火区吸烟、燃香、烧纸、点烛等违法用火行为", "违反禁飞、限飞相关规定放飞低空飞行器", "擅自猎捕野生动物或者采集重点保护野生植物", "擅自引进、释放或者丢弃外来物种", "法律、法规规定的其他破坏风景名胜资源的活动"]⟩
theorem rule_c9b5e131215f_19 (e : Evidence) :
    confirmed check_c9b5e131215f_19 e = true ↔ e.sameCase = true ∧ e.common check_c9b5e131215f_19.head = .yes ∧
      (∃ s ∈ check_c9b5e131215f_19.items, matched check_c9b5e131215f_19 e s = true) ∧
      (requiresAll check_c9b5e131215f_19.mode = true → ∀ s ∈ check_c9b5e131215f_19.items, accounted check_c9b5e131215f_19 e s = true) :=
  confirmed_iff check_c9b5e131215f_19 e
set_option maxRecDepth 4096 in
example : tests check_c9b5e131215f_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第八条（节选）　市、县（区）人民政府应当按照下列规定，鼓励、支持、引导海岛民宿产业高质量发展：（一）围绕乡村振兴战略，按照“一岛一品”、合理布局、有序发展的原则，推动海岛民宿在产品特色、错位发展、资源共享等方面提质升级，发挥集聚带动效应；（二）推进海岛民宿智慧化转型，提升数字化运营与智能化服务保障水平；（三）支持海岛民宿在建筑设计、空间布局、装修装饰、景观营造等方面，体现海岛人文特色；（四）鼓励海岛民宿经营者挖掘当地文化，打造渔耕文化、户外运动、摄影空间、民俗表演等海洋文化生活场景和离岛慢生活场所，拓展海岛民宿经营的产品与服务。
连续编号分项核对·列举事项的分项归属
-/
def check_2c5f88ec1d8a_8 : Rule :=
  ⟨"市、县（区）人民政府应当按照下列规定，鼓励、支持、引导海岛民宿产业高质量发展：", .candidate, ["围绕乡村振兴战略，按照“一岛一品”、合理布局、有序发展的原则，推动海岛民宿在产品特色、错位发展、资源共享等方面提质升级，发挥集聚带动效应", "推进海岛民宿智慧化转型，提升数字化运营与智能化服务保障水平", "支持海岛民宿在建筑设计、空间布局、装修装饰、景观营造等方面，体现海岛人文特色", "鼓励海岛民宿经营者挖掘当地文化，打造渔耕文化、户外运动、摄影空间、民俗表演等海洋文化生活场景和离岛慢生活场所，拓展海岛民宿经营的产品与服务"]⟩
theorem rule_2c5f88ec1d8a_8 (e : Evidence) :
    confirmed check_2c5f88ec1d8a_8 e = true ↔ e.sameCase = true ∧ e.common check_2c5f88ec1d8a_8.head = .yes ∧
      (∃ s ∈ check_2c5f88ec1d8a_8.items, matched check_2c5f88ec1d8a_8 e s = true) ∧
      (requiresAll check_2c5f88ec1d8a_8.mode = true → ∀ s ∈ check_2c5f88ec1d8a_8.items, accounted check_2c5f88ec1d8a_8 e s = true) :=
  confirmed_iff check_2c5f88ec1d8a_8 e
set_option maxRecDepth 4096 in
example : tests check_2c5f88ec1d8a_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第十八条（节选）　电梯使用单位按照下列规定予以确定:（一）新安装的电梯尚未移交的，建设单位为使用单位；（二）电梯属于一个所有权人所有且自行管理的，所有权人为使用单位；（三）电梯属于多个所有权人共有，共有人自行管理的，共有人为使用单位；共有人可以协议约定实际负责人履行电梯使用单位义务；（四）建（构）筑物所有权人以出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定建（构）筑物使用权人为使用单位；未约定的，建（构）筑物所有权人为使用单位；（五）电梯所有权人或者建（构）筑物使用权人委托物业服务企业或者其他管理人管理电梯的，受托人为使用单位。
连续编号分项核对·列举事项的分项归属
-/
def check_c08b5b96b71b_18 : Rule :=
  ⟨"电梯使用单位按照下列规定予以确定:", .candidate, ["新安装的电梯尚未移交的，建设单位为使用单位", "电梯属于一个所有权人所有且自行管理的，所有权人为使用单位", "电梯属于多个所有权人共有，共有人自行管理的，共有人为使用单位；共有人可以协议约定实际负责人履行电梯使用单位义务", "建（构）筑物所有权人以出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定建（构）筑物使用权人为使用单位；未约定的，建（构）筑物所有权人为使用单位", "电梯所有权人或者建（构）筑物使用权人委托物业服务企业或者其他管理人管理电梯的，受托人为使用单位"]⟩
theorem rule_c08b5b96b71b_18 (e : Evidence) :
    confirmed check_c08b5b96b71b_18 e = true ↔ e.sameCase = true ∧ e.common check_c08b5b96b71b_18.head = .yes ∧
      (∃ s ∈ check_c08b5b96b71b_18.items, matched check_c08b5b96b71b_18 e s = true) ∧
      (requiresAll check_c08b5b96b71b_18.mode = true → ∀ s ∈ check_c08b5b96b71b_18.items, accounted check_c08b5b96b71b_18 e s = true) :=
  confirmed_iff check_c08b5b96b71b_18 e
set_option maxRecDepth 4096 in
example : tests check_c08b5b96b71b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
