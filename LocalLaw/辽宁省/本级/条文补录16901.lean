import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十条（节选）　下列场所和部位应当安装技防系统：（一）广播电台、电视台、通讯社等重要新闻单位；（二）港口、码头、机场、地铁、大型车站等交通枢纽以及公共交通工具；
按共同前提逐项核对前两项归属
-/
def check_e126017d3aba_10 : Rule :=
  ⟨"下列场所和部位应当安装技防系统", .member, "广播电台、电视台、通讯社等重要新闻单位", "港口、码头、机场、地铁、大型车站等交通枢纽以及公共交通工具"⟩
theorem rule_e126017d3aba_10 (e : Evidence) (i : Position) :
    review check_e126017d3aba_10 e i = .listed ↔
    e.applies check_e126017d3aba_10 i (words check_e126017d3aba_10 i) = .yes ∧
    e.fact check_e126017d3aba_10 i (words check_e126017d3aba_10 i) = .yes :=
  positive_iff check_e126017d3aba_10 e i
example : tests check_e126017d3aba_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十六条（节选）　从事技防系统设计、安装、维护和报警运营服务的单位应当具备下列条件，并持相应证明材料到经营场所所在地的市公安机关备案：（一）营业执照；（二）有与经营业务相适应的经过专业培训的管理、技术人员；
按共同前提逐项核对前两项归属
-/
def check_e126017d3aba_16 : Rule :=
  ⟨"从事技防系统设计、安装、维护和报警运营服务的单位应当具备下列条件，并持相应证明材料到经营场所所在地的市公安机关备案", .member, "营业执照", "有与经营业务相适应的经过专业培训的管理、技术人员"⟩
theorem rule_e126017d3aba_16 (e : Evidence) (i : Position) :
    review check_e126017d3aba_16 e i = .listed ↔
    e.applies check_e126017d3aba_16 i (words check_e126017d3aba_16 i) = .yes ∧
    e.fact check_e126017d3aba_16 i (words check_e126017d3aba_16 i) = .yes :=
  positive_iff check_e126017d3aba_16 e i
example : tests check_e126017d3aba_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三十一条（节选）　违反本条例规定，有下列情形之一的，由公安机关责令限期改正；逾期不改正的，对单位处3万元罚款，对单位负责人及相关责任人处5000元罚款：（一）未依法安装技防系统的；（二）擅自在社会公共区域安装技防系统的；
按共同前提逐项核对前两项归属
-/
def check_e126017d3aba_31 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由公安机关责令限期改正；逾期不改正的，对单位处3万元罚款，对单位负责人及相关责任人处5000元罚款", .member, "未依法安装技防系统的", "擅自在社会公共区域安装技防系统的"⟩
theorem rule_e126017d3aba_31 (e : Evidence) (i : Position) :
    review check_e126017d3aba_31 e i = .listed ↔
    e.applies check_e126017d3aba_31 i (words check_e126017d3aba_31 i) = .yes ∧
    e.fact check_e126017d3aba_31 i (words check_e126017d3aba_31 i) = .yes :=
  positive_iff check_e126017d3aba_31 e i
example : tests check_e126017d3aba_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第九条（节选）　个人在养犬重点管理区内养犬的，应当向居住地公安派出所申请办理登记，并提供下列材料：（一）个人身份证明；（二）犬只的狂犬病免疫证明；
按共同前提逐项核对前两项归属
-/
def check_484b83c44705_9 : Rule :=
  ⟨"个人在养犬重点管理区内养犬的，应当向居住地公安派出所申请办理登记，并提供下列材料", .member, "个人身份证明", "犬只的狂犬病免疫证明"⟩
theorem rule_484b83c44705_9 (e : Evidence) (i : Position) :
    review check_484b83c44705_9 e i = .listed ↔
    e.applies check_484b83c44705_9 i (words check_484b83c44705_9 i) = .yes ∧
    e.fact check_484b83c44705_9 i (words check_484b83c44705_9 i) = .yes :=
  positive_iff check_484b83c44705_9 e i
example : tests check_484b83c44705_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十四条（节选）　鼓励数据交易活动，但有下列情形之一的除外：（一）危害国家安全、公共利益，侵害个人隐私的；（二）未经合法权利人授权同意的；
按共同前提逐项核对前两项归属
-/
def check_7cf02a14d973_34 : Rule :=
  ⟨"鼓励数据交易活动，但有下列情形之一的除外", .member, "危害国家安全、公共利益，侵害个人隐私的", "未经合法权利人授权同意的"⟩
theorem rule_7cf02a14d973_34 (e : Evidence) (i : Position) :
    review check_7cf02a14d973_34 e i = .listed ↔
    e.applies check_7cf02a14d973_34 i (words check_7cf02a14d973_34 i) = .yes ∧
    e.fact check_7cf02a14d973_34 i (words check_7cf02a14d973_34 i) = .yes :=
  positive_iff check_7cf02a14d973_34 e i
example : tests check_7cf02a14d973_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十二条（节选）　国家另有规定的，从其规定：（一）可行性研究阶段，由建设单位开展安全综合分析，编制书面报告；（二）初步设计阶段，由建设单位委托有相应资质的设计单位进行设计，编制安全设施设计；
按共同前提逐项核对前两项归属
-/
def check_bc112a34703f_22 : Rule :=
  ⟨"国家另有规定的，从其规定", .member, "可行性研究阶段，由建设单位开展安全综合分析，编制书面报告", "初步设计阶段，由建设单位委托有相应资质的设计单位进行设计，编制安全设施设计"⟩
theorem rule_bc112a34703f_22 (e : Evidence) (i : Position) :
    review check_bc112a34703f_22 e i = .listed ↔
    e.applies check_bc112a34703f_22 i (words check_bc112a34703f_22 i) = .yes ∧
    e.fact check_bc112a34703f_22 i (words check_bc112a34703f_22 i) = .yes :=
  positive_iff check_bc112a34703f_22 e i
example : tests check_bc112a34703f_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第三条（节选）　本条例所称市政公用设施包括下列城市设施及附属设施：（一）道路设施：车行道、人行道、路肩、广场、公共停车场、隔离带等；（二）桥涵设施：立交桥、地道桥、高架桥、人行天桥等；
按共同前提逐项核对前两项归属
-/
def check_af4bfef039e4_3 : Rule :=
  ⟨"本条例所称市政公用设施包括下列城市设施及附属设施", .member, "道路设施：车行道、人行道、路肩、广场、公共停车场、隔离带等", "桥涵设施：立交桥、地道桥、高架桥、人行天桥等"⟩
theorem rule_af4bfef039e4_3 (e : Evidence) (i : Position) :
    review check_af4bfef039e4_3 e i = .listed ↔
    e.applies check_af4bfef039e4_3 i (words check_af4bfef039e4_3 i) = .yes ∧
    e.fact check_af4bfef039e4_3 i (words check_af4bfef039e4_3 i) = .yes :=
  positive_iff check_af4bfef039e4_3 e i
example : tests check_af4bfef039e4_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三十八条（节选）　对在母婴保健工作中作出突出贡献的单位或者个人，其主管部门、卫生行政部门、各级人民政府应当给予表彰和奖励：（一）在母婴保健组织领导、监督管理工作中做出显著成绩的；（二）在母婴保健科学研究中取得市以上科研成果的；
按共同前提逐项核对前两项归属
-/
def check_e4c371b8f299_38 : Rule :=
  ⟨"对在母婴保健工作中作出突出贡献的单位或者个人，其主管部门、卫生行政部门、各级人民政府应当给予表彰和奖励", .member, "在母婴保健组织领导、监督管理工作中做出显著成绩的", "在母婴保健科学研究中取得市以上科研成果的"⟩
theorem rule_e4c371b8f299_38 (e : Evidence) (i : Position) :
    review check_e4c371b8f299_38 e i = .listed ↔
    e.applies check_e4c371b8f299_38 i (words check_e4c371b8f299_38 i) = .yes ∧
    e.fact check_e4c371b8f299_38 i (words check_e4c371b8f299_38 i) = .yes :=
  positive_iff check_e4c371b8f299_38 e i
example : tests check_e4c371b8f299_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三十二条（节选）　禁止实施下列与易燃易爆危险品有关的行为：（一）利用民用建筑、地下建筑生产、储存易燃易爆危险品；（二）在地下建筑内使用液化石油气；
按共同前提逐项核对前两项归属
-/
def check_7de84bb45287_32 : Rule :=
  ⟨"禁止实施下列与易燃易爆危险品有关的行为", .member, "利用民用建筑、地下建筑生产、储存易燃易爆危险品", "在地下建筑内使用液化石油气"⟩
theorem rule_7de84bb45287_32 (e : Evidence) (i : Position) :
    review check_7de84bb45287_32 e i = .listed ↔
    e.applies check_7de84bb45287_32 i (words check_7de84bb45287_32 i) = .yes ∧
    e.fact check_7de84bb45287_32 i (words check_7de84bb45287_32 i) = .yes :=
  positive_iff check_7de84bb45287_32 e i
example : tests check_7de84bb45287_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十二条（节选）　电力线路设施及其辅助设施的保护范围：（一）架空电力线路：杆塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、登杆塔的爬梯和脚钉，导线跨越航道的保护设施，巡（保）线站，巡视检修专用道路、船舶和桥梁，标志牌及其有关辅助设施；（二）电力电缆线路：架空、地下、水底电力电缆和电缆联结装置，电缆管道、电缆隧道、电缆沟、电缆桥，电缆井、盖板、人孔、标石、水线标志牌及其有关辅助设施；
按共同前提逐项核对前两项归属
-/
def check_28c7987d7db7_12 : Rule :=
  ⟨"电力线路设施及其辅助设施的保护范围", .member, "架空电力线路：杆塔、基础、拉线、接地装置、导线、避雷线、金具、绝缘子、登杆塔的爬梯和脚钉，导线跨越航道的保护设施，巡（保）线站，巡视检修专用道路、船舶和桥梁，标志牌及其有关辅助设施", "电力电缆线路：架空、地下、水底电力电缆和电缆联结装置，电缆管道、电缆隧道、电缆沟、电缆桥，电缆井、盖板、人孔、标石、水线标志牌及其有关辅助设施"⟩
theorem rule_28c7987d7db7_12 (e : Evidence) (i : Position) :
    review check_28c7987d7db7_12 e i = .listed ↔
    e.applies check_28c7987d7db7_12 i (words check_28c7987d7db7_12 i) = .yes ∧
    e.fact check_28c7987d7db7_12 i (words check_28c7987d7db7_12 i) = .yes :=
  positive_iff check_28c7987d7db7_12 e i
example : tests check_28c7987d7db7_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第二十条（节选）　电力设施所有权人应当在有较大危险因素的电力生产经营场所和下列设施、设备上，设置明显的安全警示标志：（一）人口密集地段的架空输、配电线路杆塔；（二）人员及车辆（机械）活动频繁区域的架空输、配电线路杆塔；
按共同前提逐项核对前两项归属
-/
def check_28c7987d7db7_20 : Rule :=
  ⟨"电力设施所有权人应当在有较大危险因素的电力生产经营场所和下列设施、设备上，设置明显的安全警示标志", .member, "人口密集地段的架空输、配电线路杆塔", "人员及车辆（机械）活动频繁区域的架空输、配电线路杆塔"⟩
theorem rule_28c7987d7db7_20 (e : Evidence) (i : Position) :
    review check_28c7987d7db7_20 e i = .listed ↔
    e.applies check_28c7987d7db7_20 i (words check_28c7987d7db7_20 i) = .yes ∧
    e.fact check_28c7987d7db7_20 i (words check_28c7987d7db7_20 i) = .yes :=
  positive_iff check_28c7987d7db7_20 e i
example : tests check_28c7987d7db7_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第三十四条（节选）　违反本条例规定，有下列行为之一的，由电力管理部门责令限期改正；逾期不改正的，由电力管理部门处一千元罚款，并可以依法申请拆除或者清除：（一）在发电厂、变电站围墙外侧3米内兴建建筑物、构筑物；（二）在发电厂、变电站围墙外侧5米内堆放谷物、草料、木材、秸秆、易燃易爆物品；
按共同前提逐项核对前两项归属
-/
def check_28c7987d7db7_34 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由电力管理部门责令限期改正；逾期不改正的，由电力管理部门处一千元罚款，并可以依法申请拆除或者清除", .member, "在发电厂、变电站围墙外侧3米内兴建建筑物、构筑物", "在发电厂、变电站围墙外侧5米内堆放谷物、草料、木材、秸秆、易燃易爆物品"⟩
theorem rule_28c7987d7db7_34 (e : Evidence) (i : Position) :
    review check_28c7987d7db7_34 e i = .listed ↔
    e.applies check_28c7987d7db7_34 i (words check_28c7987d7db7_34 i) = .yes ∧
    e.fact check_28c7987d7db7_34 i (words check_28c7987d7db7_34 i) = .yes :=
  positive_iff check_28c7987d7db7_34 e i
example : tests check_28c7987d7db7_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十条（节选）　省、市、县人民政府及其直接涉及公共安全管理的部门按照下列规定完善应急救援体系：（一）依托国家综合性消防救援队建立综合性的应急救援队伍；（二）按照突发事件类别，依托系统、行业组建专业救援队伍；
按共同前提逐项核对前两项归属
-/
def check_d8ce8b1f2201_20 : Rule :=
  ⟨"省、市、县人民政府及其直接涉及公共安全管理的部门按照下列规定完善应急救援体系", .member, "依托国家综合性消防救援队建立综合性的应急救援队伍", "按照突发事件类别，依托系统、行业组建专业救援队伍"⟩
theorem rule_d8ce8b1f2201_20 (e : Evidence) (i : Position) :
    review check_d8ce8b1f2201_20 e i = .listed ↔
    e.applies check_d8ce8b1f2201_20 i (words check_d8ce8b1f2201_20 i) = .yes ∧
    e.fact check_d8ce8b1f2201_20 i (words check_d8ce8b1f2201_20 i) = .yes :=
  positive_iff check_d8ce8b1f2201_20 e i
example : tests check_d8ce8b1f2201_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第十二条（节选）　省、市、县人民政府应当加强心理健康促进和精神障碍预防工作，建立完善心理热线服务、心理咨询、心理健康评估、心理治疗、精神科治疗等衔接递进、密切合作的心理健康促进服务模式：（一）依托政务服务平台，设立二十四小时心理援助热线，及时为社会公众提供心理健康咨询、心理疏导、心理危机干预等服务；（二）可以通过政府购买服务、招募志愿者等方式，组织社会力量和具有精神卫生专业知识的人员为社会公众提供公益性的心理健康指导；
按共同前提逐项核对前两项归属
-/
def check_d502d5820df7_12 : Rule :=
  ⟨"省、市、县人民政府应当加强心理健康促进和精神障碍预防工作，建立完善心理热线服务、心理咨询、心理健康评估、心理治疗、精神科治疗等衔接递进、密切合作的心理健康促进服务模式", .member, "依托政务服务平台，设立二十四小时心理援助热线，及时为社会公众提供心理健康咨询、心理疏导、心理危机干预等服务", "可以通过政府购买服务、招募志愿者等方式，组织社会力量和具有精神卫生专业知识的人员为社会公众提供公益性的心理健康指导"⟩
theorem rule_d502d5820df7_12 (e : Evidence) (i : Position) :
    review check_d502d5820df7_12 e i = .listed ↔
    e.applies check_d502d5820df7_12 i (words check_d502d5820df7_12 i) = .yes ∧
    e.fact check_d502d5820df7_12 i (words check_d502d5820df7_12 i) = .yes :=
  positive_iff check_d502d5820df7_12 e i
example : tests check_d502d5820df7_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第二十一条（节选）　任何单位和个人不得利用信息系统实施下列行为：（一）未经允许侵入信息系统；（二）非法获取、使用信息系统资源或者对信息系统实施非法控制；
按共同前提逐项核对前两项归属
-/
def check_f66d40c6aacc_21 : Rule :=
  ⟨"任何单位和个人不得利用信息系统实施下列行为", .member, "未经允许侵入信息系统", "非法获取、使用信息系统资源或者对信息系统实施非法控制"⟩
theorem rule_f66d40c6aacc_21 (e : Evidence) (i : Position) :
    review check_f66d40c6aacc_21 e i = .listed ↔
    e.applies check_f66d40c6aacc_21 i (words check_f66d40c6aacc_21 i) = .yes ∧
    e.fact check_f66d40c6aacc_21 i (words check_f66d40c6aacc_21 i) = .yes :=
  positive_iff check_f66d40c6aacc_21 e i
example : tests check_f66d40c6aacc_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第三十九条（节选）　禁止食品小作坊、小餐饮、小食杂店、食品摊贩在生产经营中有下列行为：（一）用非食品原料生产食品，在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，用回收食品作为原料生产食品，或者经营上述食品；（二）生产经营营养成分不符合食品安全标准的专供婴幼儿和其他特定人群的主辅食品；
按共同前提逐项核对前两项归属
-/
def check_7eb974fe22eb_39 : Rule :=
  ⟨"禁止食品小作坊、小餐饮、小食杂店、食品摊贩在生产经营中有下列行为", .member, "用非食品原料生产食品，在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，用回收食品作为原料生产食品，或者经营上述食品", "生产经营营养成分不符合食品安全标准的专供婴幼儿和其他特定人群的主辅食品"⟩
theorem rule_7eb974fe22eb_39 (e : Evidence) (i : Position) :
    review check_7eb974fe22eb_39 e i = .listed ↔
    e.applies check_7eb974fe22eb_39 i (words check_7eb974fe22eb_39 i) = .yes ∧
    e.fact check_7eb974fe22eb_39 i (words check_7eb974fe22eb_39 i) = .yes :=
  positive_iff check_7eb974fe22eb_39 e i
example : tests check_7eb974fe22eb_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十八条（节选）　小食杂店从事食品销售活动应当符合食品安全标准，并符合下列要求：（一）具有与所销售的食品品种、数量相适应的固定经营场所，并与有毒、有害场所以及其他污染源保持规定的距离；（二）具有与所销售的食品品种、数量相适应的销售和贮存设施，以及相应的冷冻、冷藏、通风、防腐、防尘、防蝇、防鼠、防虫、存放垃圾和废弃物的设备或者设施；
按共同前提逐项核对前两项归属
-/
def check_7eb974fe22eb_48 : Rule :=
  ⟨"小食杂店从事食品销售活动应当符合食品安全标准，并符合下列要求", .member, "具有与所销售的食品品种、数量相适应的固定经营场所，并与有毒、有害场所以及其他污染源保持规定的距离", "具有与所销售的食品品种、数量相适应的销售和贮存设施，以及相应的冷冻、冷藏、通风、防腐、防尘、防蝇、防鼠、防虫、存放垃圾和废弃物的设备或者设施"⟩
theorem rule_7eb974fe22eb_48 (e : Evidence) (i : Position) :
    review check_7eb974fe22eb_48 e i = .listed ↔
    e.applies check_7eb974fe22eb_48 i (words check_7eb974fe22eb_48 i) = .yes ∧
    e.fact check_7eb974fe22eb_48 i (words check_7eb974fe22eb_48 i) = .yes :=
  positive_iff check_7eb974fe22eb_48 e i
example : tests check_7eb974fe22eb_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
