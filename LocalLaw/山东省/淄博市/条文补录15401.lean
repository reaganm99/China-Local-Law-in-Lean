import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第三十一条（节选）　下列场所，除专门为犬只提供服务的区域外，禁止携犬只进入：（一）机关、事业单位等办公场所；（二）学校、幼儿园和医院(不含动物诊疗机构)等教育医疗场所；（三）博物馆、展览馆、文化馆、美术馆、图书馆、科技馆、影剧院和体育场馆等文化体育场所；（四）青少年宫、妇女儿童活动中心、老年活动中心等活动场所；（五）市场、金融、商场等公共营业场所；（六）公交车、客运汽车等公共交通工具和售票厅、候车室；（七）烈士陵园、革命教育基地、宗教活动等场所；（八）设有犬只禁入标识的城市公园、广场等场所；（九）法律、法规规定的其他场所。
连续编号分项核对·列举事项的分项归属
-/
def check_6b7c0005acd7_31 : Rule :=
  ⟨"下列场所，除专门为犬只提供服务的区域外，禁止携犬只进入：", .candidate, ["机关、事业单位等办公场所", "学校、幼儿园和医院(不含动物诊疗机构)等教育医疗场所", "博物馆、展览馆、文化馆、美术馆、图书馆、科技馆、影剧院和体育场馆等文化体育场所", "青少年宫、妇女儿童活动中心、老年活动中心等活动场所", "市场、金融、商场等公共营业场所", "公交车、客运汽车等公共交通工具和售票厅、候车室", "烈士陵园、革命教育基地、宗教活动等场所", "设有犬只禁入标识的城市公园、广场等场所", "法律、法规规定的其他场所"]⟩
theorem rule_6b7c0005acd7_31 (e : Evidence) :
    confirmed check_6b7c0005acd7_31 e = true ↔ e.sameCase = true ∧ e.common check_6b7c0005acd7_31.head = .yes ∧
      (∃ s ∈ check_6b7c0005acd7_31.items, matched check_6b7c0005acd7_31 e s = true) ∧
      (requiresAll check_6b7c0005acd7_31.mode = true → ∀ s ∈ check_6b7c0005acd7_31.items, accounted check_6b7c0005acd7_31 e s = true) :=
  confirmed_iff check_6b7c0005acd7_31 e
set_option maxRecDepth 4096 in
example : tests check_6b7c0005acd7_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第十七条（节选）　林地使用权承包或者流转应当依法签订合同,合同主要内容包括:（一）四至范围、使用期限;（二）绿化面积、绿化期限、林种、质量标准;（三）林木权属、收益分配;（四）违约责任。
连续编号分项核对·列举事项的分项归属
-/
def check_4eb250060ce2_17 : Rule :=
  ⟨"林地使用权承包或者流转应当依法签订合同,合同主要内容包括:", .candidate, ["四至范围、使用期限", "绿化面积、绿化期限、林种、质量标准", "林木权属、收益分配", "违约责任"]⟩
theorem rule_4eb250060ce2_17 (e : Evidence) :
    confirmed check_4eb250060ce2_17 e = true ↔ e.sameCase = true ∧ e.common check_4eb250060ce2_17.head = .yes ∧
      (∃ s ∈ check_4eb250060ce2_17.items, matched check_4eb250060ce2_17 e s = true) ∧
      (requiresAll check_4eb250060ce2_17.mode = true → ∀ s ∈ check_4eb250060ce2_17.items, accounted check_4eb250060ce2_17 e s = true) :=
  confirmed_iff check_4eb250060ce2_17 e
set_option maxRecDepth 4096 in
example : tests check_4eb250060ce2_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第二十二条（节选）　国土绿化实行绿化责任制,并按照下列规定确定绿化责任:（一）集体所有并统一经营管理林地的绿化,由村民委员会或者集体经济组织负责;（二）铁路、公路、河流、水库管理范围内的绿化,由其主管部门或者管理单位负责;（三）依法取得使用权的林地的绿化,由使用权人负责;（四）机关、团体、部队、学校、企业、事业单位的绿化,由本单位负责;（五）村庄内道路及公共场所的绿化,由村民委员会负责;（六）封山育林区的封育,由乡镇人民政府或者村民委员会负责,其中属于国有林场的,由国有林场负责。
连续编号分项核对·列举事项的分项归属
-/
def check_4eb250060ce2_22 : Rule :=
  ⟨"国土绿化实行绿化责任制,并按照下列规定确定绿化责任:", .candidate, ["集体所有并统一经营管理林地的绿化,由村民委员会或者集体经济组织负责", "铁路、公路、河流、水库管理范围内的绿化,由其主管部门或者管理单位负责", "依法取得使用权的林地的绿化,由使用权人负责", "机关、团体、部队、学校、企业、事业单位的绿化,由本单位负责", "村庄内道路及公共场所的绿化,由村民委员会负责", "封山育林区的封育,由乡镇人民政府或者村民委员会负责,其中属于国有林场的,由国有林场负责"]⟩
theorem rule_4eb250060ce2_22 (e : Evidence) :
    confirmed check_4eb250060ce2_22 e = true ↔ e.sameCase = true ∧ e.common check_4eb250060ce2_22.head = .yes ∧
      (∃ s ∈ check_4eb250060ce2_22.items, matched check_4eb250060ce2_22 e s = true) ∧
      (requiresAll check_4eb250060ce2_22.mode = true → ∀ s ∈ check_4eb250060ce2_22.items, accounted check_4eb250060ce2_22 e s = true) :=
  confirmed_iff check_4eb250060ce2_22 e
set_option maxRecDepth 4096 in
example : tests check_4eb250060ce2_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十三条（节选）　建设工程档案包括：（一）市政基础设施工程档案，含城市道路、广场、停车场、桥梁、涵洞、隧道、排水、照明、综合管廊、海绵城市、污水处理等工程档案以及有关现状图;（二）城市公用设施工程档案，含城市水源地、给水管网、再生水利用、燃气、集中供热等工程档案以及有关现状图;（三）电力、电信工程档案，含电厂建设、供电设施系统、通讯管线、电信设施等工程档案以及有关现状图;（四）交通基础设施工程档案，含加油站、加气站、充电站、公共交通场站、长途客运场站、铁路运输场站、集装箱运输场站、轨道交通、民用机场、港口、码头、索道、缆车等工程档案以及有关现状图;（五）工业与民用建筑工程档案，含工厂、城镇住宅、商业、机关、学校、社会公益事业以及其他公共建筑工程档案;（六）园林建设、风景名胜工程档案，含城市绿地、公园、动物园、植物园、游乐园、专类园、风景名胜区、古树名木保护和标志性设施、雕塑等工程档案;（七）市容环境卫生工程档案，含公厕、垃圾压缩站、生活垃圾卫生填埋场、生活垃圾焚烧厂、餐厨垃圾处理厂以及其他重要环境卫生设施工程档案;（八）水利水电工程档案，含水利枢纽、堤防、引水、除险加固、农村人畜饮水工程以及水利水电工程附属工程档案;（九）村镇建设工程档案;（十）防洪、抗震和人防工程档案;（十一）绿色、智能、智慧、生态建筑和城市修补生态修复工程档案以及采用建筑信息模型技术工程档案;（十二）其他建设工程档案。
连续编号分项核对·列举事项的分项归属
-/
def check_acc2d22a4989_13 : Rule :=
  ⟨"建设工程档案包括：", .candidate, ["市政基础设施工程档案，含城市道路、广场、停车场、桥梁、涵洞、隧道、排水、照明、综合管廊、海绵城市、污水处理等工程档案以及有关现状图", "城市公用设施工程档案，含城市水源地、给水管网、再生水利用、燃气、集中供热等工程档案以及有关现状图", "电力、电信工程档案，含电厂建设、供电设施系统、通讯管线、电信设施等工程档案以及有关现状图", "交通基础设施工程档案，含加油站、加气站、充电站、公共交通场站、长途客运场站、铁路运输场站、集装箱运输场站、轨道交通、民用机场、港口、码头、索道、缆车等工程档案以及有关现状图", "工业与民用建筑工程档案，含工厂、城镇住宅、商业、机关、学校、社会公益事业以及其他公共建筑工程档案", "园林建设、风景名胜工程档案，含城市绿地、公园、动物园、植物园、游乐园、专类园、风景名胜区、古树名木保护和标志性设施、雕塑等工程档案", "市容环境卫生工程档案，含公厕、垃圾压缩站、生活垃圾卫生填埋场、生活垃圾焚烧厂、餐厨垃圾处理厂以及其他重要环境卫生设施工程档案", "水利水电工程档案，含水利枢纽、堤防、引水、除险加固、农村人畜饮水工程以及水利水电工程附属工程档案", "村镇建设工程档案", "防洪、抗震和人防工程档案", "绿色、智能、智慧、生态建筑和城市修补生态修复工程档案以及采用建筑信息模型技术工程档案", "其他建设工程档案"]⟩
theorem rule_acc2d22a4989_13 (e : Evidence) :
    confirmed check_acc2d22a4989_13 e = true ↔ e.sameCase = true ∧ e.common check_acc2d22a4989_13.head = .yes ∧
      (∃ s ∈ check_acc2d22a4989_13.items, matched check_acc2d22a4989_13 e s = true) ∧
      (requiresAll check_acc2d22a4989_13.mode = true → ∀ s ∈ check_acc2d22a4989_13.items, accounted check_acc2d22a4989_13 e s = true) :=
  confirmed_iff check_acc2d22a4989_13 e
set_option maxRecDepth 4096 in
example : tests check_acc2d22a4989_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十五条（节选）　卫生健康部门应当指导督促基层医疗卫生机构为老年人提供下列预防保健指导服务：（一）宣传健康知识和健康生活方式；（二）落实基本公共卫生服务老年人健康管理项目；（三）加强老年人群重点慢性病的早期筛查、干预及分类指导，开展老年口腔健康、老年营养改善、老年认知障碍防治和心理关爱服务；（四）发挥中医药在健康养老中的作用，开展老年人养生、医疗、护理、康复服务，将中医诊疗、中医治未病、中医药保健康复融入健康养老全过程。
连续编号分项核对·列举事项的分项归属
-/
def check_027ede070cb1_25 : Rule :=
  ⟨"卫生健康部门应当指导督促基层医疗卫生机构为老年人提供下列预防保健指导服务：", .candidate, ["宣传健康知识和健康生活方式", "落实基本公共卫生服务老年人健康管理项目", "加强老年人群重点慢性病的早期筛查、干预及分类指导，开展老年口腔健康、老年营养改善、老年认知障碍防治和心理关爱服务", "发挥中医药在健康养老中的作用，开展老年人养生、医疗、护理、康复服务，将中医诊疗、中医治未病、中医药保健康复融入健康养老全过程"]⟩
theorem rule_027ede070cb1_25 (e : Evidence) :
    confirmed check_027ede070cb1_25 e = true ↔ e.sameCase = true ∧ e.common check_027ede070cb1_25.head = .yes ∧
      (∃ s ∈ check_027ede070cb1_25.items, matched check_027ede070cb1_25 e s = true) ∧
      (requiresAll check_027ede070cb1_25.mode = true → ∀ s ∈ check_027ede070cb1_25.items, accounted check_027ede070cb1_25 e s = true) :=
  confirmed_iff check_027ede070cb1_25 e
set_option maxRecDepth 4096 in
example : tests check_027ede070cb1_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第十七条（节选）　提倡在下列公益事业中开展志愿服务:（一）帮助困难的社会群体和个人;（二）环境保护、灾害救助;（三）教育、科学、文化、卫生、体育事业;（四）社区服务、大型社会活动;（五）其他社会公共和福利事业。
连续编号分项核对·列举事项的分项归属
-/
def check_f9c9473f78d8_17 : Rule :=
  ⟨"提倡在下列公益事业中开展志愿服务:", .candidate, ["帮助困难的社会群体和个人", "环境保护、灾害救助", "教育、科学、文化、卫生、体育事业", "社区服务、大型社会活动", "其他社会公共和福利事业"]⟩
theorem rule_f9c9473f78d8_17 (e : Evidence) :
    confirmed check_f9c9473f78d8_17 e = true ↔ e.sameCase = true ∧ e.common check_f9c9473f78d8_17.head = .yes ∧
      (∃ s ∈ check_f9c9473f78d8_17.items, matched check_f9c9473f78d8_17 e s = true) ∧
      (requiresAll check_f9c9473f78d8_17.mode = true → ∀ s ∈ check_f9c9473f78d8_17.items, accounted check_f9c9473f78d8_17 e s = true) :=
  confirmed_iff check_f9c9473f78d8_17 e
set_option maxRecDepth 4096 in
example : tests check_f9c9473f78d8_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第九条（节选）　本条例第八条规定的工程建设项目，有下列情形之一的，可以不进行招标:（一）涉及国家安全、国家秘密或者抢险救灾而不适宜招标的；（二）利用扶贫资金实行以工代赈、需要使用农民工的；（三）需要采用不可替代的专利或者专有技术的；（四）采购人依法能够自行建设、生产或者提供的；（五）已通过招标方式选定的特许经营项目投资人依法能够自行建设、生产或者提供的；（六）需要向原中标人采购工程、货物或者服务，否则将影响施工或者功能配套要求的；（七）国家规定的其他特殊情形。
连续编号分项核对·择一事由的触发
-/
def check_c4f65ec0abb4_9 : Rule :=
  ⟨"本条例第八条规定的工程建设项目，有下列情形之一的，可以不进行招标:", .reason, ["涉及国家安全、国家秘密或者抢险救灾而不适宜招标的", "利用扶贫资金实行以工代赈、需要使用农民工的", "需要采用不可替代的专利或者专有技术的", "采购人依法能够自行建设、生产或者提供的", "已通过招标方式选定的特许经营项目投资人依法能够自行建设、生产或者提供的", "需要向原中标人采购工程、货物或者服务，否则将影响施工或者功能配套要求的", "国家规定的其他特殊情形"]⟩
theorem rule_c4f65ec0abb4_9 (e : Evidence) :
    confirmed check_c4f65ec0abb4_9 e = true ↔ e.sameCase = true ∧ e.common check_c4f65ec0abb4_9.head = .yes ∧
      (∃ s ∈ check_c4f65ec0abb4_9.items, matched check_c4f65ec0abb4_9 e s = true) ∧
      (requiresAll check_c4f65ec0abb4_9.mode = true → ∀ s ∈ check_c4f65ec0abb4_9.items, accounted check_c4f65ec0abb4_9 e s = true) :=
  confirmed_iff check_c4f65ec0abb4_9 e
set_option maxRecDepth 4096 in
example : tests check_c4f65ec0abb4_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第三条（节选）　本市行政区域内，下列文物受国家保护:（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画；（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、实物、代表性建筑；（三）历史上各时代珍贵的艺术品、工艺美术品；（四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等；（五）反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物。
连续编号分项核对·列举事项的分项归属
-/
def check_da961abc1585_3 : Rule :=
  ⟨"本市行政区域内，下列文物受国家保护:", .candidate, ["具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画", "与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、实物、代表性建筑", "历史上各时代珍贵的艺术品、工艺美术品", "历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等", "反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物"]⟩
theorem rule_da961abc1585_3 (e : Evidence) :
    confirmed check_da961abc1585_3 e = true ↔ e.sameCase = true ∧ e.common check_da961abc1585_3.head = .yes ∧
      (∃ s ∈ check_da961abc1585_3.items, matched check_da961abc1585_3 e s = true) ∧
      (requiresAll check_da961abc1585_3.mode = true → ∀ s ∈ check_da961abc1585_3.items, accounted check_da961abc1585_3 e s = true) :=
  confirmed_iff check_da961abc1585_3 e
set_option maxRecDepth 4096 in
example : tests check_da961abc1585_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第二十六条（节选）　住宅电梯修理、改造、更新所需资金按照以下方式筹集：（一）已经交存住宅专项维修资金的，经业主共同决定，按照规定程序从住宅专项维修资金中列支;（二）未交存住宅专项维修资金或者住宅专项维修资金余额不足的，由电梯所有权人按照约定承担;没有约定或者约定不明确的，按照业主专有部分面积所占比例确定，由业主委员会或者村民委员会、居民委员会组织业主协商解决。
连续编号分项核对·列举事项的分项归属
-/
def check_67190466cbb5_26 : Rule :=
  ⟨"住宅电梯修理、改造、更新所需资金按照以下方式筹集：", .candidate, ["已经交存住宅专项维修资金的，经业主共同决定，按照规定程序从住宅专项维修资金中列支", "未交存住宅专项维修资金或者住宅专项维修资金余额不足的，由电梯所有权人按照约定承担;没有约定或者约定不明确的，按照业主专有部分面积所占比例确定，由业主委员会或者村民委员会、居民委员会组织业主协商解决"]⟩
theorem rule_67190466cbb5_26 (e : Evidence) :
    confirmed check_67190466cbb5_26 e = true ↔ e.sameCase = true ∧ e.common check_67190466cbb5_26.head = .yes ∧
      (∃ s ∈ check_67190466cbb5_26.items, matched check_67190466cbb5_26 e s = true) ∧
      (requiresAll check_67190466cbb5_26.mode = true → ∀ s ∈ check_67190466cbb5_26.items, accounted check_67190466cbb5_26 e s = true) :=
  confirmed_iff check_67190466cbb5_26 e
set_option maxRecDepth 4096 in
example : tests check_67190466cbb5_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第三十九条（节选）　市、区县人民政府按照有关规定，通过财政补贴、价格调控、税收优惠等政策，鼓励和支持下列节能活动：（一）推广、使用节能照明器具等节能产品和新能源车辆；（二）生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺；（三）采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制等技术；（四）开发利用生物质能、风能、太阳能、水能和地热能等可再生能源；（五）在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、节能技术和产品；（六）对生产、生活中产生的废弃物进行综合利用；（七）生产单位按照国家单位产品综合能耗限额先进值生产产品；（八）节能服务机构按照市场机制参与企业节能技术改造和用能管理；（九）国家、省和市确定的其他节能活动。
连续编号分项核对·列举事项的分项归属
-/
def check_95c5e029e881_39 : Rule :=
  ⟨"市、区县人民政府按照有关规定，通过财政补贴、价格调控、税收优惠等政策，鼓励和支持下列节能活动：", .candidate, ["推广、使用节能照明器具等节能产品和新能源车辆", "生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺", "采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制等技术", "开发利用生物质能、风能、太阳能、水能和地热能等可再生能源", "在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、节能技术和产品", "对生产、生活中产生的废弃物进行综合利用", "生产单位按照国家单位产品综合能耗限额先进值生产产品", "节能服务机构按照市场机制参与企业节能技术改造和用能管理", "国家、省和市确定的其他节能活动"]⟩
theorem rule_95c5e029e881_39 (e : Evidence) :
    confirmed check_95c5e029e881_39 e = true ↔ e.sameCase = true ∧ e.common check_95c5e029e881_39.head = .yes ∧
      (∃ s ∈ check_95c5e029e881_39.items, matched check_95c5e029e881_39 e s = true) ∧
      (requiresAll check_95c5e029e881_39.mode = true → ∀ s ∈ check_95c5e029e881_39.items, accounted check_95c5e029e881_39 e s = true) :=
  confirmed_iff check_95c5e029e881_39 e
set_option maxRecDepth 4096 in
example : tests check_95c5e029e881_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文节选
第七条（节选）　荣誉市民享受以下待遇：（一）应邀参加本市重大活动时，享受贵宾礼遇；（二）应邀旁听市人民代表大会常务委员会会议；（三）对已取得外国专家证或者外国人就业证，需要在本市长期居留的，市公安部门为其办理三至五年期的居留许可；（四）在本市公立医院就医，享受绿色通道服务；（五）子女入学享受本市学生待遇，外国学生可以选择经省教育主管部门审核确定的有接受留学生资格的学校就读；（六）参观纪念馆、博物馆等享受本市市民待遇；（七）市人民政府规定的其他待遇。
连续编号分项核对·列举事项的分项归属
-/
def check_e51f296a882d_7 : Rule :=
  ⟨"荣誉市民享受以下待遇：", .candidate, ["应邀参加本市重大活动时，享受贵宾礼遇", "应邀旁听市人民代表大会常务委员会会议", "对已取得外国专家证或者外国人就业证，需要在本市长期居留的，市公安部门为其办理三至五年期的居留许可", "在本市公立医院就医，享受绿色通道服务", "子女入学享受本市学生待遇，外国学生可以选择经省教育主管部门审核确定的有接受留学生资格的学校就读", "参观纪念馆、博物馆等享受本市市民待遇", "市人民政府规定的其他待遇"]⟩
theorem rule_e51f296a882d_7 (e : Evidence) :
    confirmed check_e51f296a882d_7 e = true ↔ e.sameCase = true ∧ e.common check_e51f296a882d_7.head = .yes ∧
      (∃ s ∈ check_e51f296a882d_7.items, matched check_e51f296a882d_7 e s = true) ∧
      (requiresAll check_e51f296a882d_7.mode = true → ∀ s ∈ check_e51f296a882d_7.items, accounted check_e51f296a882d_7 e s = true) :=
  confirmed_iff check_e51f296a882d_7 e
set_option maxRecDepth 4096 in
example : tests check_e51f296a882d_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
