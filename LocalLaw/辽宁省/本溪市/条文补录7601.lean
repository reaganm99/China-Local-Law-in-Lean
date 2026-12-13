import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第四条（节选）　制定地方性法规应当符合本地区的具体情况和实际需要，
正向行为及其限定核对
-/
def check_d80fd827f5dc_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "本地区的具体情况和实际需要"⟩
theorem rule_d80fd827f5dc_4 (e : Evidence) :
    review check_d80fd827f5dc_4 e = .fulfilled ∨ review check_d80fd827f5dc_4 e = .exercised ∨
      review check_d80fd827f5dc_4 e = .prohibited ↔ occurred check_d80fd827f5dc_4 e :=
  event_iff check_d80fd827f5dc_4 e
example : tests check_d80fd827f5dc_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_d80fd827f5dc_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_d80fd827f5dc_5 (e : Evidence) :
    review check_d80fd827f5dc_5 e = .fulfilled ∨ review check_d80fd827f5dc_5 e = .exercised ∨
      review check_d80fd827f5dc_5 e = .prohibited ↔ occurred check_d80fd827f5dc_5 e :=
  event_iff check_d80fd827f5dc_5 e
example : tests check_d80fd827f5dc_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第八条（节选）　建设项目的集中供热设施应当纳入配套设施，
正向行为及其限定核对
-/
def check_d01c37a854c2_8 : Rule :=
  ⟨"建设项目的集中供热设施", .duty, none, "纳入", "配套设施"⟩
theorem rule_d01c37a854c2_8 (e : Evidence) :
    review check_d01c37a854c2_8 e = .fulfilled ∨ review check_d01c37a854c2_8 e = .exercised ∨
      review check_d01c37a854c2_8 e = .prohibited ↔ occurred check_d01c37a854c2_8 e :=
  event_iff check_d01c37a854c2_8 e
example : tests check_d01c37a854c2_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三十条（节选）　餐饮服务场所，应当具备上下水和其他环境卫生设施。
正向行为及其限定核对
-/
def check_706c2240a204_30 : Rule :=
  ⟨"餐饮服务场所，", .duty, none, "具备", "上下水和其他环境卫生设施"⟩
theorem rule_706c2240a204_30 (e : Evidence) :
    review check_706c2240a204_30 e = .fulfilled ∨ review check_706c2240a204_30 e = .exercised ∨
      review check_706c2240a204_30 e = .prohibited ↔ occurred check_706c2240a204_30 e :=
  event_iff check_706c2240a204_30 e
example : tests check_706c2240a204_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第十五条（节选）　房产交易，双方当事人应当使用国家规定的房产交易合同示范文本。
正向行为及其限定核对
-/
def check_20d1ccc376ad_15 : Rule :=
  ⟨"房产交易，双方当事人", .duty, none, "使用", "国家规定的房产交易合同示范文本"⟩
theorem rule_20d1ccc376ad_15 (e : Evidence) :
    review check_20d1ccc376ad_15 e = .fulfilled ∨ review check_20d1ccc376ad_15 e = .exercised ∨
      review check_20d1ccc376ad_15 e = .prohibited ↔ occurred check_20d1ccc376ad_15 e :=
  event_iff check_20d1ccc376ad_15 e
example : tests check_20d1ccc376ad_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第二十条（节选）　享受国家优惠政策的居民住宅销售价格，应当实行政府指导价或政府定价。
正向行为及其限定核对
-/
def check_20d1ccc376ad_20 : Rule :=
  ⟨"享受国家优惠政策的居民住宅销售价格，", .duty, none, "实行", "政府指导价或政府定价"⟩
theorem rule_20d1ccc376ad_20 (e : Evidence) :
    review check_20d1ccc376ad_20 e = .fulfilled ∨ review check_20d1ccc376ad_20 e = .exercised ∨
      review check_20d1ccc376ad_20 e = .prohibited ↔ occurred check_20d1ccc376ad_20 e :=
  event_iff check_20d1ccc376ad_20 e
example : tests check_20d1ccc376ad_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第二十六条（节选）　装饰装修企业使用的装饰装修材料应当符合国家规定的强制性标准，
正向行为及其限定核对
-/
def check_41179af19f2f_26 : Rule :=
  ⟨"装饰装修企业使用的装饰装修材料", .duty, none, "符合", "国家规定的强制性标准"⟩
theorem rule_41179af19f2f_26 (e : Evidence) :
    review check_41179af19f2f_26 e = .fulfilled ∨ review check_41179af19f2f_26 e = .exercised ∨
      review check_41179af19f2f_26 e = .prohibited ↔ occurred check_41179af19f2f_26 e :=
  event_iff check_41179af19f2f_26 e
example : tests check_41179af19f2f_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第二十七条（节选）　公共建筑室内装饰装修工程使用的装饰装修材料，装修人应当委托具有资质的检测机构进行质量检测，
正向行为及其限定核对
-/
def check_41179af19f2f_27 : Rule :=
  ⟨"公共建筑室内装饰装修工程使用的装饰装修材料，装修人", .duty, none, "委托", "具有资质的检测机构进行质量检测"⟩
theorem rule_41179af19f2f_27 (e : Evidence) :
    review check_41179af19f2f_27 e = .fulfilled ∨ review check_41179af19f2f_27 e = .exercised ∨
      review check_41179af19f2f_27 e = .prohibited ↔ occurred check_41179af19f2f_27 e :=
  event_iff check_41179af19f2f_27 e
example : tests check_41179af19f2f_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第二十六条（节选）　在划定的城下采煤区域内，未经技术论证，不得进行永久性建设。
禁止行为与对象同案核对
-/
def check_2665932de1b0_26 : Rule :=
  ⟨"在划定的城下采煤区域内，未经技术论证，", .ban, none, "进行", "永久性建设"⟩
theorem rule_2665932de1b0_26 (e : Evidence) :
    review check_2665932de1b0_26 e = .fulfilled ∨ review check_2665932de1b0_26 e = .exercised ∨
      review check_2665932de1b0_26 e = .prohibited ↔ occurred check_2665932de1b0_26 e :=
  event_iff check_2665932de1b0_26 e
example : tests check_2665932de1b0_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第十条（节选）　地方各级人民政府应当积极发展劳动密集型产业和服务业，
正向行为及其限定核对
-/
def check_95bc22e31300_10 : Rule :=
  ⟨"地方各级人民政府", .duty, (some "积极"), "发展", "劳动密集型产业和服务业"⟩
theorem rule_95bc22e31300_10 (e : Evidence) :
    review check_95bc22e31300_10 e = .fulfilled ∨ review check_95bc22e31300_10 e = .exercised ∨
      review check_95bc22e31300_10 e = .prohibited ↔ occurred check_95bc22e31300_10 e :=
  event_iff check_95bc22e31300_10 e
example : tests check_95bc22e31300_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第二十五条（节选）　对见义勇为和紧急现场救护中表现突出的人员，相关部门应当给予表彰奖励。
正向行为及其限定核对
-/
def check_757fea11c5aa_25 : Rule :=
  ⟨"对见义勇为和紧急现场救护中表现突出的人员，相关部门", .duty, none, "给予", "表彰奖励"⟩
theorem rule_757fea11c5aa_25 (e : Evidence) :
    review check_757fea11c5aa_25 e = .fulfilled ∨ review check_757fea11c5aa_25 e = .exercised ∨
      review check_757fea11c5aa_25 e = .prohibited ↔ occurred check_757fea11c5aa_25 e :=
  event_iff check_757fea11c5aa_25 e
example : tests check_757fea11c5aa_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第八条（节选）　枫树的保护管理及宣传教育工作应当纳入市、县（区）、乡镇（街道办事处）目标责任制考核和领导干部自然资源保护离任审计内容。
正向行为及其限定核对
-/
def check_3a9ad7149e42_8 : Rule :=
  ⟨"枫树的保护管理及宣传教育工作", .duty, none, "纳入", "市、县（区）、乡镇（街道办事处）目标责任制考核和领导干部自然资源保护离任审计内容"⟩
theorem rule_3a9ad7149e42_8 (e : Evidence) :
    review check_3a9ad7149e42_8 e = .fulfilled ∨ review check_3a9ad7149e42_8 e = .exercised ∨
      review check_3a9ad7149e42_8 e = .prohibited ↔ occurred check_3a9ad7149e42_8 e :=
  event_iff check_3a9ad7149e42_8 e
example : tests check_3a9ad7149e42_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第三十条（节选）　残疾人参加有关部门组织的文体活动，有工作单位的，单位应当保证其工资和福利待遇不受影响；
正向行为及其限定核对
-/
def check_c08150552c65_30 : Rule :=
  ⟨"残疾人参加有关部门组织的文体活动，有工作单位的，单位", .duty, none, "保证", "其工资和福利待遇不受影响"⟩
theorem rule_c08150552c65_30 (e : Evidence) :
    review check_c08150552c65_30 e = .fulfilled ∨ review check_c08150552c65_30 e = .exercised ∨
      review check_c08150552c65_30 e = .prohibited ↔ occurred check_c08150552c65_30 e :=
  event_iff check_c08150552c65_30 e
example : tests check_c08150552c65_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十六条（节选）　乡（镇）人民政府、街道办事处应当确定气象协理员，
正向行为及其限定核对
-/
def check_85c3ef75d930_26 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", .duty, none, "确定", "气象协理员"⟩
theorem rule_85c3ef75d930_26 (e : Evidence) :
    review check_85c3ef75d930_26 e = .fulfilled ∨ review check_85c3ef75d930_26 e = .exercised ∨
      review check_85c3ef75d930_26 e = .prohibited ↔ occurred check_85c3ef75d930_26 e :=
  event_iff check_85c3ef75d930_26 e
example : tests check_85c3ef75d930_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十五条（节选）　在河道管理范围内进行可能影响水环境质量的活动，水行政主管部门在批准前应当征得环保部门意见。
正向行为及其限定核对
-/
def check_cc71a3922a2c_15 : Rule :=
  ⟨"在河道管理范围内进行可能影响水环境质量的活动，水行政主管部门在批准前", .duty, none, "征得", "环保部门意见"⟩
theorem rule_cc71a3922a2c_15 (e : Evidence) :
    review check_cc71a3922a2c_15 e = .fulfilled ∨ review check_cc71a3922a2c_15 e = .exercised ∨
      review check_cc71a3922a2c_15 e = .prohibited ↔ occurred check_cc71a3922a2c_15 e :=
  event_iff check_cc71a3922a2c_15 e
example : tests check_cc71a3922a2c_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十三条（节选）　企业应当采用资源利用率高、污染物排放量少的工艺、设备以及废弃物综合利用技术和污染物无害化处理技术，
正向行为及其限定核对
-/
def check_bc8565d3c73d_33 : Rule :=
  ⟨"企业", .duty, none, "采用", "资源利用率高、污染物排放量少的工艺、设备以及废弃物综合利用技术和污染物无害化处理技术"⟩
theorem rule_bc8565d3c73d_33 (e : Evidence) :
    review check_bc8565d3c73d_33 e = .fulfilled ∨ review check_bc8565d3c73d_33 e = .exercised ∨
      review check_bc8565d3c73d_33 e = .prohibited ↔ occurred check_bc8565d3c73d_33 e :=
  event_iff check_bc8565d3c73d_33 e
example : tests check_bc8565d3c73d_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三十一条（节选）　各银行对研究开发机构和科学技术企业，应当给予贷款支持，
正向行为及其限定核对
-/
def check_01507dc4aa16_31 : Rule :=
  ⟨"各银行对研究开发机构和科学技术企业，", .duty, none, "给予", "贷款支持"⟩
theorem rule_01507dc4aa16_31 (e : Evidence) :
    review check_01507dc4aa16_31 e = .fulfilled ∨ review check_01507dc4aa16_31 e = .exercised ∨
      review check_01507dc4aa16_31 e = .prohibited ↔ occurred check_01507dc4aa16_31 e :=
  event_iff check_01507dc4aa16_31 e
example : tests check_01507dc4aa16_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十四条（节选）　传承和弘扬红色文化应当尊重历史史实，
正向行为及其限定核对
-/
def check_1358dffe842e_14 : Rule :=
  ⟨"传承和弘扬红色文化", .duty, none, "尊重", "历史史实"⟩
theorem rule_1358dffe842e_14 (e : Evidence) :
    review check_1358dffe842e_14 e = .fulfilled ∨ review check_1358dffe842e_14 e = .exercised ∨
      review check_1358dffe842e_14 e = .prohibited ↔ occurred check_1358dffe842e_14 e :=
  event_iff check_1358dffe842e_14 e
example : tests check_1358dffe842e_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第六条（节选）　绿色矿山建设应当纳入市、县国土空间规划和矿产资源总体规划。
正向行为及其限定核对
-/
def check_04824f619835_6 : Rule :=
  ⟨"绿色矿山建设", .duty, none, "纳入", "市、县国土空间规划和矿产资源总体规划"⟩
theorem rule_04824f619835_6 (e : Evidence) :
    review check_04824f619835_6 e = .fulfilled ∨ review check_04824f619835_6 e = .exercised ∨
      review check_04824f619835_6 e = .prohibited ↔ occurred check_04824f619835_6 e :=
  event_iff check_04824f619835_6 e
example : tests check_04824f619835_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第三十一条（节选）　矿山地质环境治理修复基金提取、使用信息应当列入矿业权人勘查开采信息公示系统。
正向行为及其限定核对
-/
def check_04824f619835_31 : Rule :=
  ⟨"矿山地质环境治理修复基金提取、使用信息", .duty, none, "列入", "矿业权人勘查开采信息公示系统"⟩
theorem rule_04824f619835_31 (e : Evidence) :
    review check_04824f619835_31 e = .fulfilled ∨ review check_04824f619835_31 e = .exercised ∨
      review check_04824f619835_31 e = .prohibited ↔ occurred check_04824f619835_31 e :=
  event_iff check_04824f619835_31 e
example : tests check_04824f619835_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第五条（节选）　市、自治县（区）渔业行政主管部门应当做好保护和增殖野生鱼类资源工作，
正向行为及其限定核对
-/
def check_cb6c914ff5f0_5 : Rule :=
  ⟨"市、自治县（区）渔业行政主管部门", .duty, none, "做好", "保护和增殖野生鱼类资源工作"⟩
theorem rule_cb6c914ff5f0_5 (e : Evidence) :
    review check_cb6c914ff5f0_5 e = .fulfilled ∨ review check_cb6c914ff5f0_5 e = .exercised ∨
      review check_cb6c914ff5f0_5 e = .prohibited ↔ occurred check_cb6c914ff5f0_5 e :=
  event_iff check_cb6c914ff5f0_5 e
example : tests check_cb6c914ff5f0_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第五条（节选）　非税收入应当纳入综合财政预算，
正向行为及其限定核对
-/
def check_2626df5d829c_5 : Rule :=
  ⟨"非税收入", .duty, none, "纳入", "综合财政预算"⟩
theorem rule_2626df5d829c_5 (e : Evidence) :
    review check_2626df5d829c_5 e = .fulfilled ∨ review check_2626df5d829c_5 e = .exercised ∨
      review check_2626df5d829c_5 e = .prohibited ↔ occurred check_2626df5d829c_5 e :=
  event_iff check_2626df5d829c_5 e
example : tests check_2626df5d829c_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第二十条（节选）　执收单位不得使用非法票据收费，
禁止行为与对象同案核对
-/
def check_2626df5d829c_20 : Rule :=
  ⟨"执收单位", .ban, none, "使用", "非法票据收费"⟩
theorem rule_2626df5d829c_20 (e : Evidence) :
    review check_2626df5d829c_20 e = .fulfilled ∨ review check_2626df5d829c_20 e = .exercised ∨
      review check_2626df5d829c_20 e = .prohibited ↔ occurred check_2626df5d829c_20 e :=
  event_iff check_2626df5d829c_20 e
example : tests check_2626df5d829c_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第二十五条（节选）　执收单位应当自觉接受相关部门的监督、检查，
正向行为及其限定核对
-/
def check_2626df5d829c_25 : Rule :=
  ⟨"执收单位", .duty, (some "自觉"), "接受", "相关部门的监督、检查"⟩
theorem rule_2626df5d829c_25 (e : Evidence) :
    review check_2626df5d829c_25 e = .fulfilled ∨ review check_2626df5d829c_25 e = .exercised ∨
      review check_2626df5d829c_25 e = .prohibited ↔ occurred check_2626df5d829c_25 e :=
  event_iff check_2626df5d829c_25 e
example : tests check_2626df5d829c_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第二十四条（节选）　列入一般保护对象的工业遗产，应当实行原真性保护，
正向行为及其限定核对
-/
def check_316188302870_24 : Rule :=
  ⟨"列入一般保护对象的工业遗产，", .duty, none, "实行", "原真性保护"⟩
theorem rule_316188302870_24 (e : Evidence) :
    review check_316188302870_24 e = .fulfilled ∨ review check_316188302870_24 e = .exercised ∨
      review check_316188302870_24 e = .prohibited ↔ occurred check_316188302870_24 e :=
  event_iff check_316188302870_24 e
example : tests check_316188302870_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第八条（节选）　环城森林公园的管理、维护资金应当纳入本级财政预算。
正向行为及其限定核对
-/
def check_98ce71ba8d75_8 : Rule :=
  ⟨"环城森林公园的管理、维护资金", .duty, none, "纳入", "本级财政预算"⟩
theorem rule_98ce71ba8d75_8 (e : Evidence) :
    review check_98ce71ba8d75_8 e = .fulfilled ∨ review check_98ce71ba8d75_8 e = .exercised ∨
      review check_98ce71ba8d75_8 e = .prohibited ↔ occurred check_98ce71ba8d75_8 e :=
  event_iff check_98ce71ba8d75_8 e
example : tests check_98ce71ba8d75_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
