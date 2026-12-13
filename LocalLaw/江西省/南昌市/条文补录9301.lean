import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文节选
第四条（节选）　下列规范性文件，应当报送市人民代表大会常务委员会备案：（一）市人民政府制定的规章；（二）市人民政府及其办公室制定的规范性文件；（三）市监察委员会制定的规范性文件；（四）市中级人民法院、市人民检察院制定的规范性文件；（五）县（区）人民代表大会及其常务委员会制定的规范性文件；（六）其他应当依法向市人民代表大会常务委员会报送备案的规范性文件。
按项核对办理要求
-/
def check_9c1d506c6f19_4 : Rule :=
  ⟨"下列规范性文件，应当报送市人民代表大会常务委员会备案：", .duty, ["市人民政府制定的规章", "市人民政府及其办公室制定的规范性文件", "市监察委员会制定的规范性文件", "市中级人民法院、市人民检察院制定的规范性文件", "县（区）人民代表大会及其常务委员会制定的规范性文件", "其他应当依法向市人民代表大会常务委员会报送备案的规范性文件"]⟩
theorem rule_9c1d506c6f19_4 (i : Nat) (e : Evidence) :
    review check_9c1d506c6f19_4 i e = positive check_9c1d506c6f19_4.mode ↔
    e.scope check_9c1d506c6f19_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c1d506c6f19_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c1d506c6f19_4 i e
example : tests check_9c1d506c6f19_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第十三条（节选）　建成五十年以上，未确定公布为文物保护单位，也未登记为不可移动文物，符合以下条件之一的建（构）筑物，市、县人民政府可以确定公布为历史建筑：（一）与重要历史事件、历史名人相关联；（二）在城市发展与建设史上具有代表性；（三）在某一行业发展史上具有代表性；（四）具有纪念、教育等历史文化意义；（五）反映一定时期的建筑设计风格，具有典型性；（六）建筑样式具有一定的艺术特色和价值；（七）反映所在地域或者民族的建筑艺术特点；（八）在城市或者乡村一定地域内具有标志性或者象征性，具有群体心理认同感；（九）著名建筑师的代表作品；（十）建筑材料、结构、施工技术反映当时的建筑工程技术和科技水平；（十一）建筑形体组合或者空间布局在一定时期具有先进性；（十二）具有其他价值特色的建筑。
按项核对择一事由
-/
def check_1b54e1fab548_13 : Rule :=
  ⟨"建成五十年以上，未确定公布为文物保护单位，也未登记为不可移动文物，符合以下条件之一的建（构）筑物，市、县人民政府可以确定公布为历史建筑：", .trigger, ["与重要历史事件、历史名人相关联", "在城市发展与建设史上具有代表性", "在某一行业发展史上具有代表性", "具有纪念、教育等历史文化意义", "反映一定时期的建筑设计风格，具有典型性", "建筑样式具有一定的艺术特色和价值", "反映所在地域或者民族的建筑艺术特点", "在城市或者乡村一定地域内具有标志性或者象征性，具有群体心理认同感", "著名建筑师的代表作品", "建筑材料、结构、施工技术反映当时的建筑工程技术和科技水平", "建筑形体组合或者空间布局在一定时期具有先进性", "具有其他价值特色的建筑"]⟩
theorem rule_1b54e1fab548_13 (i : Nat) (e : Evidence) :
    review check_1b54e1fab548_13 i e = positive check_1b54e1fab548_13.mode ↔
    e.scope check_1b54e1fab548_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b54e1fab548_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b54e1fab548_13 i e
example : tests check_1b54e1fab548_13 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十二条（节选）　非居民用户超计划用水的，按照下列标准缴纳累进加价水费：（一）超计划用水30％以内的，超出部分按照水价1倍缴纳；（二）超计划用水31％至50％的，超出部分按照水价2倍缴纳；（三）超计划用水51％至100％的，超出部分按照水价3倍缴纳；（四）超计划用水100％以上的，超出部分按照水价4倍缴纳。
按项核对办理规定
-/
def check_76fc65901529_42 : Rule :=
  ⟨"非居民用户超计划用水的，按照下列标准缴纳累进加价水费：", .standard, ["超计划用水30％以内的，超出部分按照水价1倍缴纳", "超计划用水31％至50％的，超出部分按照水价2倍缴纳", "超计划用水51％至100％的，超出部分按照水价3倍缴纳", "超计划用水100％以上的，超出部分按照水价4倍缴纳"]⟩
theorem rule_76fc65901529_42 (i : Nat) (e : Evidence) :
    review check_76fc65901529_42 i e = positive check_76fc65901529_42.mode ↔
    e.scope check_76fc65901529_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76fc65901529_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_76fc65901529_42 i e
example : tests check_76fc65901529_42 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十八条（节选）　鼓励和提倡下列项目配套建设再生水利用设施：（一）建筑面积在3万平方米以上的机关和教育、科研、文化、卫生体育等社会事业设施；（二）建筑面积在5万平方米以上或者可回收水量在每日750立方米以上的居住区、建筑区；（三）污水处理厂。
按项核对政策支持
-/
def check_76fc65901529_48 : Rule :=
  ⟨"鼓励和提倡下列项目配套建设再生水利用设施：", .support, ["建筑面积在3万平方米以上的机关和教育、科研、文化、卫生体育等社会事业设施", "建筑面积在5万平方米以上或者可回收水量在每日750立方米以上的居住区、建筑区", "污水处理厂"]⟩
theorem rule_76fc65901529_48 (i : Nat) (e : Evidence) :
    review check_76fc65901529_48 i e = positive check_76fc65901529_48.mode ↔
    e.scope check_76fc65901529_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76fc65901529_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_76fc65901529_48 i e
example : tests check_76fc65901529_48 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第十三条（节选）　建设单位、施工单位或者运输单位向施工场地外处置建筑垃圾的，应当持下列有关材料向工程所在地的区城市管理主管部门申请办理建筑垃圾处置证：（一）书面申请，写明建设单位、施工单位、运输单位名称，工程项目名称，施工地址，建筑垃圾种类和数量，运输时间，运输路线，建筑垃圾消纳场或者综合利用场地名称；（二）发展改革、国土资源、城乡规划、城乡建设、住房保障和房产管理等行政管理部门核发的相关文件；（三）建筑垃圾排放量以及可以核算的相关资料；（四）建筑垃圾消纳场或者综合利用企业同意处置建筑垃圾的证明材料；（五）建筑垃圾运输合同；（六）建筑垃圾分类处置的方案；（七）运输单位企业法人营业执照、道路运输经营许可证、道路运输证和机动车行驶证；（八）运输单位具有适度规模运输车辆以及与其相适应的车辆停放场地的证明文件；（九）运输车辆具备全密闭运输机械装置或者密闭苫盖装置，安装行驶记录、卫星定位等电子装置和相应的建筑垃圾分类运输设备的证明文件；（十）运输车辆运营、安全、质量、保养和管理制度。
按项核对办理要求
-/
def check_d6e0ab594e11_13 : Rule :=
  ⟨"建设单位、施工单位或者运输单位向施工场地外处置建筑垃圾的，应当持下列有关材料向工程所在地的区城市管理主管部门申请办理建筑垃圾处置证：", .duty, ["书面申请，写明建设单位、施工单位、运输单位名称，工程项目名称，施工地址，建筑垃圾种类和数量，运输时间，运输路线，建筑垃圾消纳场或者综合利用场地名称", "发展改革、国土资源、城乡规划、城乡建设、住房保障和房产管理等行政管理部门核发的相关文件", "建筑垃圾排放量以及可以核算的相关资料", "建筑垃圾消纳场或者综合利用企业同意处置建筑垃圾的证明材料", "建筑垃圾运输合同", "建筑垃圾分类处置的方案", "运输单位企业法人营业执照、道路运输经营许可证、道路运输证和机动车行驶证", "运输单位具有适度规模运输车辆以及与其相适应的车辆停放场地的证明文件", "运输车辆具备全密闭运输机械装置或者密闭苫盖装置，安装行驶记录、卫星定位等电子装置和相应的建筑垃圾分类运输设备的证明文件", "运输车辆运营、安全、质量、保养和管理制度"]⟩
theorem rule_d6e0ab594e11_13 (i : Nat) (e : Evidence) :
    review check_d6e0ab594e11_13 i e = positive check_d6e0ab594e11_13.mode ↔
    e.scope check_d6e0ab594e11_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d6e0ab594e11_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d6e0ab594e11_13 i e
example : tests check_d6e0ab594e11_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二十四条（节选）　禁止在下列区域消纳建筑垃圾：（一）基本农田和生态公益林地；（二）河流、湖泊、水库、渠道等保护范围；（三）地下水集中供水水源地及补给区；（四）泄洪道及其周边区域；（五）法律、法规规定的其他区域。
按项核对明列禁止
-/
def check_d6e0ab594e11_24 : Rule :=
  ⟨"禁止在下列区域消纳建筑垃圾：", .ban, ["基本农田和生态公益林地", "河流、湖泊、水库、渠道等保护范围", "地下水集中供水水源地及补给区", "泄洪道及其周边区域", "法律、法规规定的其他区域"]⟩
theorem rule_d6e0ab594e11_24 (i : Nat) (e : Evidence) :
    review check_d6e0ab594e11_24 i e = positive check_d6e0ab594e11_24.mode ↔
    e.scope check_d6e0ab594e11_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d6e0ab594e11_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d6e0ab594e11_24 i e
example : tests check_d6e0ab594e11_24 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第八条（节选）　村（居)民委员会应当做好下列居家养老服务工作：（一）登记老年人基本信息，调查老年人服务需求，建立独居、空巢、留守老年人巡访台账；（二）协助乡（镇）人民政府和街道办事处做好社区居家养老服务设施管理和政府购买服务工作；（三）协助建立基层老年人协会、居家养老志愿者服务队伍，开展互助养老、文化娱乐、体育健身等活动；（四）教育和推动村（居）民依法履行家庭赡养、扶养义务。
按项核对办理要求
-/
def check_4883b5fc2504_8 : Rule :=
  ⟨"村（居)民委员会应当做好下列居家养老服务工作：", .duty, ["登记老年人基本信息，调查老年人服务需求，建立独居、空巢、留守老年人巡访台账", "协助乡（镇）人民政府和街道办事处做好社区居家养老服务设施管理和政府购买服务工作", "协助建立基层老年人协会、居家养老志愿者服务队伍，开展互助养老、文化娱乐、体育健身等活动", "教育和推动村（居）民依法履行家庭赡养、扶养义务"]⟩
theorem rule_4883b5fc2504_8 (i : Nat) (e : Evidence) :
    review check_4883b5fc2504_8 i e = positive check_4883b5fc2504_8.mode ↔
    e.scope check_4883b5fc2504_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4883b5fc2504_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4883b5fc2504_8 i e
example : tests check_4883b5fc2504_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第十二条（节选）　倡导下列文明行为：（一）以群众喜闻乐见、积极健康的文明方式开展节庆活动；（二）文明婚庆喜庆，不攀比铺张，拒绝高价彩礼，减轻人情负担；（三）移风易俗，文明节俭办丧，节地生态安葬，以鲜花祭奠、植树祭奠、网络祭奠、清扫墓碑、诵读祭文等方式开展文明祭祀；（四）崇尚科学，不参与封建迷信活动；（五）合理消费,节约水、电、燃油、天然气等资源；（六）垃圾分类投放；（七）文明用餐，注重餐桌礼仪，不酗酒，珍惜粮食，餐后将剩余食物打包；（八）在公共场所衣着得体，不袒胸赤膊，不大声喧哗，不说粗话脏话；（九）等候服务依次排队，乘坐电梯先下后上；（十）规范停放公共自行车和互联网租赁自行车，不随意丢弃或者损坏；（十一）乘坐城市公共交通工具时，遵守乘车规则，主动为老、弱、病、残、孕、幼和怀抱婴儿乘客让座；（十二）遵循文明旅游规范，尊重当地风俗习惯、文化传统和宗教信仰；（十三）文明上网，树立网络道德意识，自觉抵御网络谣言，不浏览不良信息，不破坏网络秩序，不沉溺虚拟时空；（十四）对文明行为及时以鼓掌、竖大拇指或者其他方式进行精神鼓励；（十五）法律、法规倡导的其他文明行为。
按项核对政策支持
-/
def check_ba6bf778f9ca_12 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["以群众喜闻乐见、积极健康的文明方式开展节庆活动", "文明婚庆喜庆，不攀比铺张，拒绝高价彩礼，减轻人情负担", "移风易俗，文明节俭办丧，节地生态安葬，以鲜花祭奠、植树祭奠、网络祭奠、清扫墓碑、诵读祭文等方式开展文明祭祀", "崇尚科学，不参与封建迷信活动", "合理消费,节约水、电、燃油、天然气等资源", "垃圾分类投放", "文明用餐，注重餐桌礼仪，不酗酒，珍惜粮食，餐后将剩余食物打包", "在公共场所衣着得体，不袒胸赤膊，不大声喧哗，不说粗话脏话", "等候服务依次排队，乘坐电梯先下后上", "规范停放公共自行车和互联网租赁自行车，不随意丢弃或者损坏", "乘坐城市公共交通工具时，遵守乘车规则，主动为老、弱、病、残、孕、幼和怀抱婴儿乘客让座", "遵循文明旅游规范，尊重当地风俗习惯、文化传统和宗教信仰", "文明上网，树立网络道德意识，自觉抵御网络谣言，不浏览不良信息，不破坏网络秩序，不沉溺虚拟时空", "对文明行为及时以鼓掌、竖大拇指或者其他方式进行精神鼓励", "法律、法规倡导的其他文明行为"]⟩
theorem rule_ba6bf778f9ca_12 (i : Nat) (e : Evidence) :
    review check_ba6bf778f9ca_12 i e = positive check_ba6bf778f9ca_12.mode ↔
    e.scope check_ba6bf778f9ca_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba6bf778f9ca_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba6bf778f9ca_12 i e
example : tests check_ba6bf778f9ca_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十条（节选）　财政性科学技术资金应当主要用于下列事项的投入：（一）科学技术基础条件与设施建设；（二）基础研究；（三）对经济建设和社会发展具有战略性、基础性、前瞻性作用的前沿技术研究、社会公益性技术研究和重大共性关键技术研究；（四）重大共性关键技术应用和高新技术产业化示范；（五）农业新品种、新技术的研究开发和农业科学技术成果的应用、推广；（六）科学技术普及。
按项核对办理要求
-/
def check_6314b74d9d4b_20 : Rule :=
  ⟨"财政性科学技术资金应当主要用于下列事项的投入：", .duty, ["科学技术基础条件与设施建设", "基础研究", "对经济建设和社会发展具有战略性、基础性、前瞻性作用的前沿技术研究、社会公益性技术研究和重大共性关键技术研究", "重大共性关键技术应用和高新技术产业化示范", "农业新品种、新技术的研究开发和农业科学技术成果的应用、推广", "科学技术普及"]⟩
theorem rule_6314b74d9d4b_20 (i : Nat) (e : Evidence) :
    review check_6314b74d9d4b_20 i e = positive check_6314b74d9d4b_20.mode ↔
    e.scope check_6314b74d9d4b_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6314b74d9d4b_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6314b74d9d4b_20 i e
example : tests check_6314b74d9d4b_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十条（节选）　粉煤灰排放单位应当采取措施防治环境污染，并按照下列规定加强贮灰场的管理：（一）露天贮灰场应当采取覆盖、固化或者其他措施，防止扬尘、流失、渗漏；（二）配备挖灰、装灰机具和喷淋等设施，并保证正常运行；（三）修建进出贮灰场的道路，为运输粉煤灰创造必要的条件。
按项核对办理要求
-/
def check_9c8449e245f8_10 : Rule :=
  ⟨"粉煤灰排放单位应当采取措施防治环境污染，并按照下列规定加强贮灰场的管理：", .duty, ["露天贮灰场应当采取覆盖、固化或者其他措施，防止扬尘、流失、渗漏", "配备挖灰、装灰机具和喷淋等设施，并保证正常运行", "修建进出贮灰场的道路，为运输粉煤灰创造必要的条件"]⟩
theorem rule_9c8449e245f8_10 (i : Nat) (e : Evidence) :
    review check_9c8449e245f8_10 i e = positive check_9c8449e245f8_10.mode ↔
    e.scope check_9c8449e245f8_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c8449e245f8_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c8449e245f8_10 i e
example : tests check_9c8449e245f8_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二十二条（节选）　单位或者个人利用粉煤灰，可以按照以下规定享受优惠：（一）列入市级以上科技发展计划或者重点新产品试制、鉴定计划的粉煤灰综合利用科技开发项目，可以在科技贷款、国外智力引进等方面享受优惠；（二）每使用一吨本市贮灰场的原状粉煤灰，给予1.5元的补助，由市财政拨款、粉煤灰综合利用管理机构支付；（三）在指定范围内运输粉煤灰的专用车辆，免交路桥通行费；（四）从事粉煤灰制品生产的单位或者个人，可以按照国家有关规定享受减免税；（五）属于国家规定的污染防治项目的，可以依法向环境保护主管部门申请环境保护专项资金补助；（六）属于新型墙体材料项目的建设或技术改造的，可以依法向工业和信息化主管部门申请使用新型墙体材料专项基金；（七）国家和地方规定的其他优惠。
按项核对可选方式
-/
def check_9c8449e245f8_22 : Rule :=
  ⟨"单位或者个人利用粉煤灰，可以按照以下规定享受优惠：", .option, ["列入市级以上科技发展计划或者重点新产品试制、鉴定计划的粉煤灰综合利用科技开发项目，可以在科技贷款、国外智力引进等方面享受优惠", "每使用一吨本市贮灰场的原状粉煤灰，给予1.5元的补助，由市财政拨款、粉煤灰综合利用管理机构支付", "在指定范围内运输粉煤灰的专用车辆，免交路桥通行费", "从事粉煤灰制品生产的单位或者个人，可以按照国家有关规定享受减免税", "属于国家规定的污染防治项目的，可以依法向环境保护主管部门申请环境保护专项资金补助", "属于新型墙体材料项目的建设或技术改造的，可以依法向工业和信息化主管部门申请使用新型墙体材料专项基金", "国家和地方规定的其他优惠"]⟩
theorem rule_9c8449e245f8_22 (i : Nat) (e : Evidence) :
    review check_9c8449e245f8_22 i e = positive check_9c8449e245f8_22.mode ↔
    e.scope check_9c8449e245f8_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c8449e245f8_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c8449e245f8_22 i e
example : tests check_9c8449e245f8_22 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
