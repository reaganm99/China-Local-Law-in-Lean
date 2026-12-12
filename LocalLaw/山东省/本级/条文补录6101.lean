import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第十三条（节选）　人力资源服务是为劳动者求职、用人单位招聘、人力资源开发配置提供的各类服务，主要包括下列活动：（一）职业介绍和职业指导；（二）人力资源供求信息的收集、整理、储存和发布；
列举前两项归类核对
-/
def check_f5bceec54f28_13 : Rule :=
  ⟨"人力资源服务是为劳动者求职、用人单位招聘、人力资源开发配置提供的各类服务，主要包括下列活动", .member, "职业介绍和职业指导", "人力资源供求信息的收集、整理、储存和发布"⟩
theorem rule_f5bceec54f28_13 (e : Evidence) (i : Position) :
    review check_f5bceec54f28_13 e i = .listed ↔
    e.applies check_f5bceec54f28_13 i (words check_f5bceec54f28_13 i) = .yes ∧
    e.fact check_f5bceec54f28_13 i (words check_f5bceec54f28_13 i) = .yes :=
  positive_iff check_f5bceec54f28_13 e i
example : tests check_f5bceec54f28_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第二十三条（节选）　国有资本经营预算支出包括：（一）费用性支出，即国家出资企业改革成本支出、国有资产监督管理机构的监管费用支出等；（二）资本性支出，即对国家出资企业和重点产业资本性投入等；
列举前两项归类核对
-/
def check_d4ffc7ba2a70_23 : Rule :=
  ⟨"国有资本经营预算支出包括", .member, "费用性支出，即国家出资企业改革成本支出、国有资产监督管理机构的监管费用支出等", "资本性支出，即对国家出资企业和重点产业资本性投入等"⟩
theorem rule_d4ffc7ba2a70_23 (e : Evidence) (i : Position) :
    review check_d4ffc7ba2a70_23 e i = .listed ↔
    e.applies check_d4ffc7ba2a70_23 i (words check_d4ffc7ba2a70_23 i) = .yes ∧
    e.fact check_d4ffc7ba2a70_23 i (words check_d4ffc7ba2a70_23 i) = .yes :=
  positive_iff check_d4ffc7ba2a70_23 e i
example : tests check_d4ffc7ba2a70_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第十七条（节选）　农村集体经济组织负责本组织集体资产的管理工作，其职责是：（一）组织实施成员大会或者成员代表大会通过的章程和决议；（二）制定和执行集体资产管理的各项规章制度；
列举前两项归类核对
-/
def check_d4b877a29718_17 : Rule :=
  ⟨"农村集体经济组织负责本组织集体资产的管理工作，其职责是", .member, "组织实施成员大会或者成员代表大会通过的章程和决议", "制定和执行集体资产管理的各项规章制度"⟩
theorem rule_d4b877a29718_17 (e : Evidence) (i : Position) :
    review check_d4b877a29718_17 e i = .listed ↔
    e.applies check_d4b877a29718_17 i (words check_d4b877a29718_17 i) = .yes ∧
    e.fact check_d4b877a29718_17 i (words check_d4b877a29718_17 i) = .yes :=
  positive_iff check_d4b877a29718_17 e i
example : tests check_d4b877a29718_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二十三条（节选）　劳动人事争议仲裁证据包括：（一）当事人陈述；（二）书证；
列举前两项归类核对
-/
def check_ad20becafe1b_23 : Rule :=
  ⟨"劳动人事争议仲裁证据包括", .member, "当事人陈述", "书证"⟩
theorem rule_ad20becafe1b_23 (e : Evidence) (i : Position) :
    review check_ad20becafe1b_23 e i = .listed ↔
    e.applies check_ad20becafe1b_23 i (words check_ad20becafe1b_23 i) = .yes ∧
    e.fact check_ad20becafe1b_23 i (words check_ad20becafe1b_23 i) = .yes :=
  positive_iff check_ad20becafe1b_23 e i
example : tests check_ad20becafe1b_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十四条（节选）　商品房买卖合同的内容由当事人约定，一般包括下列内容：（一）当事人名称或者姓名和住所；（二）商品房基本状况；
列举前两项归类核对
-/
def check_7ee3cbba4920_24 : Rule :=
  ⟨"商品房买卖合同的内容由当事人约定，一般包括下列内容", .member, "当事人名称或者姓名和住所", "商品房基本状况"⟩
theorem rule_7ee3cbba4920_24 (e : Evidence) (i : Position) :
    review check_7ee3cbba4920_24 e i = .listed ↔
    e.applies check_7ee3cbba4920_24 i (words check_7ee3cbba4920_24 i) = .yes ∧
    e.fact check_7ee3cbba4920_24 i (words check_7ee3cbba4920_24 i) = .yes :=
  positive_iff check_7ee3cbba4920_24 e i
example : tests check_7ee3cbba4920_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第十七条（节选）　作出房屋征收决定的人民政府应当对被征收人给予补偿，补偿内容应当包括：（一）被征收房屋价值补偿；（二）因征收房屋造成的搬迁补偿；
列举前两项归类核对
-/
def check_344b89e5164a_17 : Rule :=
  ⟨"作出房屋征收决定的人民政府应当对被征收人给予补偿，补偿内容应当包括", .member, "被征收房屋价值补偿", "因征收房屋造成的搬迁补偿"⟩
theorem rule_344b89e5164a_17 (e : Evidence) (i : Position) :
    review check_344b89e5164a_17 e i = .listed ↔
    e.applies check_344b89e5164a_17 i (words check_344b89e5164a_17 i) = .yes ∧
    e.fact check_344b89e5164a_17 i (words check_344b89e5164a_17 i) = .yes :=
  positive_iff check_344b89e5164a_17 e i
example : tests check_344b89e5164a_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十一条（节选）　土地整治规划主要包括下列内容：（一）土地整治区域现状分析；（二）土地整治目标和任务；
列举前两项归类核对
-/
def check_e93f5c3223c4_11 : Rule :=
  ⟨"土地整治规划主要包括下列内容", .member, "土地整治区域现状分析", "土地整治目标和任务"⟩
theorem rule_e93f5c3223c4_11 (e : Evidence) (i : Position) :
    review check_e93f5c3223c4_11 e i = .listed ↔
    e.applies check_e93f5c3223c4_11 i (words check_e93f5c3223c4_11 i) = .yes ∧
    e.fact check_e93f5c3223c4_11 i (words check_e93f5c3223c4_11 i) = .yes :=
  positive_iff check_e93f5c3223c4_11 e i
example : tests check_e93f5c3223c4_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第三十三条（节选）　县级以上人民政府国土资源主管部门应当加强对土地整治工作的监督管理，组织有关部门和专家对土地整治项目进行督导、检查和复核，主要内容包括：（一）项目组织管理与制度执行情况；（二）项目建设工程任务完成情况；
列举前两项归类核对
-/
def check_e93f5c3223c4_33 : Rule :=
  ⟨"县级以上人民政府国土资源主管部门应当加强对土地整治工作的监督管理，组织有关部门和专家对土地整治项目进行督导、检查和复核，主要内容包括", .member, "项目组织管理与制度执行情况", "项目建设工程任务完成情况"⟩
theorem rule_e93f5c3223c4_33 (e : Evidence) (i : Position) :
    review check_e93f5c3223c4_33 e i = .listed ↔
    e.applies check_e93f5c3223c4_33 i (words check_e93f5c3223c4_33 i) = .yes ∧
    e.fact check_e93f5c3223c4_33 i (words check_e93f5c3223c4_33 i) = .yes :=
  positive_iff check_e93f5c3223c4_33 e i
example : tests check_e93f5c3223c4_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第三条（节选）　海上遇险人员包括：（一）发生海难事故的船舶、设施上的人员；（二）海上失事或者迫降的民用航空器上的人员；
列举前两项归类核对
-/
def check_b778c354ebb3_3 : Rule :=
  ⟨"海上遇险人员包括", .member, "发生海难事故的船舶、设施上的人员", "海上失事或者迫降的民用航空器上的人员"⟩
theorem rule_b778c354ebb3_3 (e : Evidence) (i : Position) :
    review check_b778c354ebb3_3 e i = .listed ↔
    e.applies check_b778c354ebb3_3 i (words check_b778c354ebb3_3 i) = .yes ∧
    e.fact check_b778c354ebb3_3 i (words check_b778c354ebb3_3 i) = .yes :=
  positive_iff check_b778c354ebb3_3 e i
example : tests check_b778c354ebb3_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第八条（节选）　湖泊管理范围包括下列区域：（一）堤防、护堤地；（二）根据湖泊历史最高洪水位或者设计洪水位确定的区域，包括湖泊水域、沙洲、滩地和行洪区。
列举前两项归类核对
-/
def check_b88a6d440bb4_8 : Rule :=
  ⟨"湖泊管理范围包括下列区域", .member, "堤防、护堤地", "根据湖泊历史最高洪水位或者设计洪水位确定的区域，包括湖泊水域、沙洲、滩地和行洪区"⟩
theorem rule_b88a6d440bb4_8 (e : Evidence) (i : Position) :
    review check_b88a6d440bb4_8 e i = .listed ↔
    e.applies check_b88a6d440bb4_8 i (words check_b88a6d440bb4_8 i) = .yes ∧
    e.fact check_b88a6d440bb4_8 i (words check_b88a6d440bb4_8 i) = .yes :=
  positive_iff check_b88a6d440bb4_8 e i
example : tests check_b88a6d440bb4_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第五条（节选）　其主要职责是：（一）监督检查有关爱国卫生工作的法律、法规、规章和政策的贯彻实施；（二）统一规划、部署和协调本行政区域内的爱国卫生工作；
列举前两项归类核对
-/
def check_ed99be269c28_5 : Rule :=
  ⟨"其主要职责是", .member, "监督检查有关爱国卫生工作的法律、法规、规章和政策的贯彻实施", "统一规划、部署和协调本行政区域内的爱国卫生工作"⟩
theorem rule_ed99be269c28_5 (e : Evidence) (i : Position) :
    review check_ed99be269c28_5 e i = .listed ↔
    e.applies check_ed99be269c28_5 i (words check_ed99be269c28_5 i) = .yes ∧
    e.fact check_ed99be269c28_5 i (words check_ed99be269c28_5 i) = .yes :=
  positive_iff check_ed99be269c28_5 e i
example : tests check_ed99be269c28_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第十五条（节选）　省人大常委会对省级预算执行情况监督的主要内容是：（一）贯彻落实省人民代表大会关于预算决议的情况；（二）组织预算收入情况；
列举前两项归类核对
-/
def check_effea198ecce_15 : Rule :=
  ⟨"省人大常委会对省级预算执行情况监督的主要内容是", .member, "贯彻落实省人民代表大会关于预算决议的情况", "组织预算收入情况"⟩
theorem rule_effea198ecce_15 (e : Evidence) (i : Position) :
    review check_effea198ecce_15 e i = .listed ↔
    e.applies check_effea198ecce_15 i (words check_effea198ecce_15 i) = .yes ∧
    e.fact check_effea198ecce_15 i (words check_effea198ecce_15 i) = .yes :=
  positive_iff check_effea198ecce_15 e i
example : tests check_effea198ecce_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第四十七条（节选）　本条例所称管道附属设施包括：（一）管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场；（二）管道的水工防护设施、防风设施、防雷设施、抗震设施、通信设施、安全监控设施、电力设施、管堤、管桥以及管道专用涵洞、隧道等穿跨越设施；
列举前两项归类核对
-/
def check_f8adb0b432aa_47 : Rule :=
  ⟨"本条例所称管道附属设施包括", .member, "管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场", "管道的水工防护设施、防风设施、防雷设施、抗震设施、通信设施、安全监控设施、电力设施、管堤、管桥以及管道专用涵洞、隧道等穿跨越设施"⟩
theorem rule_f8adb0b432aa_47 (e : Evidence) (i : Position) :
    review check_f8adb0b432aa_47 e i = .listed ↔
    e.applies check_f8adb0b432aa_47 i (words check_f8adb0b432aa_47 i) = .yes ∧
    e.fact check_f8adb0b432aa_47 i (words check_f8adb0b432aa_47 i) = .yes :=
  positive_iff check_f8adb0b432aa_47 e i
example : tests check_f8adb0b432aa_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第十四条（节选）　公共信用信息提供单位在履行职责过程中产生或者获取的信用主体的下列信息，应当作为其他信息纳入信用主体信用记录：（一）表彰、奖励等信息；（二）参加社会公益、志愿服务等信息；
列举前两项分别核对
-/
def check_f9a29fdd18d4_14 : Rule :=
  ⟨"公共信用信息提供单位在履行职责过程中产生或者获取的信用主体的下列信息，应当作为其他信息纳入信用主体信用记录", .must, "表彰、奖励等信息", "参加社会公益、志愿服务等信息"⟩
theorem rule_f9a29fdd18d4_14 (e : Evidence) (i : Position) :
    review check_f9a29fdd18d4_14 e i = .fulfilled ↔
    e.applies check_f9a29fdd18d4_14 i (words check_f9a29fdd18d4_14 i) = .yes ∧
    e.fact check_f9a29fdd18d4_14 i (words check_f9a29fdd18d4_14 i) = .yes :=
  positive_iff check_f9a29fdd18d4_14 e i
example : tests check_f9a29fdd18d4_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第十一条（节选）　社会科学普及主要包括下列形式：（一）利用报刊、广播影视、新兴媒体传播社会科学知识；（二）编写、制作、出版社会科学普及图书、音像制品、电子出版物；
列举前两项归类核对
-/
def check_43925676c8d7_11 : Rule :=
  ⟨"社会科学普及主要包括下列形式", .member, "利用报刊、广播影视、新兴媒体传播社会科学知识", "编写、制作、出版社会科学普及图书、音像制品、电子出版物"⟩
theorem rule_43925676c8d7_11 (e : Evidence) (i : Position) :
    review check_43925676c8d7_11 e i = .listed ↔
    e.applies check_43925676c8d7_11 i (words check_43925676c8d7_11 i) = .yes ∧
    e.fact check_43925676c8d7_11 i (words check_43925676c8d7_11 i) = .yes :=
  positive_iff check_43925676c8d7_11 e i
example : tests check_43925676c8d7_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第四十一条（节选）　协议包括下列事项：（一）社区戒毒人员、社区康复人员享有的权利和可以获得的帮助；（二）社区戒毒人员、社区康复人员应当遵守的规定；
列举前两项归类核对
-/
def check_6858842852fa_41 : Rule :=
  ⟨"协议包括下列事项", .member, "社区戒毒人员、社区康复人员享有的权利和可以获得的帮助", "社区戒毒人员、社区康复人员应当遵守的规定"⟩
theorem rule_6858842852fa_41 (e : Evidence) (i : Position) :
    review check_6858842852fa_41 e i = .listed ↔
    e.applies check_6858842852fa_41 i (words check_6858842852fa_41 i) = .yes ∧
    e.fact check_6858842852fa_41 i (words check_6858842852fa_41 i) = .yes :=
  positive_iff check_6858842852fa_41 e i
example : tests check_6858842852fa_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第八条（节选）　科学技术协会基层组织包括：（一）乡镇、街道、村、社区设立的科学技术相关协会；（二）科学技术研究开发机构、企业、学校、医院等单位设立的科学技术相关协会；
列举前两项归类核对
-/
def check_cdb8732df41e_8 : Rule :=
  ⟨"科学技术协会基层组织包括", .member, "乡镇、街道、村、社区设立的科学技术相关协会", "科学技术研究开发机构、企业、学校、医院等单位设立的科学技术相关协会"⟩
theorem rule_cdb8732df41e_8 (e : Evidence) (i : Position) :
    review check_cdb8732df41e_8 e i = .listed ↔
    e.applies check_cdb8732df41e_8 i (words check_cdb8732df41e_8 i) = .yes ∧
    e.fact check_cdb8732df41e_8 i (words check_cdb8732df41e_8 i) = .yes :=
  positive_iff check_cdb8732df41e_8 e i
example : tests check_cdb8732df41e_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第七条（节选）　行政执法监督主要包括下列内容：（一）检查法律、法规、规章的实施情况；（二）检查行政执法责任制落实情况；
列举前两项归类核对
-/
def check_127d0f78f220_7 : Rule :=
  ⟨"行政执法监督主要包括下列内容", .member, "检查法律、法规、规章的实施情况", "检查行政执法责任制落实情况"⟩
theorem rule_127d0f78f220_7 (e : Evidence) (i : Position) :
    review check_127d0f78f220_7 e i = .listed ↔
    e.applies check_127d0f78f220_7 i (words check_127d0f78f220_7 i) = .yes ∧
    e.fact check_127d0f78f220_7 i (words check_127d0f78f220_7 i) = .yes :=
  positive_iff check_127d0f78f220_7 e i
example : tests check_127d0f78f220_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第十六条（节选）　对见义勇为人员的奖励包括：（一）授予荣誉称号；（二）颁发奖金；
列举前两项归类核对
-/
def check_0e08a8f891a9_16 : Rule :=
  ⟨"对见义勇为人员的奖励包括", .member, "授予荣誉称号", "颁发奖金"⟩
theorem rule_0e08a8f891a9_16 (e : Evidence) (i : Position) :
    review check_0e08a8f891a9_16 e i = .listed ↔
    e.applies check_0e08a8f891a9_16 i (words check_0e08a8f891a9_16 i) = .yes ∧
    e.fact check_0e08a8f891a9_16 i (words check_0e08a8f891a9_16 i) = .yes :=
  positive_iff check_0e08a8f891a9_16 e i
example : tests check_0e08a8f891a9_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十四条（节选）　见义勇为基金来源包括：（一）县级以上人民政府财政资助；（二）社会捐赠；
列举前两项归类核对
-/
def check_0e08a8f891a9_34 : Rule :=
  ⟨"见义勇为基金来源包括", .member, "县级以上人民政府财政资助", "社会捐赠"⟩
theorem rule_0e08a8f891a9_34 (e : Evidence) (i : Position) :
    review check_0e08a8f891a9_34 e i = .listed ↔
    e.applies check_0e08a8f891a9_34 i (words check_0e08a8f891a9_34 i) = .yes ∧
    e.fact check_0e08a8f891a9_34 i (words check_0e08a8f891a9_34 i) = .yes :=
  positive_iff check_0e08a8f891a9_34 e i
example : tests check_0e08a8f891a9_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第二条（节选）　在本省行政区域内从事下列活动，应当遵守本条例：（一）食品生产；（二）食品销售和餐饮服务等食品经营；
列举前两项分别核对
-/
def check_715ec9a2c2e1_2 : Rule :=
  ⟨"在本省行政区域内从事下列活动，应当遵守本条例", .must, "食品生产", "食品销售和餐饮服务等食品经营"⟩
theorem rule_715ec9a2c2e1_2 (e : Evidence) (i : Position) :
    review check_715ec9a2c2e1_2 e i = .fulfilled ↔
    e.applies check_715ec9a2c2e1_2 i (words check_715ec9a2c2e1_2 i) = .yes ∧
    e.fact check_715ec9a2c2e1_2 i (words check_715ec9a2c2e1_2 i) = .yes :=
  positive_iff check_715ec9a2c2e1_2 e i
example : tests check_715ec9a2c2e1_2 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
