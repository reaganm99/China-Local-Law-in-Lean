import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第三条（节选）　市、区人民政府应当履行主体责任，研究处理本辖区内文明祭祀的重大问题，组织协调文明祭祀管理工作。
并列三项任务
-/
def check_2c90b9e5672d_3 : Rule := ⟨"市、区人民政府", "履行主体责任", "研究处理本辖区内文明祭祀的重大问题", ["组织协调文明祭祀管理工作"]⟩
theorem rule_2c90b9e5672d_3 (x : Record) :
    review check_2c90b9e5672d_3 x = .missing ↔ gap check_2c90b9e5672d_3 x :=
  missing_iff check_2c90b9e5672d_3 x
example : tests check_2c90b9e5672d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第六条（节选）　市、县（市）旅游行业协会应当完善行业自律，规范行业竞争，维护旅游行业协会会员的合法权益。
并列三项任务
-/
def check_ef06595ad1cd_6 : Rule := ⟨"市、县（市）旅游行业协会", "完善行业自律", "规范行业竞争", ["维护旅游行业协会会员的合法权益"]⟩
theorem rule_ef06595ad1cd_6 (x : Record) :
    review check_ef06595ad1cd_6 x = .missing ↔ gap check_ef06595ad1cd_6 x :=
  missing_iff check_ef06595ad1cd_6 x
example : tests check_ef06595ad1cd_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十五条（节选）　相关部门应当设置标志，并采取积极的保护措施。
并列两项任务
-/
def check_ef06595ad1cd_25 : Rule := ⟨"相关部门", "设置标志", "并采取积极的保护措施", []⟩
theorem rule_ef06595ad1cd_25 (x : Record) :
    review check_ef06595ad1cd_25 x = .missing ↔ gap check_ef06595ad1cd_25 x :=
  missing_iff check_ef06595ad1cd_25 x
example : tests check_ef06595ad1cd_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第十六条（节选）　民办学校与聘任的教职工应当签订协议，明确双方的权利义务。
并列两项任务
-/
def check_a3f4c0a03ef0_16 : Rule := ⟨"民办学校与聘任的教职工", "签订协议", "明确双方的权利义务", []⟩
theorem rule_a3f4c0a03ef0_16 (x : Record) :
    review check_a3f4c0a03ef0_16 x = .missing ↔ gap check_a3f4c0a03ef0_16 x :=
  missing_iff check_a3f4c0a03ef0_16 x
example : tests check_a3f4c0a03ef0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第十二条（节选）　市、县（市）气象主管机构应当配合有关部门开展对洪涝、山体滑坡、泥石流、森林火灾、城市火灾、大气污染等气象衍生灾害的气象探测和预警，协助做好气象衍生灾害的综合防治工作。
并列两项任务
-/
def check_bc61d3ffe012_12 : Rule := ⟨"市、县（市）气象主管机构", "配合有关部门开展对洪涝、山体滑坡、泥石流、森林火灾、城市火灾、大气污染等气象衍生灾害的气象探测和预警", "协助做好气象衍生灾害的综合防治工作", []⟩
theorem rule_bc61d3ffe012_12 (x : Record) :
    review check_bc61d3ffe012_12 x = .missing ↔ gap check_bc61d3ffe012_12 x :=
  missing_iff check_bc61d3ffe012_12 x
example : tests check_bc61d3ffe012_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十三条（节选）　市、县（市）区人民政府应当组织制定和实施健康教育与健康促进工作规划，健全健康教育工作网络，加强健康教育人才队伍建设，组织开展健康教育与健康促进活动。
并列四项任务
-/
def check_331f7a43daa4_13 : Rule := ⟨"市、县（市）区人民政府", "组织制定和实施健康教育与健康促进工作规划", "健全健康教育工作网络", ["加强健康教育人才队伍建设", "组织开展健康教育与健康促进活动"]⟩
theorem rule_331f7a43daa4_13 (x : Record) :
    review check_331f7a43daa4_13 x = .missing ↔ gap check_331f7a43daa4_13 x :=
  missing_iff check_331f7a43daa4_13 x
example : tests check_331f7a43daa4_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十五条（节选）　市、县（市）物业行政主管部门应当建立物业专项维修资金财务核算、财务预决算、使用计划报批、审计监督、业主查询及对帐等制度，接受业主监督。
并列两项任务
-/
def check_eb7a7c354e0f_75 : Rule := ⟨"市、县（市）物业行政主管部门", "建立物业专项维修资金财务核算、财务预决算、使用计划报批、审计监督、业主查询及对帐等制度", "接受业主监督", []⟩
theorem rule_eb7a7c354e0f_75 (x : Record) :
    review check_eb7a7c354e0f_75 x = .missing ↔ gap check_eb7a7c354e0f_75 x :=
  missing_iff check_eb7a7c354e0f_75 x
example : tests check_eb7a7c354e0f_75 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第七条（节选）　市、县级人民政府及其科学技术行政主管部门应当鼓励企业设立科研机构，引导和支持企业与国内外其他企业、高等院校、科研机构开展产学研合作。
并列两项任务
-/
def check_86bf61c1e355_7 : Rule := ⟨"市、县级人民政府及其科学技术行政主管部门", "鼓励企业设立科研机构", "引导和支持企业与国内外其他企业、高等院校、科研机构开展产学研合作", []⟩
theorem rule_86bf61c1e355_7 (x : Record) :
    review check_86bf61c1e355_7 x = .missing ↔ gap check_86bf61c1e355_7 x :=
  missing_iff check_86bf61c1e355_7 x
example : tests check_86bf61c1e355_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十六条（节选）　市、县级人民政府及有关行政主管部门应当鼓励面向服务业的技术创新，支持应用科学技术成果提升信息、旅游、商贸、金融、物流等现代服务业发展水平。
并列两项任务
-/
def check_86bf61c1e355_16 : Rule := ⟨"市、县级人民政府及有关行政主管部门", "鼓励面向服务业的技术创新", "支持应用科学技术成果提升信息、旅游、商贸、金融、物流等现代服务业发展水平", []⟩
theorem rule_86bf61c1e355_16 (x : Record) :
    review check_86bf61c1e355_16 x = .missing ↔ gap check_86bf61c1e355_16 x :=
  missing_iff check_86bf61c1e355_16 x
example : tests check_86bf61c1e355_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十一条（节选）　市、县级人民政府应当统筹规划科学技术研究开发和中介服务机构的布局，建立和完善科学技术研究开发和中介服务体系，并做好组织、协调、服务工作。
并列三项任务
-/
def check_86bf61c1e355_21 : Rule := ⟨"市、县级人民政府", "统筹规划科学技术研究开发和中介服务机构的布局", "建立和完善科学技术研究开发和中介服务体系", ["并做好组织、协调、服务工作"]⟩
theorem rule_86bf61c1e355_21 (x : Record) :
    review check_86bf61c1e355_21 x = .missing ↔ gap check_86bf61c1e355_21 x :=
  missing_iff check_86bf61c1e355_21 x
example : tests check_86bf61c1e355_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十二条（节选）　市、县级人民政府及有关行政主管部门应当支持从事科学技术创业孵化、生产力促进、科学技术风险投资、科学技术评估、国际科学技术交流等活动的各类科学技术中介服务机构的发展，建设公共研发服务平台。
并列两项任务
-/
def check_86bf61c1e355_22 : Rule := ⟨"市、县级人民政府及有关行政主管部门", "支持从事科学技术创业孵化、生产力促进、科学技术风险投资、科学技术评估、国际科学技术交流等活动的各类科学技术中介服务机构的发展", "建设公共研发服务平台", []⟩
theorem rule_86bf61c1e355_22 (x : Record) :
    review check_86bf61c1e355_22 x = .missing ↔ gap check_86bf61c1e355_22 x :=
  missing_iff check_86bf61c1e355_22 x
example : tests check_86bf61c1e355_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十五条（节选）　市、县级人民政府及有关行政主管部门应当鼓励科学技术研究开发与中介服务机构、高等院校、企业、社会团体和个人依法采取多种形式从事技术开发、技术转让、技术咨询、技术服务活动，开展技术转移和技术产权交易。
并列两项任务
-/
def check_86bf61c1e355_25 : Rule := ⟨"市、县级人民政府及有关行政主管部门", "鼓励科学技术研究开发与中介服务机构、高等院校、企业、社会团体和个人依法采取多种形式从事技术开发、技术转让、技术咨询、技术服务活动", "开展技术转移和技术产权交易", []⟩
theorem rule_86bf61c1e355_25 (x : Record) :
    review check_86bf61c1e355_25 x = .missing ↔ gap check_86bf61c1e355_25 x :=
  missing_iff check_86bf61c1e355_25 x
example : tests check_86bf61c1e355_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十七条（节选）　市、县级人民政府和企业、事业单位应当采取各种措施，提高科学技术人员的社会地位及相关待遇，鼓励和资助中青年科学技术人员的科学研究和技术开发。
并列三项任务
-/
def check_86bf61c1e355_27 : Rule := ⟨"市、县级人民政府和企业、事业单位", "采取各种措施", "提高科学技术人员的社会地位及相关待遇", ["鼓励和资助中青年科学技术人员的科学研究和技术开发"]⟩
theorem rule_86bf61c1e355_27 (x : Record) :
    review check_86bf61c1e355_27 x = .missing ↔ gap check_86bf61c1e355_27 x :=
  missing_iff check_86bf61c1e355_27 x
example : tests check_86bf61c1e355_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第三十条（节选）　市、县级人民政府应当鼓励对高技术人才的引入和重用，鼓励科学技术人员流动。
并列两项任务
-/
def check_86bf61c1e355_30 : Rule := ⟨"市、县级人民政府", "鼓励对高技术人才的引入和重用", "鼓励科学技术人员流动", []⟩
theorem rule_86bf61c1e355_30 (x : Record) :
    review check_86bf61c1e355_30 x = .missing ↔ gap check_86bf61c1e355_30 x :=
  missing_iff check_86bf61c1e355_30 x
example : tests check_86bf61c1e355_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
