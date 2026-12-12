import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文
第三十六条　统计执法人员进行统计监督检查时，不得少于两人，并应当出示执法证件；未出示执法证件的，被检查单位和个人有权拒绝接受检查。
数量下限 · 「不得少于两人」
-/
def check_5cb2b48239ab_36 := floorMet 2
theorem rule_5cb2b48239ab_36 (actual : Nat) : check_5cb2b48239ab_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5cb2b48239ab_36 1, check_5cb2b48239ab_36 2, check_5cb2b48239ab_36 3) = (false, true, true) := by decide

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文
第五条　本省境内任何单位和年满十一周岁的公民（老弱病残者除外）都必须依法履行植树义务，并按照国家有关规定完成绿化任务。
年满周岁 · 「年满十一周岁」
-/
def check_e9f8a6ff89a5_5 := floorMet 11
theorem rule_e9f8a6ff89a5_5 (actual : Nat) : check_e9f8a6ff89a5_5 actual = true ↔ 11 - actual = 0 :=
  floor_gap 11 actual
example : (check_e9f8a6ff89a5_5 10, check_e9f8a6ff89a5_5 11, check_e9f8a6ff89a5_5 12) = (false, true, true) := by decide

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文
第三十条　省人民政府财政、教育、人力资源社会保障等部门应当完善职业学校资助资金管理制度，规范资金管理使用。
公办高等职业学校应当从事业收入中足额提取百分之四至百分之六的经费用于资助学生，公办中等职业学校应当从事业收入中提取一定比例的资金用于资助学生。民办职业学校应当从学费收入中提取不少于百分之五的资金，用于奖励和资助学生。
支持企业、事业单位、社会组织以及公民个人按照国家有关规定设立职业教育奖学金、助学金，奖励优秀学生，资助经济困难的学生。
比例下限 · 「不少于百分之五」
-/
def check_9955a6bf07c3_30 := fractionMin 5 100
theorem rule_9955a6bf07c3_30 (total part : Nat) :
    check_9955a6bf07c3_30 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_9955a6bf07c3_30 100 4, check_9955a6bf07c3_30 100 5, check_9955a6bf07c3_30 100 6, check_9955a6bf07c3_30 0 0, check_9955a6bf07c3_30 100 101) =
    (false, true, true, false, false) := by decide

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文
第十条　行为人或者其近亲属可以向行为发生地的县级见义勇为确认机构申请确认见义勇为；行为人所在单位、基层群众性自治组织和其他人员可以向行为发生地的县级见义勇为确认机构举荐确认见义勇为。无申请人、举荐人的，县级以上见义勇为确认机构应当根据掌握的信息到见义勇为发生地调查核实、确认。
公安机关在处理治安案件和刑事案件时发现见义勇为行为的，应当告知见义勇为行为人享有申报的权利，并通知见义勇为确认机构。
申请、举荐确认见义勇为的，应当提供真实材料，并自行为发生之日起提出，一般情况不超过两年。
数量上限 · 「不超过两年」
-/
def check_fd11b7e61055_10 := ceilingMet 2
theorem rule_fd11b7e61055_10 (actual : Nat) : check_fd11b7e61055_10 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_fd11b7e61055_10 1, check_fd11b7e61055_10 2, check_fd11b7e61055_10 3) = (true, true, false) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文
第三十四条　违反本条例第六条、第十五条规定的，责令限期改正，拒不改正的，可以处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_ecb8dece76b6_34 := ceilingMet 100000
theorem rule_ecb8dece76b6_34 (actual : Nat) : check_ecb8dece76b6_34 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_ecb8dece76b6_34 99999, check_ecb8dece76b6_34 100000, check_ecb8dece76b6_34 100001) = (true, true, false) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文
第七十八条　违反本条例第二十三条第二款规定的，由县级以上人民政府指定的部门按照职责分工责令改正，没收违法所得，并处货值金额一倍以上五倍以下的罚款；情节严重的，由县级以上人民政府经济综合宏观调控、工业信息或者市场监管部门提出意见，报请有批准权的人民政府批准，责令停业、关闭。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_346715be7abf_78 := scaledBand 1 5
theorem rule_346715be7abf_78 (base paid : Nat) :
    check_346715be7abf_78 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_346715be7abf_78 101 100, check_346715be7abf_78 101 101, check_346715be7abf_78 101 505, check_346715be7abf_78 101 506, check_346715be7abf_78 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第二十三条　对道路进行维修、养护等作业时，应当遵守下列规定：
（一）避开交通流量高峰期；
（二）划出作业区，并设置路栏，白天在作业区来车方向不少于50米、夜间在不少于100米的地点设置反光的施工标志或者危险警告标志；
（三）作业人员穿戴反光服饰。
数量下限 · 「不少于50米」
-/
def check_38af5d638033_23 := floorMet 50
theorem rule_38af5d638033_23 (actual : Nat) : check_38af5d638033_23 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_38af5d638033_23 49, check_38af5d638033_23 50, check_38af5d638033_23 51) = (false, true, true) := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文
第十五条　驾驶机动车有下列行为之一的，处以50元罚款：
（一）不在机动车道内行驶的；
（二）违反规定使用专用车道的；
（三）不按规定车道行驶的；
（四）在同车道行驶中，不按规定与前车保持必要的安全距离的；
（五）通过交叉路口遇停止信号时，停在停止线以内或者无停止线停在路口内的；
（六）不按除指挥灯信号以外的交通信号规定通行的；
（七）拨打接听手持电话、观看电视或者有其他妨碍安全驾驶行为的；
（八）不按规定使用灯光的；
（九）道路养护施工作业车辆、机械作业时未开启示警灯和危险报警闪光灯的；
（十）驾驶人未按规定使用安全带的；
（十一）摩托车后座乘坐不满12周岁未成年人或者驾驶轻便摩托车载人的；
（十二）在车门、车厢没有关好时行车的；
（十三）客运机动车违反规定载货的；
（十四）未按规定鸣喇叭示意的；
（十五）在禁止鸣喇叭的区域或者路段鸣喇叭的；
（十六）机动车喷涂、粘贴标识或者车身广告影响安全驾驶以及在机动车驾驶室的前后窗范围内悬挂、放置妨碍驾驶人视线物品的；
（十七）连续驾驶机动车超过4小时，其间停车休息时间少于20分钟的；
（十八）驾驶证被依法扣留期间仍驾驶机动车的；
（十九）违法记分达到12分仍驾驶拖拉机、摩托车的；
（二十）拖拉机驶入大中城市中心城区内道路的；
（二十一）超过规定时速50％以下的；
（二十二）违反禁令标志、禁止标线、警告标志或者警告标线指示的。
未满周岁 · 「不满12周岁」
-/
def check_7470114e96e0_15 := younger 12
theorem rule_7470114e96e0_15 (actual : Nat) : check_7470114e96e0_15 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_7470114e96e0_15 11, check_7470114e96e0_15 12, check_7470114e96e0_15 13) = (true, false, false) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第十八条　邮政企业寄递邮件，应当符合邮政管理部门规定的寄递时限和服务规范。国务院邮政管理部门对省内寄递时限和服务规范未作规定的，由省人民政府规定。
乡、镇人民政府所在地邮政营业网点每周营业时间不得少于五天且逢赶集日应当营业。
邮政企业应当按照国家规定将汇款通知单送达收款人；收款人在规定期限内提出兑付要求的，应当及时足额兑付。
数量下限 · 「不得少于五天」
-/
def check_9f258ebe6e1e_18 := floorMet 5
theorem rule_9f258ebe6e1e_18 (actual : Nat) : check_9f258ebe6e1e_18 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_9f258ebe6e1e_18 4, check_9f258ebe6e1e_18 5, check_9f258ebe6e1e_18 6) = (false, true, true) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第三十五条　经营快递业务的企业停止经营的，应当提前十日向社会公告，书面告知邮政管理部门，交回快递业务经营许可证，并依法妥善处理尚未投递的快件。
经营快递业务的企业或者其分支机构因不可抗力或者其他特殊原因暂停快递服务的，应当及时向邮政管理部门报告，向社会公告暂停服务的原因和期限，并依法妥善处理尚未投递的快件。
提前量 · 「提前十日」
-/
def check_9f258ebe6e1e_35 := leadDifference 10
theorem rule_9f258ebe6e1e_35 (actual : Nat) : check_9f258ebe6e1e_35 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_9f258ebe6e1e_35 9, check_9f258ebe6e1e_35 10, check_9f258ebe6e1e_35 11) = (-1, 0, 1) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第五十三条　有本条例第四十五条第二项行为的，由邮政管理部门处五千元以下的罚款，并没收非法仿印的邮票图案制品和违法所得。
罚款上限 · 「五千元以下的罚款」
-/
def check_9f258ebe6e1e_53 := ceilingMet 500000
theorem rule_9f258ebe6e1e_53 (actual : Nat) : check_9f258ebe6e1e_53 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_9f258ebe6e1e_53 499999, check_9f258ebe6e1e_53 500000, check_9f258ebe6e1e_53 500001) = (true, true, false) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第四十条　整体项目特许经营期限最长为20年，单个项目特许经营期限最长为15年。
数量上限 · 「最长为20年」
-/
def check_5398ec2875e1_40 := ceilingMet 20
theorem rule_5398ec2875e1_40 (actual : Nat) : check_5398ec2875e1_40 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_5398ec2875e1_40 19, check_5398ec2875e1_40 20, check_5398ec2875e1_40 21) = (true, true, false) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第十六条　食品生产经营者召回食品应当制作召回记录，召回记录应当包含召回食品名称、商标、规格、数量、批次、生产日期、召回人、召回原因等内容。记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_fe71c29d6ed8_16 := floorMet 2
theorem rule_fe71c29d6ed8_16 (actual : Nat) : check_fe71c29d6ed8_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fe71c29d6ed8_16 1, check_fe71c29d6ed8_16 2, check_fe71c29d6ed8_16 3) = (false, true, true) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第二十条　产生餐厨废弃食用油脂的食品经营者、集中用餐单位应当将餐厨废弃食用油脂提供给经依法许可的收集、运输、处置单位，并建立产生和处理情况台账，台账保存期限不得少于二年。
食品生产经营者不得将餐厨废弃食用油脂作为食用油脂生产、销售或者使用。
数量下限 · 「不得少于二年」
-/
def check_fe71c29d6ed8_20 := floorMet 2
theorem rule_fe71c29d6ed8_20 (actual : Nat) : check_fe71c29d6ed8_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fe71c29d6ed8_20 1, check_fe71c29d6ed8_20 2, check_fe71c29d6ed8_20 3) = (false, true, true) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第二十六条　从事食用农产品批发业务的销售企业，应当建立销售记录制度，记录批发食用农产品的名称、数量、销售日期以及购货者的名称、地址、联系方式等内容，并保存相关凭证。记录和凭证保存期限不得少于六个月。
数量下限 · 「不得少于六个月」
-/
def check_fe71c29d6ed8_26 := floorMet 6
theorem rule_fe71c29d6ed8_26 (actual : Nat) : check_fe71c29d6ed8_26 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_fe71c29d6ed8_26 5, check_fe71c29d6ed8_26 6, check_fe71c29d6ed8_26 7) = (false, true, true) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第二十八条　提供食用农产品贮存服务的经营者应当按照食品安全的要求贮存食品，履行下列管理职责：
（一）建立食用农产品贮存档案，如实记录贮存食用农产品所有人的名称、营业执照或者身份证明、联系方式、贮存的主要品种、进货渠道、产地等信息；
（二）查验贮存食用农产品合格证明文件，建立进出库台账，记录食用农产品的品名、产地、贮存日期、出库日期，进出库台账保存期限不得少于二年；
（三）保证贮存、运输和装卸食用农产品的容器、工具和设备安全、无害，保持清洁，防止污染，不得将食用农产品与有毒、有害物品一同贮存、运输；
（四）定期检查库存产品，发现食用农产品销售者有违法行为的，应当及时制止并立即报告所在地县级人民政府市场监督管理部门；
（五）法律、法规规定的其他职责。
数量下限 · 「不得少于二年」
-/
def check_fe71c29d6ed8_28 := floorMet 2
theorem rule_fe71c29d6ed8_28 (actual : Nat) : check_fe71c29d6ed8_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fe71c29d6ed8_28 1, check_fe71c29d6ed8_28 2, check_fe71c29d6ed8_28 3) = (false, true, true) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第三十八条　食品生产加工小作坊、小餐饮应当建立食品原料、食品添加剂、食品相关产品进货查验记录制度，索取、查验供货者的许可证和产品合格证明等相关文件。食品生产加工小作坊还应当建立销售记录制度。记录保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_fe71c29d6ed8_38 := floorMet 2
theorem rule_fe71c29d6ed8_38 (actual : Nat) : check_fe71c29d6ed8_38 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fe71c29d6ed8_38 1, check_fe71c29d6ed8_38 2, check_fe71c29d6ed8_38 3) = (false, true, true) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第四十七条　食品摊贩的生产经营活动应当符合下列要求：
（一）有符合卫生要求的食品销售、餐饮服务设施和废弃物收集设施；
（二）食品原料、食品添加剂、食品包装材料符合食品安全标准；
（三）用于食品生产经营的工具、用具、容器等符合法律、法规的要求及食品安全标准；
（四）用水符合国家生活饮用水卫生标准；
（五）按照要求对餐饮具进行清洗、消毒或者使用符合国家标准的餐饮具；
（六）在显著位置公示备案证明材料和从业人员健康证明；
（七）配备防蝇、防鼠、防尘、保洁设施。
食品摊贩应当留存采购的食品、食品添加剂、食品相关产品凭证，凭证保存期限不得少于六十日。
数量下限 · 「不得少于六十日」
-/
def check_fe71c29d6ed8_47 := floorMet 60
theorem rule_fe71c29d6ed8_47 (actual : Nat) : check_fe71c29d6ed8_47 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_fe71c29d6ed8_47 59, check_fe71c29d6ed8_47 60, check_fe71c29d6ed8_47 61) = (false, true, true) := by decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文
第八条　食盐定点批发企业应当从食盐定点生产企业或者其他食盐定点批发企业购进食盐，食盐零售经营者应当从食盐定点批发企业购进食盐。食盐定点批发企业和食盐零售经营者应当查验供货者相关许可证和出厂食盐质量检测报告，取得增值税发票。
食盐定点批发企业应当建立食盐采购记录制度。如实记录购进食盐的品种、名称、规格、数量、生产日期或者生产批号、保质期、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证。
食盐定点批发企业应当建立食盐销售记录制度。如实记录销售食盐的品种、名称、规格、数量、生产日期或者生产批号、保质期、销售日期以及购货者名称、地址、联系方式等内容，并保存相关凭证。
食盐采购、销售的记录和相关凭证保存期限不得少于2年。
数量下限 · 「不得少于2年」
-/
def check_573fc46674df_8 := floorMet 2
theorem rule_573fc46674df_8 (actual : Nat) : check_573fc46674df_8 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_573fc46674df_8 1, check_573fc46674df_8 2, check_573fc46674df_8 3) = (false, true, true) := by decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文
第二十五条　违反本条例第六条规定的，由县级以上人民政府市场监管部门予以取缔，没收违法生产经营的食盐和违法所得。违法生产经营的食盐货值金额不足1万元的，并可处以5万元以下罚款；货值金额1万元以上的，并处以货值金额5倍以上10倍以下罚款。
倍数罚款 · 「5倍以上10倍以下罚款」
-/
def check_573fc46674df_25 := scaledBand 5 10
theorem rule_573fc46674df_25 (base paid : Nat) :
    check_573fc46674df_25 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_573fc46674df_25 101 504, check_573fc46674df_25 101 505, check_573fc46674df_25 101 1010, check_573fc46674df_25 101 1011, check_573fc46674df_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文
第二十八条　违反本条例第十一条规定，食盐定点批发企业批发的加碘食盐碘含量不符合本省执行的国家标准的，由县级以上人民政府市场监管部门责令停止出售，并责令召回，没收违法所得，并可处以该盐产品价值3倍以下罚款；情节严重的，由市场监管部门吊销食盐定点批发企业证书。
违反本条例第十一条规定，食盐零售经营者销售的加碘食盐碘含量不符合本省执行的国家标准的，由县级以上人民政府市场监管部门责令停止出售，没收其违法经营的盐产品和违法所得，并可处以该盐产品价值3倍以下罚款。
违反本条例第十一条规定，经营者销售的加碘食盐包装标注的碘含量不符合本省执行的国家标准的，由县级以上人民政府市场监管部门责令改正；拒不改正的，处以2000元以下罚款。
罚款上限 · 「2000元以下罚款」
-/
def check_573fc46674df_28 := ceilingMet 200000
theorem rule_573fc46674df_28 (actual : Nat) : check_573fc46674df_28 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_573fc46674df_28 199999, check_573fc46674df_28 200000, check_573fc46674df_28 200001) = (true, true, false) := by decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文
第二十九条　违反本条例第十三条规定，有下列情形之一的，由县级以上人民政府市场监管部门责令改正；拒不改正的，处以2000元以下罚款：
（一）食盐定点批发企业未通过网络等方式向社会公布未加碘食盐销售网点名称、地址、联系方式的；
（二）未加碘食盐的零售经营者未在经营场所对消费未加碘食盐作出专门提示的。
罚款上限 · 「2000元以下罚款」
-/
def check_573fc46674df_29 := ceilingMet 200000
theorem rule_573fc46674df_29 (actual : Nat) : check_573fc46674df_29 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_573fc46674df_29 199999, check_573fc46674df_29 200000, check_573fc46674df_29 200001) = (true, true, false) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第十一条　高速公路养护作业应当科学调度、统筹安排，确定合理的施工时间和工期，减少对车辆通行的影响。
高速公路经营者组织实施高速公路中修、大修或者改建工程项目的，应当提前十五日将高速公路保畅方案报送高速公路管理机构和公安机关交通管理部门备案，并在工程项目开工之日前五日向社会公告。需要对高速公路双向全幅封闭、单向全幅封闭借用对向车道分流车辆或者占用单向一个车道作业的路段在二公里以上且作业期限超过三十日的，高速公路经营者应当将制定的养护施工组织方案和保畅方案报请高速公路管理机构和公安机关交通管理部门同意；除紧急情况外，在养护作业开始之日前五日将施工路段、施工时间、车辆分流路线等信息通过公共媒体向社会公告，并在施工路段前方及相关入口处设置公告牌。
提前量 · 「提前十五日」
-/
def check_286b61528f3a_11 := leadDifference 15
theorem rule_286b61528f3a_11 (actual : Nat) : check_286b61528f3a_11 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_286b61528f3a_11 14, check_286b61528f3a_11 15, check_286b61528f3a_11 16) = (-1, 0, 1) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第二十六条　高速公路用地范围包括：
（一）高速公路及其匝道、连接线边沟外缘起不少于一米的区域；
（二）高速公路及其匝道、连接线无边沟的，为路缘石外缘起不少于五米的区域；
（三）高速公路桥梁为桥梁垂直投影面外缘起不少于一米的区域；
（四）高速公路收费站、服务区、固定超限检测站点、养护及管理用房等设施用地。
前款规定的高速公路用地范围有征地界限的，从其界限。
数量下限 · 「不少于五米」
-/
def check_286b61528f3a_26 := floorMet 5
theorem rule_286b61528f3a_26 (actual : Nat) : check_286b61528f3a_26 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_286b61528f3a_26 4, check_286b61528f3a_26 5, check_286b61528f3a_26 6) = (false, true, true) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第二十九条　除保护高速公路需要外，禁止在高速公路建筑控制区内修建、扩建建筑物和地面构筑物或者未经许可埋设管道、电缆等设施。
在高速公路建筑控制区外修建、扩建的建筑物和地面构筑物以及其他设施不得遮挡高速公路标志，不得妨碍安全视距。
新建村镇、开发区、学校和货物集散地、大型商业网点、农贸市场等公共场所，与高速公路建筑控制区边界外缘的距离不得少于五十米。
数量下限 · 「不得少于五十米」
-/
def check_286b61528f3a_29 := floorMet 50
theorem rule_286b61528f3a_29 (actual : Nat) : check_286b61528f3a_29 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_286b61528f3a_29 49, check_286b61528f3a_29 50, check_286b61528f3a_29 51) = (false, true, true) := by decide

end LocalLaw.Supplement
