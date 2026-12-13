import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第二十七条（节选）　窃电者应当补交的电费，按照下列规定计算：（一）安装分时计费系统的用户窃电，能够查明窃电时段的，补交电费的计算公式为：补交电费＝（查明的窃电时段的规定电价＋窃电期间其他规定的应收费用）×窃电时段相应的电量；（二）安装分时计费系统的用户窃电，无法查明窃电时段的，补交电费的计算公式为：补交电费＝（窃电期间规定的平段电价＋窃电期间其他规定的应收费用）×窃电量；
按共同前提逐项核对前两项归属
-/
def check_43d2f3050348_27 : Rule :=
  ⟨"窃电者应当补交的电费，按照下列规定计算", .member, "安装分时计费系统的用户窃电，能够查明窃电时段的，补交电费的计算公式为：补交电费＝（查明的窃电时段的规定电价＋窃电期间其他规定的应收费用）×窃电时段相应的电量", "安装分时计费系统的用户窃电，无法查明窃电时段的，补交电费的计算公式为：补交电费＝（窃电期间规定的平段电价＋窃电期间其他规定的应收费用）×窃电量"⟩
theorem rule_43d2f3050348_27 (e : Evidence) (i : Position) :
    review check_43d2f3050348_27 e i = .listed ↔
    e.applies check_43d2f3050348_27 i (words check_43d2f3050348_27 i) = .yes ∧
    e.fact check_43d2f3050348_27 i (words check_43d2f3050348_27 i) = .yes :=
  positive_iff check_43d2f3050348_27 e i
example : tests check_43d2f3050348_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第七条（节选）　地质灾害按照人员伤亡、经济损失的大小，分为4个等级:（一）特大型:因灾死亡30人以上（含30人）或者直接经济损失1000万元以上的；（二）大型:因灾死亡10人以上（含10人）30人以下（不含30人）或者直接经济损失500万元以上1000万元以下的；
按共同前提逐项核对前两项归属
-/
def check_2d8205710ad5_7 : Rule :=
  ⟨"地质灾害按照人员伤亡、经济损失的大小，分为4个等级", .member, "特大型:因灾死亡30人以上（含30人）或者直接经济损失1000万元以上的", "大型:因灾死亡10人以上（含10人）30人以下（不含30人）或者直接经济损失500万元以上1000万元以下的"⟩
theorem rule_2d8205710ad5_7 (e : Evidence) (i : Position) :
    review check_2d8205710ad5_7 e i = .listed ↔
    e.applies check_2d8205710ad5_7 i (words check_2d8205710ad5_7 i) = .yes ∧
    e.fact check_2d8205710ad5_7 i (words check_2d8205710ad5_7 i) = .yes :=
  positive_iff check_2d8205710ad5_7 e i
example : tests check_2d8205710ad5_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十九条（节选）　企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与企业、事业单位、社会组织交涉，要求其采取措施予以改正，并可以发出劳动法律监督提示，企业、事业单位、社会组织拒不改正的，县级以上地方总工会有权向企业、事业单位、社会组织发出劳动法律监督意见，要求限期改正；企业、事业单位、社会组织应当予以研究处理并作出答复；企业、事业单位、社会组织拒不答复或者拒不改正的，县级以上地方总工会可以向当地人民政府有关部门发出劳动法律监督建议，提请依法处理：（一）不签订劳动合同或者解除劳动合同后未依法给予职工经济补偿；（二）克扣、拖欠职工工资；
按共同前提逐项核对前两项归属
-/
def check_bef7a32f49c4_19 : Rule :=
  ⟨"企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与企业、事业单位、社会组织交涉，要求其采取措施予以改正，并可以发出劳动法律监督提示，企业、事业单位、社会组织拒不改正的，县级以上地方总工会有权向企业、事业单位、社会组织发出劳动法律监督意见，要求限期改正；企业、事业单位、社会组织应当予以研究处理并作出答复；企业、事业单位、社会组织拒不答复或者拒不改正的，县级以上地方总工会可以向当地人民政府有关部门发出劳动法律监督建议，提请依法处理", .member, "不签订劳动合同或者解除劳动合同后未依法给予职工经济补偿", "克扣、拖欠职工工资"⟩
theorem rule_bef7a32f49c4_19 (e : Evidence) (i : Position) :
    review check_bef7a32f49c4_19 e i = .listed ↔
    e.applies check_bef7a32f49c4_19 i (words check_bef7a32f49c4_19 i) = .yes ∧
    e.fact check_bef7a32f49c4_19 i (words check_bef7a32f49c4_19 i) = .yes :=
  positive_iff check_bef7a32f49c4_19 e i
example : tests check_bef7a32f49c4_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第三十条（节选）　县级以上人民政府劳动行政部门对矿山安全工作实行监察，其主要职责是：（一）监督矿山企业和个体采矿者及其主管部门贯彻执行矿山安全法律、法规的情况；（二）参加新建、改建、扩建矿山工程安全设施的设计审查和竣工验收，监督安全设施和主体工程同时设计、同时施工、同时投入生产和使用；
按共同前提逐项核对前两项归属
-/
def check_6661b50fcd3a_30 : Rule :=
  ⟨"县级以上人民政府劳动行政部门对矿山安全工作实行监察，其主要职责是", .member, "监督矿山企业和个体采矿者及其主管部门贯彻执行矿山安全法律、法规的情况", "参加新建、改建、扩建矿山工程安全设施的设计审查和竣工验收，监督安全设施和主体工程同时设计、同时施工、同时投入生产和使用"⟩
theorem rule_6661b50fcd3a_30 (e : Evidence) (i : Position) :
    review check_6661b50fcd3a_30 e i = .listed ↔
    e.applies check_6661b50fcd3a_30 i (words check_6661b50fcd3a_30 i) = .yes ∧
    e.fact check_6661b50fcd3a_30 i (words check_6661b50fcd3a_30 i) = .yes :=
  positive_iff check_6661b50fcd3a_30 e i
example : tests check_6661b50fcd3a_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第十一条（节选）　县级以上人民政府其他有关部门按照下列规定，履行相关的道路交通安全职责:（一）交通运输主管部门应当依法实施对从事道路客运、货运、机动车维修、机动车驾驶人培训的单位、个人的资格管理和道路运输站（场）的行业管理，负责公路、桥梁交通安全设施设置、维护的监督管理，合理规划城市公交线路、站点及停车场；（二）建设、规划主管部门应当会同有关部门依法实施城市道路、桥梁、停车场和道路配套设施的规划、设计和建设；
按共同前提逐项核对前两项归属
-/
def check_cf489207f45e_11 : Rule :=
  ⟨"县级以上人民政府其他有关部门按照下列规定，履行相关的道路交通安全职责", .member, "交通运输主管部门应当依法实施对从事道路客运、货运、机动车维修、机动车驾驶人培训的单位、个人的资格管理和道路运输站（场）的行业管理，负责公路、桥梁交通安全设施设置、维护的监督管理，合理规划城市公交线路、站点及停车场", "建设、规划主管部门应当会同有关部门依法实施城市道路、桥梁、停车场和道路配套设施的规划、设计和建设"⟩
theorem rule_cf489207f45e_11 (e : Evidence) (i : Position) :
    review check_cf489207f45e_11 e i = .listed ↔
    e.applies check_cf489207f45e_11 i (words check_cf489207f45e_11 i) = .yes ∧
    e.fact check_cf489207f45e_11 i (words check_cf489207f45e_11 i) = .yes :=
  positive_iff check_cf489207f45e_11 e i
example : tests check_cf489207f45e_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第八十二条（节选）　在没有中心隔离设施或者没有中心线的道路上，机动车遇相对方向来车时，有下列行为之一的，处机动车驾驶人100元罚款:（一）不减速靠右行驶，或者不与其他车辆、行人保持必要的安全距离的；（二）不按照规定让行的；
按共同前提逐项核对前两项归属
-/
def check_cf489207f45e_82 : Rule :=
  ⟨"在没有中心隔离设施或者没有中心线的道路上，机动车遇相对方向来车时，有下列行为之一的，处机动车驾驶人100元罚款", .member, "不减速靠右行驶，或者不与其他车辆、行人保持必要的安全距离的", "不按照规定让行的"⟩
theorem rule_cf489207f45e_82 (e : Evidence) (i : Position) :
    review check_cf489207f45e_82 e i = .listed ↔
    e.applies check_cf489207f45e_82 i (words check_cf489207f45e_82 i) = .yes ∧
    e.fact check_cf489207f45e_82 i (words check_cf489207f45e_82 i) = .yes :=
  positive_iff check_cf489207f45e_82 e i
example : tests check_cf489207f45e_82 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第八十六条（节选）　在高速公路、城市快速路以外的道路上，机动车超过规定时速行驶的，按照下列规定罚款:（一）未超过10％且未造成后果的，予以警告；但驾驶中型以上客车和货车、校车、危险化学品运输车未超过10％的，处50元罚款；（二）超过10％未超过20％的，处50元罚款；但驾驶中型以上客车和货车、校车、危险化学品运输车超过10％未超过20％的，处100元罚款；
按共同前提逐项核对前两项归属
-/
def check_cf489207f45e_86 : Rule :=
  ⟨"在高速公路、城市快速路以外的道路上，机动车超过规定时速行驶的，按照下列规定罚款", .member, "未超过10％且未造成后果的，予以警告；但驾驶中型以上客车和货车、校车、危险化学品运输车未超过10％的，处50元罚款", "超过10％未超过20％的，处50元罚款；但驾驶中型以上客车和货车、校车、危险化学品运输车超过10％未超过20％的，处100元罚款"⟩
theorem rule_cf489207f45e_86 (e : Evidence) (i : Position) :
    review check_cf489207f45e_86 e i = .listed ↔
    e.applies check_cf489207f45e_86 i (words check_cf489207f45e_86 i) = .yes ∧
    e.fact check_cf489207f45e_86 i (words check_cf489207f45e_86 i) = .yes :=
  positive_iff check_cf489207f45e_86 e i
example : tests check_cf489207f45e_86 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二条（节选）　本条例所指性病包括：（一）艾滋病、淋病、梅毒；（二）软下疳、性病性淋巴肉芽肿、非淋菌性尿道炎、尖锐湿疣、生殖器疱疹；
按共同前提逐项核对前两项归属
-/
def check_6af593f55ae3_2 : Rule :=
  ⟨"本条例所指性病包括", .member, "艾滋病、淋病、梅毒", "软下疳、性病性淋巴肉芽肿、非淋菌性尿道炎、尖锐湿疣、生殖器疱疹"⟩
theorem rule_6af593f55ae3_2 (e : Evidence) (i : Position) :
    review check_6af593f55ae3_2 e i = .listed ↔
    e.applies check_6af593f55ae3_2 i (words check_6af593f55ae3_2 i) = .yes ∧
    e.fact check_6af593f55ae3_2 i (words check_6af593f55ae3_2 i) = .yes :=
  positive_iff check_6af593f55ae3_2 e i
example : tests check_6af593f55ae3_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第十一条（节选）　在文物保护单位的保护范围内，不得从事下列活动：（一）存放或者排放危害文物安全的易燃易爆和腐蚀性物品；（二）建造坟墓以及焚烧丧葬、祭祀用品；
按共同前提逐项核对前两项归属
-/
def check_79b0a8d5c013_11 : Rule :=
  ⟨"在文物保护单位的保护范围内，不得从事下列活动", .member, "存放或者排放危害文物安全的易燃易爆和腐蚀性物品", "建造坟墓以及焚烧丧葬、祭祀用品"⟩
theorem rule_79b0a8d5c013_11 (e : Evidence) (i : Position) :
    review check_79b0a8d5c013_11 e i = .listed ↔
    e.applies check_79b0a8d5c013_11 i (words check_79b0a8d5c013_11 i) = .yes ∧
    e.fact check_79b0a8d5c013_11 i (words check_79b0a8d5c013_11 i) = .yes :=
  positive_iff check_79b0a8d5c013_11 e i
example : tests check_79b0a8d5c013_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第二十六条（节选）　水文监测环境保护范围依照下列标准划定：（一）水文监测河段周围环境保护范围：沿河纵向以水文基本监测断面上下游各一定距离为边界，不小于五百米，不大于一千米；沿河横向以水文监测过河索道两岸固定建筑物外二十米为边界，或者根据河道管理范围确定；（二）水文监测设施周围环境保护范围：以监测场地周围三十米、其他监测设施周围二十米为边界。
按共同前提逐项核对前两项归属
-/
def check_fdf66984b7a3_26 : Rule :=
  ⟨"水文监测环境保护范围依照下列标准划定", .member, "水文监测河段周围环境保护范围：沿河纵向以水文基本监测断面上下游各一定距离为边界，不小于五百米，不大于一千米；沿河横向以水文监测过河索道两岸固定建筑物外二十米为边界，或者根据河道管理范围确定", "水文监测设施周围环境保护范围：以监测场地周围三十米、其他监测设施周围二十米为边界"⟩
theorem rule_fdf66984b7a3_26 (e : Evidence) (i : Position) :
    review check_fdf66984b7a3_26 e i = .listed ↔
    e.applies check_fdf66984b7a3_26 i (words check_fdf66984b7a3_26 i) = .yes ∧
    e.fact check_fdf66984b7a3_26 i (words check_fdf66984b7a3_26 i) = .yes :=
  positive_iff check_fdf66984b7a3_26 e i
example : tests check_fdf66984b7a3_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第十一条（节选）　电力线路设施的保护范围：（一）架空电力线路：杆塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、在线监测装置、登杆塔的爬梯和脚钉，导线跨越航道的保护设施，巡（保）线站，巡视检修专用道路、船舶和桥梁，标志牌及其有关辅助设施；（二）电力电缆线路：架空、地下、水底电力电缆和电缆联结装置，在线监测装置、电缆管道、电缆隧道、电缆沟、电缆桥、电缆井、盖板、入孔、标石、水线标志牌及其有关辅助设施；
按共同前提逐项核对前两项归属
-/
def check_d70b7ebaa6e2_11 : Rule :=
  ⟨"电力线路设施的保护范围", .member, "架空电力线路：杆塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、在线监测装置、登杆塔的爬梯和脚钉，导线跨越航道的保护设施，巡（保）线站，巡视检修专用道路、船舶和桥梁，标志牌及其有关辅助设施", "电力电缆线路：架空、地下、水底电力电缆和电缆联结装置，在线监测装置、电缆管道、电缆隧道、电缆沟、电缆桥、电缆井、盖板、入孔、标石、水线标志牌及其有关辅助设施"⟩
theorem rule_d70b7ebaa6e2_11 (e : Evidence) (i : Position) :
    review check_d70b7ebaa6e2_11 e i = .listed ↔
    e.applies check_d70b7ebaa6e2_11 i (words check_d70b7ebaa6e2_11 i) = .yes ∧
    e.fact check_d70b7ebaa6e2_11 i (words check_d70b7ebaa6e2_11 i) = .yes :=
  positive_iff check_d70b7ebaa6e2_11 e i
example : tests check_d70b7ebaa6e2_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第二十条（节选）　任何单位和个人不得在架空电力线路保护区内从事下列行为：（一）堆砌物体，堆放谷物、草料、垃圾、矿渣、易燃物、易爆物及其他影响供电安全的物品；（二）兴建建筑物、构筑物或者擅自增加建筑物、构筑物的高度；
按共同前提逐项核对前两项归属
-/
def check_d70b7ebaa6e2_20 : Rule :=
  ⟨"任何单位和个人不得在架空电力线路保护区内从事下列行为", .member, "堆砌物体，堆放谷物、草料、垃圾、矿渣、易燃物、易爆物及其他影响供电安全的物品", "兴建建筑物、构筑物或者擅自增加建筑物、构筑物的高度"⟩
theorem rule_d70b7ebaa6e2_20 (e : Evidence) (i : Position) :
    review check_d70b7ebaa6e2_20 e i = .listed ↔
    e.applies check_d70b7ebaa6e2_20 i (words check_d70b7ebaa6e2_20 i) = .yes ∧
    e.fact check_d70b7ebaa6e2_20 i (words check_d70b7ebaa6e2_20 i) = .yes :=
  positive_iff check_d70b7ebaa6e2_20 e i
example : tests check_d70b7ebaa6e2_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第二十一条（节选）　任何单位和个人不得在电力电缆线路保护区内从事下列行为：（一）在地下电缆保护区内堆放垃圾、矿渣、易燃物、易爆物，倾倒酸、碱、盐及其他有害化学物品，兴建建筑物、构筑物或者种植树木；（二）在江河电缆保护区内抛锚、拖锚、炸鱼、挖砂。
按共同前提逐项核对前两项归属
-/
def check_d70b7ebaa6e2_21 : Rule :=
  ⟨"任何单位和个人不得在电力电缆线路保护区内从事下列行为", .member, "在地下电缆保护区内堆放垃圾、矿渣、易燃物、易爆物，倾倒酸、碱、盐及其他有害化学物品，兴建建筑物、构筑物或者种植树木", "在江河电缆保护区内抛锚、拖锚、炸鱼、挖砂"⟩
theorem rule_d70b7ebaa6e2_21 (e : Evidence) (i : Position) :
    review check_d70b7ebaa6e2_21 e i = .listed ↔
    e.applies check_d70b7ebaa6e2_21 i (words check_d70b7ebaa6e2_21 i) = .yes ∧
    e.fact check_d70b7ebaa6e2_21 i (words check_d70b7ebaa6e2_21 i) = .yes :=
  positive_iff check_d70b7ebaa6e2_21 e i
example : tests check_d70b7ebaa6e2_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
