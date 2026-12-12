import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第七条（节选）　市、县（市）区教育行政主管部门应当制定学校安全工作考核目标和校园安全应急预案，建立安全工作责任制和事故责任追究制，督促学校建立健全并落实安全管理制度，指导学校开展法制、安全、心理健康以及自救自护知识等教育，定期检查学校预防措施落实情况。
并列五项任务
-/
def check_44043b58d5e1_7 : Rule := ⟨"市、县（市）区教育行政主管部门", "制定学校安全工作考核目标和校园安全应急预案", "建立安全工作责任制和事故责任追究制", ["督促学校建立健全并落实安全管理制度", "指导学校开展法制、安全、心理健康以及自救自护知识等教育", "定期检查学校预防措施落实情况"]⟩
theorem rule_44043b58d5e1_7 (x : Record) :
    review check_44043b58d5e1_7 x = .missing ↔ gap check_44043b58d5e1_7 x :=
  missing_iff check_44043b58d5e1_7 x
example : tests check_44043b58d5e1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第五条（节选）　市、县（市）区人民政府应当建立人才引进和人才培育机制，完善人力资源市场，保障人力资源的储备和供给。
并列三项任务
-/
def check_ff2f8f34ec24_5 : Rule := ⟨"市、县（市）区人民政府", "建立人才引进和人才培育机制", "完善人力资源市场", ["保障人力资源的储备和供给"]⟩
theorem rule_ff2f8f34ec24_5 (x : Record) :
    review check_ff2f8f34ec24_5 x = .missing ↔ gap check_ff2f8f34ec24_5 x :=
  missing_iff check_ff2f8f34ec24_5 x
example : tests check_ff2f8f34ec24_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二十四条（节选）　市、县（市）区人民政府应当建立投资环境监测点，听取投资者和企业的意见，提供政策、信息咨询等服务。
并列三项任务
-/
def check_ff2f8f34ec24_24 : Rule := ⟨"市、县（市）区人民政府", "建立投资环境监测点", "听取投资者和企业的意见", ["提供政策、信息咨询等服务"]⟩
theorem rule_ff2f8f34ec24_24 (x : Record) :
    review check_ff2f8f34ec24_24 x = .missing ↔ gap check_ff2f8f34ec24_24 x :=
  missing_iff check_ff2f8f34ec24_24 x
example : tests check_ff2f8f34ec24_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十五条（节选）　有关部门应当建立监督管理协作机制，依法查处各类违法违规收费行为。
并列两项任务
-/
def check_b99e924cb398_15 : Rule := ⟨"有关部门", "建立监督管理协作机制", "依法查处各类违法违规收费行为", []⟩
theorem rule_b99e924cb398_15 (x : Record) :
    review check_b99e924cb398_15 x = .missing ↔ gap check_b99e924cb398_15 x :=
  missing_iff check_b99e924cb398_15 x
example : tests check_b99e924cb398_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第二十七条（节选）　市、县（市）区人民政府及其有关部门应当建立惠企政策兑现工作机制、惠企政策综合服务平台，实行惠企政策免申即享。
并列两项任务
-/
def check_b99e924cb398_27 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "建立惠企政策兑现工作机制、惠企政策综合服务平台", "实行惠企政策免申即享", []⟩
theorem rule_b99e924cb398_27 (x : Record) :
    review check_b99e924cb398_27 x = .missing ↔ gap check_b99e924cb398_27 x :=
  missing_iff check_b99e924cb398_27 x
example : tests check_b99e924cb398_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第二十九条（节选）　市、县（市）区人民政府应当加强政府性融资担保体系建设，建立资本补充、代偿补偿和担保费用补贴机制，鼓励和引导融资担保机构为市场主体提供融资及担保服务。
并列三项任务
-/
def check_b99e924cb398_29 : Rule := ⟨"市、县（市）区人民政府", "加强政府性融资担保体系建设", "建立资本补充、代偿补偿和担保费用补贴机制", ["鼓励和引导融资担保机构为市场主体提供融资及担保服务"]⟩
theorem rule_b99e924cb398_29 (x : Record) :
    review check_b99e924cb398_29 x = .missing ↔ gap check_b99e924cb398_29 x :=
  missing_iff check_b99e924cb398_29 x
example : tests check_b99e924cb398_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十二条（节选）　市、县（市）区人民政府及其有关部门应当采取措施，鼓励金融机构创新知识产权金融产品，开展知识产权质押融资、证券化、融资租赁和知识产权保险业务。
并列三项任务
-/
def check_b99e924cb398_32 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "采取措施", "鼓励金融机构创新知识产权金融产品", ["开展知识产权质押融资、证券化、融资租赁和知识产权保险业务"]⟩
theorem rule_b99e924cb398_32 (x : Record) :
    review check_b99e924cb398_32 x = .missing ↔ gap check_b99e924cb398_32 x :=
  missing_iff check_b99e924cb398_32 x
example : tests check_b99e924cb398_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十三条（节选）　市、县（市）区人民政府及其有关部门应当引导、支持企业拓展市场，组织开展产业配套供需对接活动；
并列两项任务
-/
def check_b99e924cb398_33 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "引导、支持企业拓展市场", "组织开展产业配套供需对接活动", []⟩
theorem rule_b99e924cb398_33 (x : Record) :
    review check_b99e924cb398_33 x = .missing ↔ gap check_b99e924cb398_33 x :=
  missing_iff check_b99e924cb398_33 x
example : tests check_b99e924cb398_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十三条（节选）　市、县（市）区人民政府有关部门应当建立随机抽查机制，建立市场主体名录库和执法检查人员名录库。
并列两项任务
-/
def check_b99e924cb398_43 : Rule := ⟨"市、县（市）区人民政府有关部门", "建立随机抽查机制", "建立市场主体名录库和执法检查人员名录库", []⟩
theorem rule_b99e924cb398_43 (x : Record) :
    review check_b99e924cb398_43 x = .missing ↔ gap check_b99e924cb398_43 x :=
  missing_iff check_b99e924cb398_43 x
example : tests check_b99e924cb398_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第八条（节选）　公安机关、城市管理、农业农村等部门应当公布举报电话，及时处理投诉和举报，并告知处理结果。
并列三项任务
-/
def check_0ed234e1bec3_8 : Rule := ⟨"公安机关、城市管理、农业农村等部门", "公布举报电话", "及时处理投诉和举报", ["并告知处理结果"]⟩
theorem rule_0ed234e1bec3_8 (x : Record) :
    review check_0ed234e1bec3_8 x = .missing ↔ gap check_0ed234e1bec3_8 x :=
  missing_iff check_0ed234e1bec3_8 x
example : tests check_0ed234e1bec3_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第三十条（节选）　各级人民调解组织应当建立和完善劳动争议的受理、转移、委托、信息反馈、调解等各项工作制度，规范工作流程。
并列两项任务
-/
def check_6b6e6808be09_30 : Rule := ⟨"各级人民调解组织", "建立和完善劳动争议的受理、转移、委托、信息反馈、调解等各项工作制度", "规范工作流程", []⟩
theorem rule_6b6e6808be09_30 (x : Record) :
    review check_6b6e6808be09_30 x = .missing ↔ gap check_6b6e6808be09_30 x :=
  missing_iff check_6b6e6808be09_30 x
example : tests check_6b6e6808be09_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十八条（节选）　市、县（市）区古树名木保护主管部门应当建立古树名木保护管理专家咨询和专业技术人才队伍，组织开展古树名木保护专业技术培训。
并列两项任务
-/
def check_982f50e8f9d3_18 : Rule := ⟨"市、县（市）区古树名木保护主管部门", "建立古树名木保护管理专家咨询和专业技术人才队伍", "组织开展古树名木保护专业技术培训", []⟩
theorem rule_982f50e8f9d3_18 (x : Record) :
    review check_982f50e8f9d3_18 x = .missing ↔ gap check_982f50e8f9d3_18 x :=
  missing_iff check_982f50e8f9d3_18 x
example : tests check_982f50e8f9d3_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第二十条（节选）　市、县（市）区古树名木保护主管部门应当采取措施，支持挖掘古树名木和古树后备资源的历史、文化、生态、科研价值。
并列两项任务
-/
def check_982f50e8f9d3_20 : Rule := ⟨"市、县（市）区古树名木保护主管部门", "采取措施", "支持挖掘古树名木和古树后备资源的历史、文化、生态、科研价值", []⟩
theorem rule_982f50e8f9d3_20 (x : Record) :
    review check_982f50e8f9d3_20 x = .missing ↔ gap check_982f50e8f9d3_20 x :=
  missing_iff check_982f50e8f9d3_20 x
example : tests check_982f50e8f9d3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第二十六条（节选）　市、县（市）人民政府应当建立地下管线安全运行监测系统，实行地下管线安全运行监测平台互联互通，加强对重点区域、重点部位地下管线的监测，做好事故防范、灾害防治和应急处置。
并列四项任务
-/
def check_7e4dea7042cf_26 : Rule := ⟨"市、县（市）人民政府", "建立地下管线安全运行监测系统", "实行地下管线安全运行监测平台互联互通", ["加强对重点区域、重点部位地下管线的监测", "做好事故防范、灾害防治和应急处置"]⟩
theorem rule_7e4dea7042cf_26 (x : Record) :
    review check_7e4dea7042cf_26 x = .missing ↔ gap check_7e4dea7042cf_26 x :=
  missing_iff check_7e4dea7042cf_26 x
example : tests check_7e4dea7042cf_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第五十四条（节选）　城乡规划主管部门应当开展城乡规划科学技术研究和推广新技术应用，建立自然资源和地理空间数据库；
并列两项任务
-/
def check_17f0adbb0342_54 : Rule := ⟨"城乡规划主管部门", "开展城乡规划科学技术研究和推广新技术应用", "建立自然资源和地理空间数据库", []⟩
theorem rule_17f0adbb0342_54 (x : Record) :
    review check_17f0adbb0342_54 x = .missing ↔ gap check_17f0adbb0342_54 x :=
  missing_iff check_17f0adbb0342_54 x
example : tests check_17f0adbb0342_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十条（节选）　市、县（市）人民政府应当建立城市供水应急备用水源，保障城市生活用水。
并列两项任务
-/
def check_26073ceee461_10 : Rule := ⟨"市、县（市）人民政府", "建立城市供水应急备用水源", "保障城市生活用水", []⟩
theorem rule_26073ceee461_10 (x : Record) :
    review check_26073ceee461_10 x = .missing ↔ gap check_26073ceee461_10 x :=
  missing_iff check_26073ceee461_10 x
example : tests check_26073ceee461_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第三十七条（节选）　市、县（市）人民政府应当制定措施，加强再生水设施建设，促进再生水、雨水回收利用，鼓励、支持具备条件的企业事业单位利用再生水源用于生产经营和在非生活饮用水中的应用，提高再生水利用率。
并列五项任务
-/
def check_26073ceee461_37 : Rule := ⟨"市、县（市）人民政府", "制定措施", "加强再生水设施建设", ["促进再生水、雨水回收利用", "鼓励、支持具备条件的企业事业单位利用再生水源用于生产经营和在非生活饮用水中的应用", "提高再生水利用率"]⟩
theorem rule_26073ceee461_37 (x : Record) :
    review check_26073ceee461_37 x = .missing ↔ gap check_26073ceee461_37 x :=
  missing_iff check_26073ceee461_37 x
example : tests check_26073ceee461_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第十九条（节选）　市、县（市）区人民政府应当加强科创空间载体建设，建立科创楼宇、科创街坊、科创街区的空间体系，促进科创产业与城市更新协同发展。
并列三项任务
-/
def check_efbf6f3cbffc_19 : Rule := ⟨"市、县（市）区人民政府", "加强科创空间载体建设", "建立科创楼宇、科创街坊、科创街区的空间体系", ["促进科创产业与城市更新协同发展"]⟩
theorem rule_efbf6f3cbffc_19 (x : Record) :
    review check_efbf6f3cbffc_19 x = .missing ↔ gap check_efbf6f3cbffc_19 x :=
  missing_iff check_efbf6f3cbffc_19 x
example : tests check_efbf6f3cbffc_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十二条（节选）　市、县（市）区人民政府应当强化城市更新科技创新支撑，运用大数据、云计算、人工智能等新技术，推进城市更新工作信息化、数字化、智能化，推广绿色低碳、安全韧性、智慧运维等先进科技成果，支持新技术、新工艺、新材料研发与转化应用。
并列五项任务
-/
def check_efbf6f3cbffc_22 : Rule := ⟨"市、县（市）区人民政府", "强化城市更新科技创新支撑", "运用大数据、云计算、人工智能等新技术", ["推进城市更新工作信息化、数字化、智能化", "推广绿色低碳、安全韧性、智慧运维等先进科技成果", "支持新技术、新工艺、新材料研发与转化应用"]⟩
theorem rule_efbf6f3cbffc_22 (x : Record) :
    review check_efbf6f3cbffc_22 x = .missing ↔ gap check_efbf6f3cbffc_22 x :=
  missing_iff check_efbf6f3cbffc_22 x
example : tests check_efbf6f3cbffc_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十八条（节选）　市、县（市）区人民政府应当深化制度创新，制定更新政策措施，加大统筹力度，支持和保障城市更新。
并列四项任务
-/
def check_efbf6f3cbffc_28 : Rule := ⟨"市、县（市）区人民政府", "深化制度创新", "制定更新政策措施", ["加大统筹力度", "支持和保障城市更新"]⟩
theorem rule_efbf6f3cbffc_28 (x : Record) :
    review check_efbf6f3cbffc_28 x = .missing ↔ gap check_efbf6f3cbffc_28 x :=
  missing_iff check_efbf6f3cbffc_28 x
example : tests check_efbf6f3cbffc_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第五条（节选）　市、县（市）区人民政府应当创新城市管理的运行服务机制，引导和支持社会力量参与城市管理，推动市政设施建设和维护、园林绿化养护、环境卫生等公共服务社会化和市场化。
并列三项任务
-/
def check_c30e87c6a164_5 : Rule := ⟨"市、县（市）区人民政府", "创新城市管理的运行服务机制", "引导和支持社会力量参与城市管理", ["推动市政设施建设和维护、园林绿化养护、环境卫生等公共服务社会化和市场化"]⟩
theorem rule_c30e87c6a164_5 (x : Record) :
    review check_c30e87c6a164_5 x = .missing ↔ gap check_c30e87c6a164_5 x :=
  missing_iff check_c30e87c6a164_5 x
example : tests check_c30e87c6a164_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五十条（节选）　城市轨道交通建设运营单位应当组织社会公众参与应急演练，引导社会公众正确应对突发事件。
并列两项任务
-/
def check_e1d4b77b5a38_50 : Rule := ⟨"城市轨道交通建设运营单位", "组织社会公众参与应急演练", "引导社会公众正确应对突发事件", []⟩
theorem rule_e1d4b77b5a38_50 (x : Record) :
    review check_e1d4b77b5a38_50 x = .missing ↔ gap check_e1d4b77b5a38_50 x :=
  missing_iff check_e1d4b77b5a38_50 x
example : tests check_e1d4b77b5a38_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十七条（节选）　市、县（市）区人民政府应当建立计划生育特殊家庭联系人制度，提供帮扶保障。
并列两项任务
-/
def check_de787ca0874e_27 : Rule := ⟨"市、县（市）区人民政府", "建立计划生育特殊家庭联系人制度", "提供帮扶保障", []⟩
theorem rule_de787ca0874e_27 (x : Record) :
    review check_de787ca0874e_27 x = .missing ↔ gap check_de787ca0874e_27 x :=
  missing_iff check_de787ca0874e_27 x
example : tests check_de787ca0874e_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十九条（节选）　市、县（市）区人民政府应当采取措施，引导市场主体为老年人开展助餐服务。
并列两项任务
-/
def check_de787ca0874e_29 : Rule := ⟨"市、县（市）区人民政府", "采取措施", "引导市场主体为老年人开展助餐服务", []⟩
theorem rule_de787ca0874e_29 (x : Record) :
    review check_de787ca0874e_29 x = .missing ↔ gap check_de787ca0874e_29 x :=
  missing_iff check_de787ca0874e_29 x
example : tests check_de787ca0874e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十二条（节选）　市、县（市）区人民政府应当建立老年人能力综合评估制度，确定基本养老服务供给标准和优先顺序。
并列两项任务
-/
def check_de787ca0874e_32 : Rule := ⟨"市、县（市）区人民政府", "建立老年人能力综合评估制度", "确定基本养老服务供给标准和优先顺序", []⟩
theorem rule_de787ca0874e_32 (x : Record) :
    review check_de787ca0874e_32 x = .missing ↔ gap check_de787ca0874e_32 x :=
  missing_iff check_de787ca0874e_32 x
example : tests check_de787ca0874e_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十四条（节选）　市、县（市）区人民政府应当促进医养结合，推动城乡养老服务中心与基层医疗卫生机构毗邻建设。
并列两项任务
-/
def check_de787ca0874e_34 : Rule := ⟨"市、县（市）区人民政府", "促进医养结合", "推动城乡养老服务中心与基层医疗卫生机构毗邻建设", []⟩
theorem rule_de787ca0874e_34 (x : Record) :
    review check_de787ca0874e_34 x = .missing ↔ gap check_de787ca0874e_34 x :=
  missing_iff check_de787ca0874e_34 x
example : tests check_de787ca0874e_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十七条（节选）　市、县（市）区人民政府应当支持养老服务机构规模化、品牌化、连锁化发展，培育具有影响力和竞争力的养老服务品牌。
并列两项任务
-/
def check_de787ca0874e_37 : Rule := ⟨"市、县（市）区人民政府", "支持养老服务机构规模化、品牌化、连锁化发展", "培育具有影响力和竞争力的养老服务品牌", []⟩
theorem rule_de787ca0874e_37 (x : Record) :
    review check_de787ca0874e_37 x = .missing ↔ gap check_de787ca0874e_37 x :=
  missing_iff check_de787ca0874e_37 x
example : tests check_de787ca0874e_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十八条（节选）　市、县（市）区人民政府及其有关部门应当建立居家养老志愿服务队伍，建立志愿服务奖励、回馈、互助等激励机制，开展志愿服务人员居家养老服务专业培训。
并列三项任务
-/
def check_de787ca0874e_38 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "建立居家养老志愿服务队伍", "建立志愿服务奖励、回馈、互助等激励机制", ["开展志愿服务人员居家养老服务专业培训"]⟩
theorem rule_de787ca0874e_38 (x : Record) :
    review check_de787ca0874e_38 x = .missing ↔ gap check_de787ca0874e_38 x :=
  missing_iff check_de787ca0874e_38 x
example : tests check_de787ca0874e_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十九条（节选）　市、县（市）区人民政府应当推动开展长三角以及合肥都市圈区域养老服务协同协作，推进资源互补、信息互通、市场共享、标准互认。
并列两项任务
-/
def check_de787ca0874e_39 : Rule := ⟨"市、县（市）区人民政府", "推动开展长三角以及合肥都市圈区域养老服务协同协作", "推进资源互补、信息互通、市场共享、标准互认", []⟩
theorem rule_de787ca0874e_39 (x : Record) :
    review check_de787ca0874e_39 x = .missing ↔ gap check_de787ca0874e_39 x :=
  missing_iff check_de787ca0874e_39 x
example : tests check_de787ca0874e_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第四十条（节选）　市、县（市）区人民政府应当建立养老服务跨部门综合监管及信息共享机制，加强对养老服务行业的指导、监督、管理。
并列两项任务
-/
def check_de787ca0874e_40 : Rule := ⟨"市、县（市）区人民政府", "建立养老服务跨部门综合监管及信息共享机制", "加强对养老服务行业的指导、监督、管理", []⟩
theorem rule_de787ca0874e_40 (x : Record) :
    review check_de787ca0874e_40 x = .missing ↔ gap check_de787ca0874e_40 x :=
  missing_iff check_de787ca0874e_40 x
example : tests check_de787ca0874e_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第七条（节选）　市、县（市）区人民政府应当制定措施，支持高等院校、科研院所、新型研发机构、科技中介服务机构、科技型企业等单位的专业技术人才参加技术经理人培训。
并列两项任务
-/
def check_efe234ed0d7d_7 : Rule := ⟨"市、县（市）区人民政府", "制定措施", "支持高等院校、科研院所、新型研发机构、科技中介服务机构、科技型企业等单位的专业技术人才参加技术经理人培训", []⟩
theorem rule_efe234ed0d7d_7 (x : Record) :
    review check_efe234ed0d7d_7 x = .missing ↔ gap check_efe234ed0d7d_7 x :=
  missing_iff check_efe234ed0d7d_7 x
example : tests check_efe234ed0d7d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第十四条（节选）　市、县（市）区科学技术主管部门应当组织建立技术经理人与高等院校、科研院所、新型研发机构、产业园区、科技型企业等对接联络机制，建立涵盖技术研发、成果转化、企业孵化、产业化开发的全链条孵化体系，构建开放、共享、协同的科技成果转化生态环境。
并列三项任务
-/
def check_efe234ed0d7d_14 : Rule := ⟨"市、县（市）区科学技术主管部门", "组织建立技术经理人与高等院校、科研院所、新型研发机构、产业园区、科技型企业等对接联络机制", "建立涵盖技术研发、成果转化、企业孵化、产业化开发的全链条孵化体系", ["构建开放、共享、协同的科技成果转化生态环境"]⟩
theorem rule_efe234ed0d7d_14 (x : Record) :
    review check_efe234ed0d7d_14 x = .missing ↔ gap check_efe234ed0d7d_14 x :=
  missing_iff check_efe234ed0d7d_14 x
example : tests check_efe234ed0d7d_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第十六条（节选）　市、县（市）区发展改革部门应当建立应用场景对接机制，发布场景清单，组织技术经理人开展场景供需对接。
并列三项任务
-/
def check_efe234ed0d7d_16 : Rule := ⟨"市、县（市）区发展改革部门", "建立应用场景对接机制", "发布场景清单", ["组织技术经理人开展场景供需对接"]⟩
theorem rule_efe234ed0d7d_16 (x : Record) :
    review check_efe234ed0d7d_16 x = .missing ↔ gap check_efe234ed0d7d_16 x :=
  missing_iff check_efe234ed0d7d_16 x
example : tests check_efe234ed0d7d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第二十三条（节选）　市、县（市）区科学技术、人力资源社会保障部门应当支持技术经理人依法参加专业职称评定和高层次人才分类认定，做好有关指导和培训工作。
并列两项任务
-/
def check_efe234ed0d7d_23 : Rule := ⟨"市、县（市）区科学技术、人力资源社会保障部门", "支持技术经理人依法参加专业职称评定和高层次人才分类认定", "做好有关指导和培训工作", []⟩
theorem rule_efe234ed0d7d_23 (x : Record) :
    review check_efe234ed0d7d_23 x = .missing ↔ gap check_efe234ed0d7d_23 x :=
  missing_iff check_efe234ed0d7d_23 x
example : tests check_efe234ed0d7d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第九条（节选）　文物行政主管部门和使用单位应当建立档案，确定责任人。
并列两项任务
-/
def check_c88ce677dfa7_9 : Rule := ⟨"文物行政主管部门和使用单位", "建立档案", "确定责任人", []⟩
theorem rule_c88ce677dfa7_9 (x : Record) :
    review check_c88ce677dfa7_9 x = .missing ↔ gap check_c88ce677dfa7_9 x :=
  missing_iff check_c88ce677dfa7_9 x
example : tests check_c88ce677dfa7_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当制定扶持政策，鼓励支持公民、法人和其他组织利用其合法收藏的文物设立各类非国有博物馆，开展社会教育和服务活动。
并列三项任务
-/
def check_c88ce677dfa7_31 : Rule := ⟨"市、县（市、区）人民政府", "制定扶持政策", "鼓励支持公民、法人和其他组织利用其合法收藏的文物设立各类非国有博物馆", ["开展社会教育和服务活动"]⟩
theorem rule_c88ce677dfa7_31 (x : Record) :
    review check_c88ce677dfa7_31 x = .missing ↔ gap check_c88ce677dfa7_31 x :=
  missing_iff check_c88ce677dfa7_31 x
example : tests check_c88ce677dfa7_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第六条（节选）　市、县（市）区人民政府及其有关部门应当推动智能网联汽车以及功能型无人车技术基础研究、应用研究和技术成果转化，促进智能网联汽车以及功能型无人车创新研发、检验检测、生产制造。
并列两项任务
-/
def check_58d4255729b2_6 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "推动智能网联汽车以及功能型无人车技术基础研究、应用研究和技术成果转化", "促进智能网联汽车以及功能型无人车创新研发、检验检测、生产制造", []⟩
theorem rule_58d4255729b2_6 (x : Record) :
    review check_58d4255729b2_6 x = .missing ↔ gap check_58d4255729b2_6 x :=
  missing_iff check_58d4255729b2_6 x
example : tests check_58d4255729b2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十九条（节选）　市、县（市）区人民政府应当采取有效措施，提高水资源利用效率。
并列两项任务
-/
def check_9dc5c5065217_19 : Rule := ⟨"市、县（市）区人民政府", "采取有效措施", "提高水资源利用效率", []⟩
theorem rule_9dc5c5065217_19 (x : Record) :
    review check_9dc5c5065217_19 x = .missing ↔ gap check_9dc5c5065217_19 x :=
  missing_iff check_9dc5c5065217_19 x
example : tests check_9dc5c5065217_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四十五条（节选）　市、县（市）区人民政府应当加强本区域内生态林建设，建设河道防护林、湖滨防护林、农田防护林、水源涵养林等生态隔离带。
并列两项任务
-/
def check_9dc5c5065217_45 : Rule := ⟨"市、县（市）区人民政府", "加强本区域内生态林建设", "建设河道防护林、湖滨防护林、农田防护林、水源涵养林等生态隔离带", []⟩
theorem rule_9dc5c5065217_45 (x : Record) :
    review check_9dc5c5065217_45 x = .missing ↔ gap check_9dc5c5065217_45 x :=
  missing_iff check_9dc5c5065217_45 x
example : tests check_9dc5c5065217_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四十六条（节选）　市、县（市）区人民政府应当采取退耕、种草、生态移民等措施，加强湿地建设和生态恢复。
并列两项任务
-/
def check_9dc5c5065217_46 : Rule := ⟨"市、县（市）区人民政府", "采取退耕、种草、生态移民等措施", "加强湿地建设和生态恢复", []⟩
theorem rule_9dc5c5065217_46 (x : Record) :
    review check_9dc5c5065217_46 x = .missing ↔ gap check_9dc5c5065217_46 x :=
  missing_iff check_9dc5c5065217_46 x
example : tests check_9dc5c5065217_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门应当宣传普及燃气相关法律法规和安全知识，提高社会公众安全和节约使用燃气的意识。
并列两项任务
-/
def check_4025f028eb97_7 : Rule := ⟨"市、县（市）区人民政府及其有关部门", "宣传普及燃气相关法律法规和安全知识", "提高社会公众安全和节约使用燃气的意识", []⟩
theorem rule_4025f028eb97_7 (x : Record) :
    review check_4025f028eb97_7 x = .missing ↔ gap check_4025f028eb97_7 x :=
  missing_iff check_4025f028eb97_7 x
example : tests check_4025f028eb97_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第十八条（节选）　市、县（市）区人民政府应当建立应急保障机制，制定应急预案。
并列两项任务
-/
def check_4563cd8632d4_18 : Rule := ⟨"市、县（市）区人民政府", "建立应急保障机制", "制定应急预案", []⟩
theorem rule_4563cd8632d4_18 (x : Record) :
    review check_4563cd8632d4_18 x = .missing ↔ gap check_4563cd8632d4_18 x :=
  missing_iff check_4563cd8632d4_18 x
example : tests check_4563cd8632d4_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第二十二条（节选）　市人民政府应当制定措施，鼓励国家工作人员、医务人员和教师、高等院校在校学生定期献血；
并列两项任务
-/
def check_4563cd8632d4_22 : Rule := ⟨"市人民政府", "制定措施", "鼓励国家工作人员、医务人员和教师、高等院校在校学生定期献血", []⟩
theorem rule_4563cd8632d4_22 (x : Record) :
    review check_4563cd8632d4_22 x = .missing ↔ gap check_4563cd8632d4_22 x :=
  missing_iff check_4563cd8632d4_22 x
example : tests check_4563cd8632d4_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十四条（节选）　环城公园管理机构应当建立健全景区资源和设施保护的各项制度，制定保护措施，落实保护责任制。
并列三项任务
-/
def check_f0ff3d26269a_14 : Rule := ⟨"环城公园管理机构", "建立健全景区资源和设施保护的各项制度", "制定保护措施", ["落实保护责任制"]⟩
theorem rule_f0ff3d26269a_14 (x : Record) :
    review check_f0ff3d26269a_14 x = .missing ↔ gap check_f0ff3d26269a_14 x :=
  missing_iff check_f0ff3d26269a_14 x
example : tests check_f0ff3d26269a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十二条（节选）　供销部门应当建立与再生资源利用相适应的回收体系，制定措施鼓励企业对可回收物以及大件垃圾进行回收处理；
并列两项任务
-/
def check_e29b95f24a95_12 : Rule := ⟨"供销部门", "建立与再生资源利用相适应的回收体系", "制定措施鼓励企业对可回收物以及大件垃圾进行回收处理", []⟩
theorem rule_e29b95f24a95_12 (x : Record) :
    review check_e29b95f24a95_12 x = .missing ↔ gap check_e29b95f24a95_12 x :=
  missing_iff check_e29b95f24a95_12 x
example : tests check_e29b95f24a95_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第十三条（节选）　市人民政府应当统筹规划建设生活垃圾终端处理利用设施，建立具有垃圾分类与再生资源回收功能的交投点和中转站，实行垃圾收运系统与再生资源回收利用系统的衔接；
并列三项任务
-/
def check_e29b95f24a95_13 : Rule := ⟨"市人民政府", "统筹规划建设生活垃圾终端处理利用设施", "建立具有垃圾分类与再生资源回收功能的交投点和中转站", ["实行垃圾收运系统与再生资源回收利用系统的衔接"]⟩
theorem rule_e29b95f24a95_13 (x : Record) :
    review check_e29b95f24a95_13 x = .missing ↔ gap check_e29b95f24a95_13 x :=
  missing_iff check_e29b95f24a95_13 x
example : tests check_e29b95f24a95_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第七条（节选）　市、县（市）区人民政府应当建立行政监管、司法保护、仲裁调解、行业自律、社会监督、公共服务、纠纷多元调处、公民诚信等协同一体的知识产权保护工作机制，加强知识产权保护工作协调、考核评价、分析评议、金融创新、区域协同、应急管理等制度建设。
并列两项任务
-/
def check_f5d3abf38a96_7 : Rule := ⟨"市、县（市）区人民政府", "建立行政监管、司法保护、仲裁调解、行业自律、社会监督、公共服务、纠纷多元调处、公民诚信等协同一体的知识产权保护工作机制", "加强知识产权保护工作协调、考核评价、分析评议、金融创新、区域协同、应急管理等制度建设", []⟩
theorem rule_f5d3abf38a96_7 (x : Record) :
    review check_f5d3abf38a96_7 x = .missing ↔ gap check_f5d3abf38a96_7 x :=
  missing_iff check_f5d3abf38a96_7 x
example : tests check_f5d3abf38a96_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第十条（节选）　市、县（市）区知识产权主管部门、有关部门应当加强数据生产、流通、运用、共享等环节知识产权保护，引导市场主体做好数据产品、数据服务的知识产权合规经营和侵权风险防范。
并列两项任务
-/
def check_f5d3abf38a96_10 : Rule := ⟨"市、县（市）区知识产权主管部门、有关部门", "加强数据生产、流通、运用、共享等环节知识产权保护", "引导市场主体做好数据产品、数据服务的知识产权合规经营和侵权风险防范", []⟩
theorem rule_f5d3abf38a96_10 (x : Record) :
    review check_f5d3abf38a96_10 x = .missing ↔ gap check_f5d3abf38a96_10 x :=
  missing_iff check_f5d3abf38a96_10 x
example : tests check_f5d3abf38a96_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第十一条（节选）　市知识产权主管部门、有关部门应当加强知识产权检验鉴定能力建设，培育知识产权检验鉴定、商业秘密鉴定等机构，推动规范化管理。
并列三项任务
-/
def check_f5d3abf38a96_11 : Rule := ⟨"市知识产权主管部门、有关部门", "加强知识产权检验鉴定能力建设", "培育知识产权检验鉴定、商业秘密鉴定等机构", ["推动规范化管理"]⟩
theorem rule_f5d3abf38a96_11 (x : Record) :
    review check_f5d3abf38a96_11 x = .missing ↔ gap check_f5d3abf38a96_11 x :=
  missing_iff check_f5d3abf38a96_11 x
example : tests check_f5d3abf38a96_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第十七条（节选）　市知识产权主管部门、有关部门应当加强对高等院校、科研机构、行业组织、知识产权服务机构以及企业事业等有关单位的指导，引导其建立和完善内部保护机制。
并列两项任务
-/
def check_f5d3abf38a96_17 : Rule := ⟨"市知识产权主管部门、有关部门", "加强对高等院校、科研机构、行业组织、知识产权服务机构以及企业事业等有关单位的指导", "引导其建立和完善内部保护机制", []⟩
theorem rule_f5d3abf38a96_17 (x : Record) :
    review check_f5d3abf38a96_17 x = .missing ↔ gap check_f5d3abf38a96_17 x :=
  missing_iff check_f5d3abf38a96_17 x
example : tests check_f5d3abf38a96_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十五条（节选）　市知识产权主管部门、有关部门应当建立专利导航机制，推动专利导航标准化建设，培育、引进高水平专利导航服务机构。
并列三项任务
-/
def check_f5d3abf38a96_25 : Rule := ⟨"市知识产权主管部门、有关部门", "建立专利导航机制", "推动专利导航标准化建设", ["培育、引进高水平专利导航服务机构"]⟩
theorem rule_f5d3abf38a96_25 (x : Record) :
    review check_f5d3abf38a96_25 x = .missing ↔ gap check_f5d3abf38a96_25 x :=
  missing_iff check_f5d3abf38a96_25 x
example : tests check_f5d3abf38a96_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十七条（节选）　市知识产权主管部门、有关部门应当实施高价值专利培育计划，建设产业高价值专利培育中心，培育具有核心技术和规模化应用前景的高价值专利。
并列三项任务
-/
def check_f5d3abf38a96_27 : Rule := ⟨"市知识产权主管部门、有关部门", "实施高价值专利培育计划", "建设产业高价值专利培育中心", ["培育具有核心技术和规模化应用前景的高价值专利"]⟩
theorem rule_f5d3abf38a96_27 (x : Record) :
    review check_f5d3abf38a96_27 x = .missing ↔ gap check_f5d3abf38a96_27 x :=
  missing_iff check_f5d3abf38a96_27 x
example : tests check_f5d3abf38a96_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三十四条（节选）　市、县（市）区人民政府应当加大对驰名商标保护，培育国际、国内具有影响力的品牌。
并列两项任务
-/
def check_f5d3abf38a96_34 : Rule := ⟨"市、县（市）区人民政府", "加大对驰名商标保护", "培育国际、国内具有影响力的品牌", []⟩
theorem rule_f5d3abf38a96_34 (x : Record) :
    review check_f5d3abf38a96_34 x = .missing ↔ gap check_f5d3abf38a96_34 x :=
  missing_iff check_f5d3abf38a96_34 x
example : tests check_f5d3abf38a96_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三十六条（节选）　市、县（市）区知识产权主管部门、有关部门应当开展知识产权试点、示范县区和园区建设，支持知识产权示范企业和优势企业建设，支持国家知识产权试点、示范高校建设。
并列三项任务
-/
def check_f5d3abf38a96_36 : Rule := ⟨"市、县（市）区知识产权主管部门、有关部门", "开展知识产权试点、示范县区和园区建设", "支持知识产权示范企业和优势企业建设", ["支持国家知识产权试点、示范高校建设"]⟩
theorem rule_f5d3abf38a96_36 (x : Record) :
    review check_f5d3abf38a96_36 x = .missing ↔ gap check_f5d3abf38a96_36 x :=
  missing_iff check_f5d3abf38a96_36 x
example : tests check_f5d3abf38a96_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第四十四条（节选）　市、县（市）区知识产权主管部门、有关部门应当建立知识产权维权援助工作网络，加强维权援助与裁决、执法、司法、仲裁、调解等工作的衔接。
并列两项任务
-/
def check_f5d3abf38a96_44 : Rule := ⟨"市、县（市）区知识产权主管部门、有关部门", "建立知识产权维权援助工作网络", "加强维权援助与裁决、执法、司法、仲裁、调解等工作的衔接", []⟩
theorem rule_f5d3abf38a96_44 (x : Record) :
    review check_f5d3abf38a96_44 x = .missing ↔ gap check_f5d3abf38a96_44 x :=
  missing_iff check_f5d3abf38a96_44 x
example : tests check_f5d3abf38a96_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第四十五条（节选）　市知识产权主管部门、有关部门应当建立海外知识产权预警与应急管理机制，指导企业开展海外知识产权纠纷应对工作，鼓励、引导保险机构开展知识产权海外侵权保险业务。
并列三项任务
-/
def check_f5d3abf38a96_45 : Rule := ⟨"市知识产权主管部门、有关部门", "建立海外知识产权预警与应急管理机制", "指导企业开展海外知识产权纠纷应对工作", ["鼓励、引导保险机构开展知识产权海外侵权保险业务"]⟩
theorem rule_f5d3abf38a96_45 (x : Record) :
    review check_f5d3abf38a96_45 x = .missing ↔ gap check_f5d3abf38a96_45 x :=
  missing_iff check_f5d3abf38a96_45 x
example : tests check_f5d3abf38a96_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第四十九条（节选）　市、县（市）区人民政府应当加强知识产权行政执法队伍专业化建设，加强专业人才交流和培养。
并列两项任务
-/
def check_f5d3abf38a96_49 : Rule := ⟨"市、县（市）区人民政府", "加强知识产权行政执法队伍专业化建设", "加强专业人才交流和培养", []⟩
theorem rule_f5d3abf38a96_49 (x : Record) :
    review check_f5d3abf38a96_49 x = .missing ↔ gap check_f5d3abf38a96_49 x :=
  missing_iff check_f5d3abf38a96_49 x
example : tests check_f5d3abf38a96_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十六条（节选）　市、县（市）区科学技术协会应当组织开展多种形式的社区科普活动，推动科技、安全、卫生、健康、节能、环保等进社区，提升居民应用科学知识解决实际问题、参与公共事务管理、抵制封建迷信和伪科学的能力。
并列三项任务
-/
def check_b98b59b26b32_16 : Rule := ⟨"市、县（市）区科学技术协会", "组织开展多种形式的社区科普活动", "推动科技、安全、卫生、健康、节能、环保等进社区", ["提升居民应用科学知识解决实际问题、参与公共事务管理、抵制封建迷信和伪科学的能力"]⟩
theorem rule_b98b59b26b32_16 (x : Record) :
    review check_b98b59b26b32_16 x = .missing ↔ gap check_b98b59b26b32_16 x :=
  missing_iff check_b98b59b26b32_16 x
example : tests check_b98b59b26b32_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第二十四条（节选）　市、县（市）区人民政府应当制定措施，支持培育科普产业，促进科普与文化、旅游、体育等产业融合发展，加大优质科普产品供给。
并列四项任务
-/
def check_b98b59b26b32_24 : Rule := ⟨"市、县（市）区人民政府", "制定措施", "支持培育科普产业", ["促进科普与文化、旅游、体育等产业融合发展", "加大优质科普产品供给"]⟩
theorem rule_b98b59b26b32_24 (x : Record) :
    review check_b98b59b26b32_24 x = .missing ↔ gap check_b98b59b26b32_24 x :=
  missing_iff check_b98b59b26b32_24 x
example : tests check_b98b59b26b32_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第二十五条（节选）　市、县（市）区人民政府应当加大财政经费对科普的投入，支持、培育和推动科普事业发展。
并列两项任务
-/
def check_b98b59b26b32_25 : Rule := ⟨"市、县（市）区人民政府", "加大财政经费对科普的投入", "支持、培育和推动科普事业发展", []⟩
theorem rule_b98b59b26b32_25 (x : Record) :
    review check_b98b59b26b32_25 x = .missing ↔ gap check_b98b59b26b32_25 x :=
  missing_iff check_b98b59b26b32_25 x
example : tests check_b98b59b26b32_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第二十七条（节选）　市、县（市）区人民政府应当加强科普队伍建设，优化队伍结构，完善科普培训体系，建立科普人才库。
并列四项任务
-/
def check_b98b59b26b32_27 : Rule := ⟨"市、县（市）区人民政府", "加强科普队伍建设", "优化队伍结构", ["完善科普培训体系", "建立科普人才库"]⟩
theorem rule_b98b59b26b32_27 (x : Record) :
    review check_b98b59b26b32_27 x = .missing ↔ gap check_b98b59b26b32_27 x :=
  missing_iff check_b98b59b26b32_27 x
example : tests check_b98b59b26b32_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第十七条（节选）　市、县（市）区人民政府应当支持开展成果推介会、项目对接会、成果竞拍会等活动，促进成果转化供给与需求的有效对接。
并列两项任务
-/
def check_9f4cb42d018c_17 : Rule := ⟨"市、县（市）区人民政府", "支持开展成果推介会、项目对接会、成果竞拍会等活动", "促进成果转化供给与需求的有效对接", []⟩
theorem rule_9f4cb42d018c_17 (x : Record) :
    review check_9f4cb42d018c_17 x = .missing ↔ gap check_9f4cb42d018c_17 x :=
  missing_iff check_9f4cb42d018c_17 x
example : tests check_9f4cb42d018c_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第十八条（节选）　市、县（市）区人民政府应当建设科技市场，完善技术交易功能。
并列两项任务
-/
def check_9f4cb42d018c_18 : Rule := ⟨"市、县（市）区人民政府", "建设科技市场", "完善技术交易功能", []⟩
theorem rule_9f4cb42d018c_18 (x : Record) :
    review check_9f4cb42d018c_18 x = .missing ↔ gap check_9f4cb42d018c_18 x :=
  missing_iff check_9f4cb42d018c_18 x
example : tests check_9f4cb42d018c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第十九条（节选）　市、县（市）区人民政府应当建立科技成果评价机制，完善社会组织、企业、投融资机构等共同参与的多元评价体系，推动创新链、产业链、价值链深度融合。
并列三项任务
-/
def check_9f4cb42d018c_19 : Rule := ⟨"市、县（市）区人民政府", "建立科技成果评价机制", "完善社会组织、企业、投融资机构等共同参与的多元评价体系", ["推动创新链、产业链、价值链深度融合"]⟩
theorem rule_9f4cb42d018c_19 (x : Record) :
    review check_9f4cb42d018c_19 x = .missing ↔ gap check_9f4cb42d018c_19 x :=
  missing_iff check_9f4cb42d018c_19 x
example : tests check_9f4cb42d018c_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第二十四条（节选）　市、县（市）区人民政府应当加强技术应用场景基础设施建设，加大应用场景开放力度。
并列两项任务
-/
def check_9f4cb42d018c_24 : Rule := ⟨"市、县（市）区人民政府", "加强技术应用场景基础设施建设", "加大应用场景开放力度", []⟩
theorem rule_9f4cb42d018c_24 (x : Record) :
    review check_9f4cb42d018c_24 x = .missing ↔ gap check_9f4cb42d018c_24 x :=
  missing_iff check_9f4cb42d018c_24 x
example : tests check_9f4cb42d018c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第二十五条（节选）　市、县（市）区人民政府应当推动产业基础高级化、产业链现代化，推动电子信息、家用电器制造、装备制造、汽车及其零部件制造等优势产业高端化、智能化、绿色化。
并列两项任务
-/
def check_9f4cb42d018c_25 : Rule := ⟨"市、县（市）区人民政府", "推动产业基础高级化、产业链现代化", "推动电子信息、家用电器制造、装备制造、汽车及其零部件制造等优势产业高端化、智能化、绿色化", []⟩
theorem rule_9f4cb42d018c_25 (x : Record) :
    review check_9f4cb42d018c_25 x = .missing ↔ gap check_9f4cb42d018c_25 x :=
  missing_iff check_9f4cb42d018c_25 x
example : tests check_9f4cb42d018c_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第二十八条（节选）　市、县（市）区人民政府应当制定措施，加强对科技创新管理人才的培养和引进。
并列两项任务
-/
def check_9f4cb42d018c_28 : Rule := ⟨"市、县（市）区人民政府", "制定措施", "加强对科技创新管理人才的培养和引进", []⟩
theorem rule_9f4cb42d018c_28 (x : Record) :
    review check_9f4cb42d018c_28 x = .missing ↔ gap check_9f4cb42d018c_28 x :=
  missing_iff check_9f4cb42d018c_28 x
example : tests check_9f4cb42d018c_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十一条（节选）　市、县（市）区人民政府应当建立以创新能力、质量、实效、贡献为导向的科技人才评价体系，建立体现知识、技术等创新要素价值的收益分配机制。
并列两项任务
-/
def check_9f4cb42d018c_31 : Rule := ⟨"市、县（市）区人民政府", "建立以创新能力、质量、实效、贡献为导向的科技人才评价体系", "建立体现知识、技术等创新要素价值的收益分配机制", []⟩
theorem rule_9f4cb42d018c_31 (x : Record) :
    review check_9f4cb42d018c_31 x = .missing ↔ gap check_9f4cb42d018c_31 x :=
  missing_iff check_9f4cb42d018c_31 x
example : tests check_9f4cb42d018c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十六条（节选）　市、县（市）区人民政府应当制定措施，促进知识产权与科技创新产业融合。
并列两项任务
-/
def check_9f4cb42d018c_36 : Rule := ⟨"市、县（市）区人民政府", "制定措施", "促进知识产权与科技创新产业融合", []⟩
theorem rule_9f4cb42d018c_36 (x : Record) :
    review check_9f4cb42d018c_36 x = .missing ↔ gap check_9f4cb42d018c_36 x :=
  missing_iff check_9f4cb42d018c_36 x
example : tests check_9f4cb42d018c_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十九条（节选）　市、县（市）区人民政府以及有关部门应当建立知识产权侵权行为快速查处机制，提高行政执法效率。
并列两项任务
-/
def check_9f4cb42d018c_39 : Rule := ⟨"市、县（市）区人民政府以及有关部门", "建立知识产权侵权行为快速查处机制", "提高行政执法效率", []⟩
theorem rule_9f4cb42d018c_39 (x : Record) :
    review check_9f4cb42d018c_39 x = .missing ↔ gap check_9f4cb42d018c_39 x :=
  missing_iff check_9f4cb42d018c_39 x
example : tests check_9f4cb42d018c_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第四十条（节选）　市、县（市）区人民政府应当加强知识产权服务业载体建设，建立区域知识产权运营服务平台，培育知识产权服务机构，加强知识产权服务业监管。
并列四项任务
-/
def check_9f4cb42d018c_40 : Rule := ⟨"市、县（市）区人民政府", "加强知识产权服务业载体建设", "建立区域知识产权运营服务平台", ["培育知识产权服务机构", "加强知识产权服务业监管"]⟩
theorem rule_9f4cb42d018c_40 (x : Record) :
    review check_9f4cb42d018c_40 x = .missing ↔ gap check_9f4cb42d018c_40 x :=
  missing_iff check_9f4cb42d018c_40 x
example : tests check_9f4cb42d018c_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第四十五条（节选）　市、县（市）区人民政府应当加强对接长三角一体化科技创新合作交流，建立科技创新资源共享机制，建设大型仪器设备、科技文献等各类资源共享平台，推动重大科技基础设施、大型科学仪器设施以及科技信息、科学数据、科技报告等开放共享。
并列四项任务
-/
def check_9f4cb42d018c_45 : Rule := ⟨"市、县（市）区人民政府", "加强对接长三角一体化科技创新合作交流", "建立科技创新资源共享机制", ["建设大型仪器设备、科技文献等各类资源共享平台", "推动重大科技基础设施、大型科学仪器设施以及科技信息、科学数据、科技报告等开放共享"]⟩
theorem rule_9f4cb42d018c_45 (x : Record) :
    review check_9f4cb42d018c_45 x = .missing ↔ gap check_9f4cb42d018c_45 x :=
  missing_iff check_9f4cb42d018c_45 x
example : tests check_9f4cb42d018c_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第五条（节选）　市、县（市）区人民政府应当加强对绿色建筑发展工作的领导，建立和完善工作机制，推动绿色建筑的发展。
并列三项任务
-/
def check_70211215ceab_5 : Rule := ⟨"市、县（市）区人民政府", "加强对绿色建筑发展工作的领导", "建立和完善工作机制", ["推动绿色建筑的发展"]⟩
theorem rule_70211215ceab_5 (x : Record) :
    review check_70211215ceab_5 x = .missing ↔ gap check_70211215ceab_5 x :=
  missing_iff check_70211215ceab_5 x
example : tests check_70211215ceab_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十一条（节选）　市、县（市）区人民政府质量技术监督行政主管部门和工商行政管理部门应当加强绿色建筑材料和产品的生产、销售环节的监管，依法查处假冒伪劣、无名称、无厂名、无厂址等不合格的建筑材料与产品。
并列两项任务
-/
def check_70211215ceab_21 : Rule := ⟨"市、县（市）区人民政府质量技术监督行政主管部门和工商行政管理部门", "加强绿色建筑材料和产品的生产、销售环节的监管", "依法查处假冒伪劣、无名称、无厂名、无厂址等不合格的建筑材料与产品", []⟩
theorem rule_70211215ceab_21 (x : Record) :
    review check_70211215ceab_21 x = .missing ↔ gap check_70211215ceab_21 x :=
  missing_iff check_70211215ceab_21 x
example : tests check_70211215ceab_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十八条（节选）　市、县（市）区人民政府应当制定优惠政策，引导社会资金参与合同能源管理、可再生能源建筑应用、既有民用建筑绿色节能和绿色化改造等。
并列两项任务
-/
def check_70211215ceab_38 : Rule := ⟨"市、县（市）区人民政府", "制定优惠政策", "引导社会资金参与合同能源管理、可再生能源建筑应用、既有民用建筑绿色节能和绿色化改造等", []⟩
theorem rule_70211215ceab_38 (x : Record) :
    review check_70211215ceab_38 x = .missing ↔ gap check_70211215ceab_38 x :=
  missing_iff check_70211215ceab_38 x
example : tests check_70211215ceab_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第三十一条（节选）　市、县（市）区、乡镇人民政府及有关部门应当鼓励、引导保险机构开展住房地震安全保险工作，鼓励单位和个人参加住房地震安全保险。
并列两项任务
-/
def check_4c977261ece8_31 : Rule := ⟨"市、县（市）区、乡镇人民政府及有关部门", "鼓励、引导保险机构开展住房地震安全保险工作", "鼓励单位和个人参加住房地震安全保险", []⟩
theorem rule_4c977261ece8_31 (x : Record) :
    review check_4c977261ece8_31 x = .missing ↔ gap check_4c977261ece8_31 x :=
  missing_iff check_4c977261ece8_31 x
example : tests check_4c977261ece8_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第十九条（节选）　市、县（市）区人民政府应当采取措施，推动已建成的住宅小区配套建设非机动车集中停放场所以及充电设施。
并列两项任务
-/
def check_a761f4bb454d_19 : Rule := ⟨"市、县（市）区人民政府", "采取措施", "推动已建成的住宅小区配套建设非机动车集中停放场所以及充电设施", []⟩
theorem rule_a761f4bb454d_19 (x : Record) :
    review check_a761f4bb454d_19 x = .missing ↔ gap check_a761f4bb454d_19 x :=
  missing_iff check_a761f4bb454d_19 x
example : tests check_a761f4bb454d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第十八条（节选）　市、县（市）区、乡镇人民政府以及有关部门应当加强协调配合、定期会商，建立并实施饮用水水源保护联合监测、联合执法、应急联动、信息共享制度。
并列两项任务
-/
def check_a377b3df02c0_18 : Rule := ⟨"市、县（市）区、乡镇人民政府以及有关部门", "加强协调配合、定期会商", "建立并实施饮用水水源保护联合监测、联合执法、应急联动、信息共享制度", []⟩
theorem rule_a377b3df02c0_18 (x : Record) :
    review check_a377b3df02c0_18 x = .missing ↔ gap check_a377b3df02c0_18 x :=
  missing_iff check_a377b3df02c0_18 x
example : tests check_a377b3df02c0_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十二条（节选）　市、县（市）区林业和园林部门应当加强饮用水水源保护区以及周边水源涵养林建设、湿地保护与恢复，改善生态环境，提高水体自净能力。
并列三项任务
-/
def check_a377b3df02c0_22 : Rule := ⟨"市、县（市）区林业和园林部门", "加强饮用水水源保护区以及周边水源涵养林建设、湿地保护与恢复", "改善生态环境", ["提高水体自净能力"]⟩
theorem rule_a377b3df02c0_22 (x : Record) :
    review check_a377b3df02c0_22 x = .missing ↔ gap check_a377b3df02c0_22 x :=
  missing_iff check_a377b3df02c0_22 x
example : tests check_a377b3df02c0_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十九条（节选）　市、县（市）区人民政府应当组织编制饮用水安全突发事件应急预案，建立专业应急救援队伍，配备应急救援设施设备。
并列三项任务
-/
def check_a377b3df02c0_29 : Rule := ⟨"市、县（市）区人民政府", "组织编制饮用水安全突发事件应急预案", "建立专业应急救援队伍", ["配备应急救援设施设备"]⟩
theorem rule_a377b3df02c0_29 (x : Record) :
    review check_a377b3df02c0_29 x = .missing ↔ gap check_a377b3df02c0_29 x :=
  missing_iff check_a377b3df02c0_29 x
example : tests check_a377b3df02c0_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
