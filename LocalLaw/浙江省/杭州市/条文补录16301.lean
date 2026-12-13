import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第十五条（节选）　有下列情形之一的，经营者或组织者应当要求对方提供该专利权有效且合法拥有或实施许可的相关证明：（一）进口货物涉及专利权或专利申请权的；（二）接受委托从事来料加工、进料加工而进口有关原材料、零部件涉及专利权或专利申请权的；
按引导语核对前两项的归属
-/
def check_515045575a24_15 : Rule :=
  ⟨"有下列情形之一的，经营者或组织者应当要求对方提供该专利权有效且合法拥有或实施许可的相关证明", .member, "进口货物涉及专利权或专利申请权的", "接受委托从事来料加工、进料加工而进口有关原材料、零部件涉及专利权或专利申请权的"⟩
theorem rule_515045575a24_15 (e : Evidence) (i : Position) :
    review check_515045575a24_15 e i = .listed ↔
    e.applies check_515045575a24_15 i (words check_515045575a24_15 i) = .yes ∧
    e.fact check_515045575a24_15 i (words check_515045575a24_15 i) = .yes :=
  positive_iff check_515045575a24_15 e i
example : tests check_515045575a24_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第九条（节选）　人民调解委员会的任务是：（一）调解民间纠纷，防止民间纠纷激化；（二）排查民间纠纷，预防民间纠纷发生；
按引导语核对前两项的归属
-/
def check_dffff1f9936f_9 : Rule :=
  ⟨"人民调解委员会的任务是", .member, "调解民间纠纷，防止民间纠纷激化", "排查民间纠纷，预防民间纠纷发生"⟩
theorem rule_dffff1f9936f_9 (e : Evidence) (i : Position) :
    review check_dffff1f9936f_9 e i = .listed ↔
    e.applies check_dffff1f9936f_9 i (words check_dffff1f9936f_9 i) = .yes ∧
    e.fact check_dffff1f9936f_9 i (words check_dffff1f9936f_9 i) = .yes :=
  positive_iff check_dffff1f9936f_9 e i
example : tests check_dffff1f9936f_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第四十六条（节选）　纠纷当事人不履行人民调解协议或者达成调解协议后又反悔的，人民调解委员会应当按照下列情形分别处理：（一）纠纷当事人无正当理由不履行调解协议的，应当做好纠纷当事人的工作，督促其履行；（二）纠纷当事人一致同意修改调解协议内容的，可以再次调解，变更调解协议内容；也可以撤销原调解协议，达成新的调解协议；
按引导语核对前两项的归属
-/
def check_dffff1f9936f_46 : Rule :=
  ⟨"纠纷当事人不履行人民调解协议或者达成调解协议后又反悔的，人民调解委员会应当按照下列情形分别处理", .member, "纠纷当事人无正当理由不履行调解协议的，应当做好纠纷当事人的工作，督促其履行", "纠纷当事人一致同意修改调解协议内容的，可以再次调解，变更调解协议内容；也可以撤销原调解协议，达成新的调解协议"⟩
theorem rule_dffff1f9936f_46 (e : Evidence) (i : Position) :
    review check_dffff1f9936f_46 e i = .listed ↔
    e.applies check_dffff1f9936f_46 i (words check_dffff1f9936f_46 i) = .yes ∧
    e.fact check_dffff1f9936f_46 i (words check_dffff1f9936f_46 i) = .yes :=
  positive_iff check_dffff1f9936f_46 e i
example : tests check_dffff1f9936f_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第六条（节选）　下列范围内的地名不得重名或同音：（一）本市范围内的乡、镇名称，跨县（市）的地形实体和地理实体名称；（二）市区、县（市）范围内的道路、街道、居民区、村名称；
按引导语核对前两项禁止事项
-/
def check_de0b118bafec_6 : Rule :=
  ⟨"下列范围内的地名不得重名或同音", .ban, "本市范围内的乡、镇名称，跨县（市）的地形实体和地理实体名称", "市区、县（市）范围内的道路、街道、居民区、村名称"⟩
theorem rule_de0b118bafec_6 (e : Evidence) (i : Position) :
    review check_de0b118bafec_6 e i = .prohibited ↔
    e.applies check_de0b118bafec_6 i (words check_de0b118bafec_6 i) = .yes ∧
    e.fact check_de0b118bafec_6 i (words check_de0b118bafec_6 i) = .yes :=
  positive_iff check_de0b118bafec_6 e i
example : tests check_de0b118bafec_6 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第二十八条（节选）　涉及建筑物、构筑物名称的，下列行政管理部门审批有关证件时，应当查验地名批准文件；尚未批准地名命名的，不予办理有关手续：（一）规划行政主管部门发放建设工程竣工规划验收合格证；（二）房产管理部门核发房屋所有权证、商品房预售许可证；
按引导语核对前两项的归属
-/
def check_de0b118bafec_28 : Rule :=
  ⟨"涉及建筑物、构筑物名称的，下列行政管理部门审批有关证件时，应当查验地名批准文件；尚未批准地名命名的，不予办理有关手续", .member, "规划行政主管部门发放建设工程竣工规划验收合格证", "房产管理部门核发房屋所有权证、商品房预售许可证"⟩
theorem rule_de0b118bafec_28 (e : Evidence) (i : Position) :
    review check_de0b118bafec_28 e i = .listed ↔
    e.applies check_de0b118bafec_28 i (words check_de0b118bafec_28 i) = .yes ∧
    e.fact check_de0b118bafec_28 i (words check_de0b118bafec_28 i) = .yes :=
  positive_iff check_de0b118bafec_28 e i
example : tests check_de0b118bafec_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第二十五条（节选）　因下列原因需要砍伐树木的单位或个人，应当向所在地的区城市绿化行政主管部门提出申请，由市、区城市绿化行政主管部门根据市人民政府规定的职责分工作出决定：（一）城市建设需要；（二）严重影响居民采光、通风或居住安全，且树木无迁移价值；
按引导语核对前两项的归属
-/
def check_1b4dd39acc1e_25 : Rule :=
  ⟨"因下列原因需要砍伐树木的单位或个人，应当向所在地的区城市绿化行政主管部门提出申请，由市、区城市绿化行政主管部门根据市人民政府规定的职责分工作出决定", .member, "城市建设需要", "严重影响居民采光、通风或居住安全，且树木无迁移价值"⟩
theorem rule_1b4dd39acc1e_25 (e : Evidence) (i : Position) :
    review check_1b4dd39acc1e_25 e i = .listed ↔
    e.applies check_1b4dd39acc1e_25 i (words check_1b4dd39acc1e_25 i) = .yes ∧
    e.fact check_1b4dd39acc1e_25 i (words check_1b4dd39acc1e_25 i) = .yes :=
  positive_iff check_1b4dd39acc1e_25 e i
example : tests check_1b4dd39acc1e_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第八条（节选）　大型群众性活动安全工作方案应当包括下列内容：（一）活动的时间、地点、内容及组织方式；（二）安全工作人员的组织体系、数量、任务分配和识别标志；委托其他单位开展安全保障工作的，应当提供安全工作服务协议等与其他方订立的与安全工作相关的协议；
按引导语核对前两项义务
-/
def check_0c25d030c634_8 : Rule :=
  ⟨"大型群众性活动安全工作方案应当包括下列内容", .must, "活动的时间、地点、内容及组织方式", "安全工作人员的组织体系、数量、任务分配和识别标志；委托其他单位开展安全保障工作的，应当提供安全工作服务协议等与其他方订立的与安全工作相关的协议"⟩
theorem rule_0c25d030c634_8 (e : Evidence) (i : Position) :
    review check_0c25d030c634_8 e i = .fulfilled ↔
    e.applies check_0c25d030c634_8 i (words check_0c25d030c634_8 i) = .yes ∧
    e.fact check_0c25d030c634_8 i (words check_0c25d030c634_8 i) = .yes :=
  positive_iff check_0c25d030c634_8 e i
example : tests check_0c25d030c634_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第二十六条（节选）　禁止在大运河遗产区内从事下列活动：（一）刻划、涂污或者损毁、擅自修缮、拆除不可移动文物；（二）损毁大运河遗产界桩、标识；
按引导语核对前两项的归属
-/
def check_51c721a75d5f_26 : Rule :=
  ⟨"禁止在大运河遗产区内从事下列活动", .member, "刻划、涂污或者损毁、擅自修缮、拆除不可移动文物", "损毁大运河遗产界桩、标识"⟩
theorem rule_51c721a75d5f_26 (e : Evidence) (i : Position) :
    review check_51c721a75d5f_26 e i = .listed ↔
    e.applies check_51c721a75d5f_26 i (words check_51c721a75d5f_26 i) = .yes ∧
    e.fact check_51c721a75d5f_26 i (words check_51c721a75d5f_26 i) = .yes :=
  positive_iff check_51c721a75d5f_26 e i
example : tests check_51c721a75d5f_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第五条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民遵纪守法，自觉履行依法应尽的义务；（二）开展多种形式的社会主义精神文明建设活动，教育居民做文明市民，创文明家庭、文明楼（院）、安全文明小区；
按引导语核对前两项的归属
-/
def check_ce621314ae84_5 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民遵纪守法，自觉履行依法应尽的义务", "开展多种形式的社会主义精神文明建设活动，教育居民做文明市民，创文明家庭、文明楼（院）、安全文明小区"⟩
theorem rule_ce621314ae84_5 (e : Evidence) (i : Position) :
    review check_ce621314ae84_5 e i = .listed ↔
    e.applies check_ce621314ae84_5 i (words check_ce621314ae84_5 i) = .yes ∧
    e.fact check_ce621314ae84_5 i (words check_ce621314ae84_5 i) = .yes :=
  positive_iff check_ce621314ae84_5 e i
example : tests check_ce621314ae84_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第四十八条（节选）　市和区、县（市）人民政府及其有关部门和乡（镇）人民政府、街道办事处的工作人员在居家养老服务工作中有下列行为之一的，由有权机关进行调查处理；对负有责任的主管人员和直接责任人员依法给予处理：（一）未依法办理行政许可、登记备案等有关手续的；（二）未依法履行监督检查职责，造成不良后果的；
按引导语核对前两项的归属
-/
def check_c8036594617d_48 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门和乡（镇）人民政府、街道办事处的工作人员在居家养老服务工作中有下列行为之一的，由有权机关进行调查处理；对负有责任的主管人员和直接责任人员依法给予处理", .member, "未依法办理行政许可、登记备案等有关手续的", "未依法履行监督检查职责，造成不良后果的"⟩
theorem rule_c8036594617d_48 (e : Evidence) (i : Position) :
    review check_c8036594617d_48 e i = .listed ↔
    e.applies check_c8036594617d_48 i (words check_c8036594617d_48 i) = .yes ∧
    e.fact check_c8036594617d_48 i (words check_c8036594617d_48 i) = .yes :=
  positive_iff check_c8036594617d_48 e i
example : tests check_c8036594617d_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第三十三条（节选）　监理单位应当履行下列安全监理职责，制止违规施工作业：（一）根据工程特点编制包括安全生产监督管理内容的项目监理规划和细则；（二）检查施工现场安全生产条件及安全职责履行情况；
按引导语核对前两项义务
-/
def check_9068ab1e158f_33 : Rule :=
  ⟨"监理单位应当履行下列安全监理职责，制止违规施工作业", .must, "根据工程特点编制包括安全生产监督管理内容的项目监理规划和细则", "检查施工现场安全生产条件及安全职责履行情况"⟩
theorem rule_9068ab1e158f_33 (e : Evidence) (i : Position) :
    review check_9068ab1e158f_33 e i = .fulfilled ↔
    e.applies check_9068ab1e158f_33 i (words check_9068ab1e158f_33 i) = .yes ∧
    e.fact check_9068ab1e158f_33 i (words check_9068ab1e158f_33 i) = .yes :=
  positive_iff check_9068ab1e158f_33 e i
example : tests check_9068ab1e158f_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第十二条（节选）　公安机关消防机构应当依照消防法律法规和国家工程建设消防技术标准，对依法应当进行消防设计审核的建设工程的下列消防设计内容进行审核：（一）建设工程类别和建筑耐火等级；（二）总平面布局和平面布置设计，主要审核防火间距、消防车道、消防登高面、登高场地、消防水泵房、消防控制室、其他特殊场所的设置楼层（部位）、室内燃料系统安装、动力站房设置等内容；
按引导语核对前两项的归属
-/
def check_6c3ca6275f7b_12 : Rule :=
  ⟨"公安机关消防机构应当依照消防法律法规和国家工程建设消防技术标准，对依法应当进行消防设计审核的建设工程的下列消防设计内容进行审核", .member, "建设工程类别和建筑耐火等级", "总平面布局和平面布置设计，主要审核防火间距、消防车道、消防登高面、登高场地、消防水泵房、消防控制室、其他特殊场所的设置楼层（部位）、室内燃料系统安装、动力站房设置等内容"⟩
theorem rule_6c3ca6275f7b_12 (e : Evidence) (i : Position) :
    review check_6c3ca6275f7b_12 e i = .listed ↔
    e.applies check_6c3ca6275f7b_12 i (words check_6c3ca6275f7b_12 i) = .yes ∧
    e.fact check_6c3ca6275f7b_12 i (words check_6c3ca6275f7b_12 i) = .yes :=
  positive_iff check_6c3ca6275f7b_12 e i
example : tests check_6c3ca6275f7b_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第四十四条（节选）　本条例下列用语的含义：（一）房屋，是指已经建成并投入使用的住宅和非住宅房屋。（二）危险房屋，是指因使用不当、不可抗力、工程质量缺陷、第三方侵权行为、超过设计使用年限等原因导致房屋结构体系中承重构件成为危险构件，局部或者整体不能满足安全使用要求的房屋。
按引导语核对前两项的归属
-/
def check_f55caa1537d5_44 : Rule :=
  ⟨"本条例下列用语的含义", .member, "房屋，是指已经建成并投入使用的住宅和非住宅房屋", "危险房屋，是指因使用不当、不可抗力、工程质量缺陷、第三方侵权行为、超过设计使用年限等原因导致房屋结构体系中承重构件成为危险构件，局部或者整体不能满足安全使用要求的房屋"⟩
theorem rule_f55caa1537d5_44 (e : Evidence) (i : Position) :
    review check_f55caa1537d5_44 e i = .listed ↔
    e.applies check_f55caa1537d5_44 i (words check_f55caa1537d5_44 i) = .yes ∧
    e.fact check_f55caa1537d5_44 i (words check_f55caa1537d5_44 i) = .yes :=
  positive_iff check_f55caa1537d5_44 e i
example : tests check_f55caa1537d5_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第十六条（节选）　犯罪嫌疑人、被告人具有下列情形之一而没有委托辩护人的，人民检察院、人民法院应当告知其可以向法律援助机构申请法律援助；犯罪嫌疑人、被告人本人及其近亲属向法律援助机构申请法律援助的，免予审查经济状况：（一）有证据证明犯罪嫌疑人、被告人属于一级或者二级智力残疾的；（二）共同犯罪案件中，其他犯罪嫌疑人、被告人已经委托辩护人的；
按引导语核对前两项的归属
-/
def check_d8f27f9cc890_16 : Rule :=
  ⟨"犯罪嫌疑人、被告人具有下列情形之一而没有委托辩护人的，人民检察院、人民法院应当告知其可以向法律援助机构申请法律援助；犯罪嫌疑人、被告人本人及其近亲属向法律援助机构申请法律援助的，免予审查经济状况", .member, "有证据证明犯罪嫌疑人、被告人属于一级或者二级智力残疾的", "共同犯罪案件中，其他犯罪嫌疑人、被告人已经委托辩护人的"⟩
theorem rule_d8f27f9cc890_16 (e : Evidence) (i : Position) :
    review check_d8f27f9cc890_16 e i = .listed ↔
    e.applies check_d8f27f9cc890_16 i (words check_d8f27f9cc890_16 i) = .yes ∧
    e.fact check_d8f27f9cc890_16 i (words check_d8f27f9cc890_16 i) = .yes :=
  positive_iff check_d8f27f9cc890_16 e i
example : tests check_d8f27f9cc890_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第二十五条（节选）　申请人具有下列证件或者证明材料之一的，无需提交本条例第二十四条第一款第二项规定的资料：(一)城乡居民最低生活保障证；(二)困难家庭救助证；
按引导语核对前两项的归属
-/
def check_d8f27f9cc890_25 : Rule :=
  ⟨"申请人具有下列证件或者证明材料之一的，无需提交本条例第二十四条第一款第二项规定的资料", .member, "城乡居民最低生活保障证", "困难家庭救助证"⟩
theorem rule_d8f27f9cc890_25 (e : Evidence) (i : Position) :
    review check_d8f27f9cc890_25 e i = .listed ↔
    e.applies check_d8f27f9cc890_25 i (words check_d8f27f9cc890_25 i) = .yes ∧
    e.fact check_d8f27f9cc890_25 i (words check_d8f27f9cc890_25 i) = .yes :=
  positive_iff check_d8f27f9cc890_25 e i
example : tests check_d8f27f9cc890_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第五十一条（节选）　物业服务人应当长期公开、及时更新下列信息：（一）物业服务项目负责人员、工作人员的姓名、职务、联系方式等；（二）物业服务内容和标准、收费标准和方式等；
按引导语核对前两项的归属
-/
def check_2b7f3803d975_51 : Rule :=
  ⟨"物业服务人应当长期公开、及时更新下列信息", .member, "物业服务项目负责人员、工作人员的姓名、职务、联系方式等", "物业服务内容和标准、收费标准和方式等"⟩
theorem rule_2b7f3803d975_51 (e : Evidence) (i : Position) :
    review check_2b7f3803d975_51 e i = .listed ↔
    e.applies check_2b7f3803d975_51 i (words check_2b7f3803d975_51 i) = .yes ∧
    e.fact check_2b7f3803d975_51 i (words check_2b7f3803d975_51 i) = .yes :=
  positive_iff check_2b7f3803d975_51 e i
example : tests check_2b7f3803d975_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第八十八条（节选）　本条例中下列用语的含义是指：（一）专有部分，包括具有构造上、利用上的独立性，能够明确区分、可以排他使用并且能够登记成为特定业主所有权的房屋和规划上专属于特定房屋且建设单位销售时已经根据规划列入该特定房屋买卖合同中的露台等，以及车位、摊位等特定空间。（二）共有部分，包括依法属于业主共有的道路、绿地，其他公共场所、公用设施、物业服务用房，建筑物的基础、承重结构、外墙、屋顶等基本结构部分，通道、楼梯、大堂等公共通行部分，消防、公共照明等附属设施、设备，避难层、设备层或者设备间等结构部分，以及其他不属于业主专有部分、也不属于市政公用部分或者其他权利人所有的场所及设施等。
按引导语核对前两项的归属
-/
def check_2b7f3803d975_88 : Rule :=
  ⟨"本条例中下列用语的含义是指", .member, "专有部分，包括具有构造上、利用上的独立性，能够明确区分、可以排他使用并且能够登记成为特定业主所有权的房屋和规划上专属于特定房屋且建设单位销售时已经根据规划列入该特定房屋买卖合同中的露台等，以及车位、摊位等特定空间", "共有部分，包括依法属于业主共有的道路、绿地，其他公共场所、公用设施、物业服务用房，建筑物的基础、承重结构、外墙、屋顶等基本结构部分，通道、楼梯、大堂等公共通行部分，消防、公共照明等附属设施、设备，避难层、设备层或者设备间等结构部分，以及其他不属于业主专有部分、也不属于市政公用部分或者其他权利人所有的场所及设施等"⟩
theorem rule_2b7f3803d975_88 (e : Evidence) (i : Position) :
    review check_2b7f3803d975_88 e i = .listed ↔
    e.applies check_2b7f3803d975_88 i (words check_2b7f3803d975_88 i) = .yes ∧
    e.fact check_2b7f3803d975_88 i (words check_2b7f3803d975_88 i) = .yes :=
  positive_iff check_2b7f3803d975_88 e i
example : tests check_2b7f3803d975_88 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第八条（节选）　市、县（市）人民政府有关部门，应当按照下列职责做好饮用水源保护的监督管理工作：（一）规划和自然资源主管部门负责饮用水源保护区及其他饮用水源地的规划管理、土地资源的统一管理，优先安排饮用水源保护工程用地和易地发展用地；（二）水行政主管部门负责水资源的统一管理和监督工作，合理规划和调度水资源，做好饮用水源地的水土保持工作；
按引导语核对前两项的归属
-/
def check_12a0eb08ee46_8 : Rule :=
  ⟨"市、县（市）人民政府有关部门，应当按照下列职责做好饮用水源保护的监督管理工作", .member, "规划和自然资源主管部门负责饮用水源保护区及其他饮用水源地的规划管理、土地资源的统一管理，优先安排饮用水源保护工程用地和易地发展用地", "水行政主管部门负责水资源的统一管理和监督工作，合理规划和调度水资源，做好饮用水源地的水土保持工作"⟩
theorem rule_12a0eb08ee46_8 (e : Evidence) (i : Position) :
    review check_12a0eb08ee46_8 e i = .listed ↔
    e.applies check_12a0eb08ee46_8 i (words check_12a0eb08ee46_8 i) = .yes ∧
    e.fact check_12a0eb08ee46_8 i (words check_12a0eb08ee46_8 i) = .yes :=
  positive_iff check_12a0eb08ee46_8 e i
example : tests check_12a0eb08ee46_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第十二条（节选）　在饮用水源二级保护区内，应当遵守下列规定：（一）禁止新建、扩建、改建排放污染物的建设项目，已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭；（二）禁止设置污水排放口，已有的污水排放口应当限期拆除；
按引导语核对前两项的归属
-/
def check_12a0eb08ee46_12 : Rule :=
  ⟨"在饮用水源二级保护区内，应当遵守下列规定", .member, "禁止新建、扩建、改建排放污染物的建设项目，已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭", "禁止设置污水排放口，已有的污水排放口应当限期拆除"⟩
theorem rule_12a0eb08ee46_12 (e : Evidence) (i : Position) :
    review check_12a0eb08ee46_12 e i = .listed ↔
    e.applies check_12a0eb08ee46_12 i (words check_12a0eb08ee46_12 i) = .yes ∧
    e.fact check_12a0eb08ee46_12 i (words check_12a0eb08ee46_12 i) = .yes :=
  positive_iff check_12a0eb08ee46_12 e i
example : tests check_12a0eb08ee46_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第三十六条（节选）　违反本条例规定有下列情形之一的，由主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员，按照管理权限，依法给予处分；情节较轻的，给予通报批评、告诫或者停职检查；情节轻微，经批评教育后改正的，可以免予处分：（一）无正当理由未能完成上级机关确定由其承担的工作任务的；（二）不正确执行上级机关依法作出的决策和部署，影响整体工作部署的；
按引导语核对前两项的归属
-/
def check_1fa10459c64f_36 : Rule :=
  ⟨"违反本条例规定有下列情形之一的，由主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员，按照管理权限，依法给予处分；情节较轻的，给予通报批评、告诫或者停职检查；情节轻微，经批评教育后改正的，可以免予处分", .member, "无正当理由未能完成上级机关确定由其承担的工作任务的", "不正确执行上级机关依法作出的决策和部署，影响整体工作部署的"⟩
theorem rule_1fa10459c64f_36 (e : Evidence) (i : Position) :
    review check_1fa10459c64f_36 e i = .listed ↔
    e.applies check_1fa10459c64f_36 i (words check_1fa10459c64f_36 i) = .yes ∧
    e.fact check_1fa10459c64f_36 i (words check_1fa10459c64f_36 i) = .yes :=
  positive_iff check_1fa10459c64f_36 e i
example : tests check_1fa10459c64f_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第三十七条（节选）　绩效管理工作人员有下列情形之一的，由主管机关或者监察机关按照管理权限，依法给予处分；情节较轻的，给予通报批评、告诫或者停职检查；情节轻微，经批评教育后改正的，可以免予处分：（一）在组织实施绩效管理中，工作效率低下，严重影响绩效管理工作顺利开展的；（二）不按照规定办理绩效管理方面的申诉或者投诉，造成不良影响的；
按引导语核对前两项的归属
-/
def check_1fa10459c64f_37 : Rule :=
  ⟨"绩效管理工作人员有下列情形之一的，由主管机关或者监察机关按照管理权限，依法给予处分；情节较轻的，给予通报批评、告诫或者停职检查；情节轻微，经批评教育后改正的，可以免予处分", .member, "在组织实施绩效管理中，工作效率低下，严重影响绩效管理工作顺利开展的", "不按照规定办理绩效管理方面的申诉或者投诉，造成不良影响的"⟩
theorem rule_1fa10459c64f_37 (e : Evidence) (i : Position) :
    review check_1fa10459c64f_37 e i = .listed ↔
    e.applies check_1fa10459c64f_37 i (words check_1fa10459c64f_37 i) = .yes ∧
    e.fact check_1fa10459c64f_37 i (words check_1fa10459c64f_37 i) = .yes :=
  positive_iff check_1fa10459c64f_37 e i
example : tests check_1fa10459c64f_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第五条（节选）　分为一级保护区和二级保护区：（一）西湖风景名胜区内的龙井茶基地（东至南山村，西至灵隐、梅家坞，南至梵村村，北至新玉泉）为西湖龙井茶基地的一级保护区；（二）其余龙井茶基地为西湖龙井茶基地的二级保护区。
按引导语核对前两项的归属
-/
def check_175d35d3724c_5 : Rule :=
  ⟨"分为一级保护区和二级保护区", .member, "西湖风景名胜区内的龙井茶基地（东至南山村，西至灵隐、梅家坞，南至梵村村，北至新玉泉）为西湖龙井茶基地的一级保护区", "其余龙井茶基地为西湖龙井茶基地的二级保护区"⟩
theorem rule_175d35d3724c_5 (e : Evidence) (i : Position) :
    review check_175d35d3724c_5 e i = .listed ↔
    e.applies check_175d35d3724c_5 i (words check_175d35d3724c_5 i) = .yes ∧
    e.fact check_175d35d3724c_5 i (words check_175d35d3724c_5 i) = .yes :=
  positive_iff check_175d35d3724c_5 e i
example : tests check_175d35d3724c_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四十四条（节选）　道路运输单位应当由其法定代表人负责交通安全工作，并建立和实施本单位道路交通安全管理责任制，配备交通安全管理人员，保障交通安全投入，遵守下列规定：（一）教育本单位人员遵守道路交通安全法律、法规，建立本单位经营使用的机动车的日常使用、保养、维修、检查制度；（二）聘用驾驶人员驾驶机动车的，应当查验其驾驶资质和道路交通安全培训情况；
按引导语核对前两项的归属
-/
def check_77762c64847f_44 : Rule :=
  ⟨"道路运输单位应当由其法定代表人负责交通安全工作，并建立和实施本单位道路交通安全管理责任制，配备交通安全管理人员，保障交通安全投入，遵守下列规定", .member, "教育本单位人员遵守道路交通安全法律、法规，建立本单位经营使用的机动车的日常使用、保养、维修、检查制度", "聘用驾驶人员驾驶机动车的，应当查验其驾驶资质和道路交通安全培训情况"⟩
theorem rule_77762c64847f_44 (e : Evidence) (i : Position) :
    review check_77762c64847f_44 e i = .listed ↔
    e.applies check_77762c64847f_44 i (words check_77762c64847f_44 i) = .yes ∧
    e.fact check_77762c64847f_44 i (words check_77762c64847f_44 i) = .yes :=
  positive_iff check_77762c64847f_44 e i
example : tests check_77762c64847f_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
