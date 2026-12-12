import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第三条（节选）　县级以上人民政府应当建立健全中小企业梯度培育体系，支持中小企业融入和服务国家战略，推进中小企业跨界融合，强化创新引领、推动转型升级、聚力补齐短板；
并列四项任务
-/
def check_6e5a65df1ffb_3 : Rule := ⟨"县级以上人民政府", "建立健全中小企业梯度培育体系", "支持中小企业融入和服务国家战略", ["推进中小企业跨界融合", "强化创新引领、推动转型升级、聚力补齐短板"]⟩
theorem rule_6e5a65df1ffb_3 (x : Record) :
    review check_6e5a65df1ffb_3 x = .missing ↔ gap check_6e5a65df1ffb_3 x :=
  missing_iff check_6e5a65df1ffb_3 x
example : tests check_6e5a65df1ffb_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第十五条（节选）　县（市、区）人民政府应当构建公共服务多元供给机制，制定乡镇人民政府购买服务指导性目录，加强乡镇人民政府购买服务平台建设。
并列三项任务
-/
def check_4b1bbe0b176b_15 : Rule := ⟨"县（市、区）人民政府", "构建公共服务多元供给机制", "制定乡镇人民政府购买服务指导性目录", ["加强乡镇人民政府购买服务平台建设"]⟩
theorem rule_4b1bbe0b176b_15 (x : Record) :
    review check_4b1bbe0b176b_15 x = .missing ↔ gap check_4b1bbe0b176b_15 x :=
  missing_iff check_4b1bbe0b176b_15 x
example : tests check_4b1bbe0b176b_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第二十三条（节选）　县（市、区）人民政府及其有关部门和乡镇人民政府应当推进法治乡村建设，加强乡村法治宣传教育，组织开展群众性法治文化活动，推动法治文化与民俗文化、乡土文化融合发展。
并列四项任务
-/
def check_4b1bbe0b176b_23 : Rule := ⟨"县（市、区）人民政府及其有关部门和乡镇人民政府", "推进法治乡村建设", "加强乡村法治宣传教育", ["组织开展群众性法治文化活动", "推动法治文化与民俗文化、乡土文化融合发展"]⟩
theorem rule_4b1bbe0b176b_23 (x : Record) :
    review check_4b1bbe0b176b_23 x = .missing ↔ gap check_4b1bbe0b176b_23 x :=
  missing_iff check_4b1bbe0b176b_23 x
example : tests check_4b1bbe0b176b_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第六条（节选）　气象主管机构和有关部门应当组织开展人工影响天气在防灾减灾、应对气候变化、生态系统保护与修复、农业生产安全保障和云水资源开发利用等方面的研究，提高人工影响天气作业水平和效益。
并列两项任务
-/
def check_15bfaf706842_6 : Rule := ⟨"气象主管机构和有关部门", "组织开展人工影响天气在防灾减灾、应对气候变化、生态系统保护与修复、农业生产安全保障和云水资源开发利用等方面的研究", "提高人工影响天气作业水平和效益", []⟩
theorem rule_15bfaf706842_6 (x : Record) :
    review check_15bfaf706842_6 x = .missing ↔ gap check_15bfaf706842_6 x :=
  missing_iff check_15bfaf706842_6 x
example : tests check_15bfaf706842_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第十八条（节选）　省气象主管机构应当统筹本省空中云水资源的开发利用和人工防雹工作，指导跨设区的市、县（市、区）开展人工影响天气协同作业，提高人工影响天气作业效率。
并列三项任务
-/
def check_15bfaf706842_18 : Rule := ⟨"省气象主管机构", "统筹本省空中云水资源的开发利用和人工防雹工作", "指导跨设区的市、县（市、区）开展人工影响天气协同作业", ["提高人工影响天气作业效率"]⟩
theorem rule_15bfaf706842_18 (x : Record) :
    review check_15bfaf706842_18 x = .missing ↔ gap check_15bfaf706842_18 x :=
  missing_iff check_15bfaf706842_18 x
example : tests check_15bfaf706842_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第十七条（节选）　省人民政府发展改革部门应当统筹融资信用服务平台建设，整合融资需求、金融供给、征信服务、进出口、税收和社会保险等信息，提升金融机构向企业提供信贷便利化程度。
并列三项任务
-/
def check_6c39065599ce_17 : Rule := ⟨"省人民政府发展改革部门", "统筹融资信用服务平台建设", "整合融资需求、金融供给、征信服务、进出口、税收和社会保险等信息", ["提升金融机构向企业提供信贷便利化程度"]⟩
theorem rule_6c39065599ce_17 (x : Record) :
    review check_6c39065599ce_17 x = .missing ↔ gap check_6c39065599ce_17 x :=
  missing_iff check_6c39065599ce_17 x
example : tests check_6c39065599ce_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第二十六条（节选）　人民法院应当健全破产案件债权人权益保障机制，保障债权人会议对破产企业财产分配、处置的决策权，保障债权人的知情权、参与权和监督权。
并列三项任务
-/
def check_6c39065599ce_26 : Rule := ⟨"人民法院", "健全破产案件债权人权益保障机制", "保障债权人会议对破产企业财产分配、处置的决策权", ["保障债权人的知情权、参与权和监督权"]⟩
theorem rule_6c39065599ce_26 (x : Record) :
    review check_6c39065599ce_26 x = .missing ↔ gap check_6c39065599ce_26 x :=
  missing_iff check_6c39065599ce_26 x
example : tests check_6c39065599ce_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三十九条（节选）　省和设区的市人民政府应当组织有关部门编制并公布工程建设项目审批服务事项清单，明确审批事项名称、事项类型、设定和实施依据、适用范围、申请材料和审批时限。
并列两项任务
-/
def check_6c39065599ce_39 : Rule := ⟨"省和设区的市人民政府", "组织有关部门编制并公布工程建设项目审批服务事项清单", "明确审批事项名称、事项类型、设定和实施依据、适用范围、申请材料和审批时限", []⟩
theorem rule_6c39065599ce_39 (x : Record) :
    review check_6c39065599ce_39 x = .missing ↔ gap check_6c39065599ce_39 x :=
  missing_iff check_6c39065599ce_39 x
example : tests check_6c39065599ce_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第六条（节选）　有关部门和单位应当加强沂蒙精神与其他伟大精神传承弘扬工作的交流互动，推动沂蒙精神广泛传播和深入发展。
并列两项任务
-/
def check_6418edba96e6_6 : Rule := ⟨"有关部门和单位", "加强沂蒙精神与其他伟大精神传承弘扬工作的交流互动", "推动沂蒙精神广泛传播和深入发展", []⟩
theorem rule_6418edba96e6_6 (x : Record) :
    review check_6418edba96e6_6 x = .missing ↔ gap check_6418edba96e6_6 x :=
  missing_iff check_6418edba96e6_6 x
example : tests check_6418edba96e6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第二十一条（节选）　省人民政府科学技术行政部门应当建立科技企业孵化机构运营评价机制，引导、支持科技企业孵化机构为初创期科技型中小企业提供孵化场地、创业辅导、研究开发、管理咨询、融资和市场开发等服务。
并列两项任务
-/
def check_e048484a5eee_21 : Rule := ⟨"省人民政府科学技术行政部门", "建立科技企业孵化机构运营评价机制", "引导、支持科技企业孵化机构为初创期科技型中小企业提供孵化场地、创业辅导、研究开发、管理咨询、融资和市场开发等服务", []⟩
theorem rule_e048484a5eee_21 (x : Record) :
    review check_e048484a5eee_21 x = .missing ↔ gap check_e048484a5eee_21 x :=
  missing_iff check_e048484a5eee_21 x
example : tests check_e048484a5eee_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第二十五条（节选）　省、设区的市人民政府应当建立科技成果转化风险补偿机制，引导金融机构创新金融产品、优化金融服务；
并列两项任务
-/
def check_e048484a5eee_25 : Rule := ⟨"省、设区的市人民政府", "建立科技成果转化风险补偿机制", "引导金融机构创新金融产品、优化金融服务", []⟩
theorem rule_e048484a5eee_25 (x : Record) :
    review check_e048484a5eee_25 x = .missing ↔ gap check_e048484a5eee_25 x :=
  missing_iff check_e048484a5eee_25 x
example : tests check_e048484a5eee_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第三十六条（节选）　信息系统的主管部门和运营、使用单位应当定期组织开展信息安全风险评估，采取措施保障信息系统的安全。
并列两项任务
-/
def check_e32593167a61_36 : Rule := ⟨"信息系统的主管部门和运营、使用单位", "定期组织开展信息安全风险评估", "采取措施保障信息系统的安全", []⟩
theorem rule_e32593167a61_36 (x : Record) :
    review check_e32593167a61_36 x = .missing ↔ gap check_e32593167a61_36 x :=
  missing_iff check_e32593167a61_36 x
example : tests check_e32593167a61_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第三十七条（节选）　县级以上人民政府司法行政部门应当加强对提供公共法律服务的机构和人员的监督管理，建立服务评价、教育培训、激励保障等机制，探索引入第三方对公共法律服务开展情况进行评估；
并列三项任务
-/
def check_ff516fa19743_37 : Rule := ⟨"县级以上人民政府司法行政部门", "加强对提供公共法律服务的机构和人员的监督管理", "建立服务评价、教育培训、激励保障等机制", ["探索引入第三方对公共法律服务开展情况进行评估"]⟩
theorem rule_ff516fa19743_37 (x : Record) :
    review check_ff516fa19743_37 x = .missing ↔ gap check_ff516fa19743_37 x :=
  missing_iff check_ff516fa19743_37 x
example : tests check_ff516fa19743_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第三十九条（节选）　律师、公证、基层法律服务、司法鉴定、人民调解等法律服务行业协会应当加强行业指导，组织和引导法律服务机构及其执业人员参与公共法律服务；
并列两项任务
-/
def check_ff516fa19743_39 : Rule := ⟨"律师、公证、基层法律服务、司法鉴定、人民调解等法律服务行业协会", "加强行业指导", "组织和引导法律服务机构及其执业人员参与公共法律服务", []⟩
theorem rule_ff516fa19743_39 (x : Record) :
    review check_ff516fa19743_39 x = .missing ↔ gap check_ff516fa19743_39 x :=
  missing_iff check_ff516fa19743_39 x
example : tests check_ff516fa19743_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第二十条（节选）　县级人民政府应当加快已建成住宅小区公共服务设施的适老化无障碍改造，推进老旧小区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施的改造；
并列两项任务
-/
def check_04240c5e77a3_20 : Rule := ⟨"县级人民政府", "加快已建成住宅小区公共服务设施的适老化无障碍改造", "推进老旧小区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施的改造", []⟩
theorem rule_04240c5e77a3_20 (x : Record) :
    review check_04240c5e77a3_20 x = .missing ↔ gap check_04240c5e77a3_20 x :=
  missing_iff check_04240c5e77a3_20 x
example : tests check_04240c5e77a3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第十四条（节选）　农村公路建设、设计、施工和监理单位应当明确安全和质量管理责任，落实安全和质量保证措施。
并列两项任务
-/
def check_c8ff79c0c7bf_14 : Rule := ⟨"农村公路建设、设计、施工和监理单位", "明确安全和质量管理责任", "落实安全和质量保证措施", []⟩
theorem rule_c8ff79c0c7bf_14 (x : Record) :
    review check_c8ff79c0c7bf_14 x = .missing ↔ gap check_c8ff79c0c7bf_14 x :=
  missing_iff check_c8ff79c0c7bf_14 x
example : tests check_c8ff79c0c7bf_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第十一条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当健全以案释法工作制度，加强家庭暴力典型案例的收集、整理和发布工作。
并列两项任务
-/
def check_056e36bc6b07_11 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "健全以案释法工作制度", "加强家庭暴力典型案例的收集、整理和发布工作", []⟩
theorem rule_056e36bc6b07_11 (x : Record) :
    review check_056e36bc6b07_11 x = .missing ↔ gap check_056e36bc6b07_11 x :=
  missing_iff check_056e36bc6b07_11 x
example : tests check_056e36bc6b07_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第四十一条（节选）　制定机关应当做好有关规范性文件的入库审核、报送、清理、更新等工作，提供全面准确的法规、规章和其他规范性文件信息。
并列两项任务
-/
def check_3e603cd6703c_41 : Rule := ⟨"制定机关", "做好有关规范性文件的入库审核、报送、清理、更新等工作", "提供全面准确的法规、规章和其他规范性文件信息", []⟩
theorem rule_3e603cd6703c_41 (x : Record) :
    review check_3e603cd6703c_41 x = .missing ↔ gap check_3e603cd6703c_41 x :=
  missing_iff check_3e603cd6703c_41 x
example : tests check_3e603cd6703c_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第八条（节选）　省、设区的市人民政府应当组织有关部门推进新型数据中心、智能计算中心、边缘数据中心等算力基础设施建设，提高算力供应多元化水平，提升智能应用支撑能力。
并列三项任务
-/
def check_039a7bf182e0_8 : Rule := ⟨"省、设区的市人民政府", "组织有关部门推进新型数据中心、智能计算中心、边缘数据中心等算力基础设施建设", "提高算力供应多元化水平", ["提升智能应用支撑能力"]⟩
theorem rule_039a7bf182e0_8 (x : Record) :
    review check_039a7bf182e0_8 x = .missing ↔ gap check_039a7bf182e0_8 x :=
  missing_iff check_039a7bf182e0_8 x
example : tests check_039a7bf182e0_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第十六条（节选）　省人民政府大数据工作主管部门应当制定公共数据目录编制规范，组织编制和发布本省公共数据总目录。
并列两项任务
-/
def check_039a7bf182e0_16 : Rule := ⟨"省人民政府大数据工作主管部门", "制定公共数据目录编制规范", "组织编制和发布本省公共数据总目录", []⟩
theorem rule_039a7bf182e0_16 (x : Record) :
    review check_039a7bf182e0_16 x = .missing ↔ gap check_039a7bf182e0_16 x :=
  missing_iff check_039a7bf182e0_16 x
example : tests check_039a7bf182e0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第二十六条（节选）　县级以上人民政府应当推进数字经济平台建设，支持跨行业、跨领域工业互联网平台发展，培育特定行业、区域平台；
并列三项任务
-/
def check_039a7bf182e0_26 : Rule := ⟨"县级以上人民政府", "推进数字经济平台建设", "支持跨行业、跨领域工业互联网平台发展", ["培育特定行业、区域平台"]⟩
theorem rule_039a7bf182e0_26 (x : Record) :
    review check_039a7bf182e0_26 x = .missing ↔ gap check_039a7bf182e0_26 x :=
  missing_iff check_039a7bf182e0_26 x
example : tests check_039a7bf182e0_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第三十六条（节选）　数据收集、持有、管理、使用等数据安全责任单位应当建立本单位、本领域数据安全保护制度，落实有关数据安全的法律、行政法规和国家标准以及网络安全等级保护制度；
并列两项任务
-/
def check_039a7bf182e0_36 : Rule := ⟨"数据收集、持有、管理、使用等数据安全责任单位", "建立本单位、本领域数据安全保护制度", "落实有关数据安全的法律、行政法规和国家标准以及网络安全等级保护制度", []⟩
theorem rule_039a7bf182e0_36 (x : Record) :
    review check_039a7bf182e0_36 x = .missing ↔ gap check_039a7bf182e0_36 x :=
  missing_iff check_039a7bf182e0_36 x
example : tests check_039a7bf182e0_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第三十八条（节选）　数据收集、持有、管理、使用等数据安全责任单位应当制定本单位、本领域数据安全应急预案，定期开展数据安全风险评估和应急演练；
并列两项任务
-/
def check_039a7bf182e0_38 : Rule := ⟨"数据收集、持有、管理、使用等数据安全责任单位", "制定本单位、本领域数据安全应急预案", "定期开展数据安全风险评估和应急演练", []⟩
theorem rule_039a7bf182e0_38 (x : Record) :
    review check_039a7bf182e0_38 x = .missing ↔ gap check_039a7bf182e0_38 x :=
  missing_iff check_039a7bf182e0_38 x
example : tests check_039a7bf182e0_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第六条（节选）　省、设区的市人民政府应当统筹本行政区域学前教育事业发展，健全学前教育责任分担体系，完善保障措施并组织实施。
并列三项任务
-/
def check_1aa457435d95_6 : Rule := ⟨"省、设区的市人民政府", "统筹本行政区域学前教育事业发展", "健全学前教育责任分担体系", ["完善保障措施并组织实施"]⟩
theorem rule_1aa457435d95_6 (x : Record) :
    review check_1aa457435d95_6 x = .missing ↔ gap check_1aa457435d95_6 x :=
  missing_iff check_1aa457435d95_6 x
example : tests check_1aa457435d95_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十五条（节选）　学校应当明确负责安全管理工作的机构和人员，开展经常性的校园安全检查和隐患排查；
并列两项任务
-/
def check_a9a199b748f7_25 : Rule := ⟨"学校", "明确负责安全管理工作的机构和人员", "开展经常性的校园安全检查和隐患排查", []⟩
theorem rule_a9a199b748f7_25 (x : Record) :
    review check_a9a199b748f7_25 x = .missing ↔ gap check_a9a199b748f7_25 x :=
  missing_iff check_a9a199b748f7_25 x
example : tests check_a9a199b748f7_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十八条（节选）　学校应当依法履行消防安全职责，制定灭火和应急疏散预案；
并列两项任务
-/
def check_a9a199b748f7_28 : Rule := ⟨"学校", "依法履行消防安全职责", "制定灭火和应急疏散预案", []⟩
theorem rule_a9a199b748f7_28 (x : Record) :
    review check_a9a199b748f7_28 x = .missing ↔ gap check_a9a199b748f7_28 x :=
  missing_iff check_a9a199b748f7_28 x
example : tests check_a9a199b748f7_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第三十三条（节选）　使用车辆接送学生、教师以及其他职工的学校应当建立健全车辆安全管理制度，明确学校和车辆提供者的安全责任，协助公安机关处理车辆交通违法行为和道路交通事故。
并列三项任务
-/
def check_a9a199b748f7_33 : Rule := ⟨"使用车辆接送学生、教师以及其他职工的学校", "建立健全车辆安全管理制度", "明确学校和车辆提供者的安全责任", ["协助公安机关处理车辆交通违法行为和道路交通事故"]⟩
theorem rule_a9a199b748f7_33 (x : Record) :
    review check_a9a199b748f7_33 x = .missing ↔ gap check_a9a199b748f7_33 x :=
  missing_iff check_a9a199b748f7_33 x
example : tests check_a9a199b748f7_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四条（节选）　生产经营单位应当建立健全全员安全生产责任制和安全生产规章制度，加大安全生产资金、物资、技术、人员的投入保障力度，改善安全生产条件，加强安全生产标准化、信息化建设，构建安全风险分级管控和隐患排查治理双重预防机制。
并列五项任务
-/
def check_f2944509df6c_4 : Rule := ⟨"生产经营单位", "建立健全全员安全生产责任制和安全生产规章制度", "加大安全生产资金、物资、技术、人员的投入保障力度", ["改善安全生产条件", "加强安全生产标准化、信息化建设", "构建安全风险分级管控和隐患排查治理双重预防机制"]⟩
theorem rule_f2944509df6c_4 (x : Record) :
    review check_f2944509df6c_4 x = .missing ↔ gap check_f2944509df6c_4 x :=
  missing_iff check_f2944509df6c_4 x
example : tests check_f2944509df6c_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十二条（节选）　企业、事业单位、社会组织应当建立健全以职工代表大会为基本形式的民主管理制度，保障职工依法行使民主权利。
并列两项任务
-/
def check_b99f33e7e036_22 : Rule := ⟨"企业、事业单位、社会组织", "建立健全以职工代表大会为基本形式的民主管理制度", "保障职工依法行使民主权利", []⟩
theorem rule_b99f33e7e036_22 (x : Record) :
    review check_b99f33e7e036_22 x = .missing ↔ gap check_b99f33e7e036_22 x :=
  missing_iff check_b99f33e7e036_22 x
example : tests check_b99f33e7e036_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第五十三条（节选）　县级以上人民政府应当建立和完善激励机制，支持引导各类人才通过多种方式服务乡村建设；
并列两项任务
-/
def check_6b19ac689f38_53 : Rule := ⟨"县级以上人民政府", "建立和完善激励机制", "支持引导各类人才通过多种方式服务乡村建设", []⟩
theorem rule_6b19ac689f38_53 (x : Record) :
    review check_6b19ac689f38_53 x = .missing ↔ gap check_6b19ac689f38_53 x :=
  missing_iff check_6b19ac689f38_53 x
example : tests check_6b19ac689f38_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第三条（节选）　机关、团体、企业事业单位以及其他组织应当采取措施，完善制度，保障残疾人在政治、经济、文化、社会和家庭生活等方面享有同其他公民平等的权利。
并列三项任务
-/
def check_e6aa27b1e2a6_3 : Rule := ⟨"机关、团体、企业事业单位以及其他组织", "采取措施", "完善制度", ["保障残疾人在政治、经济、文化、社会和家庭生活等方面享有同其他公民平等的权利"]⟩
theorem rule_e6aa27b1e2a6_3 (x : Record) :
    review check_e6aa27b1e2a6_3 x = .missing ↔ gap check_e6aa27b1e2a6_3 x :=
  missing_iff check_e6aa27b1e2a6_3 x
example : tests check_e6aa27b1e2a6_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第十一条（节选）　残疾人的亲属、监护人应当帮助残疾人实现医疗救治、康复训练、教育培训、劳动就业、参与社会生活的权利，鼓励和帮助残疾人增强自立能力。
并列两项任务
-/
def check_e6aa27b1e2a6_11 : Rule := ⟨"残疾人的亲属、监护人", "帮助残疾人实现医疗救治、康复训练、教育培训、劳动就业、参与社会生活的权利", "鼓励和帮助残疾人增强自立能力", []⟩
theorem rule_e6aa27b1e2a6_11 (x : Record) :
    review check_e6aa27b1e2a6_11 x = .missing ↔ gap check_e6aa27b1e2a6_11 x :=
  missing_iff check_e6aa27b1e2a6_11 x
example : tests check_e6aa27b1e2a6_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十七条（节选）　县级以上人民政府应当制定优惠政策，扶持残疾人专用犬驯养服务业发展；
并列两项任务
-/
def check_e6aa27b1e2a6_57 : Rule := ⟨"县级以上人民政府", "制定优惠政策", "扶持残疾人专用犬驯养服务业发展", []⟩
theorem rule_e6aa27b1e2a6_57 (x : Record) :
    review check_e6aa27b1e2a6_57 x = .missing ↔ gap check_e6aa27b1e2a6_57 x :=
  missing_iff check_e6aa27b1e2a6_57 x
example : tests check_e6aa27b1e2a6_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十二条（节选）　受风暴潮威胁的沿海地区的县级以上人民政府应当加强海堤、河口复堤、挡潮闸和沿海防护林等防御风暴潮工程建设与管理，制定和落实防御风暴潮预案。
并列两项任务
-/
def check_765f52c60101_12 : Rule := ⟨"受风暴潮威胁的沿海地区的县级以上人民政府", "加强海堤、河口复堤、挡潮闸和沿海防护林等防御风暴潮工程建设与管理", "制定和落实防御风暴潮预案", []⟩
theorem rule_765f52c60101_12 (x : Record) :
    review check_765f52c60101_12 x = .missing ↔ gap check_765f52c60101_12 x :=
  missing_iff check_765f52c60101_12 x
example : tests check_765f52c60101_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十一条（节选）　家庭教育服务机构应当加强自律管理，制定家庭教育服务规范，组织从业人员培训，提高从业人员的业务素质和能力。
并列四项任务
-/
def check_472da91e071c_41 : Rule := ⟨"家庭教育服务机构", "加强自律管理", "制定家庭教育服务规范", ["组织从业人员培训", "提高从业人员的业务素质和能力"]⟩
theorem rule_472da91e071c_41 (x : Record) :
    review check_472da91e071c_41 x = .missing ↔ gap check_472da91e071c_41 x :=
  missing_iff check_472da91e071c_41 x
example : tests check_472da91e071c_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第二十一条（节选）　省人民政府住房城乡建设、交通运输、水行政等有关主管部门应当组织制定建设工程抗震设计、施工等工程建设地方标准，完善工程建设标准体系并负责监督实施。
并列两项任务
-/
def check_6d8e39b17234_21 : Rule := ⟨"省人民政府住房城乡建设、交通运输、水行政等有关主管部门", "组织制定建设工程抗震设计、施工等工程建设地方标准", "完善工程建设标准体系并负责监督实施", []⟩
theorem rule_6d8e39b17234_21 (x : Record) :
    review check_6d8e39b17234_21 x = .missing ↔ gap check_6d8e39b17234_21 x :=
  missing_iff check_6d8e39b17234_21 x
example : tests check_6d8e39b17234_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第二十六条（节选）　开发区管理机构应当加大对高新技术产业、战略性新兴产业、资源禀赋优势产业和绿色高端产业招商引资的支持力度，建立并完善项目跟踪服务机制。
并列两项任务
-/
def check_18d6218f977b_26 : Rule := ⟨"开发区管理机构", "加大对高新技术产业、战略性新兴产业、资源禀赋优势产业和绿色高端产业招商引资的支持力度", "建立并完善项目跟踪服务机制", []⟩
theorem rule_18d6218f977b_26 (x : Record) :
    review check_18d6218f977b_26 x = .missing ↔ gap check_18d6218f977b_26 x :=
  missing_iff check_18d6218f977b_26 x
example : tests check_18d6218f977b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第三十二条（节选）　快递经营企业应当建立健全快递运单以及电子数据管理制度，妥善保管用户信息等电子数据，采取有效手段保证用户信息安全。
并列三项任务
-/
def check_95a1acd2776b_32 : Rule := ⟨"快递经营企业", "建立健全快递运单以及电子数据管理制度", "妥善保管用户信息等电子数据", ["采取有效手段保证用户信息安全"]⟩
theorem rule_95a1acd2776b_32 (x : Record) :
    review check_95a1acd2776b_32 x = .missing ↔ gap check_95a1acd2776b_32 x :=
  missing_iff check_95a1acd2776b_32 x
example : tests check_95a1acd2776b_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门、邮政管理机构应当加强快递业数据资源的整合，开展数字快递监测、统计、分析；
并列两项任务
-/
def check_95a1acd2776b_37 : Rule := ⟨"县级以上人民政府及其有关部门、邮政管理机构", "加强快递业数据资源的整合", "开展数字快递监测、统计、分析", []⟩
theorem rule_95a1acd2776b_37 (x : Record) :
    review check_95a1acd2776b_37 x = .missing ↔ gap check_95a1acd2776b_37 x :=
  missing_iff check_95a1acd2776b_37 x
example : tests check_95a1acd2776b_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第三十九条（节选）　邮政管理机构和发展改革、科学技术等部门应当制定和完善相关政策，提升快递包装标准化、循环化、减量化、无害化水平，加快推进快递包装绿色转型。
并列三项任务
-/
def check_95a1acd2776b_39 : Rule := ⟨"邮政管理机构和发展改革、科学技术等部门", "制定和完善相关政策", "提升快递包装标准化、循环化、减量化、无害化水平", ["加快推进快递包装绿色转型"]⟩
theorem rule_95a1acd2776b_39 (x : Record) :
    review check_95a1acd2776b_39 x = .missing ↔ gap check_95a1acd2776b_39 x :=
  missing_iff check_95a1acd2776b_39 x
example : tests check_95a1acd2776b_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第十四条（节选）　县级以上人民政府数据管理、工业和信息化等部门和通信管理部门应当推进数据基础设施建设，提升一体化数据汇聚、处理、流通、应用等服务能力；
并列两项任务
-/
def check_81e5af9cff7a_14 : Rule := ⟨"县级以上人民政府数据管理、工业和信息化等部门和通信管理部门", "推进数据基础设施建设", "提升一体化数据汇聚、处理、流通、应用等服务能力", []⟩
theorem rule_81e5af9cff7a_14 (x : Record) :
    review check_81e5af9cff7a_14 x = .missing ↔ gap check_81e5af9cff7a_14 x :=
  missing_iff check_81e5af9cff7a_14 x
example : tests check_81e5af9cff7a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第三十七条（节选）　县级以上人民政府商务、工业和信息化等有关部门应当完善数字贸易发展机制，推动数字产品、服务、技术和订购等数字贸易细分领域发展，培育壮大数字贸易经营主体，促进内外贸市场对接，加快发展新业态新模式，推动数字贸易发展。
并列六项任务
-/
def check_81e5af9cff7a_37 : Rule := ⟨"县级以上人民政府商务、工业和信息化等有关部门", "完善数字贸易发展机制", "推动数字产品、服务、技术和订购等数字贸易细分领域发展", ["培育壮大数字贸易经营主体", "促进内外贸市场对接", "加快发展新业态新模式", "推动数字贸易发展"]⟩
theorem rule_81e5af9cff7a_37 (x : Record) :
    review check_81e5af9cff7a_37 x = .missing ↔ gap check_81e5af9cff7a_37 x :=
  missing_iff check_81e5af9cff7a_37 x
example : tests check_81e5af9cff7a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四十九条（节选）　县级以上人民政府及其文物行政部门应当推动不同类型文物材质特性和病害特征等研究，组织开展山东特色文物保护关键技术攻关；
并列两项任务
-/
def check_bf4fbe9dcf81_49 : Rule := ⟨"县级以上人民政府及其文物行政部门", "推动不同类型文物材质特性和病害特征等研究", "组织开展山东特色文物保护关键技术攻关", []⟩
theorem rule_bf4fbe9dcf81_49 (x : Record) :
    review check_bf4fbe9dcf81_49 x = .missing ↔ gap check_bf4fbe9dcf81_49 x :=
  missing_iff check_bf4fbe9dcf81_49 x
example : tests check_bf4fbe9dcf81_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第四十五条（节选）　无线电管理机构应当建立无线电安全保障联动机制，配备必要的无线电管理人员和装备，加强与公安、国家安全等部门的协作配合，保障国家重要会议、国家重要体育赛事以及其他重大活动的无线电安全。
并列四项任务
-/
def check_64bbfdf49564_45 : Rule := ⟨"无线电管理机构", "建立无线电安全保障联动机制", "配备必要的无线电管理人员和装备", ["加强与公安、国家安全等部门的协作配合", "保障国家重要会议、国家重要体育赛事以及其他重大活动的无线电安全"]⟩
theorem rule_64bbfdf49564_45 (x : Record) :
    review check_64bbfdf49564_45 x = .missing ↔ gap check_64bbfdf49564_45 x :=
  missing_iff check_64bbfdf49564_45 x
example : tests check_64bbfdf49564_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第五十一条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当加强未成年人司法保护工作联动，研究解决未成年人司法保护中的重大疑难问题，加强信息资源共享和工作衔接。
并列三项任务
-/
def check_bb709dcc5de3_51 : Rule := ⟨"公安机关、人民检察院、人民法院和司法行政部门", "加强未成年人司法保护工作联动", "研究解决未成年人司法保护中的重大疑难问题", ["加强信息资源共享和工作衔接"]⟩
theorem rule_bb709dcc5de3_51 (x : Record) :
    review check_bb709dcc5de3_51 x = .missing ↔ gap check_bb709dcc5de3_51 x :=
  missing_iff check_bb709dcc5de3_51 x
example : tests check_bb709dcc5de3_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第二十四条（节选）　生态环境、公安、交通运输等部门应当建立联合执法机制，依法查处机动车超标排放污染物等违法行为。
并列两项任务
-/
def check_8020718a9deb_24 : Rule := ⟨"生态环境、公安、交通运输等部门", "建立联合执法机制", "依法查处机动车超标排放污染物等违法行为", []⟩
theorem rule_8020718a9deb_24 (x : Record) :
    review check_8020718a9deb_24 x = .missing ↔ gap check_8020718a9deb_24 x :=
  missing_iff check_8020718a9deb_24 x
example : tests check_8020718a9deb_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第十八条（节选）　县（市、区）人民政府民政部门应当制定村务公开目录，指导、规范本行政区域村务公开的时间、内容和程序。
并列两项任务
-/
def check_73c4da83116c_18 : Rule := ⟨"县（市、区）人民政府民政部门", "制定村务公开目录", "指导、规范本行政区域村务公开的时间、内容和程序", []⟩
theorem rule_73c4da83116c_18 (x : Record) :
    review check_73c4da83116c_18 x = .missing ↔ gap check_73c4da83116c_18 x :=
  missing_iff check_73c4da83116c_18 x
example : tests check_73c4da83116c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十三条（节选）　省、设区的市人民政府标准化行政主管部门应当汇总地方标准立项申请，组织开展立项论证，编制地方标准制定、修订项目计划并向社会公布。
并列三项任务
-/
def check_9a2c971c9263_13 : Rule := ⟨"省、设区的市人民政府标准化行政主管部门", "汇总地方标准立项申请", "组织开展立项论证", ["编制地方标准制定、修订项目计划并向社会公布"]⟩
theorem rule_9a2c971c9263_13 (x : Record) :
    review check_9a2c971c9263_13 x = .missing ↔ gap check_9a2c971c9263_13 x :=
  missing_iff check_9a2c971c9263_13 x
example : tests check_9a2c971c9263_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第五十六条（节选）　残疾人康复行业组织应当加强行业自律和专业指导，规范服务行为，提高服务质量。
并列三项任务
-/
def check_3fb46c567450_56 : Rule := ⟨"残疾人康复行业组织", "加强行业自律和专业指导", "规范服务行为", ["提高服务质量"]⟩
theorem rule_3fb46c567450_56 (x : Record) :
    review check_3fb46c567450_56 x = .missing ↔ gap check_3fb46c567450_56 x :=
  missing_iff check_3fb46c567450_56 x
example : tests check_3fb46c567450_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第三十四条（节选）　县级以上人民政府应当采取措施，帮助少数民族发展教育事业，改善民族学校办学条件，提高教育教学质量；
并列四项任务
-/
def check_a9a5c0a9a0a5_34 : Rule := ⟨"县级以上人民政府", "采取措施", "帮助少数民族发展教育事业", ["改善民族学校办学条件", "提高教育教学质量"]⟩
theorem rule_a9a5c0a9a0a5_34 (x : Record) :
    review check_a9a5c0a9a0a5_34 x = .missing ↔ gap check_a9a5c0a9a0a5_34 x :=
  missing_iff check_a9a5c0a9a0a5_34 x
example : tests check_a9a5c0a9a0a5_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第三十五条（节选）　县（市、区）人民政府教育行政部门应当加强民族学校和其他学校之间定期交流，鼓励优秀教师到民族学校任教，提高民族学校办学水平。
并列三项任务
-/
def check_a9a5c0a9a0a5_35 : Rule := ⟨"县（市、区）人民政府教育行政部门", "加强民族学校和其他学校之间定期交流", "鼓励优秀教师到民族学校任教", ["提高民族学校办学水平"]⟩
theorem rule_a9a5c0a9a0a5_35 (x : Record) :
    review check_a9a5c0a9a0a5_35 x = .missing ↔ gap check_a9a5c0a9a0a5_35 x :=
  missing_iff check_a9a5c0a9a0a5_35 x
example : tests check_a9a5c0a9a0a5_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第十七条（节选）　县级以上人民政府和有关部门、社会组织应当完善学校、家庭、社会相结合的法治教育工作机制，支持法治教育实践基地建设，创新法治宣传教育形式，加强对青少年的法治宣传教育。
并列四项任务
-/
def check_4a81bc7ce7e2_17 : Rule := ⟨"县级以上人民政府和有关部门、社会组织", "完善学校、家庭、社会相结合的法治教育工作机制", "支持法治教育实践基地建设", ["创新法治宣传教育形式", "加强对青少年的法治宣传教育"]⟩
theorem rule_4a81bc7ce7e2_17 (x : Record) :
    review check_4a81bc7ce7e2_17 x = .missing ↔ gap check_4a81bc7ce7e2_17 x :=
  missing_iff check_4a81bc7ce7e2_17 x
example : tests check_4a81bc7ce7e2_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第二十三条（节选）　司法机关、行政执法部门应当建立健全以案释法工作制度，加强典型案例的收集、整理和发布工作。
并列两项任务
-/
def check_4a81bc7ce7e2_23 : Rule := ⟨"司法机关、行政执法部门", "建立健全以案释法工作制度", "加强典型案例的收集、整理和发布工作", []⟩
theorem rule_4a81bc7ce7e2_23 (x : Record) :
    review check_4a81bc7ce7e2_23 x = .missing ↔ gap check_4a81bc7ce7e2_23 x :=
  missing_iff check_4a81bc7ce7e2_23 x
example : tests check_4a81bc7ce7e2_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第三十九条（节选）　省和沿海设区的市、县（市、区）人民政府应当加快海上搜寻救助指挥平台信息化建设，推动气象、海洋、指挥、监测等信息互联互通和资源共享；
并列两项任务
-/
def check_b778c354ebb3_39 : Rule := ⟨"省和沿海设区的市、县（市、区）人民政府", "加快海上搜寻救助指挥平台信息化建设", "推动气象、海洋、指挥、监测等信息互联互通和资源共享", []⟩
theorem rule_b778c354ebb3_39 (x : Record) :
    review check_b778c354ebb3_39 x = .missing ↔ gap check_b778c354ebb3_39 x :=
  missing_iff check_b778c354ebb3_39 x
example : tests check_b778c354ebb3_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文节选
第十五条（节选）　相关县级以上人民政府渔业渔政、海洋和气象等主管部门、单位应当加强海上牧场海洋、气象监测，提供精准预报预警和信息服务，开展海上牧场海洋、气象灾害风险普查与评估，提升综合防灾减灾能力，保障海上牧场生产经营。
并列五项任务
-/
def check_76ff1c197754_15 : Rule := ⟨"相关县级以上人民政府渔业渔政、海洋和气象等主管部门、单位", "加强海上牧场海洋、气象监测", "提供精准预报预警和信息服务", ["开展海上牧场海洋、气象灾害风险普查与评估", "提升综合防灾减灾能力", "保障海上牧场生产经营"]⟩
theorem rule_76ff1c197754_15 (x : Record) :
    review check_76ff1c197754_15 x = .missing ↔ gap check_76ff1c197754_15 x :=
  missing_iff check_76ff1c197754_15 x
example : tests check_76ff1c197754_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第五条（节选）　行业组织应当加强行业自律，督促和引导本行业经营者依法经营；
并列两项任务
-/
def check_4ff885f9e29d_5 : Rule := ⟨"行业组织", "加强行业自律", "督促和引导本行业经营者依法经营", []⟩
theorem rule_4ff885f9e29d_5 (x : Record) :
    review check_4ff885f9e29d_5 x = .missing ↔ gap check_4ff885f9e29d_5 x :=
  missing_iff check_4ff885f9e29d_5 x
example : tests check_4ff885f9e29d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第五十五条（节选）　养老服务业经营者应当制定突发事件应急预案，实行二十四小时值班，做好老年人安全保障工作。
并列三项任务
-/
def check_4ff885f9e29d_55 : Rule := ⟨"养老服务业经营者", "制定突发事件应急预案", "实行二十四小时值班", ["做好老年人安全保障工作"]⟩
theorem rule_4ff885f9e29d_55 (x : Record) :
    review check_4ff885f9e29d_55 x = .missing ↔ gap check_4ff885f9e29d_55 x :=
  missing_iff check_4ff885f9e29d_55 x
example : tests check_4ff885f9e29d_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六条（节选）　各级人民政府以及有关部门、单位应当组织开展经常性的消防宣传教育，提高全民消防法治观念和消防安全意识。
并列两项任务
-/
def check_ca9dd422bfcd_6 : Rule := ⟨"各级人民政府以及有关部门、单位", "组织开展经常性的消防宣传教育", "提高全民消防法治观念和消防安全意识", []⟩
theorem rule_ca9dd422bfcd_6 (x : Record) :
    review check_ca9dd422bfcd_6 x = .missing ↔ gap check_ca9dd422bfcd_6 x :=
  missing_iff check_ca9dd422bfcd_6 x
example : tests check_ca9dd422bfcd_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四十四条（节选）　乡镇人民政府、街道办事处和村民委员会、居民委员会应当设置消防宣传教育设施，普及消防安全知识，提升逃生避险、自救互救技能。
并列三项任务
-/
def check_ca9dd422bfcd_44 : Rule := ⟨"乡镇人民政府、街道办事处和村民委员会、居民委员会", "设置消防宣传教育设施", "普及消防安全知识", ["提升逃生避险、自救互救技能"]⟩
theorem rule_ca9dd422bfcd_44 (x : Record) :
    review check_ca9dd422bfcd_44 x = .missing ↔ gap check_ca9dd422bfcd_44 x :=
  missing_iff check_ca9dd422bfcd_44 x
example : tests check_ca9dd422bfcd_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第五条（节选）　县级以上人民政府应当采取措施,逐步普及燃气使用，推广清洁能源，促进燃气科技进步，提高燃气管理水平；
并列四项任务
-/
def check_ed4cfe40233d_5 : Rule := ⟨"县级以上人民政府", "采取措施,逐步普及燃气使用", "推广清洁能源", ["促进燃气科技进步", "提高燃气管理水平"]⟩
theorem rule_ed4cfe40233d_5 (x : Record) :
    review check_ed4cfe40233d_5 x = .missing ↔ gap check_ed4cfe40233d_5 x :=
  missing_iff check_ed4cfe40233d_5 x
example : tests check_ed4cfe40233d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第十七条（节选）　县级以上人民政府应当组织生态环境、自然资源、水利、农业农村、海洋、林业等部门，采取有效措施，保护本行政区域内山地、河湖、森林、湿地、海洋等具有代表性的自然生态系统，实施生态系统保护工程，提升生态系统多样性、稳定性、持续性，维护生态平衡；
并列六项任务
-/
def check_94236d90bf1d_17 : Rule := ⟨"县级以上人民政府", "组织生态环境、自然资源、水利、农业农村、海洋、林业等部门", "采取有效措施", ["保护本行政区域内山地、河湖、森林、湿地、海洋等具有代表性的自然生态系统", "实施生态系统保护工程", "提升生态系统多样性、稳定性、持续性", "维护生态平衡"]⟩
theorem rule_94236d90bf1d_17 (x : Record) :
    review check_94236d90bf1d_17 x = .missing ↔ gap check_94236d90bf1d_17 x :=
  missing_iff check_94236d90bf1d_17 x
example : tests check_94236d90bf1d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第十条（节选）　企业、高等学校、科研机构应当加强知识产权创造和储备，增加高价值知识产权拥有量，提升知识产权运用效益，促进知识产权与产业深度融合。
并列四项任务
-/
def check_b7e696fad17c_10 : Rule := ⟨"企业、高等学校、科研机构", "加强知识产权创造和储备", "增加高价值知识产权拥有量", ["提升知识产权运用效益", "促进知识产权与产业深度融合"]⟩
theorem rule_b7e696fad17c_10 (x : Record) :
    review check_b7e696fad17c_10 x = .missing ↔ gap check_b7e696fad17c_10 x :=
  missing_iff check_b7e696fad17c_10 x
example : tests check_b7e696fad17c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第二十六条（节选）　人民检察院应当依法履行法律监督职能，加强知识产权民事、刑事、行政案件法律监督。
并列两项任务
-/
def check_b7e696fad17c_26 : Rule := ⟨"人民检察院", "依法履行法律监督职能", "加强知识产权民事、刑事、行政案件法律监督", []⟩
theorem rule_b7e696fad17c_26 (x : Record) :
    review check_b7e696fad17c_26 x = .missing ↔ gap check_b7e696fad17c_26 x :=
  missing_iff check_b7e696fad17c_26 x
example : tests check_b7e696fad17c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第四十一条（节选）　县级以上人民政府应当采取措施，支持知识产权代理、鉴定、运营、评估、咨询、培训、信息利用等知识产权服务机构发展；
并列两项任务
-/
def check_b7e696fad17c_41 : Rule := ⟨"县级以上人民政府", "采取措施", "支持知识产权代理、鉴定、运营、评估、咨询、培训、信息利用等知识产权服务机构发展", []⟩
theorem rule_b7e696fad17c_41 (x : Record) :
    review check_b7e696fad17c_41 x = .missing ↔ gap check_b7e696fad17c_41 x :=
  missing_iff check_b7e696fad17c_41 x
example : tests check_b7e696fad17c_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第三十六条（节选）　公共信用信息机构和公共信用信息提供单位、市场信用信息采集单位应当加强社会信用信息安全防护，建立健全安全管理、查询使用、应急处理等制度，保障社会信用信息采集、归集、披露、使用和管理全过程的安全。
并列三项任务
-/
def check_f9a29fdd18d4_36 : Rule := ⟨"公共信用信息机构和公共信用信息提供单位、市场信用信息采集单位", "加强社会信用信息安全防护", "建立健全安全管理、查询使用、应急处理等制度", ["保障社会信用信息采集、归集、披露、使用和管理全过程的安全"]⟩
theorem rule_f9a29fdd18d4_36 (x : Record) :
    review check_f9a29fdd18d4_36 x = .missing ↔ gap check_f9a29fdd18d4_36 x :=
  missing_iff check_f9a29fdd18d4_36 x
example : tests check_f9a29fdd18d4_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当发挥自身优势，积极参与社区矫正对象教育帮扶，协助做好社区矫正工作。
并列三项任务
-/
def check_510e976a94a3_5 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", "发挥自身优势", "积极参与社区矫正对象教育帮扶", ["协助做好社区矫正工作"]⟩
theorem rule_510e976a94a3_5 (x : Record) :
    review check_510e976a94a3_5 x = .missing ↔ gap check_510e976a94a3_5 x :=
  missing_iff check_510e976a94a3_5 x
example : tests check_510e976a94a3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第十条（节选）　省人民政府司法行政部门应当建立健全社区矫正内部协同工作机制，组织监狱、强制隔离戒毒所等单位按照国家有关规定参与社区矫正工作。
并列两项任务
-/
def check_510e976a94a3_10 : Rule := ⟨"省人民政府司法行政部门", "建立健全社区矫正内部协同工作机制", "组织监狱、强制隔离戒毒所等单位按照国家有关规定参与社区矫正工作", []⟩
theorem rule_510e976a94a3_10 (x : Record) :
    review check_510e976a94a3_10 x = .missing ↔ gap check_510e976a94a3_10 x :=
  missing_iff check_510e976a94a3_10 x
example : tests check_510e976a94a3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第十一条（节选）　人民法院、人民检察院、公安机关、司法行政部门以及监狱管理机关等单位应当完善社区矫正协作工作机制，加强社区矫正调查评估、交付接收、监督管理、协助查找、应急处置、收监执行等环节的衔接配合，提高社区矫正执行质量和效率。
并列三项任务
-/
def check_510e976a94a3_11 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门以及监狱管理机关等单位", "完善社区矫正协作工作机制", "加强社区矫正调查评估、交付接收、监督管理、协助查找、应急处置、收监执行等环节的衔接配合", ["提高社区矫正执行质量和效率"]⟩
theorem rule_510e976a94a3_11 (x : Record) :
    review check_510e976a94a3_11 x = .missing ↔ gap check_510e976a94a3_11 x :=
  missing_iff check_510e976a94a3_11 x
example : tests check_510e976a94a3_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第十三条（节选）　县（市、区）人民政府有关部门、乡镇人民政府、街道办事处和村民委员会、居民委员会应当采取措施，加强对村民、居民和流动人口的禁毒宣传教育。
并列两项任务
-/
def check_6858842852fa_13 : Rule := ⟨"县（市、区）人民政府有关部门、乡镇人民政府、街道办事处和村民委员会、居民委员会", "采取措施", "加强对村民、居民和流动人口的禁毒宣传教育", []⟩
theorem rule_6858842852fa_13 (x : Record) :
    review check_6858842852fa_13 x = .missing ↔ gap check_6858842852fa_13 x :=
  missing_iff check_6858842852fa_13 x
example : tests check_6858842852fa_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第三十五条（节选）　税务机关应当加大政务信息公开力度，完善投诉举报制度，公开投诉举报方式。
并列三项任务
-/
def check_9dc624140249_35 : Rule := ⟨"税务机关", "加大政务信息公开力度", "完善投诉举报制度", ["公开投诉举报方式"]⟩
theorem rule_9dc624140249_35 (x : Record) :
    review check_9dc624140249_35 x = .missing ↔ gap check_9dc624140249_35 x :=
  missing_iff check_9dc624140249_35 x
example : tests check_9dc624140249_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第三十四条（节选）　有关部门应当加强应急管理人才的引进和培养，建立应急管理人才库。
并列两项任务
-/
def check_b3e14f148fa0_34 : Rule := ⟨"有关部门", "加强应急管理人才的引进和培养", "建立应急管理人才库", []⟩
theorem rule_b3e14f148fa0_34 (x : Record) :
    review check_b3e14f148fa0_34 x = .missing ↔ gap check_b3e14f148fa0_34 x :=
  missing_iff check_b3e14f148fa0_34 x
example : tests check_b3e14f148fa0_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第三十七条（节选）　行业协会、学会、商会等社会组织应当发挥各自优势，引导、支持会员单位科学应对突发事件。
并列两项任务
-/
def check_b3e14f148fa0_37 : Rule := ⟨"行业协会、学会、商会等社会组织", "发挥各自优势", "引导、支持会员单位科学应对突发事件", []⟩
theorem rule_b3e14f148fa0_37 (x : Record) :
    review check_b3e14f148fa0_37 x = .missing ↔ gap check_b3e14f148fa0_37 x :=
  missing_iff check_b3e14f148fa0_37 x
example : tests check_b3e14f148fa0_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第七十七条（节选）　通信管理部门应当指导通信运营企业新技术、新业务在应急通信中的应用，提高复杂条件下通信网络应急保障能力。
并列两项任务
-/
def check_b3e14f148fa0_77 : Rule := ⟨"通信管理部门", "指导通信运营企业新技术、新业务在应急通信中的应用", "提高复杂条件下通信网络应急保障能力", []⟩
theorem rule_b3e14f148fa0_77 (x : Record) :
    review check_b3e14f148fa0_77 x = .missing ↔ gap check_b3e14f148fa0_77 x :=
  missing_iff check_b3e14f148fa0_77 x
example : tests check_b3e14f148fa0_77 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第八条（节选）　精神障碍患者的监护人应当履行监护职责，维护精神障碍患者的合法权益。
并列两项任务
-/
def check_2ea357cf28ea_8 : Rule := ⟨"精神障碍患者的监护人", "履行监护职责", "维护精神障碍患者的合法权益", []⟩
theorem rule_2ea357cf28ea_8 (x : Record) :
    review check_2ea357cf28ea_8 x = .missing ↔ gap check_2ea357cf28ea_8 x :=
  missing_iff check_2ea357cf28ea_8 x
example : tests check_2ea357cf28ea_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第十二条（节选）　县（市、区）人民政府有关部门、乡镇人民政府、街道办事处和村民委员会、居民委员会应当采取措施，加强对村民、居民和流动人口的心理健康和精神卫生宣传教育。
并列两项任务
-/
def check_2ea357cf28ea_12 : Rule := ⟨"县（市、区）人民政府有关部门、乡镇人民政府、街道办事处和村民委员会、居民委员会", "采取措施", "加强对村民、居民和流动人口的心理健康和精神卫生宣传教育", []⟩
theorem rule_2ea357cf28ea_12 (x : Record) :
    review check_2ea357cf28ea_12 x = .missing ↔ gap check_2ea357cf28ea_12 x :=
  missing_iff check_2ea357cf28ea_12 x
example : tests check_2ea357cf28ea_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三十四条（节选）　县（市、区）人民政府应当组织制定严重精神障碍患者服务管理工作规范，明确患者筛查和看护照料、救治救助工作流程、职责分工以及保障措施等内容。
并列两项任务
-/
def check_2ea357cf28ea_34 : Rule := ⟨"县（市、区）人民政府", "组织制定严重精神障碍患者服务管理工作规范", "明确患者筛查和看护照料、救治救助工作流程、职责分工以及保障措施等内容", []⟩
theorem rule_2ea357cf28ea_34 (x : Record) :
    review check_2ea357cf28ea_34 x = .missing ↔ gap check_2ea357cf28ea_34 x :=
  missing_iff check_2ea357cf28ea_34 x
example : tests check_2ea357cf28ea_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第三十三条（节选）　省人民政府发展改革、工业和信息化、生态环境等部门应当支持产业园区循环化改造，促进废物综合利用、能量梯级利用、水资源循环利用。
并列两项任务
-/
def check_74e2876335f4_33 : Rule := ⟨"省人民政府发展改革、工业和信息化、生态环境等部门", "支持产业园区循环化改造", "促进废物综合利用、能量梯级利用、水资源循环利用", []⟩
theorem rule_74e2876335f4_33 (x : Record) :
    review check_74e2876335f4_33 x = .missing ↔ gap check_74e2876335f4_33 x :=
  missing_iff check_74e2876335f4_33 x
example : tests check_74e2876335f4_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第五十条（节选）　省人民政府生态环境、发展改革、商务、市场监督管理等部门应当建立健全绿色低碳供应链管理服务体系，完善产品碳足迹相关核算评价体系、标准与计量体系、基础数据库。
并列两项任务
-/
def check_74e2876335f4_50 : Rule := ⟨"省人民政府生态环境、发展改革、商务、市场监督管理等部门", "建立健全绿色低碳供应链管理服务体系", "完善产品碳足迹相关核算评价体系、标准与计量体系、基础数据库", []⟩
theorem rule_74e2876335f4_50 (x : Record) :
    review check_74e2876335f4_50 x = .missing ↔ gap check_74e2876335f4_50 x :=
  missing_iff check_74e2876335f4_50 x
example : tests check_74e2876335f4_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第二十四条（节选）　县级以上人民政府应当建立健全面向全体劳动者的终身职业技能培训制度，开展普惠性、均等化的职业技能培训服务；
并列两项任务
-/
def check_e10d17b81038_24 : Rule := ⟨"县级以上人民政府", "建立健全面向全体劳动者的终身职业技能培训制度", "开展普惠性、均等化的职业技能培训服务", []⟩
theorem rule_e10d17b81038_24 (x : Record) :
    review check_e10d17b81038_24 x = .missing ↔ gap check_e10d17b81038_24 x :=
  missing_iff check_e10d17b81038_24 x
example : tests check_e10d17b81038_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第二十七条（节选）　产业园区管理机构应当落实生态环境影响报告书提出的跟踪监测计划等相关要求，编制年度监测报告并向社会公开。
并列两项任务
-/
def check_93c4d81f64b3_27 : Rule := ⟨"产业园区管理机构", "落实生态环境影响报告书提出的跟踪监测计划等相关要求", "编制年度监测报告并向社会公开", []⟩
theorem rule_93c4d81f64b3_27 (x : Record) :
    review check_93c4d81f64b3_27 x = .missing ↔ gap check_93c4d81f64b3_27 x :=
  missing_iff check_93c4d81f64b3_27 x
example : tests check_93c4d81f64b3_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第八条（节选）　有关部门应当建立护路联防组织，健全完善工作制度。
并列两项任务
-/
def check_643007594580_8 : Rule := ⟨"有关部门", "建立护路联防组织", "健全完善工作制度", []⟩
theorem rule_643007594580_8 (x : Record) :
    review check_643007594580_8 x = .missing ↔ gap check_643007594580_8 x :=
  missing_iff check_643007594580_8 x
example : tests check_643007594580_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第四条（节选）　省人民政府、烟台市人民政府应当建立健全长岛试验区生态保护体制机制，制定有利于生态保护和绿色低碳发展的政策措施，协调解决工作中的重大问题，加大财政投入，推动长岛试验区全面健康发展。
并列五项任务
-/
def check_14f0b1457cd0_4 : Rule := ⟨"省人民政府、烟台市人民政府", "建立健全长岛试验区生态保护体制机制", "制定有利于生态保护和绿色低碳发展的政策措施", ["协调解决工作中的重大问题", "加大财政投入", "推动长岛试验区全面健康发展"]⟩
theorem rule_14f0b1457cd0_4 (x : Record) :
    review check_14f0b1457cd0_4 x = .missing ↔ gap check_14f0b1457cd0_4 x :=
  missing_iff check_14f0b1457cd0_4 x
example : tests check_14f0b1457cd0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第十五条（节选）　省人民政府、烟台市人民政府应当加强对长岛海洋生态保护工作的监督，建立健全长岛海洋生态保护与修复长效机制，实行全域生态保育，提高海洋生态保护水平。
并列四项任务
-/
def check_14f0b1457cd0_15 : Rule := ⟨"省人民政府、烟台市人民政府", "加强对长岛海洋生态保护工作的监督", "建立健全长岛海洋生态保护与修复长效机制", ["实行全域生态保育", "提高海洋生态保护水平"]⟩
theorem rule_14f0b1457cd0_15 (x : Record) :
    review check_14f0b1457cd0_15 x = .missing ↔ gap check_14f0b1457cd0_15 x :=
  missing_iff check_14f0b1457cd0_15 x
example : tests check_14f0b1457cd0_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第四十一条（节选）　省人民政府、烟台市人民政府应当建立生态保护补偿资金使用考核评价机制，加强对生态保护补偿资金使用的监督。
并列两项任务
-/
def check_14f0b1457cd0_41 : Rule := ⟨"省人民政府、烟台市人民政府", "建立生态保护补偿资金使用考核评价机制", "加强对生态保护补偿资金使用的监督", []⟩
theorem rule_14f0b1457cd0_41 (x : Record) :
    review check_14f0b1457cd0_41 x = .missing ↔ gap check_14f0b1457cd0_41 x :=
  missing_iff check_14f0b1457cd0_41 x
example : tests check_14f0b1457cd0_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第四十三条（节选）　省人民政府、烟台市人民政府应当支持科技、教育、医疗机构与长岛试验区融合发展，改善区域发展环境。
并列两项任务
-/
def check_14f0b1457cd0_43 : Rule := ⟨"省人民政府、烟台市人民政府", "支持科技、教育、医疗机构与长岛试验区融合发展", "改善区域发展环境", []⟩
theorem rule_14f0b1457cd0_43 (x : Record) :
    review check_14f0b1457cd0_43 x = .missing ↔ gap check_14f0b1457cd0_43 x :=
  missing_iff check_14f0b1457cd0_43 x
example : tests check_14f0b1457cd0_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第十八条（节选）　国家机关、群团组织、企业事业单位和其他社会组织应当加强对本单位人员的院前急救知识和技能培训，培育壮大志愿服务队伍，定期组织开展现场救护演练以及院前急救技能复训，提高职工自救互救能力。
并列四项任务
-/
def check_3e6fad004101_18 : Rule := ⟨"国家机关、群团组织、企业事业单位和其他社会组织", "加强对本单位人员的院前急救知识和技能培训", "培育壮大志愿服务队伍", ["定期组织开展现场救护演练以及院前急救技能复训", "提高职工自救互救能力"]⟩
theorem rule_3e6fad004101_18 (x : Record) :
    review check_3e6fad004101_18 x = .missing ↔ gap check_3e6fad004101_18 x :=
  missing_iff check_3e6fad004101_18 x
example : tests check_3e6fad004101_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十三条（节选）　社会工作服务机构应当加强专业能力建设，开展专业服务，提高服务质量。
并列三项任务
-/
def check_0384efc776c0_13 : Rule := ⟨"社会工作服务机构", "加强专业能力建设", "开展专业服务", ["提高服务质量"]⟩
theorem rule_0384efc776c0_13 (x : Record) :
    review check_0384efc776c0_13 x = .missing ↔ gap check_0384efc776c0_13 x :=
  missing_iff check_0384efc776c0_13 x
example : tests check_0384efc776c0_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第三十六条（节选）　风景名胜区管理机构应当建立健全安全保障制度，建立安全事故、突发事件、气象灾害的预防机制，制定应急预案；
并列三项任务
-/
def check_9e65b85b63f3_36 : Rule := ⟨"风景名胜区管理机构", "建立健全安全保障制度", "建立安全事故、突发事件、气象灾害的预防机制", ["制定应急预案"]⟩
theorem rule_9e65b85b63f3_36 (x : Record) :
    review check_9e65b85b63f3_36 x = .missing ↔ gap check_9e65b85b63f3_36 x :=
  missing_iff check_9e65b85b63f3_36 x
example : tests check_9e65b85b63f3_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第六十一条（节选）　省人民政府卫生健康、农业农村等部门应当加强对预制菜成品、原料的安全风险监测和风险评估，推进安全风险监测和评估结果信息共享。
并列两项任务
-/
def check_715ec9a2c2e1_61 : Rule := ⟨"省人民政府卫生健康、农业农村等部门", "加强对预制菜成品、原料的安全风险监测和风险评估", "推进安全风险监测和评估结果信息共享", []⟩
theorem rule_715ec9a2c2e1_61 (x : Record) :
    review check_715ec9a2c2e1_61 x = .missing ↔ gap check_715ec9a2c2e1_61 x :=
  missing_iff check_715ec9a2c2e1_61 x
example : tests check_715ec9a2c2e1_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十四条（节选）　县（市、区）人民政府工商行政管理部门应当加强对食品小作坊、小餐饮工商登记等情况的监督检查，依法查处违法行为。
并列两项任务
-/
def check_9ca261700e48_34 : Rule := ⟨"县（市、区）人民政府工商行政管理部门", "加强对食品小作坊、小餐饮工商登记等情况的监督检查", "依法查处违法行为", []⟩
theorem rule_9ca261700e48_34 (x : Record) :
    review check_9ca261700e48_34 x = .missing ↔ gap check_9ca261700e48_34 x :=
  missing_iff check_9ca261700e48_34 x
example : tests check_9ca261700e48_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十二条（节选）　高速公路建设单位应当采取措施，保护环境、水土资源和文物古迹。
并列两项任务
-/
def check_f7c97ebb36e0_12 : Rule := ⟨"高速公路建设单位", "采取措施", "保护环境、水土资源和文物古迹", []⟩
theorem rule_f7c97ebb36e0_12 (x : Record) :
    review check_f7c97ebb36e0_12 x = .missing ↔ gap check_f7c97ebb36e0_12 x :=
  missing_iff check_f7c97ebb36e0_12 x
example : tests check_f7c97ebb36e0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第二十三条（节选）　泰安市、济宁市人民政府应当组织有关部门统筹考虑东平湖蓄滞洪功能、蓄水调水功能以及生态保护需要，推进东平湖水生态环境和矿山生态环境保护与修复，保障防洪安全，提升水环境质量。
并列四项任务
-/
def check_74cfe4940d55_23 : Rule := ⟨"泰安市、济宁市人民政府", "组织有关部门统筹考虑东平湖蓄滞洪功能、蓄水调水功能以及生态保护需要", "推进东平湖水生态环境和矿山生态环境保护与修复", ["保障防洪安全", "提升水环境质量"]⟩
theorem rule_74cfe4940d55_23 (x : Record) :
    review check_74cfe4940d55_23 x = .missing ↔ gap check_74cfe4940d55_23 x :=
  missing_iff check_74cfe4940d55_23 x
example : tests check_74cfe4940d55_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十五条（节选）　当地人民政府应当加强对景区内商品和服务价格的审核与监督管理，保护旅游者的合法权益。
并列两项任务
-/
def check_d05e811d8f05_25 : Rule := ⟨"当地人民政府", "加强对景区内商品和服务价格的审核与监督管理", "保护旅游者的合法权益", []⟩
theorem rule_d05e811d8f05_25 (x : Record) :
    review check_d05e811d8f05_25 x = .missing ↔ gap check_d05e811d8f05_25 x :=
  missing_iff check_d05e811d8f05_25 x
example : tests check_d05e811d8f05_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
