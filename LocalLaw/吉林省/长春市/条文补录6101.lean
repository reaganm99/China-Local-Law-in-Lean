import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十二条（节选）　代表团团长的主要职责是：（一）召集并主持代表团全体会议；（二）组织本代表团审议会议议案和有关报告；
列举前两项归类核对
-/
def check_ba56b5dabdff_12 : Rule :=
  ⟨"代表团团长的主要职责是", .member, "召集并主持代表团全体会议", "组织本代表团审议会议议案和有关报告"⟩
theorem rule_ba56b5dabdff_12 (e : Evidence) (i : Position) :
    review check_ba56b5dabdff_12 e i = .listed ↔
    e.applies check_ba56b5dabdff_12 i (words check_ba56b5dabdff_12 i) = .yes ∧
    e.fact check_ba56b5dabdff_12 i (words check_ba56b5dabdff_12 i) = .yes :=
  positive_iff check_ba56b5dabdff_12 e i
example : tests check_ba56b5dabdff_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三条（节选）　本条例所称单位包括：（一）国家机关、事业单位；（二）国有企业，城镇集体企业、城镇私营企业及其他城镇企业，外商投资企业，港、澳、台商投资企业；
列举前两项归类核对
-/
def check_d5befb561a8b_3 : Rule :=
  ⟨"本条例所称单位包括", .member, "国家机关、事业单位", "国有企业，城镇集体企业、城镇私营企业及其他城镇企业，外商投资企业，港、澳、台商投资企业"⟩
theorem rule_d5befb561a8b_3 (e : Evidence) (i : Position) :
    review check_d5befb561a8b_3 e i = .listed ↔
    e.applies check_d5befb561a8b_3 i (words check_d5befb561a8b_3 i) = .yes ∧
    e.fact check_d5befb561a8b_3 i (words check_d5befb561a8b_3 i) = .yes :=
  positive_iff check_d5befb561a8b_3 e i
example : tests check_d5befb561a8b_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第七条（节选）　市、县（市）、区及乡（镇）农业机械技术推广机构的职责是：（一）参与制定农业机械技术推广计划并组织实施；（二）组织农业机械技术的专业培训；
列举前两项归类核对
-/
def check_9a302beea501_7 : Rule :=
  ⟨"市、县（市）、区及乡（镇）农业机械技术推广机构的职责是", .member, "参与制定农业机械技术推广计划并组织实施", "组织农业机械技术的专业培训"⟩
theorem rule_9a302beea501_7 (e : Evidence) (i : Position) :
    review check_9a302beea501_7 e i = .listed ↔
    e.applies check_9a302beea501_7 i (words check_9a302beea501_7 i) = .yes ∧
    e.fact check_9a302beea501_7 i (words check_9a302beea501_7 i) = .yes :=
  positive_iff check_9a302beea501_7 e i
example : tests check_9a302beea501_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第十二条（节选）　历史文化名城保护对象（以下简称保护对象）包括下列内容：（一）历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段、不可移动文物、历史建筑、工业遗产、农业文化遗产、古树名木、非物质文化遗产、地名文化遗产等法律、法规规定的保护对象；（二）经批准的各类历史文化保护专项规划和国家、省、市确定的其他保护对象。
列举前两项归类核对
-/
def check_f7ea3c4dc2b8_12 : Rule :=
  ⟨"历史文化名城保护对象（以下简称保护对象）包括下列内容", .member, "历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段、不可移动文物、历史建筑、工业遗产、农业文化遗产、古树名木、非物质文化遗产、地名文化遗产等法律、法规规定的保护对象", "经批准的各类历史文化保护专项规划和国家、省、市确定的其他保护对象"⟩
theorem rule_f7ea3c4dc2b8_12 (e : Evidence) (i : Position) :
    review check_f7ea3c4dc2b8_12 e i = .listed ↔
    e.applies check_f7ea3c4dc2b8_12 i (words check_f7ea3c4dc2b8_12 i) = .yes ∧
    e.fact check_f7ea3c4dc2b8_12 i (words check_f7ea3c4dc2b8_12 i) = .yes :=
  positive_iff check_f7ea3c4dc2b8_12 e i
example : tests check_f7ea3c4dc2b8_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第三条（节选）　具体范围包括：（一）行政区划名称；（二）城镇社区、居民住宅区、村（屯）、农牧点和街路、胡同、广场名称；
列举前两项归类核对
-/
def check_9a81fb0719e0_3 : Rule :=
  ⟨"具体范围包括", .member, "行政区划名称", "城镇社区、居民住宅区、村（屯）、农牧点和街路、胡同、广场名称"⟩
theorem rule_9a81fb0719e0_3 (e : Evidence) (i : Position) :
    review check_9a81fb0719e0_3 e i = .listed ↔
    e.applies check_9a81fb0719e0_3 i (words check_9a81fb0719e0_3 i) = .yes ∧
    e.fact check_9a81fb0719e0_3 i (words check_9a81fb0719e0_3 i) = .yes :=
  positive_iff check_9a81fb0719e0_3 e i
example : tests check_9a81fb0719e0_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第七条（节选）　地名的命名、更名应当遵守下列规则：（一）用字准确、规范，不用生僻字和字形、字音容易混淆或者容易产生歧义的字；（二）本市行政区域内的乡（镇）、街道办事处名称，同一城镇内的社区、街、路、胡同、广场名称，同一乡（镇）内的村（屯）名称，不得重名、不得同名异写或者异名同音；
列举前两项分别核对
-/
def check_9a81fb0719e0_7 : Rule :=
  ⟨"地名的命名、更名应当遵守下列规则", .must, "用字准确、规范，不用生僻字和字形、字音容易混淆或者容易产生歧义的字", "本市行政区域内的乡（镇）、街道办事处名称，同一城镇内的社区、街、路、胡同、广场名称，同一乡（镇）内的村（屯）名称，不得重名、不得同名异写或者异名同音"⟩
theorem rule_9a81fb0719e0_7 (e : Evidence) (i : Position) :
    review check_9a81fb0719e0_7 e i = .fulfilled ↔
    e.applies check_9a81fb0719e0_7 i (words check_9a81fb0719e0_7 i) = .yes ∧
    e.fact check_9a81fb0719e0_7 i (words check_9a81fb0719e0_7 i) = .yes :=
  positive_iff check_9a81fb0719e0_7 e i
example : tests check_9a81fb0719e0_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第十三条（节选）　主要包括：（一）买卖房地产；（二）赠与、互换房地产；
列举前两项归类核对
-/
def check_264a0976f5e9_13 : Rule :=
  ⟨"主要包括", .member, "买卖房地产", "赠与、互换房地产"⟩
theorem rule_264a0976f5e9_13 (e : Evidence) (i : Position) :
    review check_264a0976f5e9_13 e i = .listed ↔
    e.applies check_264a0976f5e9_13 i (words check_264a0976f5e9_13 i) = .yes ∧
    e.fact check_264a0976f5e9_13 i (words check_264a0976f5e9_13 i) = .yes :=
  positive_iff check_264a0976f5e9_13 e i
example : tests check_264a0976f5e9_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第三十八条（节选）　对符合规定条件的抵押权设立登记，登记机构应当将下列事项记载于房屋登记簿：（一）抵押当事人、债务人的姓名或者名称；（二）被担保债权的数额；
列举前两项分别核对
-/
def check_d00e61dcbfa1_38 : Rule :=
  ⟨"对符合规定条件的抵押权设立登记，登记机构应当将下列事项记载于房屋登记簿", .must, "抵押当事人、债务人的姓名或者名称", "被担保债权的数额"⟩
theorem rule_d00e61dcbfa1_38 (e : Evidence) (i : Position) :
    review check_d00e61dcbfa1_38 e i = .fulfilled ↔
    e.applies check_d00e61dcbfa1_38 i (words check_d00e61dcbfa1_38 i) = .yes ∧
    e.fact check_d00e61dcbfa1_38 i (words check_d00e61dcbfa1_38 i) = .yes :=
  positive_iff check_d00e61dcbfa1_38 e i
example : tests check_d00e61dcbfa1_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十三条（节选）　水土保持方案包括下列内容：（一）生产建设项目及项目所在区域概况；（二）主体工程水土保持评价与水土流失预测；
列举前两项归类核对
-/
def check_1bdda1a1df97_13 : Rule :=
  ⟨"水土保持方案包括下列内容", .member, "生产建设项目及项目所在区域概况", "主体工程水土保持评价与水土流失预测"⟩
theorem rule_1bdda1a1df97_13 (e : Evidence) (i : Position) :
    review check_1bdda1a1df97_13 e i = .listed ↔
    e.applies check_1bdda1a1df97_13 i (words check_1bdda1a1df97_13 i) = .yes ∧
    e.fact check_1bdda1a1df97_13 i (words check_1bdda1a1df97_13 i) = .yes :=
  positive_iff check_1bdda1a1df97_13 e i
example : tests check_1bdda1a1df97_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第二十五条（节选）　市、县（市）、双阳区、九台区人民政府水土保持主管部门应当对下列事项进行监督检查：（一）水土保持方案报批及变更等手续履行情况；（二）生产建设单位和个人水土保持方案的执行情况；
列举前两项分别核对
-/
def check_1bdda1a1df97_25 : Rule :=
  ⟨"市、县（市）、双阳区、九台区人民政府水土保持主管部门应当对下列事项进行监督检查", .must, "水土保持方案报批及变更等手续履行情况", "生产建设单位和个人水土保持方案的执行情况"⟩
theorem rule_1bdda1a1df97_25 (e : Evidence) (i : Position) :
    review check_1bdda1a1df97_25 e i = .fulfilled ↔
    e.applies check_1bdda1a1df97_25 i (words check_1bdda1a1df97_25 i) = .yes ∧
    e.fact check_1bdda1a1df97_25 i (words check_1bdda1a1df97_25 i) = .yes :=
  positive_iff check_1bdda1a1df97_25 e i
example : tests check_1bdda1a1df97_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第七条（节选）　评审委员会的职责是：（一）依据本条例的规定，制定或者修订社会科学优秀成果奖评审工作实施细则；（二）审批、选聘初审组和复审学科组成员，并指导、监督其工作；
列举前两项归类核对
-/
def check_bc76fff56a18_7 : Rule :=
  ⟨"评审委员会的职责是", .member, "依据本条例的规定，制定或者修订社会科学优秀成果奖评审工作实施细则", "审批、选聘初审组和复审学科组成员，并指导、监督其工作"⟩
theorem rule_bc76fff56a18_7 (e : Evidence) (i : Position) :
    review check_bc76fff56a18_7 e i = .listed ↔
    e.applies check_bc76fff56a18_7 i (words check_bc76fff56a18_7 i) = .yes ∧
    e.fact check_bc76fff56a18_7 i (words check_bc76fff56a18_7 i) = .yes :=
  positive_iff check_bc76fff56a18_7 e i
example : tests check_bc76fff56a18_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第七条（节选）　市人民政府应当与四平市、辽源市人民政府建立跨区域流域协同保护工作机制：（一）建立联席会议机制，根据实际需要组织召开或者参加联席会议，通报辽河流域保护情况、协调重大事项、解决重大问题等；（二）建立水环境信息共享机制，实现水环境质量、突发水污染事件、自然灾害、行政执法等信息互通共享；
列举前两项分别核对
-/
def check_a5f58f2ad871_7 : Rule :=
  ⟨"市人民政府应当与四平市、辽源市人民政府建立跨区域流域协同保护工作机制", .must, "建立联席会议机制，根据实际需要组织召开或者参加联席会议，通报辽河流域保护情况、协调重大事项、解决重大问题等", "建立水环境信息共享机制，实现水环境质量、突发水污染事件、自然灾害、行政执法等信息互通共享"⟩
theorem rule_a5f58f2ad871_7 (e : Evidence) (i : Position) :
    review check_a5f58f2ad871_7 e i = .fulfilled ↔
    e.applies check_a5f58f2ad871_7 i (words check_a5f58f2ad871_7 i) = .yes ∧
    e.fact check_a5f58f2ad871_7 i (words check_a5f58f2ad871_7 i) = .yes :=
  positive_iff check_a5f58f2ad871_7 e i
example : tests check_a5f58f2ad871_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第十六条（节选）　邮政企业、快递企业应当在其营业场所公示或者以其他方式公布以下内容：（一）营业时间、服务种类、服务范围、服务标准、资费标准；（二）禁止寄递或者限制寄递物品的名录和处理办法；
列举前两项分别核对
-/
def check_ecc38452e79c_16 : Rule :=
  ⟨"邮政企业、快递企业应当在其营业场所公示或者以其他方式公布以下内容", .must, "营业时间、服务种类、服务范围、服务标准、资费标准", "禁止寄递或者限制寄递物品的名录和处理办法"⟩
theorem rule_ecc38452e79c_16 (e : Evidence) (i : Position) :
    review check_ecc38452e79c_16 e i = .fulfilled ↔
    e.applies check_ecc38452e79c_16 i (words check_ecc38452e79c_16 i) = .yes ∧
    e.fact check_ecc38452e79c_16 i (words check_ecc38452e79c_16 i) = .yes :=
  positive_iff check_ecc38452e79c_16 e i
example : tests check_ecc38452e79c_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第十四条（节选）　市人大常委会对市人民政府的预算执行情况实施监督的主要内容：（一）执行市人民代表大会关于预算的决议情况；（二）为实现预算采取的各项措施落实情况；
列举前两项归类核对
-/
def check_977e3322a93b_14 : Rule :=
  ⟨"市人大常委会对市人民政府的预算执行情况实施监督的主要内容", .member, "执行市人民代表大会关于预算的决议情况", "为实现预算采取的各项措施落实情况"⟩
theorem rule_977e3322a93b_14 (e : Evidence) (i : Position) :
    review check_977e3322a93b_14 e i = .listed ↔
    e.applies check_977e3322a93b_14 i (words check_977e3322a93b_14 i) = .yes ∧
    e.fact check_977e3322a93b_14 i (words check_977e3322a93b_14 i) = .yes :=
  positive_iff check_977e3322a93b_14 e i
example : tests check_977e3322a93b_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第十七条（节选）　市人民政府应当将下列事项及时报送市人大常委会备案：（一）市人民政府有关预算的规范性文件；（二）市人民政府对下一级人民政府一般性转移支付的情况；
列举前两项分别核对
-/
def check_977e3322a93b_17 : Rule :=
  ⟨"市人民政府应当将下列事项及时报送市人大常委会备案", .must, "市人民政府有关预算的规范性文件", "市人民政府对下一级人民政府一般性转移支付的情况"⟩
theorem rule_977e3322a93b_17 (e : Evidence) (i : Position) :
    review check_977e3322a93b_17 e i = .fulfilled ↔
    e.applies check_977e3322a93b_17 i (words check_977e3322a93b_17 i) = .yes ∧
    e.fact check_977e3322a93b_17 i (words check_977e3322a93b_17 i) = .yes :=
  positive_iff check_977e3322a93b_17 e i
example : tests check_977e3322a93b_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第二十二条（节选）　市人民政府的预算调整方案应当于预算年度的第三季度提出，包括：（一）市本级预算调整方案草案；（二）关于市本级预算调整方案草案的报告；
列举前两项归类核对
-/
def check_977e3322a93b_22 : Rule :=
  ⟨"市人民政府的预算调整方案应当于预算年度的第三季度提出，包括", .member, "市本级预算调整方案草案", "关于市本级预算调整方案草案的报告"⟩
theorem rule_977e3322a93b_22 (e : Evidence) (i : Position) :
    review check_977e3322a93b_22 e i = .listed ↔
    e.applies check_977e3322a93b_22 i (words check_977e3322a93b_22 i) = .yes ∧
    e.fact check_977e3322a93b_22 i (words check_977e3322a93b_22 i) = .yes :=
  positive_iff check_977e3322a93b_22 e i
example : tests check_977e3322a93b_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第二十六条（节选）　审查决算草案的主要内容：（一）决算编制是否符合法律、法规的规定；（二）决算数与年初预算报告的变化情况；
列举前两项归类核对
-/
def check_977e3322a93b_26 : Rule :=
  ⟨"审查决算草案的主要内容", .member, "决算编制是否符合法律、法规的规定", "决算数与年初预算报告的变化情况"⟩
theorem rule_977e3322a93b_26 (e : Evidence) (i : Position) :
    review check_977e3322a93b_26 e i = .listed ↔
    e.applies check_977e3322a93b_26 i (words check_977e3322a93b_26 i) = .yes ∧
    e.fact check_977e3322a93b_26 i (words check_977e3322a93b_26 i) = .yes :=
  positive_iff check_977e3322a93b_26 e i
example : tests check_977e3322a93b_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
