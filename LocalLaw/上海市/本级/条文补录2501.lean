import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第七条（节选）　对在中华鲟救助、收容等保护活动中成绩显著的单位和个人，市渔业行政主管部门应当依法给予奖励。
行动合法性核对
-/
def check_33c7f98e845e_7 : Rule := ⟨"对在中华鲟救助、收容等保护活动中成绩显著的单位和个人，市渔业行政主管部门", .lawful, "依法", "给予奖励"⟩
theorem rule_33c7f98e845e_7 (e : Evidence) :
    review check_33c7f98e845e_7 e = .met ↔ fulfilled check_33c7f98e845e_7 e :=
  met_iff check_33c7f98e845e_7 e
example : tests check_33c7f98e845e_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第三十一条（节选）　相关区和乡镇人民政府应当优先保障农民相对集中居住用地；
行动优先性核对
-/
def check_94f4eb59eabd_31 : Rule := ⟨"相关区和乡镇人民政府", .priority, "优先", "保障农民相对集中居住用地"⟩
theorem rule_94f4eb59eabd_31 (e : Evidence) :
    review check_94f4eb59eabd_31 e = .met ↔ fulfilled check_94f4eb59eabd_31 e :=
  met_iff check_94f4eb59eabd_31 e
example : tests check_94f4eb59eabd_31 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第七条（节选）　代表资格审查委员会应当认真受理对当选代表的举报，
办理程度核对
-/
def check_e21a86e8a194_7 : Rule := ⟨"代表资格审查委员会", .quality, "认真", "受理对当选代表的举报"⟩
theorem rule_e21a86e8a194_7 (e : Evidence) :
    review check_e21a86e8a194_7 e = .met ↔ fulfilled check_e21a86e8a194_7 e :=
  met_iff check_e21a86e8a194_7 e
example : tests check_e21a86e8a194_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_38835c5162f5_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_38835c5162f5_5 (e : Evidence) :
    review check_38835c5162f5_5 e = .met ↔ fulfilled check_38835c5162f5_5 e :=
  met_iff check_38835c5162f5_5 e
example : tests check_38835c5162f5_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十六条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_7de648ef3620_26 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_7de648ef3620_26 (e : Evidence) :
    review check_7de648ef3620_26 e = .met ↔ fulfilled check_7de648ef3620_26 e :=
  met_iff check_7de648ef3620_26 e
example : tests check_7de648ef3620_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十九条（节选）　市、区人民代表大会常务委员会应当充分发挥各级人大代表作用，
办理程度核对
-/
def check_0235666387e4_19 : Rule := ⟨"市、区人民代表大会常务委员会", .quality, "充分", "发挥各级人大代表作用"⟩
theorem rule_0235666387e4_19 (e : Evidence) :
    review check_0235666387e4_19 e = .met ↔ fulfilled check_0235666387e4_19 e :=
  met_iff check_0235666387e4_19 e
example : tests check_0235666387e4_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第六十八条（节选）　有关行政管理部门应当充分运用信用信息，
办理程度核对
-/
def check_9f983cac7d49_68 : Rule := ⟨"有关行政管理部门", .quality, "充分", "运用信用信息"⟩
theorem rule_9f983cac7d49_68 (e : Evidence) :
    review check_9f983cac7d49_68 e = .met ↔ fulfilled check_9f983cac7d49_68 e :=
  met_iff check_9f983cac7d49_68 e
example : tests check_9f983cac7d49_68 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十条（节选）　对于破产企业涉及的房产税、城镇土地使用税等，税务机关应当依法予以减免。
行动合法性核对
-/
def check_9f983cac7d49_90 : Rule := ⟨"对于破产企业涉及的房产税、城镇土地使用税等，税务机关", .lawful, "依法", "予以减免"⟩
theorem rule_9f983cac7d49_90 (e : Evidence) :
    review check_9f983cac7d49_90 e = .met ↔ fulfilled check_9f983cac7d49_90 e :=
  met_iff check_9f983cac7d49_90 e
example : tests check_9f983cac7d49_90 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第六十四条（节选）　新建商品住宅、公有住宅以及住宅区内的非住宅物业出售时，物业出售人和买受人应当按照国家和本市的规定交纳专项维修资金。
行动与明示依据核对
-/
def check_8951bc663b8b_64 : Rule := ⟨"新建商品住宅、公有住宅以及住宅区内的非住宅物业出售时，物业出售人和买受人", .reference, "按照国家和本市的规定", "交纳专项维修资金"⟩
theorem rule_8951bc663b8b_64 (e : Evidence) :
    review check_8951bc663b8b_64 e = .met ↔ fulfilled check_8951bc663b8b_64 e :=
  met_iff check_8951bc663b8b_64 e
example : tests check_8951bc663b8b_64 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第十五条（节选）　受托银行和担保机构应当严格履行与市公积金管理中心签订的委托合同，
办理程度核对
-/
def check_0ef1299d72aa_15 : Rule := ⟨"受托银行和担保机构", .quality, "严格", "履行与市公积金管理中心签订的委托合同"⟩
theorem rule_0ef1299d72aa_15 (e : Evidence) :
    review check_0ef1299d72aa_15 e = .met ↔ fulfilled check_0ef1299d72aa_15 e :=
  met_iff check_0ef1299d72aa_15 e
example : tests check_0ef1299d72aa_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第二十二条（节选）　住房租赁企业、房地产经纪机构应当依法办理市场主体登记。
行动合法性核对
-/
def check_c9246deba8e8_22 : Rule := ⟨"住房租赁企业、房地产经纪机构", .lawful, "依法", "办理市场主体登记"⟩
theorem rule_c9246deba8e8_22 (e : Evidence) :
    review check_c9246deba8e8_22 e = .met ↔ fulfilled check_c9246deba8e8_22 e :=
  met_iff check_c9246deba8e8_22 e
example : tests check_c9246deba8e8_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第五十九条（节选）　体育、市场监管、文化旅游等部门应当依法履行监督管理职责，
行动合法性核对
-/
def check_5ebc768aea75_59 : Rule := ⟨"体育、市场监管、文化旅游等部门", .lawful, "依法", "履行监督管理职责"⟩
theorem rule_5ebc768aea75_59 (e : Evidence) :
    review check_5ebc768aea75_59 e = .met ↔ fulfilled check_5ebc768aea75_59 e :=
  met_iff check_5ebc768aea75_59 e
example : tests check_5ebc768aea75_59 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第十八条（节选）　规划资源、农业农村等部门应当依法保障农业科技产业集聚区、农业科研设施、农业科技应用场景等所需建设用地和农用地。
行动合法性核对
-/
def check_1c694a87be53_18 : Rule := ⟨"规划资源、农业农村等部门", .lawful, "依法", "保障农业科技产业集聚区、农业科研设施、农业科技应用场景等所需建设用地和农用地"⟩
theorem rule_1c694a87be53_18 (e : Evidence) :
    review check_1c694a87be53_18 e = .met ↔ fulfilled check_1c694a87be53_18 e :=
  met_iff check_1c694a87be53_18 e
example : tests check_1c694a87be53_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十一条（节选）　示范区应当严格落实划定的永久基本农田保护红线、生态保护红线、城镇开发边界和文化保护控制线，
办理程度核对
-/
def check_5179785fa92b_21 : Rule := ⟨"示范区", .quality, "严格", "落实划定的永久基本农田保护红线、生态保护红线、城镇开发边界和文化保护控制线"⟩
theorem rule_5179785fa92b_21 (e : Evidence) :
    review check_5179785fa92b_21 e = .met ↔ fulfilled check_5179785fa92b_21 e :=
  met_iff check_5179785fa92b_21 e
example : tests check_5179785fa92b_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十条（节选）　根据公共卫生事件应急处置需要，确需发布相关个人信息的，应当依法进行必要处理，
行动合法性核对
-/
def check_ebc060a6c84f_40 : Rule := ⟨"根据公共卫生事件应急处置需要，确需发布相关个人信息的，", .lawful, "依法", "进行必要处理"⟩
theorem rule_ebc060a6c84f_40 (e : Evidence) :
    review check_ebc060a6c84f_40 e = .met ↔ fulfilled check_ebc060a6c84f_40 e :=
  met_iff check_ebc060a6c84f_40 e
example : tests check_ebc060a6c84f_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第十九条（节选）　各级人民政府应当充分利用公共文化设施，
办理程度核对
-/
def check_59b5edb871ff_19 : Rule := ⟨"各级人民政府", .quality, "充分", "利用公共文化设施"⟩
theorem rule_59b5edb871ff_19 (e : Evidence) :
    review check_59b5edb871ff_19 e = .met ↔ fulfilled check_59b5edb871ff_19 e :=
  met_iff check_59b5edb871ff_19 e
example : tests check_59b5edb871ff_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第六十五条（节选）　市、区人大常委会应当充分发挥各级人大代表作用，
办理程度核对
-/
def check_59b5edb871ff_65 : Rule := ⟨"市、区人大常委会", .quality, "充分", "发挥各级人大代表作用"⟩
theorem rule_59b5edb871ff_65 (e : Evidence) :
    review check_59b5edb871ff_65 e = .met ↔ fulfilled check_59b5edb871ff_65 e :=
  met_iff check_59b5edb871ff_65 e
example : tests check_59b5edb871ff_65 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第七条（节选）　基本养老服务应当优先保障符合条件的孤寡、失能、重度残疾、高龄老年人，
行动优先性核对
-/
def check_47edc0560861_7 : Rule := ⟨"基本养老服务", .priority, "优先", "保障符合条件的孤寡、失能、重度残疾、高龄老年人"⟩
theorem rule_47edc0560861_7 (e : Evidence) :
    review check_47edc0560861_7 e = .met ↔ fulfilled check_47edc0560861_7 e :=
  met_iff check_47edc0560861_7 e
example : tests check_47edc0560861_7 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第六条（节选）　出租汽车行业应当统一管理、合法经营、公平竞争。
办理程度核对
-/
def check_b73823c17155_6 : Rule := ⟨"出租汽车行业", .quality, "统一", "管理、合法经营、公平竞争"⟩
theorem rule_b73823c17155_6 (e : Evidence) :
    review check_b73823c17155_6 e = .met ↔ fulfilled check_b73823c17155_6 e :=
  met_iff check_b73823c17155_6 e
example : tests check_b73823c17155_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十一条（节选）　经营者应当按照规定缴纳相关税、费。
行动与明示依据核对
-/
def check_b73823c17155_31 : Rule := ⟨"经营者", .reference, "按照规定", "缴纳相关税、费"⟩
theorem rule_b73823c17155_31 (e : Evidence) :
    review check_b73823c17155_31 e = .met ↔ fulfilled check_b73823c17155_31 e :=
  met_iff check_b73823c17155_31 e
example : tests check_b73823c17155_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十七条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_46784262d050_67 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_46784262d050_67 (e : Evidence) :
    review check_46784262d050_67 e = .met ↔ fulfilled check_46784262d050_67 e :=
  met_iff check_46784262d050_67 e
example : tests check_46784262d050_67 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第二十条（节选）　区人大常委会应当积极开展业务培训和工作交流，
办理程度核对
-/
def check_6922a75821e5_20 : Rule := ⟨"区人大常委会", .quality, "积极", "开展业务培训和工作交流"⟩
theorem rule_6922a75821e5_20 (e : Evidence) :
    review check_6922a75821e5_20 e = .met ↔ fulfilled check_6922a75821e5_20 e :=
  met_iff check_6922a75821e5_20 e
example : tests check_6922a75821e5_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十六条（节选）　市医疗保障部门应当依法建立医疗保障信用评价制度，
行动合法性核对
-/
def check_ce5b2d44e722_56 : Rule := ⟨"市医疗保障部门", .lawful, "依法", "建立医疗保障信用评价制度"⟩
theorem rule_ce5b2d44e722_56 (e : Evidence) :
    review check_ce5b2d44e722_56 e = .met ↔ fulfilled check_ce5b2d44e722_56 e :=
  met_iff check_ce5b2d44e722_56 e
example : tests check_ce5b2d44e722_56 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第六条（节选）　个人应当积极参与绿色消费、绿色出行、生活垃圾分类、光盘行动等绿色低碳活动，
办理程度核对
-/
def check_0805a830aefd_6 : Rule := ⟨"个人", .quality, "积极", "参与绿色消费、绿色出行、生活垃圾分类、光盘行动等绿色低碳活动"⟩
theorem rule_0805a830aefd_6 (e : Evidence) :
    review check_0805a830aefd_6 e = .met ↔ fulfilled check_0805a830aefd_6 e :=
  met_iff check_0805a830aefd_6 e
example : tests check_0805a830aefd_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第十七条（节选）　各类涉及土地利用的规划和可能造成土壤污染的建设项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_8b94bdea824c_17 : Rule := ⟨"各类涉及土地利用的规划和可能造成土壤污染的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_8b94bdea824c_17 (e : Evidence) :
    review check_8b94bdea824c_17 e = .met ↔ fulfilled check_8b94bdea824c_17 e :=
  met_iff check_8b94bdea824c_17 e
example : tests check_8b94bdea824c_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第八条（节选）　地下空间开发应当优先安排市政基础设施、民防工程、应急防灾设施，
行动优先性核对
-/
def check_4e0a855a74b7_8 : Rule := ⟨"地下空间开发", .priority, "优先", "安排市政基础设施、民防工程、应急防灾设施"⟩
theorem rule_4e0a855a74b7_8 (e : Evidence) :
    review check_4e0a855a74b7_8 e = .met ↔ fulfilled check_4e0a855a74b7_8 e :=
  met_iff check_4e0a855a74b7_8 e
example : tests check_4e0a855a74b7_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第八条（节选）　市规划资源行政管理部门编制国土空间规划应当充分考虑地面沉降防治要求，
办理程度核对
-/
def check_655bb45f217c_8 : Rule := ⟨"市规划资源行政管理部门编制国土空间规划", .quality, "充分", "考虑地面沉降防治要求"⟩
theorem rule_655bb45f217c_8 (e : Evidence) :
    review check_655bb45f217c_8 e = .met ↔ fulfilled check_655bb45f217c_8 e :=
  met_iff check_655bb45f217c_8 e
example : tests check_655bb45f217c_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十四条（节选）　市、区人民代表大会常务委员会应当充分发挥人大代表作用，
办理程度核对
-/
def check_6b4826a0ef79_54 : Rule := ⟨"市、区人民代表大会常务委员会", .quality, "充分", "发挥人大代表作用"⟩
theorem rule_6b4826a0ef79_54 (e : Evidence) :
    review check_6b4826a0ef79_54 e = .met ↔ fulfilled check_6b4826a0ef79_54 e :=
  met_iff check_6b4826a0ef79_54 e
example : tests check_6b4826a0ef79_54 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十五条（节选）　承担城市道路养护、维修的单位应当严格执行城市道路养护、维修的有关技术规范和规程，
办理程度核对
-/
def check_228b198d9dc6_15 : Rule := ⟨"承担城市道路养护、维修的单位", .quality, "严格", "执行城市道路养护、维修的有关技术规范和规程"⟩
theorem rule_228b198d9dc6_15 (e : Evidence) :
    review check_228b198d9dc6_15 e = .met ↔ fulfilled check_228b198d9dc6_15 e :=
  met_iff check_228b198d9dc6_15 e
example : tests check_228b198d9dc6_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第二十八条（节选）　用人单位应当依法采取措施，
行动合法性核对
-/
def check_60170d42a2fb_28 : Rule := ⟨"用人单位", .lawful, "依法", "采取措施"⟩
theorem rule_60170d42a2fb_28 (e : Evidence) :
    review check_60170d42a2fb_28 e = .met ↔ fulfilled check_60170d42a2fb_28 e :=
  met_iff check_60170d42a2fb_28 e
example : tests check_60170d42a2fb_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十九条（节选）　市、区人民政府教育督导机构应当依法对学前教育进行督导，
行动合法性核对
-/
def check_c1af9d7fab8a_59 : Rule := ⟨"市、区人民政府教育督导机构", .lawful, "依法", "对学前教育进行督导"⟩
theorem rule_c1af9d7fab8a_59 (e : Evidence) :
    review check_c1af9d7fab8a_59 e = .met ↔ fulfilled check_c1af9d7fab8a_59 e :=
  met_iff check_c1af9d7fab8a_59 e
example : tests check_c1af9d7fab8a_59 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第九条（节选）　市和区人民政府教育督导机构应当依法开展督导工作。
行动合法性核对
-/
def check_3cfef4b3db1f_9 : Rule := ⟨"市和区人民政府教育督导机构", .lawful, "依法", "开展督导工作"⟩
theorem rule_3cfef4b3db1f_9 (e : Evidence) :
    review check_3cfef4b3db1f_9 e = .met ↔ fulfilled check_3cfef4b3db1f_9 e :=
  met_iff check_3cfef4b3db1f_9 e
example : tests check_3cfef4b3db1f_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第二十八条（节选）　区教育行政部门应当妥善安排学校拆迁后有关学生的就学。
办理程度核对
-/
def check_3cfef4b3db1f_28 : Rule := ⟨"区教育行政部门", .quality, "妥善", "安排学校拆迁后有关学生的就学"⟩
theorem rule_3cfef4b3db1f_28 (e : Evidence) :
    review check_3cfef4b3db1f_28 e = .met ↔ fulfilled check_3cfef4b3db1f_28 e :=
  met_iff check_3cfef4b3db1f_28 e
example : tests check_3cfef4b3db1f_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十五条（节选）　有关机关、组织应当认真研究处理代表议案与建议、批评和意见。
办理程度核对
-/
def check_862463fa6200_55 : Rule := ⟨"有关机关、组织", .quality, "认真", "研究处理代表议案与建议、批评和意见"⟩
theorem rule_862463fa6200_55 (e : Evidence) :
    review check_862463fa6200_55 e = .met ↔ fulfilled check_862463fa6200_55 e :=
  met_iff check_862463fa6200_55 e
example : tests check_862463fa6200_55 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第十七条（节选）　对归侨、侨眷落实私房政策后代为经租的房产问题，政府有关部门应当积极采取措施妥善解决。
办理程度核对
-/
def check_ddbce27c6e02_17 : Rule := ⟨"对归侨、侨眷落实私房政策后代为经租的房产问题，政府有关部门", .quality, "积极", "采取措施妥善解决"⟩
theorem rule_ddbce27c6e02_17 (e : Evidence) :
    review check_ddbce27c6e02_17 e = .met ↔ fulfilled check_ddbce27c6e02_17 e :=
  met_iff check_ddbce27c6e02_17 e
example : tests check_ddbce27c6e02_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第二十条（节选）　各级人民政府及其有关部门应当充分利用广播、电视、报刊、网络等媒体，
办理程度核对
-/
def check_017a46b6a220_20 : Rule := ⟨"各级人民政府及其有关部门", .quality, "充分", "利用广播、电视、报刊、网络等媒体"⟩
theorem rule_017a46b6a220_20 (e : Evidence) :
    review check_017a46b6a220_20 e = .met ↔ fulfilled check_017a46b6a220_20 e :=
  met_iff check_017a46b6a220_20 e
example : tests check_017a46b6a220_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第二十二条（节选）　商务、市场监管、人力资源社会保障等部门应当按照各自职责加强对家政服务行业的监管，
行动与明示依据核对
-/
def check_473182527b7b_22 : Rule := ⟨"商务、市场监管、人力资源社会保障等部门", .reference, "按照各自职责", "加强对家政服务行业的监管"⟩
theorem rule_473182527b7b_22 (e : Evidence) :
    review check_473182527b7b_22 e = .met ↔ fulfilled check_473182527b7b_22 e :=
  met_iff check_473182527b7b_22 e
example : tests check_473182527b7b_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第十二条（节选）　各级民族事务行政主管部门和有关单位，应当合理使用专项资金，
办理程度核对
-/
def check_6ff44c957235_12 : Rule := ⟨"各级民族事务行政主管部门和有关单位，", .quality, "合理", "使用专项资金"⟩
theorem rule_6ff44c957235_12 (e : Evidence) :
    review check_6ff44c957235_12 e = .met ↔ fulfilled check_6ff44c957235_12 e :=
  met_iff check_6ff44c957235_12 e
example : tests check_6ff44c957235_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十六条（节选）　财政、税务、发展改革等部门应当依法落实就业创业税费优惠政策，
行动合法性核对
-/
def check_cec54cbf2876_16 : Rule := ⟨"财政、税务、发展改革等部门", .lawful, "依法", "落实就业创业税费优惠政策"⟩
theorem rule_cec54cbf2876_16 (e : Evidence) :
    review check_cec54cbf2876_16 e = .met ↔ fulfilled check_cec54cbf2876_16 e :=
  met_iff check_cec54cbf2876_16 e
example : tests check_cec54cbf2876_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第二十五条（节选）　公园、绿地等公共场所的管理单位，应当根据自身条件安排体育健身活动场地。
行动与明示依据核对
-/
def check_35b03af98b37_25 : Rule := ⟨"公园、绿地等公共场所的管理单位，", .reference, "根据自身条件", "安排体育健身活动场地"⟩
theorem rule_35b03af98b37_25 (e : Evidence) :
    review check_35b03af98b37_25 e = .met ↔ fulfilled check_35b03af98b37_25 e :=
  met_iff check_35b03af98b37_25 e
example : tests check_35b03af98b37_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二十一条（节选）　合作开展公开募捐应当依法签订书面协议。
行动合法性核对
-/
def check_c72788648042_21 : Rule := ⟨"合作开展公开募捐", .lawful, "依法", "签订书面协议"⟩
theorem rule_c72788648042_21 (e : Evidence) :
    review check_c72788648042_21 e = .met ↔ fulfilled check_c72788648042_21 e :=
  met_iff check_c72788648042_21 e
example : tests check_c72788648042_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五十四条（节选）　市知识产权、市场监管、文化旅游、版权等部门应当按照各自职责完善与贸易有关的知识产权保护机制，
行动与明示依据核对
-/
def check_3fad0a1087d9_54 : Rule := ⟨"市知识产权、市场监管、文化旅游、版权等部门", .reference, "按照各自职责", "完善与贸易有关的知识产权保护机制"⟩
theorem rule_3fad0a1087d9_54 (e : Evidence) :
    review check_3fad0a1087d9_54 e = .met ↔ fulfilled check_3fad0a1087d9_54 e :=
  met_iff check_3fad0a1087d9_54 e
example : tests check_3fad0a1087d9_54 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第三十三条（节选）　市、区人民政府应当优先保障科技创新中心建设用地需求，
行动优先性核对
-/
def check_4201e9beaee2_33 : Rule := ⟨"市、区人民政府", .priority, "优先", "保障科技创新中心建设用地需求"⟩
theorem rule_4201e9beaee2_33 (e : Evidence) :
    review check_4201e9beaee2_33 e = .met ↔ fulfilled check_4201e9beaee2_33 e :=
  met_iff check_4201e9beaee2_33 e
example : tests check_4201e9beaee2_33 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十九条（节选）　在临港新片区内依法开展跨境数据活动的自然人、法人和非法人组织，应当按照要求报送相关信息。
行动与明示依据核对
-/
def check_73ae098bb7c2_69 : Rule := ⟨"在临港新片区内依法开展跨境数据活动的自然人、法人和非法人组织，", .reference, "按照要求", "报送相关信息"⟩
theorem rule_73ae098bb7c2_69 (e : Evidence) :
    review check_73ae098bb7c2_69 e = .met ↔ fulfilled check_73ae098bb7c2_69 e :=
  met_iff check_73ae098bb7c2_69 e
example : tests check_73ae098bb7c2_69 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第十八条（节选）　从事生产和服务活动的企业应当按照规定实施清洁生产，
行动与明示依据核对
-/
def check_041a6a6c507b_18 : Rule := ⟨"从事生产和服务活动的企业", .reference, "按照规定", "实施清洁生产"⟩
theorem rule_041a6a6c507b_18 (e : Evidence) :
    review check_041a6a6c507b_18 e = .met ↔ fulfilled check_041a6a6c507b_18 e :=
  met_iff check_041a6a6c507b_18 e
example : tests check_041a6a6c507b_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十八条（节选）　公共场所、公共交通站点、旅游景区景点等应当积极推进便利服务设施配置，
办理程度核对
-/
def check_c997d5bb5253_38 : Rule := ⟨"公共场所、公共交通站点、旅游景区景点等", .quality, "积极", "推进便利服务设施配置"⟩
theorem rule_c997d5bb5253_38 (e : Evidence) :
    review check_c997d5bb5253_38 e = .met ↔ fulfilled check_c997d5bb5253_38 e :=
  met_iff check_c997d5bb5253_38 e
example : tests check_c997d5bb5253_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处制作的依法应当主动公开的政府信息，
办理程度核对
-/
def check_d5645e67f5b6_35 : Rule := ⟨"乡镇人民政府、街道办事处制作的依法", .quality, "主动", "公开的政府信息"⟩
theorem rule_d5645e67f5b6_35 (e : Evidence) :
    review check_d5645e67f5b6_35 e = .met ↔ fulfilled check_d5645e67f5b6_35 e :=
  met_iff check_d5645e67f5b6_35 e
example : tests check_d5645e67f5b6_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第四十七条（节选）　市母婴保健医学技术鉴定委员会成员应当依法进行医学技术鉴定，
行动合法性核对
-/
def check_014077948906_47 : Rule := ⟨"市母婴保健医学技术鉴定委员会成员", .lawful, "依法", "进行医学技术鉴定"⟩
theorem rule_014077948906_47 (e : Evidence) :
    review check_014077948906_47 e = .met ↔ fulfilled check_014077948906_47 e :=
  met_iff check_014077948906_47 e
example : tests check_014077948906_47 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第五十八条（节选）　制定地方性法规、政府规章、规范性文件应当按照规定开展合法性审查、公平竞争审查、宏观政策取向一致性评估等，
行动与明示依据核对
-/
def check_c452535b2b0c_58 : Rule := ⟨"制定地方性法规、政府规章、规范性文件", .reference, "按照规定", "开展合法性审查、公平竞争审查、宏观政策取向一致性评估等"⟩
theorem rule_c452535b2b0c_58 (e : Evidence) :
    review check_c452535b2b0c_58 e = .met ↔ fulfilled check_c452535b2b0c_58 e :=
  met_iff check_c452535b2b0c_58 e
example : tests check_c452535b2b0c_58 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第八条（节选）　一切单位和个人都有获得民防保护的权利，都必须依法履行民防的义务。
行动合法性核对
-/
def check_aca421d320bd_8 : Rule := ⟨"一切单位和个人都有获得民防保护的权利，都", .lawful, "依法", "履行民防的义务"⟩
theorem rule_aca421d320bd_8 (e : Evidence) :
    review check_aca421d320bd_8 e = .met ↔ fulfilled check_aca421d320bd_8 e :=
  met_iff check_aca421d320bd_8 e
example : tests check_aca421d320bd_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第三十六条（节选）　不宜修建的，建设单位应当按照规定缴纳民防工程建设费，
行动与明示依据核对
-/
def check_aca421d320bd_36 : Rule := ⟨"不宜修建的，建设单位", .reference, "按照规定", "缴纳民防工程建设费"⟩
theorem rule_aca421d320bd_36 (e : Evidence) :
    review check_aca421d320bd_36 e = .met ↔ fulfilled check_aca421d320bd_36 e :=
  met_iff check_aca421d320bd_36 e
example : tests check_aca421d320bd_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第三十九条（节选）　民防工程和与其配套的进出道路、孔口、出入口、口部管理房等设施的地面用地，有关部门应当依法予以保障。
行动合法性核对
-/
def check_aca421d320bd_39 : Rule := ⟨"民防工程和与其配套的进出道路、孔口、出入口、口部管理房等设施的地面用地，有关部门", .lawful, "依法", "予以保障"⟩
theorem rule_aca421d320bd_39 (e : Evidence) :
    review check_aca421d320bd_39 e = .met ↔ fulfilled check_aca421d320bd_39 e :=
  met_iff check_aca421d320bd_39 e
example : tests check_aca421d320bd_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十二条（节选）　消防救援机构统一组织和指挥火灾现场扑救，应当优先保障遇险人员的生命安全。
行动优先性核对
-/
def check_7fa2c991aff9_62 : Rule := ⟨"消防救援机构统一组织和指挥火灾现场扑救，", .priority, "优先", "保障遇险人员的生命安全"⟩
theorem rule_7fa2c991aff9_62 (e : Evidence) :
    review check_7fa2c991aff9_62 e = .met ↔ fulfilled check_7fa2c991aff9_62 e :=
  met_iff check_7fa2c991aff9_62 e
example : tests check_7fa2c991aff9_62 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第二十七条（节选）　学生餐配送企业和中小学校、托育机构、幼儿园应当按照规定配备营养工作人员，
行动与明示依据核对
-/
def check_998b11a0c8b4_27 : Rule := ⟨"学生餐配送企业和中小学校、托育机构、幼儿园", .reference, "按照规定", "配备营养工作人员"⟩
theorem rule_998b11a0c8b4_27 (e : Evidence) :
    review check_998b11a0c8b4_27 e = .met ↔ fulfilled check_998b11a0c8b4_27 e :=
  met_iff check_998b11a0c8b4_27 e
example : tests check_998b11a0c8b4_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第八条（节选）　文化旅游部门应当依法加强对提供歌舞娱乐服务的酒吧、桌游室、剧本娱乐经营场所使用的曲目、游戏内容、剧本脚本等内容的监督管理。
行动合法性核对
-/
def check_645beb1a974f_8 : Rule := ⟨"文化旅游部门", .lawful, "依法", "加强对提供歌舞娱乐服务的酒吧、桌游室、剧本娱乐经营场所使用的曲目、游戏内容、剧本脚本等内容的监督管理"⟩
theorem rule_645beb1a974f_8 (e : Evidence) :
    review check_645beb1a974f_8 e = .met ↔ fulfilled check_645beb1a974f_8 e :=
  met_iff check_645beb1a974f_8 e
example : tests check_645beb1a974f_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第三十七条（节选）　新建、改建、扩建建设项目，建设单位应当根据环境影响评价文件以及生态环境部门审批决定的要求建设环境保护设施、落实环境保护措施。
行动与明示依据核对
-/
def check_5065a928fc91_37 : Rule := ⟨"新建、改建、扩建建设项目，建设单位", .reference, "根据环境影响评价文件以及生态环境部门审批决定的要求", "建设环境保护设施、落实环境保护措施"⟩
theorem rule_5065a928fc91_37 (e : Evidence) :
    review check_5065a928fc91_37 e = .met ↔ fulfilled check_5065a928fc91_37 e :=
  met_iff check_5065a928fc91_37 e
example : tests check_5065a928fc91_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十二条（节选）　知识产权、市场监管等部门应当积极引导申请人、代理机构依法进行商标注册申请、专利申请，
办理程度核对
-/
def check_e20ebd3c05f8_22 : Rule := ⟨"知识产权、市场监管等部门", .quality, "积极", "引导申请人、代理机构依法进行商标注册申请、专利申请"⟩
theorem rule_e20ebd3c05f8_22 (e : Evidence) :
    review check_e20ebd3c05f8_22 e = .met ↔ fulfilled check_e20ebd3c05f8_22 e :=
  met_iff check_e20ebd3c05f8_22 e
example : tests check_e20ebd3c05f8_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十四条（节选）　人民检察院应当充分发挥法律监督职能，
办理程度核对
-/
def check_e20ebd3c05f8_34 : Rule := ⟨"人民检察院", .quality, "充分", "发挥法律监督职能"⟩
theorem rule_e20ebd3c05f8_34 (e : Evidence) :
    review check_e20ebd3c05f8_34 e = .met ↔ fulfilled check_e20ebd3c05f8_34 e :=
  met_iff check_e20ebd3c05f8_34 e
example : tests check_e20ebd3c05f8_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第五十二条（节选）　市公共信用信息服务中心、企业事业单位等在社会信用信息采集、归集、使用等过程中侵犯信息主体合法权益的,应当依法承担相应的民事责任。
行动合法性核对
-/
def check_a75a1106ebe2_52 : Rule := ⟨"市公共信用信息服务中心、企业事业单位等在社会信用信息采集、归集、使用等过程中侵犯信息主体合法权益的,", .lawful, "依法", "承担相应的民事责任"⟩
theorem rule_a75a1106ebe2_52 (e : Evidence) :
    review check_a75a1106ebe2_52 e = .met ↔ fulfilled check_a75a1106ebe2_52 e :=
  met_iff check_a75a1106ebe2_52 e
example : tests check_a75a1106ebe2_52 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十三条（节选）　建设项目的选址选线应当充分考虑种质资源保护的需要，
办理程度核对
-/
def check_9e25e61ea8fc_13 : Rule := ⟨"建设项目的选址选线", .quality, "充分", "考虑种质资源保护的需要"⟩
theorem rule_9e25e61ea8fc_13 (e : Evidence) :
    review check_9e25e61ea8fc_13 e = .met ↔ fulfilled check_9e25e61ea8fc_13 e :=
  met_iff check_9e25e61ea8fc_13 e
example : tests check_9e25e61ea8fc_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第九条（节选）　科学技术协会是科普工作的主要社会力量，应当依法组织开展群众性、社会性、经常性的科普活动，
行动合法性核对
-/
def check_0001d21d3106_9 : Rule := ⟨"科学技术协会是科普工作的主要社会力量，", .lawful, "依法", "组织开展群众性、社会性、经常性的科普活动"⟩
theorem rule_0001d21d3106_9 (e : Evidence) :
    review check_0001d21d3106_9 e = .met ↔ fulfilled check_0001d21d3106_9 e :=
  met_iff check_0001d21d3106_9 e
example : tests check_0001d21d3106_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十九条（节选）　本市依法保障科普场馆和设施的建设用地需求，对符合国土空间规划的新建、扩建科普场馆用地应当优先予以安排。
行动优先性核对
-/
def check_0001d21d3106_39 : Rule := ⟨"本市依法保障科普场馆和设施的建设用地需求，对符合国土空间规划的新建、扩建科普场馆用地", .priority, "优先", "予以安排"⟩
theorem rule_0001d21d3106_39 (e : Evidence) :
    review check_0001d21d3106_39 e = .met ↔ fulfilled check_0001d21d3106_39 e :=
  met_iff check_0001d21d3106_39 e
example : tests check_0001d21d3106_39 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十五条（节选）　发生突发事件，引起粮食市场供求关系和价格异常波动时，发展改革、农业农村、粮食物资储备、市场监管等部门应当依法采取措施调控粮食市场，
行动合法性核对
-/
def check_184b7bdb6999_45 : Rule := ⟨"发生突发事件，引起粮食市场供求关系和价格异常波动时，发展改革、农业农村、粮食物资储备、市场监管等部门", .lawful, "依法", "采取措施调控粮食市场"⟩
theorem rule_184b7bdb6999_45 (e : Evidence) :
    review check_184b7bdb6999_45 e = .met ↔ fulfilled check_184b7bdb6999_45 e :=
  met_iff check_184b7bdb6999_45 e
example : tests check_184b7bdb6999_45 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十五条（节选）　红十字会监事会应当依法依规履行监督职责，
行动合法性核对
-/
def check_ed8919f13dc8_35 : Rule := ⟨"红十字会监事会", .lawful, "依法依规", "履行监督职责"⟩
theorem rule_ed8919f13dc8_35 (e : Evidence) :
    review check_ed8919f13dc8_35 e = .met ↔ fulfilled check_ed8919f13dc8_35 e :=
  met_iff check_ed8919f13dc8_35 e
example : tests check_ed8919f13dc8_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第五十一条（节选）　市、区人大常委会应当充分发挥各级人大代表作用，
办理程度核对
-/
def check_37432314a98e_51 : Rule := ⟨"市、区人大常委会", .quality, "充分", "发挥各级人大代表作用"⟩
theorem rule_37432314a98e_51 (e : Evidence) :
    review check_37432314a98e_51 e = .met ↔ fulfilled check_37432314a98e_51 e :=
  met_iff check_37432314a98e_51 e
example : tests check_37432314a98e_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第八条（节选）　统计调查对象履行统计义务情况等统计信用信息应当按照规定纳入市公共信用信息服务平台，
行动与明示依据核对
-/
def check_09241ef1afe9_8 : Rule := ⟨"统计调查对象履行统计义务情况等统计信用信息", .reference, "按照规定", "纳入市公共信用信息服务平台"⟩
theorem rule_09241ef1afe9_8 (e : Evidence) :
    review check_09241ef1afe9_8 e = .met ↔ fulfilled check_09241ef1afe9_8 e :=
  met_iff check_09241ef1afe9_8 e
example : tests check_09241ef1afe9_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三十七条（节选）　取得办学许可证的职业培训机构，应当依法办理法人登记。
行动合法性核对
-/
def check_e2b9ecad8a81_37 : Rule := ⟨"取得办学许可证的职业培训机构，", .lawful, "依法", "办理法人登记"⟩
theorem rule_e2b9ecad8a81_37 (e : Evidence) :
    review check_e2b9ecad8a81_37 e = .met ↔ fulfilled check_e2b9ecad8a81_37 e :=
  met_iff check_e2b9ecad8a81_37 e
example : tests check_e2b9ecad8a81_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第十二条（节选）　卫生行政管理部门应当根据国家和本市的卫生标准对建设项目进行卫生学评价，
行动与明示依据核对
-/
def check_7e65e32e17f3_12 : Rule := ⟨"卫生行政管理部门", .reference, "根据国家和本市的卫生标准", "对建设项目进行卫生学评价"⟩
theorem rule_7e65e32e17f3_12 (e : Evidence) :
    review check_7e65e32e17f3_12 e = .met ↔ fulfilled check_7e65e32e17f3_12 e :=
  met_iff check_7e65e32e17f3_12 e
example : tests check_7e65e32e17f3_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第二十四条（节选）　检测机构和人员必须严格执行国家和本市的卫生标准和统一的检测技术规范，
办理程度核对
-/
def check_7e65e32e17f3_24 : Rule := ⟨"检测机构和人员", .quality, "严格", "执行国家和本市的卫生标准和统一的检测技术规范"⟩
theorem rule_7e65e32e17f3_24 (e : Evidence) :
    review check_7e65e32e17f3_24 e = .met ↔ fulfilled check_7e65e32e17f3_24 e :=
  met_iff check_7e65e32e17f3_24 e
example : tests check_7e65e32e17f3_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第五条（节选）　航道建设和养护应当依法采取环境污染防治措施，
行动合法性核对
-/
def check_3b2b686147cd_5 : Rule := ⟨"航道建设和养护", .lawful, "依法", "采取环境污染防治措施"⟩
theorem rule_3b2b686147cd_5 (e : Evidence) :
    review check_3b2b686147cd_5 e = .met ↔ fulfilled check_3b2b686147cd_5 e :=
  met_iff check_3b2b686147cd_5 e
example : tests check_3b2b686147cd_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第二十六条（节选）　有河道的公园、绿地、林地，应当优先使用符合标准的河道水浇灌，
行动优先性核对
-/
def check_00e95d6e8d64_26 : Rule := ⟨"有河道的公园、绿地、林地，", .priority, "优先", "使用符合标准的河道水浇灌"⟩
theorem rule_00e95d6e8d64_26 (e : Evidence) :
    review check_00e95d6e8d64_26 e = .met ↔ fulfilled check_00e95d6e8d64_26 e :=
  met_iff check_00e95d6e8d64_26 e
example : tests check_00e95d6e8d64_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十九条（节选）　街道办事处应当依法指导和监督辖区内住宅小区业主大会、业主委员会的组建及日常运作。
行动合法性核对
-/
def check_bc3d8a37042e_19 : Rule := ⟨"街道办事处", .lawful, "依法", "指导和监督辖区内住宅小区业主大会、业主委员会的组建及日常运作"⟩
theorem rule_bc3d8a37042e_19 (e : Evidence) :
    review check_bc3d8a37042e_19 e = .met ↔ fulfilled check_bc3d8a37042e_19 e :=
  met_iff check_bc3d8a37042e_19 e
example : tests check_bc3d8a37042e_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第二十四条（节选）　发生公共卫生事件，轨道交通企业的工作人员应当按照规定采取防护管理措施。
行动与明示依据核对
-/
def check_a0188ff8101d_24 : Rule := ⟨"发生公共卫生事件，轨道交通企业的工作人员", .reference, "按照规定", "采取防护管理措施"⟩
theorem rule_a0188ff8101d_24 (e : Evidence) :
    review check_a0188ff8101d_24 e = .met ↔ fulfilled check_a0188ff8101d_24 e :=
  met_iff check_a0188ff8101d_24 e
example : tests check_a0188ff8101d_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十一条（节选）　市、区人大常委会应当按照全口径审查、全过程监督的要求建设预算联网监督系统，
行动与明示依据核对
-/
def check_9b22b1f1488f_21 : Rule := ⟨"市、区人大常委会", .reference, "按照全口径审查、全过程监督的要求", "建设预算联网监督系统"⟩
theorem rule_9b22b1f1488f_21 (e : Evidence) :
    review check_9b22b1f1488f_21 e = .met ↔ fulfilled check_9b22b1f1488f_21 e :=
  met_iff check_9b22b1f1488f_21 e
example : tests check_9b22b1f1488f_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第八条（节选）　企业事业单位、社会团体、行业协会和其他社会组织应当积极承担社会责任，
办理程度核对
-/
def check_5afeaa5b644d_8 : Rule := ⟨"企业事业单位、社会团体、行业协会和其他社会组织", .quality, "积极", "承担社会责任"⟩
theorem rule_5afeaa5b644d_8 (e : Evidence) :
    review check_5afeaa5b644d_8 e = .met ↔ fulfilled check_5afeaa5b644d_8 e :=
  met_iff check_5afeaa5b644d_8 e
example : tests check_5afeaa5b644d_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第五十四条（节选）　市、区人民代表大会常务委员会应当充分发挥人大代表作用，
办理程度核对
-/
def check_4eb9d9312d05_54 : Rule := ⟨"市、区人民代表大会常务委员会", .quality, "充分", "发挥人大代表作用"⟩
theorem rule_4eb9d9312d05_54 (e : Evidence) :
    review check_4eb9d9312d05_54 e = .met ↔ fulfilled check_4eb9d9312d05_54 e :=
  met_iff check_4eb9d9312d05_54 e
example : tests check_4eb9d9312d05_54 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十三条（节选）　在临港新片区依法开展跨境数据活动的自然人、法人和非法人组织，应当按照要求报送相关信息。
行动与明示依据核对
-/
def check_cfdad18b2283_33 : Rule := ⟨"在临港新片区依法开展跨境数据活动的自然人、法人和非法人组织，", .reference, "按照要求", "报送相关信息"⟩
theorem rule_cfdad18b2283_33 (e : Evidence) :
    review check_cfdad18b2283_33 e = .met ↔ fulfilled check_cfdad18b2283_33 e :=
  met_iff check_cfdad18b2283_33 e
example : tests check_cfdad18b2283_33 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
