import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第二十六条（节选）　冶金、石化和化工行业中有重大生态环境风险，建设地点敏感，且持续排放重金属或者持久性有机污染物的建设项目，在运行过程中产生不符合经审批的生态环境影响报告书情形的，应当开展生态环境影响后评价工作。
条件与规范方向核对
-/
def check_53686dbd0bf8_26 : Rule :=
  ⟨"冶金、石化和化工行业中有重大生态环境风险，建设地点敏感，且持续排放重金属或者持久性有机污染物的建设项目，在运行过程中产生不符合经审批的生态环境影响报告书情形", .condition, "", .duty, "开展生态环境影响后评价工作"⟩
theorem rule_53686dbd0bf8_26 (e : Evidence) :
    (review check_53686dbd0bf8_26 e = .missing ∨ review check_53686dbd0bf8_26 e = .prohibited) ↔
    conflict check_53686dbd0bf8_26 e := conflict_iff check_53686dbd0bf8_26 e
example : tests check_53686dbd0bf8_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第六十条（节选）　报请批准的地方性法规、自治条例和单行条例在列入常务委员会会议议程后，交付表决前，报请机关要求撤回的，应当说明理由，经常务委员会主任会议同意，对该地方性法规、自治条例和单行条例的审查即行终止。
条件与规范方向核对
-/
def check_da16ed88b4cb_60 : Rule :=
  ⟨"报请批准的地方性法规、自治条例和单行条例在列入常务委员会会议议程后，交付表决前，报请机关要求撤回", .condition, "", .duty, "说明理由，经常务委员会主任会议同意，对该地方性法规、自治条例和单行条例的审查即行终止"⟩
theorem rule_da16ed88b4cb_60 (e : Evidence) :
    (review check_da16ed88b4cb_60 e = .missing ∨ review check_da16ed88b4cb_60 e = .prohibited) ↔
    conflict check_da16ed88b4cb_60 e := conflict_iff check_da16ed88b4cb_60 e
example : tests check_da16ed88b4cb_60 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十二条（节选）　盟工作委员会召开会议时，盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院的负责人应当列席会议。
事项发生阶段核对
-/
def check_74bbc57e69f8_12 : Rule :=
  ⟨"盟工作委员会召开会议", .during, "盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院的负责人", .duty, "列席会议"⟩
theorem rule_74bbc57e69f8_12 (e : Evidence) :
    (review check_74bbc57e69f8_12 e = .missing ∨ review check_74bbc57e69f8_12 e = .prohibited) ↔
    conflict check_74bbc57e69f8_12 e := conflict_iff check_74bbc57e69f8_12 e
example : tests check_74bbc57e69f8_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第十四条（节选）　自治区人民代表大会常务委员会审议重大事项议案或者报告时，有关国家机关负责人应当到会作出说明，回答询问、听取意见。
事项发生阶段核对
-/
def check_6adf3da2e57b_14 : Rule :=
  ⟨"自治区人民代表大会常务委员会审议重大事项议案或者报告", .during, "有关国家机关负责人", .duty, "到会作出说明，回答询问、听取意见"⟩
theorem rule_6adf3da2e57b_14 (e : Evidence) :
    (review check_6adf3da2e57b_14 e = .missing ∨ review check_6adf3da2e57b_14 e = .prohibited) ↔
    conflict check_6adf3da2e57b_14 e := conflict_iff check_6adf3da2e57b_14 e
example : tests check_6adf3da2e57b_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十八条（节选）　在专门委员会会议或者代表团会议上口头答复的，有关专门委员会或者代表团应当将答复的情况向主席团报告。
条件与规范方向核对
-/
def check_f3c0ede61e6b_58 : Rule :=
  ⟨"在专门委员会会议或者代表团会议上口头答复", .condition, "有关专门委员会或者代表团", .duty, "将答复的情况向主席团报告"⟩
theorem rule_f3c0ede61e6b_58 (e : Evidence) :
    (review check_f3c0ede61e6b_58 e = .missing ∨ review check_f3c0ede61e6b_58 e = .prohibited) ↔
    conflict check_f3c0ede61e6b_58 e := conflict_iff check_f3c0ede61e6b_58 e
example : tests check_f3c0ede61e6b_58 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七十二条（节选）　代表在大会全体会议上发言的，每人可以发言两次。
条件与规范方向核对
-/
def check_f3c0ede61e6b_72 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次"⟩
theorem rule_f3c0ede61e6b_72 (e : Evidence) :
    (review check_f3c0ede61e6b_72 e = .missing ∨ review check_f3c0ede61e6b_72 e = .prohibited) ↔
    conflict check_f3c0ede61e6b_72 e := conflict_iff check_f3c0ede61e6b_72 e
example : tests check_f3c0ede61e6b_72 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第三十七条（节选）　科技成果完成单位实施职务科技成果转化，以股权形式给予个人奖励和报酬，符合国家规定条件的，个人在获得股权时可以暂不纳税，递延至股权转让时缴纳个人所得税。
条件与规范方向核对
-/
def check_f430d07044b0_37 : Rule :=
  ⟨"科技成果完成单位实施职务科技成果转化，以股权形式给予个人奖励和报酬，符合国家规定条件", .condition, "个人在获得股权时", .option, "暂不纳税，递延至股权转让时缴纳个人所得税"⟩
theorem rule_f430d07044b0_37 (e : Evidence) :
    (review check_f430d07044b0_37 e = .missing ∨ review check_f430d07044b0_37 e = .prohibited) ↔
    conflict check_f430d07044b0_37 e := conflict_iff check_f430d07044b0_37 e
example : tests check_f430d07044b0_37 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第四十一条（节选）　运输用于继续饲养或者屠宰的畜禽到达目的地后，货主或者承运人应当在三日内向启运地旗县级动物卫生监督机构报告；
事项发生阶段核对
-/
def check_5ece0de69ede_41 : Rule :=
  ⟨"运输用于继续饲养或者屠宰的畜禽到达目的地", .after, "货主或者承运人", .duty, "在三日内向启运地旗县级动物卫生监督机构报告"⟩
theorem rule_5ece0de69ede_41 (e : Evidence) :
    (review check_5ece0de69ede_41 e = .missing ∨ review check_5ece0de69ede_41 e = .prohibited) ↔
    conflict check_5ece0de69ede_41 e := conflict_iff check_5ece0de69ede_41 e
example : tests check_5ece0de69ede_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第二十三条（节选）　总承包人、承包人克扣、无故拖欠劳动者工资的，劳动保障行政部门可以责令由建设单位或者总承包人先行垫付，先行垫付的工资数额以未结清的工程款为限。
条件与规范方向核对
-/
def check_84d842b52e57_23 : Rule :=
  ⟨"总承包人、承包人克扣、无故拖欠劳动者工资", .condition, "劳动保障行政部门", .option, "责令由建设单位或者总承包人先行垫付，先行垫付的工资数额以未结清的工程款为限"⟩
theorem rule_84d842b52e57_23 (e : Evidence) :
    (review check_84d842b52e57_23 e = .missing ∨ review check_84d842b52e57_23 e = .prohibited) ↔
    conflict check_84d842b52e57_23 e := conflict_iff check_84d842b52e57_23 e
example : tests check_84d842b52e57_23 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第三十一条（节选）　既有建筑未实行供热计量收费的，热费应当按照房屋的建筑面积计收。
条件与规范方向核对
-/
def check_bf8296c44935_31 : Rule :=
  ⟨"既有建筑未实行供热计量收费", .condition, "热费", .duty, "按照房屋的建筑面积计收"⟩
theorem rule_bf8296c44935_31 (e : Evidence) :
    (review check_bf8296c44935_31 e = .missing ∨ review check_bf8296c44935_31 e = .prohibited) ↔
    conflict check_bf8296c44935_31 e := conflict_iff check_bf8296c44935_31 e
example : tests check_bf8296c44935_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二十八条（节选）　参保人员跨统筹地区流动的，个人账户余额可以转移使用。
条件与规范方向核对
-/
def check_0900a18a86fb_28 : Rule :=
  ⟨"参保人员跨统筹地区流动", .condition, "个人账户余额", .option, "转移使用"⟩
theorem rule_0900a18a86fb_28 (e : Evidence) :
    (review check_0900a18a86fb_28 e = .missing ∨ review check_0900a18a86fb_28 e = .prohibited) ↔
    conflict check_0900a18a86fb_28 e := conflict_iff check_0900a18a86fb_28 e
example : tests check_0900a18a86fb_28 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十五条（节选）　代表不在原选区居住或者不在原选举单位所在地工作的，每年至少应当回原选区或者原选举单位参加一次代表活动。
条件与规范方向核对
-/
def check_527de15b9cc5_35 : Rule :=
  ⟨"代表不在原选区居住或者不在原选举单位所在地工作", .condition, "每年至少", .duty, "回原选区或者原选举单位参加一次代表活动"⟩
theorem rule_527de15b9cc5_35 (e : Evidence) :
    (review check_527de15b9cc5_35 e = .missing ∨ review check_527de15b9cc5_35 e = .prohibited) ↔
    conflict check_527de15b9cc5_35 e := conflict_iff check_527de15b9cc5_35 e
example : tests check_527de15b9cc5_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三十一条（节选）　在紧急防汛期，防汛指挥机构行使防洪法第四十五条规定的物资调用权和紧急处置权时，有关单位和个人必须服从。
事项发生阶段核对
-/
def check_0f110ce352aa_31 : Rule :=
  ⟨"在紧急防汛期，防汛指挥机构行使防洪法第四十五条规定的物资调用权和紧急处置权", .during, "有关单位和个人", .duty, "服从"⟩
theorem rule_0f110ce352aa_31 (e : Evidence) :
    (review check_0f110ce352aa_31 e = .missing ∨ review check_0f110ce352aa_31 e = .prohibited) ↔
    conflict check_0f110ce352aa_31 e := conflict_iff check_0f110ce352aa_31 e
example : tests check_0f110ce352aa_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第三十二条（节选）　发现干旱、沙尘暴和暴雪等气象灾害征兆时，各级气象主管机构所属的气象台站应当加强监测，对灾害可能发生的区域及强度等级及时做出预报。
事项发生阶段核对
-/
def check_4fe28eddcb00_32 : Rule :=
  ⟨"发现干旱、沙尘暴和暴雪等气象灾害征兆", .during, "各级气象主管机构所属的气象台站", .duty, "加强监测，对灾害可能发生的区域及强度等级及时做出预报"⟩
theorem rule_4fe28eddcb00_32 (e : Evidence) :
    (review check_4fe28eddcb00_32 e = .missing ∨ review check_4fe28eddcb00_32 e = .prohibited) ↔
    conflict check_4fe28eddcb00_32 e := conflict_iff check_4fe28eddcb00_32 e
example : tests check_4fe28eddcb00_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第十四条（节选）　水行政主管部门的水政监察人员执行公务时，应当持证，佩戴标志。
事项发生阶段核对
-/
def check_8611bd47808c_14 : Rule :=
  ⟨"水行政主管部门的水政监察人员执行公务", .during, "", .duty, "持证，佩戴标志"⟩
theorem rule_8611bd47808c_14 (e : Evidence) :
    (review check_8611bd47808c_14 e = .missing ∨ review check_8611bd47808c_14 e = .prohibited) ↔
    conflict check_8611bd47808c_14 e := conflict_iff check_8611bd47808c_14 e
example : tests check_8611bd47808c_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第十六条（节选）　对复议决定不服的，可以在接到复议决定之日起十五日内，向人民法院起诉。
条件与规范方向核对
-/
def check_8611bd47808c_16 : Rule :=
  ⟨"对复议决定不服", .condition, "", .option, "在接到复议决定之日起十五日内，向人民法院起诉"⟩
theorem rule_8611bd47808c_16 (e : Evidence) :
    (review check_8611bd47808c_16 e = .missing ∨ review check_8611bd47808c_16 e = .prohibited) ↔
    conflict check_8611bd47808c_16 e := conflict_iff check_8611bd47808c_16 e
example : tests check_8611bd47808c_16 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三十八条（节选）　出版或者展示未出版的自治区行政区域内专题地图的，其试制样图的专业内容应当报自治区人民政府有关行政主管部门审核。
条件与规范方向核对
-/
def check_4b2772e0d3f8_38 : Rule :=
  ⟨"出版或者展示未出版的自治区行政区域内专题地图", .condition, "其试制样图的专业内容", .duty, "报自治区人民政府有关行政主管部门审核"⟩
theorem rule_4b2772e0d3f8_38 (e : Evidence) :
    (review check_4b2772e0d3f8_38 e = .missing ∨ review check_4b2772e0d3f8_38 e = .prohibited) ↔
    conflict check_4b2772e0d3f8_38 e := conflict_iff check_4b2772e0d3f8_38 e
example : tests check_4b2772e0d3f8_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第十二条（节选）　城市新区开发、旧区改造或者新建、改建、扩建道路、桥梁等市政工程和民用建筑，按照燃气发展专项规划需要配套建设管道燃气设施的，燃气设施应当与主体工程同时设计、同时施工、同时竣工验收。
条件与规范方向核对
-/
def check_ef5ac17367ca_12 : Rule :=
  ⟨"城市新区开发、旧区改造或者新建、改建、扩建道路、桥梁等市政工程和民用建筑，按照燃气发展专项规划需要配套建设管道燃气设施", .condition, "燃气设施", .duty, "与主体工程同时设计、同时施工、同时竣工验收"⟩
theorem rule_ef5ac17367ca_12 (e : Evidence) :
    (review check_ef5ac17367ca_12 e = .missing ∨ review check_ef5ac17367ca_12 e = .prohibited) ↔
    conflict check_ef5ac17367ca_12 e := conflict_iff check_ef5ac17367ca_12 e
example : tests check_ef5ac17367ca_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十六条（节选）　已投入使用但尚未划分物业管理区域，或者需要调整物业管理区域的，物业项目所在地旗县级人民政府物业行政主管部门应当会同苏木乡镇人民政府、街道办事处，在征求业主意见后予以划分或者调整，并在相应区域内显著位置进行公告。
条件与规范方向核对
-/
def check_3a4804a65aff_16 : Rule :=
  ⟨"已投入使用但尚未划分物业管理区域，或者需要调整物业管理区域", .condition, "物业项目所在地旗县级人民政府物业行政主管部门", .duty, "会同苏木乡镇人民政府、街道办事处，在征求业主意见后予以划分或者调整，并在相应区域内显著位置进行公告"⟩
theorem rule_3a4804a65aff_16 (e : Evidence) :
    (review check_3a4804a65aff_16 e = .missing ∨ review check_3a4804a65aff_16 e = .prohibited) ↔
    conflict check_3a4804a65aff_16 e := conflict_iff check_3a4804a65aff_16 e
example : tests check_3a4804a65aff_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十八条（节选）　在一个物业管理区域内，已交付使用的物业建筑面积达到百分之五十以上的，或者已交付使用的物业建筑面积达到百分之三十不足百分之五十，但使用已超过二年的，应当筹备成立业主大会。
条件与规范方向核对
-/
def check_3a4804a65aff_18 : Rule :=
  ⟨"在一个物业管理区域内，已交付使用的物业建筑面积达到百分之五十以上的，或者已交付使用的物业建筑面积达到百分之三十不足百分之五十，但使用已超过二年", .condition, "", .duty, "筹备成立业主大会"⟩
theorem rule_3a4804a65aff_18 (e : Evidence) :
    (review check_3a4804a65aff_18 e = .missing ∨ review check_3a4804a65aff_18 e = .prohibited) ↔
    conflict check_3a4804a65aff_18 e := conflict_iff check_3a4804a65aff_18 e
example : tests check_3a4804a65aff_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十七条（节选）　物业管理区域内，为了满足业主的需求，根据国家和自治区有关规定，建设充电桩、快递柜等服务设施设备的，物业服务人应当配合。
条件与规范方向核对
-/
def check_3a4804a65aff_67 : Rule :=
  ⟨"物业管理区域内，为了满足业主的需求，根据国家和自治区有关规定，建设充电桩、快递柜等服务设施设备", .condition, "物业服务人", .duty, "配合"⟩
theorem rule_3a4804a65aff_67 (e : Evidence) :
    (review check_3a4804a65aff_67 e = .missing ∨ review check_3a4804a65aff_67 e = .prohibited) ↔
    conflict check_3a4804a65aff_67 e := conflict_iff check_3a4804a65aff_67 e
example : tests check_3a4804a65aff_67 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十二条（节选）　旗县级以上人民政府特种设备安全监督管理部门实施安全监察时，发现制造或者销售的特种设备存在本条例第十条规定的缺陷的，应当责令制造单位或者销售单位按照本条例第十条、第十九条的规定执行。
条件与规范方向核对
-/
def check_9e1afc177b30_42 : Rule :=
  ⟨"旗县级以上人民政府特种设备安全监督管理部门实施安全监察时，发现制造或者销售的特种设备存在本条例第十条规定的缺陷", .condition, "", .duty, "责令制造单位或者销售单位按照本条例第十条、第十九条的规定执行"⟩
theorem rule_9e1afc177b30_42 (e : Evidence) :
    (review check_9e1afc177b30_42 e = .missing ∨ review check_9e1afc177b30_42 e = .prohibited) ↔
    conflict check_9e1afc177b30_42 e := conflict_iff check_9e1afc177b30_42 e
example : tests check_9e1afc177b30_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第二十九条（节选）　勘查、开采矿产资源需要临时使用国有土地或者农牧民集体所有的土地的，矿业权人应当根据土地权属，与有关自然资源主管部门或者嘎查村集体经济组织、嘎查村民委员会签订临时使用土地合同，并按照合同的约定支付临时使用土地补偿费。
条件与规范方向核对
-/
def check_4b2c6d067d90_29 : Rule :=
  ⟨"勘查、开采矿产资源需要临时使用国有土地或者农牧民集体所有的土地", .condition, "矿业权人", .duty, "根据土地权属，与有关自然资源主管部门或者嘎查村集体经济组织、嘎查村民委员会签订临时使用土地合同，并按照合同的约定支付临时使用土地补偿费"⟩
theorem rule_4b2c6d067d90_29 (e : Evidence) :
    (review check_4b2c6d067d90_29 e = .missing ∨ review check_4b2c6d067d90_29 e = .prohibited) ↔
    conflict check_4b2c6d067d90_29 e := conflict_iff check_4b2c6d067d90_29 e
example : tests check_4b2c6d067d90_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三十五条（节选）　捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录。
条件与规范方向核对
-/
def check_6d56e5c5938b_35 : Rule :=
  ⟨"捐赠人匿名或者放弃接受捐赠票据", .condition, "红十字会", .duty, "做好相关记录"⟩
theorem rule_6d56e5c5938b_35 (e : Evidence) :
    (review check_6d56e5c5938b_35 e = .missing ∨ review check_6d56e5c5938b_35 e = .prohibited) ↔
    conflict check_6d56e5c5938b_35 e := conflict_iff check_6d56e5c5938b_35 e
example : tests check_6d56e5c5938b_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第十一条（节选）　已有的饮用水水源不符合国家有关水质标准等要求，并且不能保障供水安全的，应当重新确定饮用水水源。
条件与规范方向核对
-/
def check_c8d78feeb680_11 : Rule :=
  ⟨"已有的饮用水水源不符合国家有关水质标准等要求，并且不能保障供水安全", .condition, "", .duty, "重新确定饮用水水源"⟩
theorem rule_c8d78feeb680_11 (e : Evidence) :
    (review check_c8d78feeb680_11 e = .missing ∨ review check_c8d78feeb680_11 e = .prohibited) ↔
    conflict check_c8d78feeb680_11 e := conflict_iff check_c8d78feeb680_11 e
example : tests check_c8d78feeb680_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
