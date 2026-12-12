import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第十条（节选）　市商务行政管理部门在再生资源回收管理工作中的主要职责：（一）制定和组织实施再生资源回收行业发展规划；（二）监督再生资源回收网点专项规划的制定和实施；
列举前两项归类核对
-/
def check_95439ec4bd5f_10 : Rule :=
  ⟨"市商务行政管理部门在再生资源回收管理工作中的主要职责", .member, "制定和组织实施再生资源回收行业发展规划", "监督再生资源回收网点专项规划的制定和实施"⟩
theorem rule_95439ec4bd5f_10 (e : Evidence) (i : Position) :
    review check_95439ec4bd5f_10 e i = .listed ↔
    e.applies check_95439ec4bd5f_10 i (words check_95439ec4bd5f_10 i) = .yes ∧
    e.fact check_95439ec4bd5f_10 i (words check_95439ec4bd5f_10 i) = .yes :=
  positive_iff check_95439ec4bd5f_10 e i
example : tests check_95439ec4bd5f_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第十一条（节选）　县（市、区）商务行政管理部门在再生资源回收管理工作中的主要职责：（一）组织实施再生资源回收行业发展规划；（二）制定和组织实施再生资源回收网点专项规划；
列举前两项归类核对
-/
def check_95439ec4bd5f_11 : Rule :=
  ⟨"县（市、区）商务行政管理部门在再生资源回收管理工作中的主要职责", .member, "组织实施再生资源回收行业发展规划", "制定和组织实施再生资源回收网点专项规划"⟩
theorem rule_95439ec4bd5f_11 (e : Evidence) (i : Position) :
    review check_95439ec4bd5f_11 e i = .listed ↔
    e.applies check_95439ec4bd5f_11 i (words check_95439ec4bd5f_11 i) = .yes ∧
    e.fact check_95439ec4bd5f_11 i (words check_95439ec4bd5f_11 i) = .yes :=
  positive_iff check_95439ec4bd5f_11 e i
example : tests check_95439ec4bd5f_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第六条（节选）　总体发展规划包括以下内容：（一）上一规划期的实施情况，本规划期的发展环境和条件；（二）指导思想、发展战略、发展目标、发展布局和指标体系；
列举前两项归类核对
-/
def check_849a9b82c6da_6 : Rule :=
  ⟨"总体发展规划包括以下内容", .member, "上一规划期的实施情况，本规划期的发展环境和条件", "指导思想、发展战略、发展目标、发展布局和指标体系"⟩
theorem rule_849a9b82c6da_6 (e : Evidence) (i : Position) :
    review check_849a9b82c6da_6 e i = .listed ↔
    e.applies check_849a9b82c6da_6 i (words check_849a9b82c6da_6 i) = .yes ∧
    e.fact check_849a9b82c6da_6 i (words check_849a9b82c6da_6 i) = .yes :=
  positive_iff check_849a9b82c6da_6 e i
example : tests check_849a9b82c6da_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第七条（节选）　年度计划包括以下内容：（一）上年度计划执行情况和本年度计划目标；（二）本年度国民经济和社会发展的主要任务和政策措施；
列举前两项归类核对
-/
def check_849a9b82c6da_7 : Rule :=
  ⟨"年度计划包括以下内容", .member, "上年度计划执行情况和本年度计划目标", "本年度国民经济和社会发展的主要任务和政策措施"⟩
theorem rule_849a9b82c6da_7 (e : Evidence) (i : Position) :
    review check_849a9b82c6da_7 e i = .listed ↔
    e.applies check_849a9b82c6da_7 i (words check_849a9b82c6da_7 i) = .yes ∧
    e.fact check_849a9b82c6da_7 i (words check_849a9b82c6da_7 i) = .yes :=
  positive_iff check_849a9b82c6da_7 e i
example : tests check_849a9b82c6da_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第十条（节选）　主体功能区实施规划包括以下内容：（一）资源环境承载能力、现有开发密度和发展潜力的分析评价；（二）功能区的位置、范围、分类和数量；
列举前两项归类核对
-/
def check_849a9b82c6da_10 : Rule :=
  ⟨"主体功能区实施规划包括以下内容", .member, "资源环境承载能力、现有开发密度和发展潜力的分析评价", "功能区的位置、范围、分类和数量"⟩
theorem rule_849a9b82c6da_10 (e : Evidence) (i : Position) :
    review check_849a9b82c6da_10 e i = .listed ↔
    e.applies check_849a9b82c6da_10 i (words check_849a9b82c6da_10 i) = .yes ∧
    e.fact check_849a9b82c6da_10 i (words check_849a9b82c6da_10 i) = .yes :=
  positive_iff check_849a9b82c6da_10 e i
example : tests check_849a9b82c6da_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十条（节选）　市城市管理综合行政执法部门的主要职责是：（一）制定全市城市管理综合行政执法的管理目标和考核标准；（二）监督县（市、区）和开发（度假）区城市管理综合行政执法部门工作，组织全市城市管理综合行政执法部门开展执法活动；
列举前两项归类核对
-/
def check_e0b7f11ad147_10 : Rule :=
  ⟨"市城市管理综合行政执法部门的主要职责是", .member, "制定全市城市管理综合行政执法的管理目标和考核标准", "监督县（市、区）和开发（度假）区城市管理综合行政执法部门工作，组织全市城市管理综合行政执法部门开展执法活动"⟩
theorem rule_e0b7f11ad147_10 (e : Evidence) (i : Position) :
    review check_e0b7f11ad147_10 e i = .listed ↔
    e.applies check_e0b7f11ad147_10 i (words check_e0b7f11ad147_10 i) = .yes ∧
    e.fact check_e0b7f11ad147_10 i (words check_e0b7f11ad147_10 i) = .yes :=
  positive_iff check_e0b7f11ad147_10 e i
example : tests check_e0b7f11ad147_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十一条（节选）　县（市、区）和开发（度假）区城市管理综合行政执法部门的主要职责是：（一）完成县（市、区）人民政府和上级主管部门交办的工作；（二）组织和监督辖区内的城市管理综合行政执法活动。
列举前两项归类核对
-/
def check_e0b7f11ad147_11 : Rule :=
  ⟨"县（市、区）和开发（度假）区城市管理综合行政执法部门的主要职责是", .member, "完成县（市、区）人民政府和上级主管部门交办的工作", "组织和监督辖区内的城市管理综合行政执法活动"⟩
theorem rule_e0b7f11ad147_11 (e : Evidence) (i : Position) :
    review check_e0b7f11ad147_11 e i = .listed ↔
    e.applies check_e0b7f11ad147_11 i (words check_e0b7f11ad147_11 i) = .yes ∧
    e.fact check_e0b7f11ad147_11 i (words check_e0b7f11ad147_11 i) = .yes :=
  positive_iff check_e0b7f11ad147_11 e i
example : tests check_e0b7f11ad147_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第六条（节选）　客运出租汽车管理机构的主要职责是：（一）宣传、贯彻执行客运出租汽车管理的相关法律、法规、规章和政策；（二）执行市、县（市、区）人民政府制定的客运出租汽车发展规划；
列举前两项归类核对
-/
def check_b8e5cba23f30_6 : Rule :=
  ⟨"客运出租汽车管理机构的主要职责是", .member, "宣传、贯彻执行客运出租汽车管理的相关法律、法规、规章和政策", "执行市、县（市、区）人民政府制定的客运出租汽车发展规划"⟩
theorem rule_b8e5cba23f30_6 (e : Evidence) (i : Position) :
    review check_b8e5cba23f30_6 e i = .listed ↔
    e.applies check_b8e5cba23f30_6 i (words check_b8e5cba23f30_6 i) = .yes ∧
    e.fact check_b8e5cba23f30_6 i (words check_b8e5cba23f30_6 i) = .yes :=
  positive_iff check_b8e5cba23f30_6 e i
example : tests check_b8e5cba23f30_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第七条（节选）　集体合同和劳动合同中约定的工资支付内容应当包括：（一）支付项目；（二）支付标准；
列举前两项分别核对
-/
def check_3aa9a383fe68_7 : Rule :=
  ⟨"集体合同和劳动合同中约定的工资支付内容应当包括", .must, "支付项目", "支付标准"⟩
theorem rule_3aa9a383fe68_7 (e : Evidence) (i : Position) :
    review check_3aa9a383fe68_7 e i = .fulfilled ↔
    e.applies check_3aa9a383fe68_7 i (words check_3aa9a383fe68_7 i) = .yes ∧
    e.fact check_3aa9a383fe68_7 i (words check_3aa9a383fe68_7 i) = .yes :=
  positive_iff check_3aa9a383fe68_7 e i
example : tests check_3aa9a383fe68_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二十三条（节选）　劳动者在法定工作时间内依法参加如下社会活动期间，用人单位应当视同其提供了正常劳动而支付工资：（一）依法行使选举权或者被选举权；（二）人大代表、政协委员依法履行职责；
列举前两项分别核对
-/
def check_3aa9a383fe68_23 : Rule :=
  ⟨"劳动者在法定工作时间内依法参加如下社会活动期间，用人单位应当视同其提供了正常劳动而支付工资", .must, "依法行使选举权或者被选举权", "人大代表、政协委员依法履行职责"⟩
theorem rule_3aa9a383fe68_23 (e : Evidence) (i : Position) :
    review check_3aa9a383fe68_23 e i = .fulfilled ↔
    e.applies check_3aa9a383fe68_23 i (words check_3aa9a383fe68_23 i) = .yes ∧
    e.fact check_3aa9a383fe68_23 i (words check_3aa9a383fe68_23 i) = .yes :=
  positive_iff check_3aa9a383fe68_23 e i
example : tests check_3aa9a383fe68_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第十八条（节选）　志愿者享有以下权利：（一）根据自己的意愿和时间、能力等条件选择参加志愿服务活动，并接受与志愿服务有关的知识和技能培训；（二）获得与所从事的志愿服务活动相关的信息以及必要的保障；
列举前两项归类核对
-/
def check_1c29325dfb70_18 : Rule :=
  ⟨"志愿者享有以下权利", .member, "根据自己的意愿和时间、能力等条件选择参加志愿服务活动，并接受与志愿服务有关的知识和技能培训", "获得与所从事的志愿服务活动相关的信息以及必要的保障"⟩
theorem rule_1c29325dfb70_18 (e : Evidence) (i : Position) :
    review check_1c29325dfb70_18 e i = .listed ↔
    e.applies check_1c29325dfb70_18 i (words check_1c29325dfb70_18 i) = .yes ∧
    e.fact check_1c29325dfb70_18 i (words check_1c29325dfb70_18 i) = .yes :=
  positive_iff check_1c29325dfb70_18 e i
example : tests check_1c29325dfb70_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第二条（节选）　包括：（一）利用展示牌、电子显示装置、电子翻板装置、投影、灯箱、橱窗、霓虹灯、地名牌、墙体等发布的广告；（二）利用交通工具、水上漂浮物、升空器具、充气物、模型等绘制、张贴、悬挂发布的广告；
列举前两项归类核对
-/
def check_9ba129a496f0_2 : Rule :=
  ⟨"包括", .member, "利用展示牌、电子显示装置、电子翻板装置、投影、灯箱、橱窗、霓虹灯、地名牌、墙体等发布的广告", "利用交通工具、水上漂浮物、升空器具、充气物、模型等绘制、张贴、悬挂发布的广告"⟩
theorem rule_9ba129a496f0_2 (e : Evidence) (i : Position) :
    review check_9ba129a496f0_2 e i = .listed ↔
    e.applies check_9ba129a496f0_2 i (words check_9ba129a496f0_2 i) = .yes ∧
    e.fact check_9ba129a496f0_2 i (words check_9ba129a496f0_2 i) = .yes :=
  positive_iff check_9ba129a496f0_2 e i
example : tests check_9ba129a496f0_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第七条（节选）　下列政务事项应当公开：（一）各项支农惠农政策和措施；（二）扶贫开发、救灾救济、社会捐赠、最低生活保障、五保供养、优待抚恤等情况；
列举前两项分别核对
-/
def check_b486ba50a4e7_7 : Rule :=
  ⟨"下列政务事项应当公开", .must, "各项支农惠农政策和措施", "扶贫开发、救灾救济、社会捐赠、最低生活保障、五保供养、优待抚恤等情况"⟩
theorem rule_b486ba50a4e7_7 (e : Evidence) (i : Position) :
    review check_b486ba50a4e7_7 e i = .fulfilled ↔
    e.applies check_b486ba50a4e7_7 i (words check_b486ba50a4e7_7 i) = .yes ∧
    e.fact check_b486ba50a4e7_7 i (words check_b486ba50a4e7_7 i) = .yes :=
  positive_iff check_b486ba50a4e7_7 e i
example : tests check_b486ba50a4e7_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第八条（节选）　下列财务事项应当公开：（一）财务收支、固定资产购建、农业基本建设、公益事业建设、集体资产经营与处置、资源开发、对外投资、收益分配等财务计划；（二）发包、集体经营、筹资及以资代劳、土地征收征用补偿、救济扶贫、社会捐赠、上级部门拨款、资产变卖等财务收入；
列举前两项分别核对
-/
def check_b486ba50a4e7_8 : Rule :=
  ⟨"下列财务事项应当公开", .must, "财务收支、固定资产购建、农业基本建设、公益事业建设、集体资产经营与处置、资源开发、对外投资、收益分配等财务计划", "发包、集体经营、筹资及以资代劳、土地征收征用补偿、救济扶贫、社会捐赠、上级部门拨款、资产变卖等财务收入"⟩
theorem rule_b486ba50a4e7_8 (e : Evidence) (i : Position) :
    review check_b486ba50a4e7_8 e i = .fulfilled ↔
    e.applies check_b486ba50a4e7_8 i (words check_b486ba50a4e7_8 i) = .yes ∧
    e.fact check_b486ba50a4e7_8 i (words check_b486ba50a4e7_8 i) = .yes :=
  positive_iff check_b486ba50a4e7_8 e i
example : tests check_b486ba50a4e7_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第九条（节选）　下列事务事项应当公开：（一）年度工作计划和上一年度目标完成情况；（二）村民委员会和村民小组会议讨论决定的决议、决策和措施；
列举前两项分别核对
-/
def check_b486ba50a4e7_9 : Rule :=
  ⟨"下列事务事项应当公开", .must, "年度工作计划和上一年度目标完成情况", "村民委员会和村民小组会议讨论决定的决议、决策和措施"⟩
theorem rule_b486ba50a4e7_9 (e : Evidence) (i : Position) :
    review check_b486ba50a4e7_9 e i = .fulfilled ↔
    e.applies check_b486ba50a4e7_9 i (words check_b486ba50a4e7_9 i) = .yes ∧
    e.fact check_b486ba50a4e7_9 i (words check_b486ba50a4e7_9 i) = .yes :=
  positive_iff check_b486ba50a4e7_9 e i
example : tests check_b486ba50a4e7_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第十二条（节选）　申报义务人应当申报流动人口的下列居住登记信息：（一）姓名、性别、民族、出生日期、文化程度、身份证件种类和号码、联系方式；（二）户籍地址、现居住地址、服务处所；
列举前两项分别核对
-/
def check_3ea0235e0099_12 : Rule :=
  ⟨"申报义务人应当申报流动人口的下列居住登记信息", .must, "姓名、性别、民族、出生日期、文化程度、身份证件种类和号码、联系方式", "户籍地址、现居住地址、服务处所"⟩
theorem rule_3ea0235e0099_12 (e : Evidence) (i : Position) :
    review check_3ea0235e0099_12 e i = .fulfilled ↔
    e.applies check_3ea0235e0099_12 i (words check_3ea0235e0099_12 i) = .yes ∧
    e.fact check_3ea0235e0099_12 i (words check_3ea0235e0099_12 i) = .yes :=
  positive_iff check_3ea0235e0099_12 e i
example : tests check_3ea0235e0099_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第二十五条（节选）　市人民政府有关管理部门履行下列主要职责：（一）水行政管理部门指导和监督清水海水源保护工作，参与水源保护规划的制订；（二）生态环境行政管理部门指导和监督制定清水海水污染防治方案，指导建立和完善清水海保护区水源水质监测网络；
列举前两项归类核对
-/
def check_09c65fb6cccb_25 : Rule :=
  ⟨"市人民政府有关管理部门履行下列主要职责", .member, "水行政管理部门指导和监督清水海水源保护工作，参与水源保护规划的制订", "生态环境行政管理部门指导和监督制定清水海水污染防治方案，指导建立和完善清水海保护区水源水质监测网络"⟩
theorem rule_09c65fb6cccb_25 (e : Evidence) (i : Position) :
    review check_09c65fb6cccb_25 e i = .listed ↔
    e.applies check_09c65fb6cccb_25 i (words check_09c65fb6cccb_25 i) = .yes ∧
    e.fact check_09c65fb6cccb_25 i (words check_09c65fb6cccb_25 i) = .yes :=
  positive_iff check_09c65fb6cccb_25 e i
example : tests check_09c65fb6cccb_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第二十四条（节选）　市、县（市、区）民族事务行政主管部门应当设立专门机构和人员负责清真食品生产经营的监督管理工作，履行以下主要职责：（一）宣传贯彻执行有关法律、法规；（二）核发《清真食品准营证》并建立档案；
列举前两项归类核对
-/
def check_9134a8b2eaa8_24 : Rule :=
  ⟨"市、县（市、区）民族事务行政主管部门应当设立专门机构和人员负责清真食品生产经营的监督管理工作，履行以下主要职责", .member, "宣传贯彻执行有关法律、法规", "核发《清真食品准营证》并建立档案"⟩
theorem rule_9134a8b2eaa8_24 (e : Evidence) (i : Position) :
    review check_9134a8b2eaa8_24 e i = .listed ↔
    e.applies check_9134a8b2eaa8_24 i (words check_9134a8b2eaa8_24 i) = .yes ∧
    e.fact check_9134a8b2eaa8_24 i (words check_9134a8b2eaa8_24 i) = .yes :=
  positive_iff check_9134a8b2eaa8_24 e i
example : tests check_9134a8b2eaa8_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第十一条（节选）　石寨山大遗址保护对象具体包括：（一）石寨山大遗址的历史风貌；（二）古墓葬、古城址、古房址、古道路、古作坊、古水井、古河道等历史文化遗迹；
列举前两项归类核对
-/
def check_f78206499c73_11 : Rule :=
  ⟨"石寨山大遗址保护对象具体包括", .member, "石寨山大遗址的历史风貌", "古墓葬、古城址、古房址、古道路、古作坊、古水井、古河道等历史文化遗迹"⟩
theorem rule_f78206499c73_11 (e : Evidence) (i : Position) :
    review check_f78206499c73_11 e i = .listed ↔
    e.applies check_f78206499c73_11 i (words check_f78206499c73_11 i) = .yes ∧
    e.fact check_f78206499c73_11 i (words check_f78206499c73_11 i) = .yes :=
  positive_iff check_f78206499c73_11 e i
example : tests check_f78206499c73_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
