import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第四十三条（节选）　省、地级以上市人民政府应当对以下重大经济活动实行专利审查：（一）涉及专利的重大产业技术和装备引进政策的制定；（二）涉及重要引进技术的消化吸收再创新活动；
列举前两项分别核对
-/
def check_507b1c70ffe5_43 : Rule :=
  ⟨"省、地级以上市人民政府应当对以下重大经济活动实行专利审查", .must, "涉及专利的重大产业技术和装备引进政策的制定", "涉及重要引进技术的消化吸收再创新活动"⟩
theorem rule_507b1c70ffe5_43 (e : Evidence) (i : Position) :
    review check_507b1c70ffe5_43 e i = .fulfilled ↔
    e.applies check_507b1c70ffe5_43 i (words check_507b1c70ffe5_43 i) = .yes ∧
    e.fact check_507b1c70ffe5_43 i (words check_507b1c70ffe5_43 i) = .yes :=
  positive_iff check_507b1c70ffe5_43 e i
example : tests check_507b1c70ffe5_43 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第九条（节选）　本条例所称公共文化设施是指用于提供公共文化服务的建筑物、场地和设备，主要包括：（一）图书馆、博物馆、文化馆（站）、美术馆、非物质文化遗产馆、科技馆、纪念馆、方志馆（站）、体育场馆；（二）工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心；
列举前两项归类核对
-/
def check_984b277318d8_9 : Rule :=
  ⟨"本条例所称公共文化设施是指用于提供公共文化服务的建筑物、场地和设备，主要包括", .member, "图书馆、博物馆、文化馆（站）、美术馆、非物质文化遗产馆、科技馆、纪念馆、方志馆（站）、体育场馆", "工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心"⟩
theorem rule_984b277318d8_9 (e : Evidence) (i : Position) :
    review check_984b277318d8_9 e i = .listed ↔
    e.applies check_984b277318d8_9 i (words check_984b277318d8_9 i) = .yes ∧
    e.fact check_984b277318d8_9 i (words check_984b277318d8_9 i) = .yes :=
  positive_iff check_984b277318d8_9 e i
example : tests check_984b277318d8_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第八条（节选）　农村集体资产包括：（一）法律规定属于集体所有的土地和森林、山岭、草地、荒地、滩涂、水域等自然资源；（二）农村集体经济组织成员集体所有的建筑物、构筑物、设施设备、库存物品等资产；
列举前两项归类核对
-/
def check_4726bd58a5b3_8 : Rule :=
  ⟨"农村集体资产包括", .member, "法律规定属于集体所有的土地和森林、山岭、草地、荒地、滩涂、水域等自然资源", "农村集体经济组织成员集体所有的建筑物、构筑物、设施设备、库存物品等资产"⟩
theorem rule_4726bd58a5b3_8 (e : Evidence) (i : Position) :
    review check_4726bd58a5b3_8 e i = .listed ↔
    e.applies check_4726bd58a5b3_8 i (words check_4726bd58a5b3_8 i) = .yes ∧
    e.fact check_4726bd58a5b3_8 i (words check_4726bd58a5b3_8 i) = .yes :=
  positive_iff check_4726bd58a5b3_8 e i
example : tests check_4726bd58a5b3_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第十六条（节选）　农村集体经济组织理事机构的主要职责：（一）执行成员大会或者成员代表会议的决议决定；（二）负责执行集体资产管理的规章制度；
列举前两项归类核对
-/
def check_4726bd58a5b3_16 : Rule :=
  ⟨"农村集体经济组织理事机构的主要职责", .member, "执行成员大会或者成员代表会议的决议决定", "负责执行集体资产管理的规章制度"⟩
theorem rule_4726bd58a5b3_16 (e : Evidence) (i : Position) :
    review check_4726bd58a5b3_16 e i = .listed ↔
    e.applies check_4726bd58a5b3_16 i (words check_4726bd58a5b3_16 i) = .yes ∧
    e.fact check_4726bd58a5b3_16 i (words check_4726bd58a5b3_16 i) = .yes :=
  positive_iff check_4726bd58a5b3_16 e i
example : tests check_4726bd58a5b3_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第十七条（节选）　农村集体经济组织监事机构的主要职责：（一）制定监督规程，对理事机构执行成员大会或者成员代表会议的决议决定以及集体资产管理规章制度的情况进行监督；（二）检查监督集体资产的经营管理、财务管理、执行公开制度等情况；
列举前两项归类核对
-/
def check_4726bd58a5b3_17 : Rule :=
  ⟨"农村集体经济组织监事机构的主要职责", .member, "制定监督规程，对理事机构执行成员大会或者成员代表会议的决议决定以及集体资产管理规章制度的情况进行监督", "检查监督集体资产的经营管理、财务管理、执行公开制度等情况"⟩
theorem rule_4726bd58a5b3_17 (e : Evidence) (i : Position) :
    review check_4726bd58a5b3_17 e i = .listed ↔
    e.applies check_4726bd58a5b3_17 i (words check_4726bd58a5b3_17 i) = .yes ∧
    e.fact check_4726bd58a5b3_17 i (words check_4726bd58a5b3_17 i) = .yes :=
  positive_iff check_4726bd58a5b3_17 e i
example : tests check_4726bd58a5b3_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第三条（节选）　本条例所称地名，是指用作标示方位、地域范围的地理实体名称，包括：（一）山、河、湖、海、岛礁、沙滩、滩涂、湿地、岬角、海湾、水道、关隘、沟谷、地形区等自然地理实体名称；（二）行政区划名称，包括各级行政区域名称和各级人民政府派出机构所辖区域名称；
列举前两项归类核对
-/
def check_de589094c9ee_3 : Rule :=
  ⟨"本条例所称地名，是指用作标示方位、地域范围的地理实体名称，包括", .member, "山、河、湖、海、岛礁、沙滩、滩涂、湿地、岬角、海湾、水道、关隘、沟谷、地形区等自然地理实体名称", "行政区划名称，包括各级行政区域名称和各级人民政府派出机构所辖区域名称"⟩
theorem rule_de589094c9ee_3 (e : Evidence) (i : Position) :
    review check_de589094c9ee_3 e i = .listed ↔
    e.applies check_de589094c9ee_3 i (words check_de589094c9ee_3 i) = .yes ∧
    e.fact check_de589094c9ee_3 i (words check_de589094c9ee_3 i) = .yes :=
  positive_iff check_de589094c9ee_3 e i
example : tests check_de589094c9ee_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第二十二条（节选）　地下空间开发利用规划应当包括：（一）地下空间综合开发利用的目标、功能分区、开发规模、布局和实施时序；（二）禁止、限制和适宜建设地下空间的范围；
列举前两项分别核对
-/
def check_af315c3996bd_22 : Rule :=
  ⟨"地下空间开发利用规划应当包括", .must, "地下空间综合开发利用的目标、功能分区、开发规模、布局和实施时序", "禁止、限制和适宜建设地下空间的范围"⟩
theorem rule_af315c3996bd_22 (e : Evidence) (i : Position) :
    review check_af315c3996bd_22 e i = .fulfilled ↔
    e.applies check_af315c3996bd_22 i (words check_af315c3996bd_22 i) = .yes ∧
    e.fact check_af315c3996bd_22 i (words check_af315c3996bd_22 i) = .yes :=
  positive_iff check_af315c3996bd_22 e i
example : tests check_af315c3996bd_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第十六条（节选）　非因本人意愿中断就业包括下列情形：（一）依照《中华人民共和国劳动合同法》第四十四条第一项、第四项、第五项规定终止劳动合同的；（二）用人单位依照《中华人民共和国劳动合同法》第三十九条、第四十条、第四十一条规定解除劳动合同的；
列举前两项归类核对
-/
def check_9a248f14b8e5_16 : Rule :=
  ⟨"非因本人意愿中断就业包括下列情形", .member, "依照《中华人民共和国劳动合同法》第四十四条第一项、第四项、第五项规定终止劳动合同的", "用人单位依照《中华人民共和国劳动合同法》第三十九条、第四十条、第四十一条规定解除劳动合同的"⟩
theorem rule_9a248f14b8e5_16 (e : Evidence) (i : Position) :
    review check_9a248f14b8e5_16 e i = .listed ↔
    e.applies check_9a248f14b8e5_16 i (words check_9a248f14b8e5_16 i) = .yes ∧
    e.fact check_9a248f14b8e5_16 i (words check_9a248f14b8e5_16 i) = .yes :=
  positive_iff check_9a248f14b8e5_16 e i
example : tests check_9a248f14b8e5_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四十三条（节选）　人民政府作出林权争议行政裁决后，应当立卷归档，卷宗包括以下材料：（一）行政裁决书及送达回证；（二）申请人提交的申请书及有关证据清单和材料的复印件；
列举前两项归类核对
-/
def check_49b213a3db02_43 : Rule :=
  ⟨"人民政府作出林权争议行政裁决后，应当立卷归档，卷宗包括以下材料", .member, "行政裁决书及送达回证", "申请人提交的申请书及有关证据清单和材料的复印件"⟩
theorem rule_49b213a3db02_43 (e : Evidence) (i : Position) :
    review check_49b213a3db02_43 e i = .listed ↔
    e.applies check_49b213a3db02_43 i (words check_49b213a3db02_43 i) = .yes ∧
    e.fact check_49b213a3db02_43 i (words check_49b213a3db02_43 i) = .yes :=
  positive_iff check_49b213a3db02_43 e i
example : tests check_49b213a3db02_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第四条（节选）　地方气象事业项目主要包括：（一）建立气象监测站点及其探测情报的传输网络；（二）建立气象卫星遥感系统、森林火险天气预报系统、电视天气预报制作系统、雷电监测系统；
列举前两项归类核对
-/
def check_0a929c6257c0_4 : Rule :=
  ⟨"地方气象事业项目主要包括", .member, "建立气象监测站点及其探测情报的传输网络", "建立气象卫星遥感系统、森林火险天气预报系统、电视天气预报制作系统、雷电监测系统"⟩
theorem rule_0a929c6257c0_4 (e : Evidence) (i : Position) :
    review check_0a929c6257c0_4 e i = .listed ↔
    e.applies check_0a929c6257c0_4 i (words check_0a929c6257c0_4 i) = .yes ∧
    e.fact check_0a929c6257c0_4 i (words check_0a929c6257c0_4 i) = .yes :=
  positive_iff check_0a929c6257c0_4 e i
example : tests check_0a929c6257c0_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当为居住证持有人提供下列基本公共服务：（一）义务教育；（二）基本公共就业服务；
列举前两项分别核对
-/
def check_a6d1dc385501_24 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当为居住证持有人提供下列基本公共服务", .must, "义务教育", "基本公共就业服务"⟩
theorem rule_a6d1dc385501_24 (e : Evidence) (i : Position) :
    review check_a6d1dc385501_24 e i = .fulfilled ↔
    e.applies check_a6d1dc385501_24 i (words check_a6d1dc385501_24 i) = .yes ∧
    e.fact check_a6d1dc385501_24 i (words check_a6d1dc385501_24 i) = .yes :=
  positive_iff check_a6d1dc385501_24 e i
example : tests check_a6d1dc385501_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第二十五条（节选）　业主委员会委员应当从具备以下条件的业主中选举产生：（一）具有完全民事行为能力；（二）遵纪守法，热心公益事业，责任心强，具有较强的公信力和组织能力；
列举前两项分别核对
-/
def check_ed8512bba398_25 : Rule :=
  ⟨"业主委员会委员应当从具备以下条件的业主中选举产生", .must, "具有完全民事行为能力", "遵纪守法，热心公益事业，责任心强，具有较强的公信力和组织能力"⟩
theorem rule_ed8512bba398_25 (e : Evidence) (i : Position) :
    review check_ed8512bba398_25 e i = .fulfilled ↔
    e.applies check_ed8512bba398_25 i (words check_ed8512bba398_25 i) = .yes ∧
    e.fact check_ed8512bba398_25 i (words check_ed8512bba398_25 i) = .yes :=
  positive_iff check_ed8512bba398_25 e i
example : tests check_ed8512bba398_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第十三条（节选）　社会保险基金监督主要包括下列内容：（一）贯彻落实社会保险基金相关法律、法规以及国家和省的规定的情况；（二）社会保险费核定、征收和划入社会保障基金财政专户情况；
列举前两项归类核对
-/
def check_1f31acfacfe0_13 : Rule :=
  ⟨"社会保险基金监督主要包括下列内容", .member, "贯彻落实社会保险基金相关法律、法规以及国家和省的规定的情况", "社会保险费核定、征收和划入社会保障基金财政专户情况"⟩
theorem rule_1f31acfacfe0_13 (e : Evidence) (i : Position) :
    review check_1f31acfacfe0_13 e i = .listed ↔
    e.applies check_1f31acfacfe0_13 i (words check_1f31acfacfe0_13 i) = .yes ∧
    e.fact check_1f31acfacfe0_13 i (words check_1f31acfacfe0_13 i) = .yes :=
  positive_iff check_1f31acfacfe0_13 e i
example : tests check_1f31acfacfe0_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第二十八条（节选）　社会保险行政部门应当对下列内容进行监督检查：（一）社会保险基金预算的编制、执行、调整情况；（二）社会保险基金的收支、管理、服务和投资运营情况；
列举前两项分别核对
-/
def check_1f31acfacfe0_28 : Rule :=
  ⟨"社会保险行政部门应当对下列内容进行监督检查", .must, "社会保险基金预算的编制、执行、调整情况", "社会保险基金的收支、管理、服务和投资运营情况"⟩
theorem rule_1f31acfacfe0_28 (e : Evidence) (i : Position) :
    review check_1f31acfacfe0_28 e i = .fulfilled ↔
    e.applies check_1f31acfacfe0_28 i (words check_1f31acfacfe0_28 i) = .yes ∧
    e.fact check_1f31acfacfe0_28 i (words check_1f31acfacfe0_28 i) = .yes :=
  positive_iff check_1f31acfacfe0_28 e i
example : tests check_1f31acfacfe0_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第十三条（节选）　共同生活的家庭成员包括：（一）配偶；（二）父母和未成年子女；
列举前两项归类核对
-/
def check_8df9b92c80c1_13 : Rule :=
  ⟨"共同生活的家庭成员包括", .member, "配偶", "父母和未成年子女"⟩
theorem rule_8df9b92c80c1_13 (e : Evidence) (i : Position) :
    review check_8df9b92c80c1_13 e i = .listed ↔
    e.applies check_8df9b92c80c1_13 i (words check_8df9b92c80c1_13 i) = .yes ∧
    e.fact check_8df9b92c80c1_13 i (words check_8df9b92c80c1_13 i) = .yes :=
  positive_iff check_8df9b92c80c1_13 e i
example : tests check_8df9b92c80c1_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第八条（节选）　社会科学普及的主要内容包括：（一）中国特色社会主义理论体系和党的路线、方针、政策；（二）宪法、法律、法规；
列举前两项归类核对
-/
def check_c2e25f8bfe74_8 : Rule :=
  ⟨"社会科学普及的主要内容包括", .member, "中国特色社会主义理论体系和党的路线、方针、政策", "宪法、法律、法规"⟩
theorem rule_c2e25f8bfe74_8 (e : Evidence) (i : Position) :
    review check_c2e25f8bfe74_8 e i = .listed ↔
    e.applies check_c2e25f8bfe74_8 i (words check_c2e25f8bfe74_8 i) = .yes ∧
    e.fact check_c2e25f8bfe74_8 i (words check_c2e25f8bfe74_8 i) = .yes :=
  positive_iff check_c2e25f8bfe74_8 e i
example : tests check_c2e25f8bfe74_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第十五条（节选）　向文化主管部门提交的申请材料或者推荐材料应当包括：（一）项目介绍，包括项目的名称、历史、现状和价值；（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；
列举前两项分别核对
-/
def check_f545c813c3d9_15 : Rule :=
  ⟨"向文化主管部门提交的申请材料或者推荐材料应当包括", .must, "项目介绍，包括项目的名称、历史、现状和价值", "传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响"⟩
theorem rule_f545c813c3d9_15 (e : Evidence) (i : Position) :
    review check_f545c813c3d9_15 e i = .fulfilled ↔
    e.applies check_f545c813c3d9_15 i (words check_f545c813c3d9_15 i) = .yes ∧
    e.fact check_f545c813c3d9_15 i (words check_f545c813c3d9_15 i) = .yes :=
  positive_iff check_f545c813c3d9_15 e i
example : tests check_f545c813c3d9_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二十二条（节选）　各级人民代表大会常务委员会对本级预算执行进行监督的主要内容：（一）预算收支平衡情况；（二）为实现预算采取的各项政策措施实施情况；
列举前两项归类核对
-/
def check_591612901918_22 : Rule :=
  ⟨"各级人民代表大会常务委员会对本级预算执行进行监督的主要内容", .member, "预算收支平衡情况", "为实现预算采取的各项政策措施实施情况"⟩
theorem rule_591612901918_22 (e : Evidence) (i : Position) :
    review check_591612901918_22 e i = .listed ↔
    e.applies check_591612901918_22 i (words check_591612901918_22 i) = .yes ∧
    e.fact check_591612901918_22 i (words check_591612901918_22 i) = .yes :=
  positive_iff check_591612901918_22 e i
example : tests check_591612901918_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
