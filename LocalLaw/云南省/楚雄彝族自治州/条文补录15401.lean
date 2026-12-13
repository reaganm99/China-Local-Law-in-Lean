import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第七条（节选）　元谋人遗址保护管理机构履行下列职责：（一）参与编制、实施遗址保护和考古工作规划；（二）负责遗址日常保护和安全管理，开展监测、巡查、应急演练和安全隐患排查整治；（三）组织遗址相关文物及资料的征集、整理、收藏和陈列展示；（四）建立元谋人遗址信息数据库，开展学术研究和科普宣传教育；（五）加强与遗址相关的名称、标识和出土文物形象等文化品牌的建设和传播，做好相关知识产权的申请、使用、授权、保护和管理等工作；（六）协助考古调查、勘探和发掘等工作；（七）负责考古遗址公园的运营管理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_faceed255dce_7 : Rule :=
  ⟨"元谋人遗址保护管理机构履行下列职责：", .role, ["参与编制、实施遗址保护和考古工作规划", "负责遗址日常保护和安全管理，开展监测、巡查、应急演练和安全隐患排查整治", "组织遗址相关文物及资料的征集、整理、收藏和陈列展示", "建立元谋人遗址信息数据库，开展学术研究和科普宣传教育", "加强与遗址相关的名称、标识和出土文物形象等文化品牌的建设和传播，做好相关知识产权的申请、使用、授权、保护和管理等工作", "协助考古调查、勘探和发掘等工作", "负责考古遗址公园的运营管理"]⟩
theorem rule_faceed255dce_7 (e : Evidence) :
    confirmed check_faceed255dce_7 e = true ↔ e.sameCase = true ∧ e.common check_faceed255dce_7.head = .yes ∧
      (∃ s ∈ check_faceed255dce_7.items, matched check_faceed255dce_7 e s = true) ∧
      (requiresAll check_faceed255dce_7.mode = true → ∀ s ∈ check_faceed255dce_7.items, accounted check_faceed255dce_7 e s = true) :=
  confirmed_iff check_faceed255dce_7 e
set_option maxRecDepth 4096 in
example : tests check_faceed255dce_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十条（节选）　元谋人遗址保护对象包括：（一）遗址历史风貌和考古遗址公园规划范围内的自然环境；（二）遗址内出土和埋藏的古生物化石、古人类化石、地质沉积和古环境信息载体；（三）烧骨、烧土和炭屑等古人类用火活动遗物、遗迹；（四）石器、陶器和骨角器等与古人类活动相关的物质遗存；（五）具有保护价值的考古探沟、探方和剖面等。
连续编号分项核对·列举事项的分项归属
-/
def check_faceed255dce_10 : Rule :=
  ⟨"元谋人遗址保护对象包括：", .candidate, ["遗址历史风貌和考古遗址公园规划范围内的自然环境", "遗址内出土和埋藏的古生物化石、古人类化石、地质沉积和古环境信息载体", "烧骨、烧土和炭屑等古人类用火活动遗物、遗迹", "石器、陶器和骨角器等与古人类活动相关的物质遗存", "具有保护价值的考古探沟、探方和剖面等"]⟩
theorem rule_faceed255dce_10 (e : Evidence) :
    confirmed check_faceed255dce_10 e = true ↔ e.sameCase = true ∧ e.common check_faceed255dce_10.head = .yes ∧
      (∃ s ∈ check_faceed255dce_10.items, matched check_faceed255dce_10 e s = true) ∧
      (requiresAll check_faceed255dce_10.mode = true → ∀ s ∈ check_faceed255dce_10.items, accounted check_faceed255dce_10 e s = true) :=
  confirmed_iff check_faceed255dce_10 e
set_option maxRecDepth 4096 in
example : tests check_faceed255dce_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十二条（节选）　在元谋人遗址保护范围内，禁止下列行为：（一）刻划、涂污文物本体，破坏、损毁文物保护单位标志、界桩和遗址保护、展示等设施；（二）破坏考古探沟、探方、剖面、古人类活动遗存和古生物化石；（三）放牧、焚烧等改变遗址自然风貌的行为；（四）取土、采矿、垦荒和倾倒废弃物等危害遗址安全的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_faceed255dce_12 : Rule :=
  ⟨"在元谋人遗址保护范围内，禁止下列行为：", .prohibited, ["刻划、涂污文物本体，破坏、损毁文物保护单位标志、界桩和遗址保护、展示等设施", "破坏考古探沟、探方、剖面、古人类活动遗存和古生物化石", "放牧、焚烧等改变遗址自然风貌的行为", "取土、采矿、垦荒和倾倒废弃物等危害遗址安全的行为"]⟩
theorem rule_faceed255dce_12 (e : Evidence) :
    confirmed check_faceed255dce_12 e = true ↔ e.sameCase = true ∧ e.common check_faceed255dce_12.head = .yes ∧
      (∃ s ∈ check_faceed255dce_12.items, matched check_faceed255dce_12 e s = true) ∧
      (requiresAll check_faceed255dce_12.mode = true → ∀ s ∈ check_faceed255dce_12.items, accounted check_faceed255dce_12 e s = true) :=
  confirmed_iff check_faceed255dce_12 e
set_option maxRecDepth 4096 in
example : tests check_faceed255dce_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第七条（节选）　州、县（市）人民政府可以依照本条例确定本行政区域内的城乡特色风貌，应当采取下列措施加强城乡特色风貌的规划、建设和管理：（一）编制城乡特色风貌专项规划，或者在编制、修改城市规划、乡（镇）规划、村庄规划时，设置特色风貌规划专篇；（二）划定城乡特色风貌的规划、建设和管理控制区（以下简称城乡特色风貌控制区），并向社会公布；（三）制定特色风貌的规划、建设标准和设计技术导则。
连续编号分项核对·列举事项的分项归属
-/
def check_0425870c453e_7 : Rule :=
  ⟨"州、县（市）人民政府可以依照本条例确定本行政区域内的城乡特色风貌，应当采取下列措施加强城乡特色风貌的规划、建设和管理：", .candidate, ["编制城乡特色风貌专项规划，或者在编制、修改城市规划、乡（镇）规划、村庄规划时，设置特色风貌规划专篇", "划定城乡特色风貌的规划、建设和管理控制区（以下简称城乡特色风貌控制区），并向社会公布", "制定特色风貌的规划、建设标准和设计技术导则"]⟩
theorem rule_0425870c453e_7 (e : Evidence) :
    confirmed check_0425870c453e_7 e = true ↔ e.sameCase = true ∧ e.common check_0425870c453e_7.head = .yes ∧
      (∃ s ∈ check_0425870c453e_7.items, matched check_0425870c453e_7 e s = true) ∧
      (requiresAll check_0425870c453e_7.mode = true → ∀ s ∈ check_0425870c453e_7.items, accounted check_0425870c453e_7 e s = true) :=
  confirmed_iff check_0425870c453e_7 e
set_option maxRecDepth 4096 in
example : tests check_0425870c453e_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十四条（节选）　公安机关在城镇规划区发现下列行为，应当制止，依法处理后，将必要证据移交城市管理综合行政执法机构查处：（一）履带车、齿轮车、铁轮车等可能损坏路面的车辆未采取防护措施擅自在城镇道路行驶；（二）运输车辆车轮带泥行驶、沿途遗撒、泄漏污染路面；（三）车辆毁损树木、绿化及其他市政公用设施。
连续编号分项核对·列举事项的分项归属
-/
def check_64ed5c446ae3_24 : Rule :=
  ⟨"公安机关在城镇规划区发现下列行为，应当制止，依法处理后，将必要证据移交城市管理综合行政执法机构查处：", .candidate, ["履带车、齿轮车、铁轮车等可能损坏路面的车辆未采取防护措施擅自在城镇道路行驶", "运输车辆车轮带泥行驶、沿途遗撒、泄漏污染路面", "车辆毁损树木、绿化及其他市政公用设施"]⟩
theorem rule_64ed5c446ae3_24 (e : Evidence) :
    confirmed check_64ed5c446ae3_24 e = true ↔ e.sameCase = true ∧ e.common check_64ed5c446ae3_24.head = .yes ∧
      (∃ s ∈ check_64ed5c446ae3_24.items, matched check_64ed5c446ae3_24 e s = true) ∧
      (requiresAll check_64ed5c446ae3_24.mode = true → ∀ s ∈ check_64ed5c446ae3_24.items, accounted check_64ed5c446ae3_24 e s = true) :=
  confirmed_iff check_64ed5c446ae3_24 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十六条（节选）　禁止下列危害市政公用设施的行为:（一）擅自挖掘、拆除、移动、损坏市政公用设施；（二）擅自接用道路照明电源、给排水管、消防等设施；（三）在地下管廊、管道上钻探、打桩、堆压物品；（四）擅自设置道路出入口、路沿石边坡；（五）占压、堵塞、损坏无障碍、给排水、防洪等设施、设备；（六）移动、毁损窨井盖、路名牌、环境卫生等设施；（七）擅自安装或者拉设外露、架空管线；（八）其他危害市政公用设施的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_64ed5c446ae3_26 : Rule :=
  ⟨"禁止下列危害市政公用设施的行为:", .prohibited, ["擅自挖掘、拆除、移动、损坏市政公用设施", "擅自接用道路照明电源、给排水管、消防等设施", "在地下管廊、管道上钻探、打桩、堆压物品", "擅自设置道路出入口、路沿石边坡", "占压、堵塞、损坏无障碍、给排水、防洪等设施、设备", "移动、毁损窨井盖、路名牌、环境卫生等设施", "擅自安装或者拉设外露、架空管线", "其他危害市政公用设施的行为"]⟩
theorem rule_64ed5c446ae3_26 (e : Evidence) :
    confirmed check_64ed5c446ae3_26 e = true ↔ e.sameCase = true ∧ e.common check_64ed5c446ae3_26.head = .yes ∧
      (∃ s ∈ check_64ed5c446ae3_26.items, matched check_64ed5c446ae3_26 e s = true) ∧
      (requiresAll check_64ed5c446ae3_26.mode = true → ∀ s ∈ check_64ed5c446ae3_26.items, accounted check_64ed5c446ae3_26 e s = true) :=
  confirmed_iff check_64ed5c446ae3_26 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十六条（节选）　有下列行为之一的，由城市管理综合执法机构或者乡（镇）人民政府予以处罚：（一）违反第二十二条、第二十六条规定的，责令限期改正，对个人可以处200元以上1000元以下的罚款，对单位可以处2000元以上1万元以下的罚款；造成损失的，依法承担赔偿责任；（二）违反第二十五条规定的，责令改正，可以处50元以上200元以下罚款；拒不改正的，清除障碍物或者扣押相关物品、工具，并处500元以上2000元以下罚款；（三）违反第三十一条规定的，责令改正，可以处50元以上200元以下罚款；情节较重的，并处500元以上2000元以下罚款；情节严重的，处5000元以上2万元以下罚款；造成损失的，依法承担赔偿责任；（四）违反第三十三条规定的，责令限期改正或者拆除，拒不改正或者拆除的，强制拆除，并对个人处200元以上1000元以下罚款，对单位处2000元以上1万元以下罚款，拆除费用由当事人承担；（五）违反第四十条规定的，责令改正，可以处20元以上100元以下罚款，情节严重的，处200元以上1000元以下罚款，造成损失的，依法承担赔偿责任。
连续编号分项核对·择一事由的触发
-/
def check_64ed5c446ae3_56 : Rule :=
  ⟨"有下列行为之一的，由城市管理综合执法机构或者乡（镇）人民政府予以处罚：", .reason, ["违反第二十二条、第二十六条规定的，责令限期改正，对个人可以处200元以上1000元以下的罚款，对单位可以处2000元以上1万元以下的罚款；造成损失的，依法承担赔偿责任", "违反第二十五条规定的，责令改正，可以处50元以上200元以下罚款；拒不改正的，清除障碍物或者扣押相关物品、工具，并处500元以上2000元以下罚款", "违反第三十一条规定的，责令改正，可以处50元以上200元以下罚款；情节较重的，并处500元以上2000元以下罚款；情节严重的，处5000元以上2万元以下罚款；造成损失的，依法承担赔偿责任", "违反第三十三条规定的，责令限期改正或者拆除，拒不改正或者拆除的，强制拆除，并对个人处200元以上1000元以下罚款，对单位处2000元以上1万元以下罚款，拆除费用由当事人承担", "违反第四十条规定的，责令改正，可以处20元以上100元以下罚款，情节严重的，处200元以上1000元以下罚款，造成损失的，依法承担赔偿责任"]⟩
theorem rule_64ed5c446ae3_56 (e : Evidence) :
    confirmed check_64ed5c446ae3_56 e = true ↔ e.sameCase = true ∧ e.common check_64ed5c446ae3_56.head = .yes ∧
      (∃ s ∈ check_64ed5c446ae3_56.items, matched check_64ed5c446ae3_56 e s = true) ∧
      (requiresAll check_64ed5c446ae3_56.mode = true → ∀ s ∈ check_64ed5c446ae3_56.items, accounted check_64ed5c446ae3_56 e s = true) :=
  confirmed_iff check_64ed5c446ae3_56 e
set_option maxRecDepth 4096 in
example : tests check_64ed5c446ae3_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十一条（节选）　倡导、鼓励下列绿色环保、健康生活文明行为：（一）节约水、电、油、气等资源，减少使用一次性生活用品；（二）出行时优先选择步行、骑行或者乘坐公共交通工具；（三）参与垃圾减量，分类投放垃圾，支持垃圾资源化利用；（四）珍惜粮食，践行“光盘行动”；（五）合理膳食，积极参与全民健身、全民阅读等活动，保持身心健康；（六）讲究卫生，勤于洗手，推行分餐制，使用公筷公勺，减少疾病传播。
连续编号分项核对·列举事项的分项归属
-/
def check_5982e5ac7c04_11 : Rule :=
  ⟨"倡导、鼓励下列绿色环保、健康生活文明行为：", .candidate, ["节约水、电、油、气等资源，减少使用一次性生活用品", "出行时优先选择步行、骑行或者乘坐公共交通工具", "参与垃圾减量，分类投放垃圾，支持垃圾资源化利用", "珍惜粮食，践行“光盘行动”", "合理膳食，积极参与全民健身、全民阅读等活动，保持身心健康", "讲究卫生，勤于洗手，推行分餐制，使用公筷公勺，减少疾病传播"]⟩
theorem rule_5982e5ac7c04_11 (e : Evidence) :
    confirmed check_5982e5ac7c04_11 e = true ↔ e.sameCase = true ∧ e.common check_5982e5ac7c04_11.head = .yes ∧
      (∃ s ∈ check_5982e5ac7c04_11.items, matched check_5982e5ac7c04_11 e s = true) ∧
      (requiresAll check_5982e5ac7c04_11.mode = true → ∀ s ∈ check_5982e5ac7c04_11.items, accounted check_5982e5ac7c04_11 e s = true) :=
  confirmed_iff check_5982e5ac7c04_11 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第十七条（节选）　倡导、鼓励下列乡风文明行为：（一）遵守村规民约，邻里和谐互助；（二）保持村庄、房前屋后和庭院整洁有序；（三）农村家畜家禽圈养，不随意排放畜禽粪便；（四）规范投放生活垃圾和排放生活污水；（五）婚事新办，不索要、收受高额彩礼；（六）厚养薄葬，文明祭祀，自觉抵制封建迷信。
连续编号分项核对·列举事项的分项归属
-/
def check_5982e5ac7c04_17 : Rule :=
  ⟨"倡导、鼓励下列乡风文明行为：", .candidate, ["遵守村规民约，邻里和谐互助", "保持村庄、房前屋后和庭院整洁有序", "农村家畜家禽圈养，不随意排放畜禽粪便", "规范投放生活垃圾和排放生活污水", "婚事新办，不索要、收受高额彩礼", "厚养薄葬，文明祭祀，自觉抵制封建迷信"]⟩
theorem rule_5982e5ac7c04_17 (e : Evidence) :
    confirmed check_5982e5ac7c04_17 e = true ↔ e.sameCase = true ∧ e.common check_5982e5ac7c04_17.head = .yes ∧
      (∃ s ∈ check_5982e5ac7c04_17.items, matched check_5982e5ac7c04_17 e s = true) ∧
      (requiresAll check_5982e5ac7c04_17.mode = true → ∀ s ∈ check_5982e5ac7c04_17.items, accounted check_5982e5ac7c04_17 e s = true) :=
  confirmed_iff check_5982e5ac7c04_17 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二十三条（节选）　州、县（市）人民政府有关主管部门和单位应当按照职责做好下列文明行为促进工作：（一）教育主管部门和教育机构应当将文明行为规范纳入教育教学，开展文明校园创建和文明教育实践活动，加强师德师风建设，提升学生文明素质，预防校园欺凌事件，营造安全、文明、健康的育人环境；（二）城管部门应当加强巡查监管，及时劝阻、有效制止和依法处罚不文明行为，整治市容市貌，提升城市文明水平；（三）卫生健康主管部门应当加强公共场所卫生监管，指导医疗机构加强医德医风建设，优化服务流程，加强医患沟通，维护有序就医环境；（四）公安机关交通管理部门应当加强道路交通法律法规和安全知识宣传教育，及时制止交通不文明行为；（五）民政、生态环境、交通运输、文化旅游、市场监督管理、网络监管等部门，应当建立信息共享机制，建立健全日常检查制度，及时发现、制止不文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_5982e5ac7c04_23 : Rule :=
  ⟨"州、县（市）人民政府有关主管部门和单位应当按照职责做好下列文明行为促进工作：", .candidate, ["教育主管部门和教育机构应当将文明行为规范纳入教育教学，开展文明校园创建和文明教育实践活动，加强师德师风建设，提升学生文明素质，预防校园欺凌事件，营造安全、文明、健康的育人环境", "城管部门应当加强巡查监管，及时劝阻、有效制止和依法处罚不文明行为，整治市容市貌，提升城市文明水平", "卫生健康主管部门应当加强公共场所卫生监管，指导医疗机构加强医德医风建设，优化服务流程，加强医患沟通，维护有序就医环境", "公安机关交通管理部门应当加强道路交通法律法规和安全知识宣传教育，及时制止交通不文明行为", "民政、生态环境、交通运输、文化旅游、市场监督管理、网络监管等部门，应当建立信息共享机制，建立健全日常检查制度，及时发现、制止不文明行为"]⟩
theorem rule_5982e5ac7c04_23 (e : Evidence) :
    confirmed check_5982e5ac7c04_23 e = true ↔ e.sameCase = true ∧ e.common check_5982e5ac7c04_23.head = .yes ∧
      (∃ s ∈ check_5982e5ac7c04_23.items, matched check_5982e5ac7c04_23 e s = true) ∧
      (requiresAll check_5982e5ac7c04_23.mode = true → ∀ s ∈ check_5982e5ac7c04_23.items, accounted check_5982e5ac7c04_23 e s = true) :=
  confirmed_iff check_5982e5ac7c04_23 e
set_option maxRecDepth 4096 in
example : tests check_5982e5ac7c04_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十三条（节选）　外缘边界线按照下列要求划定：（一）有堤防的河段，中型堤防以堤身和堤脚外延120米至260米；小型堤防以堤身和堤脚外延55米至130米；（二）无堤防的河段，以历史最高洪水位线或者设计洪水位线外延5米至30米作为外缘边界线；（三）水库库区以校核洪水位外延100米至300米；（四）大型水库主坝下游坡脚和坝肩外延500米，副坝下游坡脚和坝肩外延350米；中型水库大坝下游坡脚和坝肩外延300米；小型水库大坝下游坡脚和坝肩外延150米至200米；溢洪道、泄水涵、消力池等附属建筑物两侧各外延60米至220米；（五）城镇公共景观水体所在绿地外沿线作为外缘边界线。
连续编号分项核对·列举事项的分项归属
-/
def check_bb2e60a752e5_13 : Rule :=
  ⟨"外缘边界线按照下列要求划定：", .candidate, ["有堤防的河段，中型堤防以堤身和堤脚外延120米至260米；小型堤防以堤身和堤脚外延55米至130米", "无堤防的河段，以历史最高洪水位线或者设计洪水位线外延5米至30米作为外缘边界线", "水库库区以校核洪水位外延100米至300米", "大型水库主坝下游坡脚和坝肩外延500米，副坝下游坡脚和坝肩外延350米；中型水库大坝下游坡脚和坝肩外延300米；小型水库大坝下游坡脚和坝肩外延150米至200米；溢洪道、泄水涵、消力池等附属建筑物两侧各外延60米至220米", "城镇公共景观水体所在绿地外沿线作为外缘边界线"]⟩
theorem rule_bb2e60a752e5_13 (e : Evidence) :
    confirmed check_bb2e60a752e5_13 e = true ↔ e.sameCase = true ∧ e.common check_bb2e60a752e5_13.head = .yes ∧
      (∃ s ∈ check_bb2e60a752e5_13.items, matched check_bb2e60a752e5_13 e s = true) ∧
      (requiresAll check_bb2e60a752e5_13.mode = true → ∀ s ∈ check_bb2e60a752e5_13.items, accounted check_bb2e60a752e5_13 e s = true) :=
  confirmed_iff check_bb2e60a752e5_13 e
set_option maxRecDepth 4096 in
example : tests check_bb2e60a752e5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十六条（节选）　下列区域应当划为控制利用区：（一）开发利用程度相对较高，需要控制或减少其开发利用强度，避免对防洪安全、河势稳定、供水安全、航道稳定等造成不利影响的区域；（二）重要险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区、水土流失严重区等需要控制开发利用的区域；（三）位于国家公园、自然保护区、风景名胜区的一般管控区域，一般湿地等未纳入生态红线范围，但需要控制开发利用的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_bb2e60a752e5_16 : Rule :=
  ⟨"下列区域应当划为控制利用区：", .candidate, ["开发利用程度相对较高，需要控制或减少其开发利用强度，避免对防洪安全、河势稳定、供水安全、航道稳定等造成不利影响的区域", "重要险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区、水土流失严重区等需要控制开发利用的区域", "位于国家公园、自然保护区、风景名胜区的一般管控区域，一般湿地等未纳入生态红线范围，但需要控制开发利用的区域"]⟩
theorem rule_bb2e60a752e5_16 (e : Evidence) :
    confirmed check_bb2e60a752e5_16 e = true ↔ e.sameCase = true ∧ e.common check_bb2e60a752e5_16.head = .yes ∧
      (∃ s ∈ check_bb2e60a752e5_16.items, matched check_bb2e60a752e5_16 e s = true) ∧
      (requiresAll check_bb2e60a752e5_16.mode = true → ∀ s ∈ check_bb2e60a752e5_16.items, accounted check_bb2e60a752e5_16 e s = true) :=
  confirmed_iff check_bb2e60a752e5_16 e
set_option maxRecDepth 4096 in
example : tests check_bb2e60a752e5_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
