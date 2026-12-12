import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第十六条（节选）　市、县（市、区）新闻出版主管部门应当加强全民阅读活动品牌建设工作，培育具有地方特色的全民阅读活动品牌，推进全民阅读活动进农村、进社区、进家庭、进学校、进机关、进企业，提高全民阅读活动的影响力和辐射力。
并列四项任务
-/
def check_e2026add92f2_16 : Rule := ⟨"市、县（市、区）新闻出版主管部门", "加强全民阅读活动品牌建设工作", "培育具有地方特色的全民阅读活动品牌", ["推进全民阅读活动进农村、进社区、进家庭、进学校、进机关、进企业", "提高全民阅读活动的影响力和辐射力"]⟩
theorem rule_e2026add92f2_16 (x : Record) :
    review check_e2026add92f2_16 x = .missing ↔ gap check_e2026add92f2_16 x :=
  missing_iff check_e2026add92f2_16 x
example : tests check_e2026add92f2_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第十九条（节选）　市、县（市、区）人民政府教育部门应当建立学校、家庭与社会相结合的学生阅读指导工作机制，制定学生阅读指导工作计划，并组织开展针对有阅读障碍的学生的阅读指导。
并列三项任务
-/
def check_e2026add92f2_19 : Rule := ⟨"市、县（市、区）人民政府教育部门", "建立学校、家庭与社会相结合的学生阅读指导工作机制", "制定学生阅读指导工作计划", ["并组织开展针对有阅读障碍的学生的阅读指导"]⟩
theorem rule_e2026add92f2_19 (x : Record) :
    review check_e2026add92f2_19 x = .missing ↔ gap check_e2026add92f2_19 x :=
  missing_iff check_e2026add92f2_19 x
example : tests check_e2026add92f2_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第二十条（节选）　市、县（市、区）人民政府及有关部门应当支持实体书店创新经营模式、多业态融合发展，鼓励和引导实体书店设置阅读专区、配备阅读设施、开展流动售书和公益性阅读活动，提高阅读服务水平。
并列三项任务
-/
def check_e2026add92f2_20 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "支持实体书店创新经营模式、多业态融合发展", "鼓励和引导实体书店设置阅读专区、配备阅读设施、开展流动售书和公益性阅读活动", ["提高阅读服务水平"]⟩
theorem rule_e2026add92f2_20 (x : Record) :
    review check_e2026add92f2_20 x = .missing ↔ gap check_e2026add92f2_20 x :=
  missing_iff check_e2026add92f2_20 x
example : tests check_e2026add92f2_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第六条（节选）　市、县（市、区）人民政府应当支持市容和环境卫生的科学技术研究，推广市容和环境卫生科学技术和先进管理经验，改善市容和环境卫生劳动作业条件，提高市容和环境卫生水平。
并列四项任务
-/
def check_00aef399f7f7_6 : Rule := ⟨"市、县（市、区）人民政府", "支持市容和环境卫生的科学技术研究", "推广市容和环境卫生科学技术和先进管理经验", ["改善市容和环境卫生劳动作业条件", "提高市容和环境卫生水平"]⟩
theorem rule_00aef399f7f7_6 (x : Record) :
    review check_00aef399f7f7_6 x = .missing ↔ gap check_00aef399f7f7_6 x :=
  missing_iff check_00aef399f7f7_6 x
example : tests check_00aef399f7f7_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第十一条（节选）　市、县（市、区）人民政府和工业园区管理机构应当建立健全制造业企业梯度培育机制和促进大中小企业融通发展机制，提升企业竞争力。
并列两项任务
-/
def check_116f64bd05ae_11 : Rule := ⟨"市、县（市、区）人民政府和工业园区管理机构", "建立健全制造业企业梯度培育机制和促进大中小企业融通发展机制", "提升企业竞争力", []⟩
theorem rule_116f64bd05ae_11 (x : Record) :
    review check_116f64bd05ae_11 x = .missing ↔ gap check_116f64bd05ae_11 x :=
  missing_iff check_116f64bd05ae_11 x
example : tests check_116f64bd05ae_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第十六条（节选）　市、县（市、区）人民政府和工业园区管理机构应当加强工业园区安全生产基础设施和监管能力建设，建立完善安全生产监管机制和信息化监管体系。
并列两项任务
-/
def check_116f64bd05ae_16 : Rule := ⟨"市、县（市、区）人民政府和工业园区管理机构", "加强工业园区安全生产基础设施和监管能力建设", "建立完善安全生产监管机制和信息化监管体系", []⟩
theorem rule_116f64bd05ae_16 (x : Record) :
    review check_116f64bd05ae_16 x = .missing ↔ gap check_116f64bd05ae_16 x :=
  missing_iff check_116f64bd05ae_16 x
example : tests check_116f64bd05ae_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门、工业园区管理机构应当支持银行、保险、证券、融资担保、融资租赁等各类金融机构及地方金融组织创新产品和服务，拓宽园区产业投融资渠道，加强对园区产业创新等的金融服务。
并列三项任务
-/
def check_116f64bd05ae_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、工业园区管理机构", "支持银行、保险、证券、融资担保、融资租赁等各类金融机构及地方金融组织创新产品和服务", "拓宽园区产业投融资渠道", ["加强对园区产业创新等的金融服务"]⟩
theorem rule_116f64bd05ae_21 (x : Record) :
    review check_116f64bd05ae_21 x = .missing ↔ gap check_116f64bd05ae_21 x :=
  missing_iff check_116f64bd05ae_21 x
example : tests check_116f64bd05ae_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十二条（节选）　市、县（市、区）人民政府及有关部门应当加大对人才的培养、引进和使用力度，加强工业园区人才队伍建设。
并列两项任务
-/
def check_116f64bd05ae_22 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加大对人才的培养、引进和使用力度", "加强工业园区人才队伍建设", []⟩
theorem rule_116f64bd05ae_22 (x : Record) :
    review check_116f64bd05ae_22 x = .missing ↔ gap check_116f64bd05ae_22 x :=
  missing_iff check_116f64bd05ae_22 x
example : tests check_116f64bd05ae_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第七条（节选）　市、县（市、区）人民政府应当支持海绵城市建设、排水与污水处理的科学研究和技术开发，引进和推广应用排水、污水处理、污泥处理处置和再生水利用的先进技术、工艺、设备和材料，提高排水与污水处理效能。
并列三项任务
-/
def check_a17d194bf51c_7 : Rule := ⟨"市、县（市、区）人民政府", "支持海绵城市建设、排水与污水处理的科学研究和技术开发", "引进和推广应用排水、污水处理、污泥处理处置和再生水利用的先进技术、工艺、设备和材料", ["提高排水与污水处理效能"]⟩
theorem rule_a17d194bf51c_7 (x : Record) :
    review check_a17d194bf51c_7 x = .missing ↔ gap check_a17d194bf51c_7 x :=
  missing_iff check_a17d194bf51c_7 x
example : tests check_a17d194bf51c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第二十二条（节选）　市住房城乡建设主管部门应当制定相关规定，明确城镇污水预处理设施建设的具体要求和鼓励措施，推进污水预处理设施建设。
并列三项任务
-/
def check_a17d194bf51c_22 : Rule := ⟨"市住房城乡建设主管部门", "制定相关规定", "明确城镇污水预处理设施建设的具体要求和鼓励措施", ["推进污水预处理设施建设"]⟩
theorem rule_a17d194bf51c_22 (x : Record) :
    review check_a17d194bf51c_22 x = .missing ↔ gap check_a17d194bf51c_22 x :=
  missing_iff check_a17d194bf51c_22 x
example : tests check_a17d194bf51c_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当组织编制城镇排水与污水处理应急预案，统筹安排应对突发事件以及内涝抢险所必需的物资。
并列两项任务
-/
def check_a17d194bf51c_37 : Rule := ⟨"市、县（市、区）人民政府", "组织编制城镇排水与污水处理应急预案", "统筹安排应对突发事件以及内涝抢险所必需的物资", []⟩
theorem rule_a17d194bf51c_37 (x : Record) :
    review check_a17d194bf51c_37 x = .missing ↔ gap check_a17d194bf51c_37 x :=
  missing_iff check_a17d194bf51c_37 x
example : tests check_a17d194bf51c_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门、精神文明建设委员会及其办事机构应当完善文明行为促进的相关工作制度和保障机制，配备相应工作力量，推进新时代文明实践中心（所、站）建设，组织开展文明创建等实践活动。
并列四项任务
-/
def check_d797307f3cdf_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、精神文明建设委员会及其办事机构", "完善文明行为促进的相关工作制度和保障机制", "配备相应工作力量", ["推进新时代文明实践中心（所、站）建设", "组织开展文明创建等实践活动"]⟩
theorem rule_d797307f3cdf_18 (x : Record) :
    review check_d797307f3cdf_18 x = .missing ↔ gap check_d797307f3cdf_18 x :=
  missing_iff check_d797307f3cdf_18 x
example : tests check_d797307f3cdf_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织编制暴雨灾害防御规划，明确暴雨灾害防御设施建设和管理、防御工程及保障措施等相关内容。
并列两项任务
-/
def check_a3bfdf7b4694_8 : Rule := ⟨"市、县（市、区）人民政府", "组织编制暴雨灾害防御规划", "明确暴雨灾害防御设施建设和管理、防御工程及保障措施等相关内容", []⟩
theorem rule_a3bfdf7b4694_8 (x : Record) :
    review check_a3bfdf7b4694_8 x = .missing ↔ gap check_a3bfdf7b4694_8 x :=
  missing_iff check_a3bfdf7b4694_8 x
example : tests check_a3bfdf7b4694_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第十四条（节选）　教育、自然资源、住房和城乡建设、交通运输、水利、农业农村、文化广电旅游体育、电力等部门和单位应当制定和发布相关行业暴雨灾害防御指引，并督促落实。
并列两项任务
-/
def check_a3bfdf7b4694_14 : Rule := ⟨"教育、自然资源、住房和城乡建设、交通运输、水利、农业农村、文化广电旅游体育、电力等部门和单位", "制定和发布相关行业暴雨灾害防御指引", "并督促落实", []⟩
theorem rule_a3bfdf7b4694_14 (x : Record) :
    review check_a3bfdf7b4694_14 x = .missing ↔ gap check_a3bfdf7b4694_14 x :=
  missing_iff check_a3bfdf7b4694_14 x
example : tests check_a3bfdf7b4694_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第十七条（节选）　电力、通信运营单位应当加强暴雨易灾区的供电、通信网络建设，提升极端强降水天气下气象监测和对外通信保障能力。
并列两项任务
-/
def check_a3bfdf7b4694_17 : Rule := ⟨"电力、通信运营单位", "加强暴雨易灾区的供电、通信网络建设", "提升极端强降水天气下气象监测和对外通信保障能力", []⟩
theorem rule_a3bfdf7b4694_17 (x : Record) :
    review check_a3bfdf7b4694_17 x = .missing ↔ gap check_a3bfdf7b4694_17 x :=
  missing_iff check_a3bfdf7b4694_17 x
example : tests check_a3bfdf7b4694_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立健全暴雨灾害抢险救援资金保障机制，保障转移避险、应急救援、灾后复产所需资金。
并列两项任务
-/
def check_a3bfdf7b4694_31 : Rule := ⟨"市、县（市、区）人民政府", "建立健全暴雨灾害抢险救援资金保障机制", "保障转移避险、应急救援、灾后复产所需资金", []⟩
theorem rule_a3bfdf7b4694_31 (x : Record) :
    review check_a3bfdf7b4694_31 x = .missing ↔ gap check_a3bfdf7b4694_31 x :=
  missing_iff check_a3bfdf7b4694_31 x
example : tests check_a3bfdf7b4694_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三十四条（节选）　市、县（市、区）人民政府及有关部门应当建立健全应急通信保障体系，完善应急通信系统；
并列两项任务
-/
def check_a3bfdf7b4694_34 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "建立健全应急通信保障体系", "完善应急通信系统", []⟩
theorem rule_a3bfdf7b4694_34 (x : Record) :
    review check_a3bfdf7b4694_34 x = .missing ↔ gap check_a3bfdf7b4694_34 x :=
  missing_iff check_a3bfdf7b4694_34 x
example : tests check_a3bfdf7b4694_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第七条（节选）　村民委员会应当发挥村民自治组织作用，组织村民依法参与村庄规划建设管理。
并列两项任务
-/
def check_598401ebae92_7 : Rule := ⟨"村民委员会", "发挥村民自治组织作用", "组织村民依法参与村庄规划建设管理", []⟩
theorem rule_598401ebae92_7 (x : Record) :
    review check_598401ebae92_7 x = .missing ↔ gap check_598401ebae92_7 x :=
  missing_iff check_598401ebae92_7 x
example : tests check_598401ebae92_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第八条（节选）　市、县（市、区）人民政府应当完善国土空间规划建设管理信息平台建设，加强村庄规划建设、村庄公共设施维护等相关信息的收集和应用，促进信息共享，提高管理效能。
并列四项任务
-/
def check_598401ebae92_8 : Rule := ⟨"市、县（市、区）人民政府", "完善国土空间规划建设管理信息平台建设", "加强村庄规划建设、村庄公共设施维护等相关信息的收集和应用", ["促进信息共享", "提高管理效能"]⟩
theorem rule_598401ebae92_8 (x : Record) :
    review check_598401ebae92_8 x = .missing ↔ gap check_598401ebae92_8 x :=
  missing_iff check_598401ebae92_8 x
example : tests check_598401ebae92_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当强化村庄规划建设财政资金监督管理，实施预算绩效管理，提高财政资金使用效益。
并列三项任务
-/
def check_598401ebae92_41 : Rule := ⟨"市、县（市、区）人民政府", "强化村庄规划建设财政资金监督管理", "实施预算绩效管理", ["提高财政资金使用效益"]⟩
theorem rule_598401ebae92_41 (x : Record) :
    review check_598401ebae92_41 x = .missing ↔ gap check_598401ebae92_41 x :=
  missing_iff check_598401ebae92_41 x
example : tests check_598401ebae92_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当优化乡村营商环境，引导外出乡贤返乡投资创业，促进社会资本投向乡村。
并列三项任务
-/
def check_598401ebae92_42 : Rule := ⟨"市、县（市、区）人民政府", "优化乡村营商环境", "引导外出乡贤返乡投资创业", ["促进社会资本投向乡村"]⟩
theorem rule_598401ebae92_42 (x : Record) :
    review check_598401ebae92_42 x = .missing ↔ gap check_598401ebae92_42 x :=
  missing_iff check_598401ebae92_42 x
example : tests check_598401ebae92_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第三十一条（节选）　县（市、区）人民政府环境卫生主管部门应当统筹建立健全可回收物收运体系，统筹规划建设可回收物集散场地和分拣处理中心，合理安排收集、分拣、打包网点，促进生活垃圾的回收利用工作。
并列四项任务
-/
def check_00da94801d25_31 : Rule := ⟨"县（市、区）人民政府环境卫生主管部门", "统筹建立健全可回收物收运体系", "统筹规划建设可回收物集散场地和分拣处理中心", ["合理安排收集、分拣、打包网点", "促进生活垃圾的回收利用工作"]⟩
theorem rule_00da94801d25_31 (x : Record) :
    review check_00da94801d25_31 x = .missing ↔ gap check_00da94801d25_31 x :=
  missing_iff check_00da94801d25_31 x
example : tests check_00da94801d25_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第三十三条（节选）　县（市、区）人民政府应当统筹设置符合技术规范的有害垃圾临时贮存点，建设、完善有害垃圾的收集、运输、处理体系。
并列两项任务
-/
def check_00da94801d25_33 : Rule := ⟨"县（市、区）人民政府", "统筹设置符合技术规范的有害垃圾临时贮存点", "建设、完善有害垃圾的收集、运输、处理体系", []⟩
theorem rule_00da94801d25_33 (x : Record) :
    review check_00da94801d25_33 x = .missing ↔ gap check_00da94801d25_33 x :=
  missing_iff check_00da94801d25_33 x
example : tests check_00da94801d25_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对畜禽养殖污染防治工作的组织领导，加大资金投入，引导和支持畜禽养殖污染防治以及废弃物综合利用，促进畜禽养殖废弃物收集、运输、处置和利用的产业化发展。
并列四项任务
-/
def check_212ff0d5ddb7_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对畜禽养殖污染防治工作的组织领导", "加大资金投入", ["引导和支持畜禽养殖污染防治以及废弃物综合利用", "促进畜禽养殖废弃物收集、运输、处置和利用的产业化发展"]⟩
theorem rule_212ff0d5ddb7_4 (x : Record) :
    review check_212ff0d5ddb7_4 x = .missing ↔ gap check_212ff0d5ddb7_4 x :=
  missing_iff check_212ff0d5ddb7_4 x
example : tests check_212ff0d5ddb7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第八条（节选）　市、县（市、区）人民政府应当鼓励和支持畜禽养殖污染防治、废弃物综合利用、无害化处理的技术研究、装备研发以及先进适用技术的推广应用，促进畜禽养殖污染防治水平的提高。
并列两项任务
-/
def check_212ff0d5ddb7_8 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持畜禽养殖污染防治、废弃物综合利用、无害化处理的技术研究、装备研发以及先进适用技术的推广应用", "促进畜禽养殖污染防治水平的提高", []⟩
theorem rule_212ff0d5ddb7_8 (x : Record) :
    review check_212ff0d5ddb7_8 x = .missing ↔ gap check_212ff0d5ddb7_8 x :=
  missing_iff check_212ff0d5ddb7_8 x
example : tests check_212ff0d5ddb7_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十九条（节选）　市、县（市、区）人民政府应当制定政策，鼓励、支持利用畜禽养殖废弃物生产有机肥以及建设相关配套设施。
并列两项任务
-/
def check_212ff0d5ddb7_19 : Rule := ⟨"市、县（市、区）人民政府", "制定政策", "鼓励、支持利用畜禽养殖废弃物生产有机肥以及建设相关配套设施", []⟩
theorem rule_212ff0d5ddb7_19 (x : Record) :
    review check_212ff0d5ddb7_19 x = .missing ↔ gap check_212ff0d5ddb7_19 x :=
  missing_iff check_212ff0d5ddb7_19 x
example : tests check_212ff0d5ddb7_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十四条（节选）　市、县（市、区）人民政府应当鼓励、支持石材生产加工污染防治和废物综合利用的技术创新，推广先进、适用的污染防治技术和装备，促进科技成果转化，发挥科学技术的支撑作用。
并列四项任务
-/
def check_4f588c050059_14 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、支持石材生产加工污染防治和废物综合利用的技术创新", "推广先进、适用的污染防治技术和装备", ["促进科技成果转化", "发挥科学技术的支撑作用"]⟩
theorem rule_4f588c050059_14 (x : Record) :
    review check_4f588c050059_14 x = .missing ↔ gap check_4f588c050059_14 x :=
  missing_iff check_4f588c050059_14 x
example : tests check_4f588c050059_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二十六条（节选）　文物、知识产权等主管部门以及磨刀山遗址保护管理机构应当加强对磨刀山遗址相关的名称、标识、文化品牌的建设和传播工作，推动其商标、域名注册和相关知识产权保护。
并列两项任务
-/
def check_ff5339fdfd24_26 : Rule := ⟨"文物、知识产权等主管部门以及磨刀山遗址保护管理机构", "加强对磨刀山遗址相关的名称、标识、文化品牌的建设和传播工作", "推动其商标、域名注册和相关知识产权保护", []⟩
theorem rule_ff5339fdfd24_26 (x : Record) :
    review check_ff5339fdfd24_26 x = .missing ↔ gap check_ff5339fdfd24_26 x :=
  missing_iff check_ff5339fdfd24_26 x
example : tests check_ff5339fdfd24_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二十七条（节选）　市、郁南县人民政府以及有关部门应当制定措施，加强考古研究、修缮、修复、陈列展览、宣传教育、文化创意等专业人才的引进和培养，并支持磨刀山遗址考古工作站建设。
并列三项任务
-/
def check_ff5339fdfd24_27 : Rule := ⟨"市、郁南县人民政府以及有关部门", "制定措施", "加强考古研究、修缮、修复、陈列展览、宣传教育、文化创意等专业人才的引进和培养", ["并支持磨刀山遗址考古工作站建设"]⟩
theorem rule_ff5339fdfd24_27 (x : Record) :
    review check_ff5339fdfd24_27 x = .missing ↔ gap check_ff5339fdfd24_27 x :=
  missing_iff check_ff5339fdfd24_27 x
example : tests check_ff5339fdfd24_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第十条（节选）　市、郁南县人民政府农业农村、卫生健康、市场监督管理、林业、中医药等部门应当推进郁南无核黄皮产业标准体系建设，完善郁南无核黄皮苗木繁育、种植、采摘、分级、保鲜、加工、包装、贮藏、运输、中药应用研究开发等各环节相互衔接的标准体系，指导和监督郁南无核黄皮生产经营者按照标准开展生产经营。
并列三项任务
-/
def check_1f38f23d24cc_10 : Rule := ⟨"市、郁南县人民政府农业农村、卫生健康、市场监督管理、林业、中医药等部门", "推进郁南无核黄皮产业标准体系建设", "完善郁南无核黄皮苗木繁育、种植、采摘、分级、保鲜、加工、包装、贮藏、运输、中药应用研究开发等各环节相互衔接的标准体系", ["指导和监督郁南无核黄皮生产经营者按照标准开展生产经营"]⟩
theorem rule_1f38f23d24cc_10 (x : Record) :
    review check_1f38f23d24cc_10 x = .missing ↔ gap check_1f38f23d24cc_10 x :=
  missing_iff check_1f38f23d24cc_10 x
example : tests check_1f38f23d24cc_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第十二条（节选）　市、郁南县人民政府应当落实相关人才政策，引进、培育郁南无核黄皮产业领军人才、创新人才、技能人才和实用人才。
并列两项任务
-/
def check_1f38f23d24cc_12 : Rule := ⟨"市、郁南县人民政府", "落实相关人才政策", "引进、培育郁南无核黄皮产业领军人才、创新人才、技能人才和实用人才", []⟩
theorem rule_1f38f23d24cc_12 (x : Record) :
    review check_1f38f23d24cc_12 x = .missing ↔ gap check_1f38f23d24cc_12 x :=
  missing_iff check_1f38f23d24cc_12 x
example : tests check_1f38f23d24cc_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第十四条（节选）　郁南县人民政府应当建立黄皮种质资源库（圃），加强黄皮种质资源普查、收集、整理、鉴定、登记、保存和利用；
并列两项任务
-/
def check_1f38f23d24cc_14 : Rule := ⟨"郁南县人民政府", "建立黄皮种质资源库（圃）", "加强黄皮种质资源普查、收集、整理、鉴定、登记、保存和利用", []⟩
theorem rule_1f38f23d24cc_14 (x : Record) :
    review check_1f38f23d24cc_14 x = .missing ↔ gap check_1f38f23d24cc_14 x :=
  missing_iff check_1f38f23d24cc_14 x
example : tests check_1f38f23d24cc_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第二十一条（节选）　市、郁南县人民政府应当组织建设符合郁南无核黄皮产业需求的冷链物流基础设施，健全冷链服务规范和监管保障机制。
并列两项任务
-/
def check_1f38f23d24cc_21 : Rule := ⟨"市、郁南县人民政府", "组织建设符合郁南无核黄皮产业需求的冷链物流基础设施", "健全冷链服务规范和监管保障机制", []⟩
theorem rule_1f38f23d24cc_21 (x : Record) :
    review check_1f38f23d24cc_21 x = .missing ↔ gap check_1f38f23d24cc_21 x :=
  missing_iff check_1f38f23d24cc_21 x
example : tests check_1f38f23d24cc_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第二十二条（节选）　市、郁南县人民政府应当支持和推动郁南无核黄皮加工产业园区建设，完善园区道路、电力、燃气、冷库、给排水、网络、工业污水集中处理、工业固体废弃物集中处置等基础设施和检验检测、仓储物流等配套设施建设。
并列两项任务
-/
def check_1f38f23d24cc_22 : Rule := ⟨"市、郁南县人民政府", "支持和推动郁南无核黄皮加工产业园区建设", "完善园区道路、电力、燃气、冷库、给排水、网络、工业污水集中处理、工业固体废弃物集中处置等基础设施和检验检测、仓储物流等配套设施建设", []⟩
theorem rule_1f38f23d24cc_22 (x : Record) :
    review check_1f38f23d24cc_22 x = .missing ↔ gap check_1f38f23d24cc_22 x :=
  missing_iff check_1f38f23d24cc_22 x
example : tests check_1f38f23d24cc_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第二十五条（节选）　市、郁南县人民政府及其有关部门应当实施财政、金融和项目扶持等政策，培育壮大郁南无核黄皮产业龙头企业等生产经营主体，推进郁南无核黄皮生产经营规模化、集约化。
并列三项任务
-/
def check_1f38f23d24cc_25 : Rule := ⟨"市、郁南县人民政府及其有关部门", "实施财政、金融和项目扶持等政策", "培育壮大郁南无核黄皮产业龙头企业等生产经营主体", ["推进郁南无核黄皮生产经营规模化、集约化"]⟩
theorem rule_1f38f23d24cc_25 (x : Record) :
    review check_1f38f23d24cc_25 x = .missing ↔ gap check_1f38f23d24cc_25 x :=
  missing_iff check_1f38f23d24cc_25 x
example : tests check_1f38f23d24cc_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第三十条（节选）　市、郁南县人民政府农业农村主管部门应当做好承诺达标合格证有关工作的指导服务，加强日常监督检查。
并列两项任务
-/
def check_1f38f23d24cc_30 : Rule := ⟨"市、郁南县人民政府农业农村主管部门", "做好承诺达标合格证有关工作的指导服务", "加强日常监督检查", []⟩
theorem rule_1f38f23d24cc_30 (x : Record) :
    review check_1f38f23d24cc_30 x = .missing ↔ gap check_1f38f23d24cc_30 x :=
  missing_iff check_1f38f23d24cc_30 x
example : tests check_1f38f23d24cc_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
