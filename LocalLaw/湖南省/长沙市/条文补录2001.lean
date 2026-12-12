import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第九条（节选）　城市公共客运发展规划应当包括以下内容：（一）城市公共客运发展的目标和战略；（二）城市各种公共客运方式的构成比例和规模总量；（三）城市公共客运线网布局；（四）城市公共客运枢纽设置、站场布局及公共汽车专用道、无障碍设施设置；（五）城市公共客运运营车辆车型配置；（六）城市公共客运行业科学技术的投入和推广应用。
清单义务适用
-/
def check_186f49e2f736_9 : Rule := ⟨.duty, "城市公共客运发展规划应当包括以下内容：", ["城市公共客运发展的目标和战略", "城市各种公共客运方式的构成比例和规模总量", "城市公共客运线网布局", "城市公共客运枢纽设置、站场布局及公共汽车专用道、无障碍设施设置", "城市公共客运运营车辆车型配置", "城市公共客运行业科学技术的投入和推广应用"]⟩
theorem rule_186f49e2f736_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_186f49e2f736_9.items[k]? = some s) (a : eligible e s) :
    review check_186f49e2f736_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_186f49e2f736_9 e k s h a
example : tests check_186f49e2f736_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第二十一条（节选）　公共汽车经营者应当具备下列基本条件：（一）有与经营规模相适应且符合线路运营要求的车辆，或者相应的资信证明；（二）有科学合理的线路运营方案；（三）有与经营业务相适应并经培训合格的从业人员；（四）有与运营方式相配套的管理机构和服务、行车安全等方面的管理制度。
清单义务适用
-/
def check_186f49e2f736_21 : Rule := ⟨.duty, "公共汽车经营者应当具备下列基本条件：", ["有与经营规模相适应且符合线路运营要求的车辆，或者相应的资信证明", "有科学合理的线路运营方案", "有与经营业务相适应并经培训合格的从业人员", "有与运营方式相配套的管理机构和服务、行车安全等方面的管理制度"]⟩
theorem rule_186f49e2f736_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_186f49e2f736_21.items[k]? = some s) (a : eligible e s) :
    review check_186f49e2f736_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_186f49e2f736_21 e k s h a
example : tests check_186f49e2f736_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第二十二条（节选）　出租汽车经营者应当具备下列基本条件：（一）有符合规定要求的客运车辆或者相应的资信证明；（二）有符合规定要求的办公场所、停车场地；（三）有与经营业务相适应并经培训合格的从业人员；（四）有与经营方式相配套的经营管理制度。
清单义务适用
-/
def check_186f49e2f736_22 : Rule := ⟨.duty, "出租汽车经营者应当具备下列基本条件：", ["有符合规定要求的客运车辆或者相应的资信证明", "有符合规定要求的办公场所、停车场地", "有与经营业务相适应并经培训合格的从业人员", "有与经营方式相配套的经营管理制度"]⟩
theorem rule_186f49e2f736_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_186f49e2f736_22.items[k]? = some s) (a : eligible e s) :
    review check_186f49e2f736_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_186f49e2f736_22 e k s h a
example : tests check_186f49e2f736_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十六条（节选）　综合管廊运营单位负责综合管廊及附属设施的维护管理，履行以下义务：（一）养护和维修综合管廊共用设施设备，保障正常运转；（二）配备相应的建筑、机电、给排水等专业技术人员，建立值班、检查、档案资料等维护管理制度；（三）建立安全监控系统，制定安全保障制度；（四）统筹协调入廊地下管线权属单位日常维护管理，配合和协助地下管线权属单位进行巡查、养护和维修；（五）保持综合管廊整洁，照明和通风良好；（六）制定应急预案，发生险情时采取紧急措施，及时通知入廊地下管线权属单位进行抢修，并报告相关主管部门；（七）保障综合管廊安全运行应当履行的其他义务。
清单义务适用
-/
def check_526bc4b7236d_36 : Rule := ⟨.duty, "综合管廊运营单位负责综合管廊及附属设施的维护管理，履行以下义务：", ["养护和维修综合管廊共用设施设备，保障正常运转", "配备相应的建筑、机电、给排水等专业技术人员，建立值班、检查、档案资料等维护管理制度", "建立安全监控系统，制定安全保障制度", "统筹协调入廊地下管线权属单位日常维护管理，配合和协助地下管线权属单位进行巡查、养护和维修", "保持综合管廊整洁，照明和通风良好", "制定应急预案，发生险情时采取紧急措施，及时通知入廊地下管线权属单位进行抢修，并报告相关主管部门", "保障综合管廊安全运行应当履行的其他义务"]⟩
theorem rule_526bc4b7236d_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_526bc4b7236d_36.items[k]? = some s) (a : eligible e s) :
    review check_526bc4b7236d_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_526bc4b7236d_36 e k s h a
example : tests check_526bc4b7236d_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十七条（节选）　入廊地下管线权属单位负责所属管线的设施维护和日常管理工作，履行以下义务：（一）按照相关安全技术规程使用和维护管线；（二）建立安全责任制，编制实施综合管廊内管线维护和巡查计划，并接受综合管廊运营单位的监督检查；（三）施工时对综合管廊及综合管廊内管线采取有效保护措施；（四）在综合管廊内实施明火作业时，应当取得综合管廊运营单位的同意，施工方案应当符合消防要求；（五）制定管线应急预案，并报综合管廊运营单位备案；（六）保障入廊管线安全运行应当履行的其他义务。
清单义务适用
-/
def check_526bc4b7236d_37 : Rule := ⟨.duty, "入廊地下管线权属单位负责所属管线的设施维护和日常管理工作，履行以下义务：", ["按照相关安全技术规程使用和维护管线", "建立安全责任制，编制实施综合管廊内管线维护和巡查计划，并接受综合管廊运营单位的监督检查", "施工时对综合管廊及综合管廊内管线采取有效保护措施", "在综合管廊内实施明火作业时，应当取得综合管廊运营单位的同意，施工方案应当符合消防要求", "制定管线应急预案，并报综合管廊运营单位备案", "保障入廊管线安全运行应当履行的其他义务"]⟩
theorem rule_526bc4b7236d_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_526bc4b7236d_37.items[k]? = some s) (a : eligible e s) :
    review check_526bc4b7236d_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_526bc4b7236d_37 e k s h a
example : tests check_526bc4b7236d_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第七条（节选）　城市桥梁、隧道交付使用时，建设单位应当做好下列事项：（一）按照设计规范设置消防、通风、照明、排水、监控等安全附属设施和限载、限高、限宽等警示标志以及交通（通航）标志；（二）提出安全使用和养护要点，以及与新技术、新工艺、新材料相关的特殊养护技术要求；（三）移交与工程设计、施工、养护相关的资料。
清单义务适用
-/
def check_96d06283357f_7 : Rule := ⟨.duty, "城市桥梁、隧道交付使用时，建设单位应当做好下列事项：", ["按照设计规范设置消防、通风、照明、排水、监控等安全附属设施和限载、限高、限宽等警示标志以及交通（通航）标志", "提出安全使用和养护要点，以及与新技术、新工艺、新材料相关的特殊养护技术要求", "移交与工程设计、施工、养护相关的资料"]⟩
theorem rule_96d06283357f_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_96d06283357f_7.items[k]? = some s) (a : eligible e s) :
    review check_96d06283357f_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_96d06283357f_7 e k s h a
example : tests check_96d06283357f_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第十三条（节选）　房屋建设、拆除、市政施工等建设工程工地应当遵守以下管理规定：（一）工（场）地应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；（二）施工周期在一年以上或者建筑垃圾处置量较大的，工（场）地车辆出入口应当安装视频监控装置，并保证其正常使用；（三）工（场）地的出入口及场内主要道路应当进行硬化处理；（四）裸露的场地、集中堆放的泥土砂石等产生扬尘污染的，应当采取拦挡、覆盖、固化或者绿化等降尘措施；（五）工（场）地出口应当配备车辆冲洗设施以及配套的排水、泥浆沉淀设施，并对所有出场的运输车辆进行冲洗，确保净车出场；（六）工程竣工后至验收前应当及时清理和平整场地，并对因施工损坏的周边公共设施、绿化及时进行修复；（七）市人民政府规定的其他措施。
清单义务适用
-/
def check_936d43f730bf_13 : Rule := ⟨.duty, "房屋建设、拆除、市政施工等建设工程工地应当遵守以下管理规定：", ["工（场）地应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", "施工周期在一年以上或者建筑垃圾处置量较大的，工（场）地车辆出入口应当安装视频监控装置，并保证其正常使用", "工（场）地的出入口及场内主要道路应当进行硬化处理", "裸露的场地、集中堆放的泥土砂石等产生扬尘污染的，应当采取拦挡、覆盖、固化或者绿化等降尘措施", "工（场）地出口应当配备车辆冲洗设施以及配套的排水、泥浆沉淀设施，并对所有出场的运输车辆进行冲洗，确保净车出场", "工程竣工后至验收前应当及时清理和平整场地，并对因施工损坏的周边公共设施、绿化及时进行修复", "市人民政府规定的其他措施"]⟩
theorem rule_936d43f730bf_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_936d43f730bf_13.items[k]? = some s) (a : eligible e s) :
    review check_936d43f730bf_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_936d43f730bf_13 e k s h a
example : tests check_936d43f730bf_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第十五条（节选）　驾驶货运机动车应当遵守以下规定：（一）不得在禁止通行的路段、时段行驶；（二）不得安装、使用妨碍交通安全的光电设备、高音喇叭及其他装置；（三）不得安装、使用可变式号牌；（四）法律、法规有关机动车通行的其他规定。
清单义务适用
-/
def check_35bf5e19674b_15 : Rule := ⟨.duty, "驾驶货运机动车应当遵守以下规定：", ["不得在禁止通行的路段、时段行驶", "不得安装、使用妨碍交通安全的光电设备、高音喇叭及其他装置", "不得安装、使用可变式号牌", "法律、法规有关机动车通行的其他规定"]⟩
theorem rule_35bf5e19674b_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_35bf5e19674b_15.items[k]? = some s) (a : eligible e s) :
    review check_35bf5e19674b_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_35bf5e19674b_15 e k s h a
example : tests check_35bf5e19674b_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第五条（节选）　市、区县（市）平安建设组织协调机构负责统筹推进本地区平安建设工作，履行以下职责：（一）宣传贯彻、组织实施平安建设有关法律法规、决议决定；（二）编制平安建设规划，研究平安建设重大问题，及时掌握平安建设动态；（三）指导和推动有关部门落实平安建设责任制；（四）建立和实施平安建设协调联动制度和考核奖惩制度；（五）协调推进平安建设的其他事项。
清单职责适用
-/
def check_0031ec4127a1_5 : Rule := ⟨.responsibility, "市、区县（市）平安建设组织协调机构负责统筹推进本地区平安建设工作，履行以下职责：", ["宣传贯彻、组织实施平安建设有关法律法规、决议决定", "编制平安建设规划，研究平安建设重大问题，及时掌握平安建设动态", "指导和推动有关部门落实平安建设责任制", "建立和实施平安建设协调联动制度和考核奖惩制度", "协调推进平安建设的其他事项"]⟩
theorem rule_0031ec4127a1_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_0031ec4127a1_5.items[k]? = some s) (a : eligible e s) :
    review check_0031ec4127a1_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_0031ec4127a1_5 e k s h a
example : tests check_0031ec4127a1_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第二十条（节选）　机动车维修单位应当遵守以下规定：（一）按照机动车排放污染防治的要求和有关技术规范、标准进行维修，使维修后的机动车达到规定的排放标准，并提供相应的维修服务质量保证；（二）与交通运输部门联网，实时上传维修车辆的机动车号牌、车辆识别代号、排放达标维修项目等信息，如实记录机动车排放达标维修情况；（三）建立完整的维修档案，实行档案电子化管理。
清单义务适用
-/
def check_007f4facfc71_20 : Rule := ⟨.duty, "机动车维修单位应当遵守以下规定：", ["按照机动车排放污染防治的要求和有关技术规范、标准进行维修，使维修后的机动车达到规定的排放标准，并提供相应的维修服务质量保证", "与交通运输部门联网，实时上传维修车辆的机动车号牌、车辆识别代号、排放达标维修项目等信息，如实记录机动车排放达标维修情况", "建立完整的维修档案，实行档案电子化管理"]⟩
theorem rule_007f4facfc71_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_007f4facfc71_20.items[k]? = some s) (a : eligible e s) :
    review check_007f4facfc71_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_007f4facfc71_20 e k s h a
example : tests check_007f4facfc71_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第十二条（节选）　核心保护区除遵守第十一条规定外，还应当遵守以下规定：（一）禁止围库造塘、围库造田、投饵养殖、网箱养殖，禁止设置畜禽饲养场；（二）除株树桥水库管理机构的环保型工作船只外，禁止其他船只下水；（三）禁止其他一切危害饮用水水源保护的活动。
清单义务适用
-/
def check_d35091af297d_12 : Rule := ⟨.duty, "核心保护区除遵守第十一条规定外，还应当遵守以下规定：", ["禁止围库造塘、围库造田、投饵养殖、网箱养殖，禁止设置畜禽饲养场", "除株树桥水库管理机构的环保型工作船只外，禁止其他船只下水", "禁止其他一切危害饮用水水源保护的活动"]⟩
theorem rule_d35091af297d_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_d35091af297d_12.items[k]? = some s) (a : eligible e s) :
    review check_d35091af297d_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d35091af297d_12 e k s h a
example : tests check_d35091af297d_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第二十三条（节选）　在沩山风景名胜区内，禁止进行下列活动：（一）开山、采石、开矿、掘坑、填塘、开窑、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；（二）向水体倾倒垃圾、土石及抛弃其他废弃物；（三）在水体炸鱼、毒鱼、电鱼；（四）燃放孔明灯等带有明火的空中飘移物，焚烧垃圾、秸秆，在禁火区户外吸烟、生火、烧炭、烧香点烛等其他野外用火行为；（五）毁损风景名胜区界碑、界桩、路标、导览图、安全警示牌等标志；（六）砍伐古树名木或者改变其赖以生存的生态环境；（七）其他法律法规规定的破坏风景名胜资源的行为。
清单禁止适用
-/
def check_169b04385274_23 : Rule := ⟨.prohibition, "在沩山风景名胜区内，禁止进行下列活动：", ["开山、采石、开矿、掘坑、填塘、开窑、开荒、修坟立碑等破坏景观、植被和地形地貌的活动", "向水体倾倒垃圾、土石及抛弃其他废弃物", "在水体炸鱼、毒鱼、电鱼", "燃放孔明灯等带有明火的空中飘移物，焚烧垃圾、秸秆，在禁火区户外吸烟、生火、烧炭、烧香点烛等其他野外用火行为", "毁损风景名胜区界碑、界桩、路标、导览图、安全警示牌等标志", "砍伐古树名木或者改变其赖以生存的生态环境", "其他法律法规规定的破坏风景名胜资源的行为"]⟩
theorem rule_169b04385274_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_169b04385274_23.items[k]? = some s) (a : eligible e s) :
    review check_169b04385274_23 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_169b04385274_23 e k s h a
example : tests check_169b04385274_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十六条（节选）　长沙市湘江库区河道管理范围内禁止从事下列活动：（一）开垦滩涂、湿地、江心洲；（二）种植农作物；（三）采砂和采矿；（四）放牧、养殖；（五）经营性餐饮；（六）倾倒、堆放、存贮固体废弃物或者其他污染物；（七）非法在滩涂造船；（八）弃置废旧船舶；（九）在市人民政府规定的岸线区域外装卸砂石；（十）其他可能对水体产生污染的活动。
清单禁止适用
-/
def check_4f541893adba_36 : Rule := ⟨.prohibition, "长沙市湘江库区河道管理范围内禁止从事下列活动：", ["开垦滩涂、湿地、江心洲", "种植农作物", "采砂和采矿", "放牧、养殖", "经营性餐饮", "倾倒、堆放、存贮固体废弃物或者其他污染物", "非法在滩涂造船", "弃置废旧船舶", "在市人民政府规定的岸线区域外装卸砂石", "其他可能对水体产生污染的活动"]⟩
theorem rule_4f541893adba_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f541893adba_36.items[k]? = some s) (a : eligible e s) :
    review check_4f541893adba_36 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_4f541893adba_36 e k s h a
example : tests check_4f541893adba_36 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第十三条（节选）　依照国家相关规定，医疗救护员可以从事以下相关辅助医疗救护工作：（一）对常见急症进行现场初步处理；（二）对患者进行通气、止血、包扎、骨折固定等初步救治；（三）搬运、护送患者；（四）现场心肺复苏；（五）在现场指导群众自救、互救。
清单许可适用
-/
def check_83b81b3316f7_13 : Rule := ⟨.option, "依照国家相关规定，医疗救护员可以从事以下相关辅助医疗救护工作：", ["对常见急症进行现场初步处理", "对患者进行通气、止血、包扎、骨折固定等初步救治", "搬运、护送患者", "现场心肺复苏", "在现场指导群众自救、互救"]⟩
theorem rule_83b81b3316f7_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_83b81b3316f7_13.items[k]? = some s) (a : eligible e s) :
    review check_83b81b3316f7_13 e (k+1) = resolve .option (e.acted s) :=
  applicable check_83b81b3316f7_13 e k s h a
example : tests check_83b81b3316f7_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
