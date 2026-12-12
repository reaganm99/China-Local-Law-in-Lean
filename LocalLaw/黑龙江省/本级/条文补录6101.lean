import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第三条（节选）　体育经营活动的范围是：（一）体育竞赛、体育表演；（二）体育健身、体育康复、体育娱乐；
列举前两项归类核对
-/
def check_cb96892ab8e8_3 : Rule :=
  ⟨"体育经营活动的范围是", .member, "体育竞赛、体育表演", "体育健身、体育康复、体育娱乐"⟩
theorem rule_cb96892ab8e8_3 (e : Evidence) (i : Position) :
    review check_cb96892ab8e8_3 e i = .listed ↔
    e.applies check_cb96892ab8e8_3 i (words check_cb96892ab8e8_3 i) = .yes ∧
    e.fact check_cb96892ab8e8_3 i (words check_cb96892ab8e8_3 i) = .yes :=
  positive_iff check_cb96892ab8e8_3 e i
example : tests check_cb96892ab8e8_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第三条（节选）　在本省行政区域内，下列单位应当依照本条例开展内部审计工作：（一）使用、管理财政拨款和其他财政性资金、社会公共基金（资金）的机关、事业单位和其他组织；（二）国有金融机构；
列举前两项分别核对
-/
def check_b8a8b0246b34_3 : Rule :=
  ⟨"在本省行政区域内，下列单位应当依照本条例开展内部审计工作", .must, "使用、管理财政拨款和其他财政性资金、社会公共基金（资金）的机关、事业单位和其他组织", "国有金融机构"⟩
theorem rule_b8a8b0246b34_3 (e : Evidence) (i : Position) :
    review check_b8a8b0246b34_3 e i = .fulfilled ↔
    e.applies check_b8a8b0246b34_3 i (words check_b8a8b0246b34_3 i) = .yes ∧
    e.fact check_b8a8b0246b34_3 i (words check_b8a8b0246b34_3 i) = .yes :=
  positive_iff check_b8a8b0246b34_3 e i
example : tests check_b8a8b0246b34_3 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第二十九条（节选）　各级人力资源和社会保障行政部门开办的公共职业中介机构应当免费提供以下服务：（一）向求职者和用人单位提供劳动保障政策法规咨询；（二）向各类求职人员及特殊服务对象提供就业指导和职业介绍；
列举前两项分别核对
-/
def check_84da2867285b_29 : Rule :=
  ⟨"各级人力资源和社会保障行政部门开办的公共职业中介机构应当免费提供以下服务", .must, "向求职者和用人单位提供劳动保障政策法规咨询", "向各类求职人员及特殊服务对象提供就业指导和职业介绍"⟩
theorem rule_84da2867285b_29 (e : Evidence) (i : Position) :
    review check_84da2867285b_29 e i = .fulfilled ↔
    e.applies check_84da2867285b_29 i (words check_84da2867285b_29 i) = .yes ∧
    e.fact check_84da2867285b_29 i (words check_84da2867285b_29 i) = .yes :=
  positive_iff check_84da2867285b_29 e i
example : tests check_84da2867285b_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第二十四条（节选）　用电检查人员对下列用电户应当重点检查：（一）执行多类电价的；（二）有二次变压配电的；
列举前两项分别核对
-/
def check_ad98c66443ab_24 : Rule :=
  ⟨"用电检查人员对下列用电户应当重点检查", .must, "执行多类电价的", "有二次变压配电的"⟩
theorem rule_ad98c66443ab_24 (e : Evidence) (i : Position) :
    review check_ad98c66443ab_24 e i = .fulfilled ↔
    e.applies check_ad98c66443ab_24 i (words check_ad98c66443ab_24 i) = .yes ∧
    e.fact check_ad98c66443ab_24 i (words check_ad98c66443ab_24 i) = .yes :=
  positive_iff check_ad98c66443ab_24 e i
example : tests check_ad98c66443ab_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第四十七条（节选）　上级城乡规划主管部门应当对下列情况进行监督检查：（一）城乡规划的编制、修改、审批、备案情况；（二）城市设计的编制、实施情况；
列举前两项分别核对
-/
def check_2f5df1a2147b_47 : Rule :=
  ⟨"上级城乡规划主管部门应当对下列情况进行监督检查", .must, "城乡规划的编制、修改、审批、备案情况", "城市设计的编制、实施情况"⟩
theorem rule_2f5df1a2147b_47 (e : Evidence) (i : Position) :
    review check_2f5df1a2147b_47 e i = .fulfilled ↔
    e.applies check_2f5df1a2147b_47 i (words check_2f5df1a2147b_47 i) = .yes ∧
    e.fact check_2f5df1a2147b_47 i (words check_2f5df1a2147b_47 i) = .yes :=
  positive_iff check_2f5df1a2147b_47 e i
example : tests check_2f5df1a2147b_47 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第九条（节选）　实行建设工程监理的，还应当同时提交下列文件：（一）建设工程监理合同；（二）现场建设工程监理人员的注册执业证书；
列举前两项分别核对
-/
def check_751d72f078e2_9 : Rule :=
  ⟨"实行建设工程监理的，还应当同时提交下列文件", .must, "建设工程监理合同", "现场建设工程监理人员的注册执业证书"⟩
theorem rule_751d72f078e2_9 (e : Evidence) (i : Position) :
    review check_751d72f078e2_9 e i = .fulfilled ↔
    e.applies check_751d72f078e2_9 i (words check_751d72f078e2_9 i) = .yes ∧
    e.fact check_751d72f078e2_9 i (words check_751d72f078e2_9 i) = .yes :=
  positive_iff check_751d72f078e2_9 e i
example : tests check_751d72f078e2_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第二十六条（节选）　县级以上教育督导机构组织开展教育评估监测包括下列事项：（一）区域教育高质量发展、义务教育优质均衡发展、学前教育普及普惠情况；（二）幼儿园办园行为、义务教育学科学习质量、普通高中育人方式改革和融合教育开展情况；
列举前两项归类核对
-/
def check_48947e66ee34_26 : Rule :=
  ⟨"县级以上教育督导机构组织开展教育评估监测包括下列事项", .member, "区域教育高质量发展、义务教育优质均衡发展、学前教育普及普惠情况", "幼儿园办园行为、义务教育学科学习质量、普通高中育人方式改革和融合教育开展情况"⟩
theorem rule_48947e66ee34_26 (e : Evidence) (i : Position) :
    review check_48947e66ee34_26 e i = .listed ↔
    e.applies check_48947e66ee34_26 i (words check_48947e66ee34_26 i) = .yes ∧
    e.fact check_48947e66ee34_26 i (words check_48947e66ee34_26 i) = .yes :=
  positive_iff check_48947e66ee34_26 e i
example : tests check_48947e66ee34_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第四十条（节选）　各级卫生和计划生育行政部门主管辖区内托儿所卫生保健管理工作，指导幼儿园（含学前班，下同）卫生保健管理工作，其职责是：（一）对城镇托儿所、幼儿园的房屋建筑、基本设施、环境条件按照国家有关规定进行卫生保健指导与检查，合格者颁发卫生保健合格证；（二）对托儿所、幼儿园卫生保健制度的建立和执行情况进行定期检查与指导；
列举前两项归类核对
-/
def check_2faecfb8e650_40 : Rule :=
  ⟨"各级卫生和计划生育行政部门主管辖区内托儿所卫生保健管理工作，指导幼儿园（含学前班，下同）卫生保健管理工作，其职责是", .member, "对城镇托儿所、幼儿园的房屋建筑、基本设施、环境条件按照国家有关规定进行卫生保健指导与检查，合格者颁发卫生保健合格证", "对托儿所、幼儿园卫生保健制度的建立和执行情况进行定期检查与指导"⟩
theorem rule_2faecfb8e650_40 (e : Evidence) (i : Position) :
    review check_2faecfb8e650_40 e i = .listed ↔
    e.applies check_2faecfb8e650_40 i (words check_2faecfb8e650_40 i) = .yes ∧
    e.fact check_2faecfb8e650_40 i (words check_2faecfb8e650_40 i) = .yes :=
  positive_iff check_2faecfb8e650_40 e i
example : tests check_2faecfb8e650_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第二十三条（节选）　县级以上人民政府应当对民营经济组织投资额较大的项目或者重点招商项目提供下列服务保障：（一）督促有关单位按照规定流程和承诺时限办理行政许可事项和公共服务事项；（二）协调有关单位按照规定对接保障用地、供水、供热、供电、供气、排水、通讯、道路等要素需求；
列举前两项分别核对
-/
def check_ed5cd00fb3b2_23 : Rule :=
  ⟨"县级以上人民政府应当对民营经济组织投资额较大的项目或者重点招商项目提供下列服务保障", .must, "督促有关单位按照规定流程和承诺时限办理行政许可事项和公共服务事项", "协调有关单位按照规定对接保障用地、供水、供热、供电、供气、排水、通讯、道路等要素需求"⟩
theorem rule_ed5cd00fb3b2_23 (e : Evidence) (i : Position) :
    review check_ed5cd00fb3b2_23 e i = .fulfilled ↔
    e.applies check_ed5cd00fb3b2_23 i (words check_ed5cd00fb3b2_23 i) = .yes ∧
    e.fact check_ed5cd00fb3b2_23 i (words check_ed5cd00fb3b2_23 i) = .yes :=
  positive_iff check_ed5cd00fb3b2_23 e i
example : tests check_ed5cd00fb3b2_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第二十八条（节选）　县级以上水行政主管部门应当对生产建设项目水土保持方案的下列实施情况进行跟踪检查：（一）水土保持措施设计情况；（二）水土保持监测情况；
列举前两项分别核对
-/
def check_6a7349b3b443_28 : Rule :=
  ⟨"县级以上水行政主管部门应当对生产建设项目水土保持方案的下列实施情况进行跟踪检查", .must, "水土保持措施设计情况", "水土保持监测情况"⟩
theorem rule_6a7349b3b443_28 (e : Evidence) (i : Position) :
    review check_6a7349b3b443_28 e i = .fulfilled ↔
    e.applies check_6a7349b3b443_28 i (words check_6a7349b3b443_28 i) = .yes ∧
    e.fact check_6a7349b3b443_28 i (words check_6a7349b3b443_28 i) = .yes :=
  positive_iff check_6a7349b3b443_28 e i
example : tests check_6a7349b3b443_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三十八条（节选）　各级人民政府应当鼓励和支持采取下列有利于水土保持的措施：（一）秸秆还田、免耕、等高耕作、轮耕轮作、草田轮作和间作套种等；（二）封禁抚育、轮封轮牧和舍饲圈养等；
列举前两项分别核对
-/
def check_6a7349b3b443_38 : Rule :=
  ⟨"各级人民政府应当鼓励和支持采取下列有利于水土保持的措施", .must, "秸秆还田、免耕、等高耕作、轮耕轮作、草田轮作和间作套种等", "封禁抚育、轮封轮牧和舍饲圈养等"⟩
theorem rule_6a7349b3b443_38 (e : Evidence) (i : Position) :
    review check_6a7349b3b443_38 e i = .fulfilled ↔
    e.applies check_6a7349b3b443_38 i (words check_6a7349b3b443_38 i) = .yes ∧
    e.fact check_6a7349b3b443_38 i (words check_6a7349b3b443_38 i) = .yes :=
  positive_iff check_6a7349b3b443_38 e i
example : tests check_6a7349b3b443_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十七条（节选）　同方向划有二条以上机动车道的道路，没有设置限速交通标志、标线的，机动车应当遵守下列限速规定：（一）一级公路最高时速为一百公里，二级公路最高时速为九十公里；（二）城市快速路最高时速为九十公里，其他道路最高时速为七十公里。
列举前两项分别核对
-/
def check_d3f68cd1e21b_77 : Rule :=
  ⟨"同方向划有二条以上机动车道的道路，没有设置限速交通标志、标线的，机动车应当遵守下列限速规定", .must, "一级公路最高时速为一百公里，二级公路最高时速为九十公里", "城市快速路最高时速为九十公里，其他道路最高时速为七十公里"⟩
theorem rule_d3f68cd1e21b_77 (e : Evidence) (i : Position) :
    review check_d3f68cd1e21b_77 e i = .fulfilled ↔
    e.applies check_d3f68cd1e21b_77 i (words check_d3f68cd1e21b_77 i) = .yes ∧
    e.fact check_d3f68cd1e21b_77 i (words check_d3f68cd1e21b_77 i) = .yes :=
  positive_iff check_d3f68cd1e21b_77 e i
example : tests check_d3f68cd1e21b_77 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第四十条（节选）　道路旅客运输站（场）经营者应当提供下列服务：（一）在站（场）内显著位置公布客运车辆运营信息、收费项目和标准、旅客乘车须知、站（场）外换乘信息、明示客运车辆终到站的具体地点；（二）提供行包托运办理、小件寄存、咨询等服务；
列举前两项分别核对
-/
def check_12453068b92d_40 : Rule :=
  ⟨"道路旅客运输站（场）经营者应当提供下列服务", .must, "在站（场）内显著位置公布客运车辆运营信息、收费项目和标准、旅客乘车须知、站（场）外换乘信息、明示客运车辆终到站的具体地点", "提供行包托运办理、小件寄存、咨询等服务"⟩
theorem rule_12453068b92d_40 (e : Evidence) (i : Position) :
    review check_12453068b92d_40 e i = .fulfilled ↔
    e.applies check_12453068b92d_40 i (words check_12453068b92d_40 i) = .yes ∧
    e.fact check_12453068b92d_40 i (words check_12453068b92d_40 i) = .yes :=
  positive_iff check_12453068b92d_40 e i
example : tests check_12453068b92d_40 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第二十五条（节选）　已经建成的下列建设工程，未采取抗震设防措施或者经抗震性能鉴定抗震设防措施未达到抗震设防要求的，县级以上人民政府应当组织有关部门采取必要的抗震加固措施：（一）重大建设工程；（二）可能发生严重次生灾害的建设工程；
列举前两项分别核对
-/
def check_8120980145dc_25 : Rule :=
  ⟨"已经建成的下列建设工程，未采取抗震设防措施或者经抗震性能鉴定抗震设防措施未达到抗震设防要求的，县级以上人民政府应当组织有关部门采取必要的抗震加固措施", .must, "重大建设工程", "可能发生严重次生灾害的建设工程"⟩
theorem rule_8120980145dc_25 (e : Evidence) (i : Position) :
    review check_8120980145dc_25 e i = .fulfilled ↔
    e.applies check_8120980145dc_25 i (words check_8120980145dc_25 i) = .yes ∧
    e.fact check_8120980145dc_25 i (words check_8120980145dc_25 i) = .yes :=
  positive_iff check_8120980145dc_25 e i
example : tests check_8120980145dc_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第二十一条（节选）　审查结果报告应当包括下列内容：（一）对上一年预算执行和落实本级人民代表大会预算决议情况的评价；（二）对本年度预算草案是否符合预算法和本条例的规定、是否可行的评价；
列举前两项分别核对
-/
def check_8cc466d56f62_21 : Rule :=
  ⟨"审查结果报告应当包括下列内容", .must, "对上一年预算执行和落实本级人民代表大会预算决议情况的评价", "对本年度预算草案是否符合预算法和本条例的规定、是否可行的评价"⟩
theorem rule_8cc466d56f62_21 (e : Evidence) (i : Position) :
    review check_8cc466d56f62_21 e i = .fulfilled ↔
    e.applies check_8cc466d56f62_21 i (words check_8cc466d56f62_21 i) = .yes ∧
    e.fact check_8cc466d56f62_21 i (words check_8cc466d56f62_21 i) = .yes :=
  positive_iff check_8cc466d56f62_21 e i
example : tests check_8cc466d56f62_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第二条（节选）　在本省行政区域内从事下列活动，应当遵守本条例：（一）食品、食品添加剂、食品相关产品的生产经营和安全管理；（二）食品生产经营者使用食品添加剂、食品相关产品；
列举前两项分别核对
-/
def check_0060519ef94d_2 : Rule :=
  ⟨"在本省行政区域内从事下列活动，应当遵守本条例", .must, "食品、食品添加剂、食品相关产品的生产经营和安全管理", "食品生产经营者使用食品添加剂、食品相关产品"⟩
theorem rule_0060519ef94d_2 (e : Evidence) (i : Position) :
    review check_0060519ef94d_2 e i = .fulfilled ↔
    e.applies check_0060519ef94d_2 i (words check_0060519ef94d_2 i) = .yes ∧
    e.fact check_0060519ef94d_2 i (words check_0060519ef94d_2 i) = .yes :=
  positive_iff check_0060519ef94d_2 e i
example : tests check_0060519ef94d_2 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
