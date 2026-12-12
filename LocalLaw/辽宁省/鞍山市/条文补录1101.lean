import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第十四条（节选）　市、县人民政府及其有关部门应当加强对公用企业运营的监督管理，推动公用企业合理确定其产品、服务价格，提升公用事业服务水平。
并列三项任务
-/
def check_0935029951d5_14 : Rule := ⟨"市、县人民政府及其有关部门", "加强对公用企业运营的监督管理", "推动公用企业合理确定其产品、服务价格", ["提升公用事业服务水平"]⟩
theorem rule_0935029951d5_14 (x : Record) :
    review check_0935029951d5_14 x = .missing ↔ gap check_0935029951d5_14 x :=
  missing_iff check_0935029951d5_14 x
example : tests check_0935029951d5_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第十五条（节选）　市、县人民政府及其有关部门应当制定激励措施，引导金融机构为市场主体提供优质融资服务。
并列两项任务
-/
def check_0935029951d5_15 : Rule := ⟨"市、县人民政府及其有关部门", "制定激励措施", "引导金融机构为市场主体提供优质融资服务", []⟩
theorem rule_0935029951d5_15 (x : Record) :
    review check_0935029951d5_15 x = .missing ↔ gap check_0935029951d5_15 x :=
  missing_iff check_0935029951d5_15 x
example : tests check_0935029951d5_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第十八条（节选）　知识产权部门应当建立知识产权运营平台，开展知识产权价值评估和质押融资。
并列两项任务
-/
def check_0935029951d5_18 : Rule := ⟨"知识产权部门", "建立知识产权运营平台", "开展知识产权价值评估和质押融资", []⟩
theorem rule_0935029951d5_18 (x : Record) :
    review check_0935029951d5_18 x = .missing ↔ gap check_0935029951d5_18 x :=
  missing_iff check_0935029951d5_18 x
example : tests check_0935029951d5_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十一条（节选）　公安、税务、社保和海关等部门应当整合设立登记、印章制作、发票申领、社保登记等各类市场主体开办事项，推动涉证照业务与营业执照多证合一。
并列两项任务
-/
def check_0935029951d5_21 : Rule := ⟨"公安、税务、社保和海关等部门", "整合设立登记、印章制作、发票申领、社保登记等各类市场主体开办事项", "推动涉证照业务与营业执照多证合一", []⟩
theorem rule_0935029951d5_21 (x : Record) :
    review check_0935029951d5_21 x = .missing ↔ gap check_0935029951d5_21 x :=
  missing_iff check_0935029951d5_21 x
example : tests check_0935029951d5_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第五十一条（节选）　市、县人民政府应当建立政府违约失信责任问责机制，开展政府违约失信问题的清理、整治。
并列两项任务
-/
def check_0935029951d5_51 : Rule := ⟨"市、县人民政府", "建立政府违约失信责任问责机制", "开展政府违约失信问题的清理、整治", []⟩
theorem rule_0935029951d5_51 (x : Record) :
    review check_0935029951d5_51 x = .missing ↔ gap check_0935029951d5_51 x :=
  missing_iff check_0935029951d5_51 x
example : tests check_0935029951d5_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第五十八条（节选）　市、县人民政府应当统筹产业发展，加强重点行业、重要领域、战略性新兴产业人才培养开发，引导高等院校毕业生及其他人才在本地就业创业。
并列三项任务
-/
def check_0935029951d5_58 : Rule := ⟨"市、县人民政府", "统筹产业发展", "加强重点行业、重要领域、战略性新兴产业人才培养开发", ["引导高等院校毕业生及其他人才在本地就业创业"]⟩
theorem rule_0935029951d5_58 (x : Record) :
    review check_0935029951d5_58 x = .missing ↔ gap check_0935029951d5_58 x :=
  missing_iff check_0935029951d5_58 x
example : tests check_0935029951d5_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二十二条（节选）　市、县（市）区人民政府及其有关部门应当推动产业园区建设，促进以中小企业集聚为特征的产业集群健康发展。
并列两项任务
-/
def check_0463d0d9bf6c_22 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "推动产业园区建设", "促进以中小企业集聚为特征的产业集群健康发展", []⟩
theorem rule_0463d0d9bf6c_22 (x : Record) :
    review check_0463d0d9bf6c_22 x = .missing ↔ gap check_0463d0d9bf6c_22 x :=
  missing_iff check_0463d0d9bf6c_22 x
example : tests check_0463d0d9bf6c_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第六条（节选）　自管房产单位必须执行国家有关房产管理的方针、政策、法律、法规，接受市房产行政主管部门的行业管理、业务指导和监督检查。
并列两项任务
-/
def check_0b7d940cc60a_6 : Rule := ⟨"自管房产单位", "执行国家有关房产管理的方针、政策、法律、法规", "接受市房产行政主管部门的行业管理、业务指导和监督检查", []⟩
theorem rule_0b7d940cc60a_6 (x : Record) :
    review check_0b7d940cc60a_6 x = .missing ↔ gap check_0b7d940cc60a_6 x :=
  missing_iff check_0b7d940cc60a_6 x
example : tests check_0b7d940cc60a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第三十一条（节选）　市、县（市）区人民政府应当组织燃气主管部门、交通运输、公安等部门制定燃气运输管理办法，加强对燃气运输的管理。
并列两项任务
-/
def check_8474f0cee302_31 : Rule := ⟨"市、县（市）区人民政府", "组织燃气主管部门、交通运输、公安等部门制定燃气运输管理办法", "加强对燃气运输的管理", []⟩
theorem rule_8474f0cee302_31 (x : Record) :
    review check_8474f0cee302_31 x = .missing ↔ gap check_8474f0cee302_31 x :=
  missing_iff check_8474f0cee302_31 x
example : tests check_8474f0cee302_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第四条（节选）　市、县（市）区人民政府应当鼓励、支持技术交易活动，培育、营造技术市场发展环境，引导、促进技术市场发展。
并列三项任务
-/
def check_2b88db53c693_4 : Rule := ⟨"市、县（市）区人民政府", "鼓励、支持技术交易活动", "培育、营造技术市场发展环境", ["引导、促进技术市场发展"]⟩
theorem rule_2b88db53c693_4 (x : Record) :
    review check_2b88db53c693_4 x = .missing ↔ gap check_2b88db53c693_4 x :=
  missing_iff check_2b88db53c693_4 x
example : tests check_2b88db53c693_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门应当采取多种形式，宣传普及气象灾害防御法律、法规和科学知识，提高公众的气象灾害防御意识和应对能力。
并列三项任务
-/
def check_7edc535ebdf6_7 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "采取多种形式", "宣传普及气象灾害防御法律、法规和科学知识", ["提高公众的气象灾害防御意识和应对能力"]⟩
theorem rule_7edc535ebdf6_7 (x : Record) :
    review check_7edc535ebdf6_7 x = .missing ↔ gap check_7edc535ebdf6_7 x :=
  missing_iff check_7edc535ebdf6_7 x
example : tests check_7edc535ebdf6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第五条（节选）　市、县（市）区人民政府应当加强物业管理工作的组织领导，建立综合协调机制、考核评价机制、信用体系，加强对物业管理活动的监督管理。
并列三项任务
-/
def check_88c5a80c8c16_5 : Rule := ⟨"市、县（市）区人民政府", "加强物业管理工作的组织领导", "建立综合协调机制、考核评价机制、信用体系", ["加强对物业管理活动的监督管理"]⟩
theorem rule_88c5a80c8c16_5 (x : Record) :
    review check_88c5a80c8c16_5 x = .missing ↔ gap check_88c5a80c8c16_5 x :=
  missing_iff check_88c5a80c8c16_5 x
example : tests check_88c5a80c8c16_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四十四条（节选）　街道办事处、乡镇人民政府应当引导居民协商确定老旧住宅区的管理模式，推动建立物业管理长效机制。
并列两项任务
-/
def check_88c5a80c8c16_44 : Rule := ⟨"街道办事处、乡镇人民政府", "引导居民协商确定老旧住宅区的管理模式", "推动建立物业管理长效机制", []⟩
theorem rule_88c5a80c8c16_44 (x : Record) :
    review check_88c5a80c8c16_44 x = .missing ↔ gap check_88c5a80c8c16_44 x :=
  missing_iff check_88c5a80c8c16_44 x
example : tests check_88c5a80c8c16_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四十六条（节选）　市、县（市）区人民政府有关部门应当指导、协调老旧住宅区停车位、广告点位的设置和管理，优化小区布局，拓展收益渠道。
并列三项任务
-/
def check_88c5a80c8c16_46 : Rule := ⟨"市、县（市）区人民政府有关部门", "指导、协调老旧住宅区停车位、广告点位的设置和管理", "优化小区布局", ["拓展收益渠道"]⟩
theorem rule_88c5a80c8c16_46 (x : Record) :
    review check_88c5a80c8c16_46 x = .missing ↔ gap check_88c5a80c8c16_46 x :=
  missing_iff check_88c5a80c8c16_46 x
example : tests check_88c5a80c8c16_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第十七条（节选）　市、县（市）区人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，鼓励单位、家庭和个人在生产、生活中减少生活垃圾的产生。
并列两项任务
-/
def check_6b4fdfd03549_17 : Rule := ⟨"市、县（市）区人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制", "鼓励单位、家庭和个人在生产、生活中减少生活垃圾的产生", []⟩
theorem rule_6b4fdfd03549_17 (x : Record) :
    review check_6b4fdfd03549_17 x = .missing ↔ gap check_6b4fdfd03549_17 x :=
  missing_iff check_6b4fdfd03549_17 x
example : tests check_6b4fdfd03549_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第二十六条（节选）　市、县（市）区人民政府应当建立以矿产资源行政主管部门为主的联合执法机制，实行部门联动的执法监督方式，加强对矿产资源的监督管理；
并列三项任务
-/
def check_4e0bb8463de4_26 : Rule := ⟨"市、县（市）区人民政府", "建立以矿产资源行政主管部门为主的联合执法机制", "实行部门联动的执法监督方式", ["加强对矿产资源的监督管理"]⟩
theorem rule_4e0bb8463de4_26 (x : Record) :
    review check_4e0bb8463de4_26 x = .missing ↔ gap check_4e0bb8463de4_26 x :=
  missing_iff check_4e0bb8463de4_26 x
example : tests check_4e0bb8463de4_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第五条（节选）　市、县（市）区人民政府应当保障科学技术研究开发的自由，保护科学技术人员的合法权益。
并列两项任务
-/
def check_fa3276c16b72_5 : Rule := ⟨"市、县（市）区人民政府", "保障科学技术研究开发的自由", "保护科学技术人员的合法权益", []⟩
theorem rule_fa3276c16b72_5 (x : Record) :
    review check_fa3276c16b72_5 x = .missing ↔ gap check_fa3276c16b72_5 x :=
  missing_iff check_fa3276c16b72_5 x
example : tests check_fa3276c16b72_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门应当加大财政性资金投入，落实国家税收、金融政策，制定和实施与区域经济建设、社会发展相适应的产业、政府采购等政策，鼓励和引导社会资金投入，推动全市科学技术研究开发经费持续稳定增长。
并列五项任务
-/
def check_fa3276c16b72_7 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "加大财政性资金投入", "落实国家税收、金融政策", ["制定和实施与区域经济建设、社会发展相适应的产业、政府采购等政策", "鼓励和引导社会资金投入", "推动全市科学技术研究开发经费持续稳定增长"]⟩
theorem rule_fa3276c16b72_7 (x : Record) :
    review check_fa3276c16b72_7 x = .missing ↔ gap check_fa3276c16b72_7 x :=
  missing_iff check_fa3276c16b72_7 x
example : tests check_fa3276c16b72_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十五条（节选）　市、县（市）区人民政府应当鼓励、支持技术交易活动，引导、促进技术市场发展。
并列两项任务
-/
def check_fa3276c16b72_15 : Rule := ⟨"市、县（市）区人民政府", "鼓励、支持技术交易活动", "引导、促进技术市场发展", []⟩
theorem rule_fa3276c16b72_15 (x : Record) :
    review check_fa3276c16b72_15 x = .missing ↔ gap check_fa3276c16b72_15 x :=
  missing_iff check_fa3276c16b72_15 x
example : tests check_fa3276c16b72_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十九条（节选）　市、县（市）区人民政府应当引导和支持企业、高等学校和科研院所之间加强产、学、研合作，建立以企业为主体、市场为导向、产学研紧密结合的科学技术创新体系。
并列两项任务
-/
def check_fa3276c16b72_19 : Rule := ⟨"市、县（市）区人民政府", "引导和支持企业、高等学校和科研院所之间加强产、学、研合作", "建立以企业为主体、市场为导向、产学研紧密结合的科学技术创新体系", []⟩
theorem rule_fa3276c16b72_19 (x : Record) :
    review check_fa3276c16b72_19 x = .missing ↔ gap check_fa3276c16b72_19 x :=
  missing_iff check_fa3276c16b72_19 x
example : tests check_fa3276c16b72_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第二十条（节选）　市、县（市）区人民政府应当鼓励企业研究开发自主知识产权产品，培育科技名牌产品，发挥企业在技术创新中的主体作用。
并列三项任务
-/
def check_fa3276c16b72_20 : Rule := ⟨"市、县（市）区人民政府", "鼓励企业研究开发自主知识产权产品", "培育科技名牌产品", ["发挥企业在技术创新中的主体作用"]⟩
theorem rule_fa3276c16b72_20 (x : Record) :
    review check_fa3276c16b72_20 x = .missing ↔ gap check_fa3276c16b72_20 x :=
  missing_iff check_fa3276c16b72_20 x
example : tests check_fa3276c16b72_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第二十七条（节选）　市、县（市）区人民政府及其有关部门应当加快对传统农业的改造和农业科技园区的建设，优化农业结构，发展设施农业规模生产技术，发展高产、优质、高效的现代农业。
并列四项任务
-/
def check_fa3276c16b72_27 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "加快对传统农业的改造和农业科技园区的建设", "优化农业结构", ["发展设施农业规模生产技术", "发展高产、优质、高效的现代农业"]⟩
theorem rule_fa3276c16b72_27 (x : Record) :
    review check_fa3276c16b72_27 x = .missing ↔ gap check_fa3276c16b72_27 x :=
  missing_iff check_fa3276c16b72_27 x
example : tests check_fa3276c16b72_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十一条（节选）　市、县人民政府应当建设污水处理和雨水开发等非常规水资源利用设施，统筹调配再生水的使用。
并列两项任务
-/
def check_28f13bc2917b_11 : Rule := ⟨"市、县人民政府", "建设污水处理和雨水开发等非常规水资源利用设施", "统筹调配再生水的使用", []⟩
theorem rule_28f13bc2917b_11 (x : Record) :
    review check_28f13bc2917b_11 x = .missing ↔ gap check_28f13bc2917b_11 x :=
  missing_iff check_28f13bc2917b_11 x
example : tests check_28f13bc2917b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十三条（节选）　市、县人民政府应当设立节约用水专项资金并逐年增加节约用水专项资金的投入，支持节约用水事业的发展。
并列两项任务
-/
def check_28f13bc2917b_23 : Rule := ⟨"市、县人民政府", "设立节约用水专项资金并逐年增加节约用水专项资金的投入", "支持节约用水事业的发展", []⟩
theorem rule_28f13bc2917b_23 (x : Record) :
    review check_28f13bc2917b_23 x = .missing ↔ gap check_28f13bc2917b_23 x :=
  missing_iff check_28f13bc2917b_23 x
example : tests check_28f13bc2917b_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
