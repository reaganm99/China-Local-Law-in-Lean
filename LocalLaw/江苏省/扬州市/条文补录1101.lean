import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十三条（节选）　市、县（市、区）人民政府应当引导和扶持企业开展产业科创活动，促进创新资源向企业集聚，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体。
并列三项任务
-/
def check_a3dfeb309317_13 : Rule := ⟨"市、县（市、区）人民政府", "引导和扶持企业开展产业科创活动", "促进创新资源向企业集聚", ["推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体"]⟩
theorem rule_a3dfeb309317_13 (x : Record) :
    review check_a3dfeb309317_13 x = .missing ↔ gap check_a3dfeb309317_13 x :=
  missing_iff check_a3dfeb309317_13 x
example : tests check_a3dfeb309317_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十四条（节选）　国有企业应当建立健全有利于技术创新的研发投入、分配和考核评价制度，完善激励约束机制。
并列两项任务
-/
def check_a3dfeb309317_14 : Rule := ⟨"国有企业", "建立健全有利于技术创新的研发投入、分配和考核评价制度", "完善激励约束机制", []⟩
theorem rule_a3dfeb309317_14 (x : Record) :
    review check_a3dfeb309317_14 x = .missing ↔ gap check_a3dfeb309317_14 x :=
  missing_iff check_a3dfeb309317_14 x
example : tests check_a3dfeb309317_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当支持开发区深化体制机制改革，加大科技创新力度，统筹优化创新资源配置，提升自主创新能力，培育壮大高新技术产业集群，发挥示范引领和辐射带动作用。
并列六项任务
-/
def check_a3dfeb309317_22 : Rule := ⟨"市、县（市、区）人民政府", "支持开发区深化体制机制改革", "加大科技创新力度", ["统筹优化创新资源配置", "提升自主创新能力", "培育壮大高新技术产业集群", "发挥示范引领和辐射带动作用"]⟩
theorem rule_a3dfeb309317_22 (x : Record) :
    review check_a3dfeb309317_22 x = .missing ↔ gap check_a3dfeb309317_22 x :=
  missing_iff check_a3dfeb309317_22 x
example : tests check_a3dfeb309317_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当支持科研机构、高等学校和其他组织以及高层次人才在本市建设重大产业科创平台，培育、创建国家和省级技术创新中心、产业创新中心、制造业创新中心和工程技术创新平台等，加快长三角国家技术创新中心（扬州）服务中心建设。
并列三项任务
-/
def check_a3dfeb309317_24 : Rule := ⟨"市、县（市、区）人民政府", "支持科研机构、高等学校和其他组织以及高层次人才在本市建设重大产业科创平台", "培育、创建国家和省级技术创新中心、产业创新中心、制造业创新中心和工程技术创新平台等", ["加快长三角国家技术创新中心（扬州）服务中心建设"]⟩
theorem rule_a3dfeb309317_24 (x : Record) :
    review check_a3dfeb309317_24 x = .missing ↔ gap check_a3dfeb309317_24 x :=
  missing_iff check_a3dfeb309317_24 x
example : tests check_a3dfeb309317_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当引导和支持多元投资主体建设运营众创空间、孵化器、加速器、大学科技园等，鼓励建设科技创新、生产、生活配套一体的科技产业综合体和新经济社区，构建全生命周期的科技企业孵化育成体系。
并列三项任务
-/
def check_a3dfeb309317_26 : Rule := ⟨"市、县（市、区）人民政府", "引导和支持多元投资主体建设运营众创空间、孵化器、加速器、大学科技园等", "鼓励建设科技创新、生产、生活配套一体的科技产业综合体和新经济社区", ["构建全生命周期的科技企业孵化育成体系"]⟩
theorem rule_a3dfeb309317_26 (x : Record) :
    review check_a3dfeb309317_26 x = .missing ↔ gap check_a3dfeb309317_26 x :=
  missing_iff check_a3dfeb309317_26 x
example : tests check_a3dfeb309317_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第三十四条（节选）　企业、科研机构、高等学校和其他组织应当履行主体责任，加强科研作风学风建设，建立和完善科研诚信、科技伦理管理制度。
并列三项任务
-/
def check_a3dfeb309317_34 : Rule := ⟨"企业、科研机构、高等学校和其他组织", "履行主体责任", "加强科研作风学风建设", ["建立和完善科研诚信、科技伦理管理制度"]⟩
theorem rule_a3dfeb309317_34 (x : Record) :
    review check_a3dfeb309317_34 x = .missing ↔ gap check_a3dfeb309317_34 x :=
  missing_iff check_a3dfeb309317_34 x
example : tests check_a3dfeb309317_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第六条（节选）　市、县（市、区）人民政府应当推动市域产教联合体和行业产教融合共同体等建设，促进其在人才培养、专业建设、技术开发、产业升级、创新创业、社会服务、氛围营造等方面发挥效能。
并列两项任务
-/
def check_ff80da77009e_6 : Rule := ⟨"市、县（市、区）人民政府", "推动市域产教联合体和行业产教融合共同体等建设", "促进其在人才培养、专业建设、技术开发、产业升级、创新创业、社会服务、氛围营造等方面发挥效能", []⟩
theorem rule_ff80da77009e_6 (x : Record) :
    review check_ff80da77009e_6 x = .missing ↔ gap check_ff80da77009e_6 x :=
  missing_iff check_ff80da77009e_6 x
example : tests check_ff80da77009e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第十一条（节选）　教育、人力资源和社会保障部门应当支持职业学校对接本市主导产业集群、新兴产业链条布局和行业发展、民生领域，推进校企合作。
并列两项任务
-/
def check_ff80da77009e_11 : Rule := ⟨"教育、人力资源和社会保障部门", "支持职业学校对接本市主导产业集群、新兴产业链条布局和行业发展、民生领域", "推进校企合作", []⟩
theorem rule_ff80da77009e_11 (x : Record) :
    review check_ff80da77009e_11 x = .missing ↔ gap check_ff80da77009e_11 x :=
  missing_iff check_ff80da77009e_11 x
example : tests check_ff80da77009e_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十五条（节选）　市、县（市、区）人民政府和有关部门应当协调推进人才发展体制机制改革和政策创新，健全人才引进、培养、使用、评价、流动、激励机制，加快构建具有吸引力、竞争力的人才制度体系。
并列三项任务
-/
def check_e58a39aaac9d_15 : Rule := ⟨"市、县（市、区）人民政府和有关部门", "协调推进人才发展体制机制改革和政策创新", "健全人才引进、培养、使用、评价、流动、激励机制", ["加快构建具有吸引力、竞争力的人才制度体系"]⟩
theorem rule_e58a39aaac9d_15 (x : Record) :
    review check_e58a39aaac9d_15 x = .missing ↔ gap check_e58a39aaac9d_15 x :=
  missing_iff check_e58a39aaac9d_15 x
example : tests check_e58a39aaac9d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立健全融资担保体系，完善资本补充机制和风险补偿机制。
并列两项任务
-/
def check_e58a39aaac9d_17 : Rule := ⟨"市、县（市、区）人民政府", "建立健全融资担保体系", "完善资本补充机制和风险补偿机制", []⟩
theorem rule_e58a39aaac9d_17 (x : Record) :
    review check_e58a39aaac9d_17 x = .missing ↔ gap check_e58a39aaac9d_17 x :=
  missing_iff check_e58a39aaac9d_17 x
example : tests check_e58a39aaac9d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第五十二条（节选）　人民法院应当建立健全网上诉讼服务机制，提供诉讼指引、诉讼辅助、纠纷解决、信息查询等诉讼服务网上办理。
并列两项任务
-/
def check_e58a39aaac9d_52 : Rule := ⟨"人民法院", "建立健全网上诉讼服务机制", "提供诉讼指引、诉讼辅助、纠纷解决、信息查询等诉讼服务网上办理", []⟩
theorem rule_e58a39aaac9d_52 (x : Record) :
    review check_e58a39aaac9d_52 x = .missing ↔ gap check_e58a39aaac9d_52 x :=
  missing_iff check_e58a39aaac9d_52 x
example : tests check_e58a39aaac9d_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当建立由物业管理主管部门和发展改革、公安、民政、司法行政、城市管理、市场监督管理、生态环境、应急管理、消防救援等相关部门、机构参加的物业管理联席会议制度，协调、处理监督管理活动中的重大问题，建立综合执法联动机制。
并列三项任务
-/
def check_e2d6534afc19_53 : Rule := ⟨"市、县（市、区）人民政府", "建立由物业管理主管部门和发展改革、公安、民政、司法行政、城市管理、市场监督管理、生态环境、应急管理、消防救援等相关部门、机构参加的物业管理联席会议制度", "协调、处理监督管理活动中的重大问题", ["建立综合执法联动机制"]⟩
theorem rule_e2d6534afc19_53 (x : Record) :
    review check_e2d6534afc19_53 x = .missing ↔ gap check_e2d6534afc19_53 x :=
  missing_iff check_e2d6534afc19_53 x
example : tests check_e2d6534afc19_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第六十条（节选）　市、县（市、区）物业管理主管部门应当鼓励支持物业管理相关主体委托第三方评估机构，开展物业项目交接和查验、物业服务标准和费用测算、物业服务质量等评估活动。
并列两项任务
-/
def check_e2d6534afc19_60 : Rule := ⟨"市、县（市、区）物业管理主管部门", "鼓励支持物业管理相关主体委托第三方评估机构", "开展物业项目交接和查验、物业服务标准和费用测算、物业服务质量等评估活动", []⟩
theorem rule_e2d6534afc19_60 (x : Record) :
    review check_e2d6534afc19_60 x = .missing ↔ gap check_e2d6534afc19_60 x :=
  missing_iff check_e2d6534afc19_60 x
example : tests check_e2d6534afc19_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第八条（节选）　本市各级人民政府以及有关部门、单位应当加强儿童友好城市建设的宣传教育，提高全社会对儿童友好城市建设的知晓率和参与度，推动儿童优先理念成为全社会共识。
并列三项任务
-/
def check_f52c6c48e12c_8 : Rule := ⟨"本市各级人民政府以及有关部门、单位", "加强儿童友好城市建设的宣传教育", "提高全社会对儿童友好城市建设的知晓率和参与度", ["推动儿童优先理念成为全社会共识"]⟩
theorem rule_f52c6c48e12c_8 (x : Record) :
    review check_f52c6c48e12c_8 x = .missing ↔ gap check_f52c6c48e12c_8 x :=
  missing_iff check_f52c6c48e12c_8 x
example : tests check_f52c6c48e12c_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第十二条（节选）　市、县（市、区）人民政府以及有关部门、单位应当加强儿童发展各领域专业人才队伍建设，制定并实施人才培养和职业培训规划，建立人才激励机制，提升专业化、规范化水平。
并列四项任务
-/
def check_f52c6c48e12c_12 : Rule := ⟨"市、县（市、区）人民政府以及有关部门、单位", "加强儿童发展各领域专业人才队伍建设", "制定并实施人才培养和职业培训规划", ["建立人才激励机制", "提升专业化、规范化水平"]⟩
theorem rule_f52c6c48e12c_12 (x : Record) :
    review check_f52c6c48e12c_12 x = .missing ↔ gap check_f52c6c48e12c_12 x :=
  missing_iff check_f52c6c48e12c_12 x
example : tests check_f52c6c48e12c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第十三条（节选）　本市各级人民政府以及有关部门、单位应当建立健全学校、家庭、社会协同育人机制，开展儿童道德品质、生活技能、文化修养、行为习惯等方面的教育和引导，培育和践行社会主义核心价值观。
并列三项任务
-/
def check_f52c6c48e12c_13 : Rule := ⟨"本市各级人民政府以及有关部门、单位", "建立健全学校、家庭、社会协同育人机制", "开展儿童道德品质、生活技能、文化修养、行为习惯等方面的教育和引导", ["培育和践行社会主义核心价值观"]⟩
theorem rule_f52c6c48e12c_13 (x : Record) :
    review check_f52c6c48e12c_13 x = .missing ↔ gap check_f52c6c48e12c_13 x :=
  missing_iff check_f52c6c48e12c_13 x
example : tests check_f52c6c48e12c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第十六条（节选）　市、县（市、区）人民政府及其教育、公安、住房和城乡建设、交通运输等部门应当推进覆盖车行、骑行、步行的儿童友好出行系统建设，完善公共交通站点、过街无障碍设施，保障儿童出行安全、便利。
并列三项任务
-/
def check_f52c6c48e12c_16 : Rule := ⟨"市、县（市、区）人民政府及其教育、公安、住房和城乡建设、交通运输等部门", "推进覆盖车行、骑行、步行的儿童友好出行系统建设", "完善公共交通站点、过街无障碍设施", ["保障儿童出行安全、便利"]⟩
theorem rule_f52c6c48e12c_16 (x : Record) :
    review check_f52c6c48e12c_16 x = .missing ↔ gap check_f52c6c48e12c_16 x :=
  missing_iff check_f52c6c48e12c_16 x
example : tests check_f52c6c48e12c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第八条（节选）　市、县（市、区）人民政府应当制定相关政策，扶持、促进农贸市场的建设和提升改造。
并列两项任务
-/
def check_033bdbfc7ceb_8 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策", "扶持、促进农贸市场的建设和提升改造", []⟩
theorem rule_033bdbfc7ceb_8 (x : Record) :
    review check_033bdbfc7ceb_8 x = .missing ↔ gap check_033bdbfc7ceb_8 x :=
  missing_iff check_033bdbfc7ceb_8 x
example : tests check_033bdbfc7ceb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立大运河文化遗产传承和利用项目库，推进大运河文化带和大运河国家文化公园建设，培育壮大相关文化产业，推动大运河文化遗产创造性转化和创新性发展。
并列四项任务
-/
def check_cf5176a3d232_26 : Rule := ⟨"市、县（市、区）人民政府", "建立大运河文化遗产传承和利用项目库", "推进大运河文化带和大运河国家文化公园建设", ["培育壮大相关文化产业", "推动大运河文化遗产创造性转化和创新性发展"]⟩
theorem rule_cf5176a3d232_26 (x : Record) :
    review check_cf5176a3d232_26 x = .missing ↔ gap check_cf5176a3d232_26 x :=
  missing_iff check_cf5176a3d232_26 x
example : tests check_cf5176a3d232_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强大运河文化遗产公共数据及数字资源平台建设，推动大运河文化遗产数字资源的开发、应用与转化。
并列两项任务
-/
def check_cf5176a3d232_29 : Rule := ⟨"市、县（市、区）人民政府", "加强大运河文化遗产公共数据及数字资源平台建设", "推动大运河文化遗产数字资源的开发、应用与转化", []⟩
theorem rule_cf5176a3d232_29 (x : Record) :
    review check_cf5176a3d232_29 x = .missing ↔ gap check_cf5176a3d232_29 x :=
  missing_iff check_cf5176a3d232_29 x
example : tests check_cf5176a3d232_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当整合执法资源，建立健全大运河文化遗产保护联合执法、综合执法机制，协调跨行政区域执法，提高执法规范化和智能化水平。
并列四项任务
-/
def check_cf5176a3d232_39 : Rule := ⟨"市、县（市、区）人民政府", "整合执法资源", "建立健全大运河文化遗产保护联合执法、综合执法机制", ["协调跨行政区域执法", "提高执法规范化和智能化水平"]⟩
theorem rule_cf5176a3d232_39 (x : Record) :
    review check_cf5176a3d232_39 x = .missing ↔ gap check_cf5176a3d232_39 x :=
  missing_iff check_cf5176a3d232_39 x
example : tests check_cf5176a3d232_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立智慧养老服务平台，公布社区养老服务设施名录、服务机构和服务项目等信息，提供养老政策咨询、服务项目查询、服务供需对接、服务质量评价等服务。
并列三项任务
-/
def check_4c8ef561e37f_10 : Rule := ⟨"市、县（市、区）人民政府", "建立智慧养老服务平台", "公布社区养老服务设施名录、服务机构和服务项目等信息", ["提供养老政策咨询、服务项目查询、服务供需对接、服务质量评价等服务"]⟩
theorem rule_4c8ef561e37f_10 (x : Record) :
    review check_4c8ef561e37f_10 x = .missing ↔ gap check_4c8ef561e37f_10 x :=
  missing_iff check_4c8ef561e37f_10 x
example : tests check_4c8ef561e37f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当推进社区公共区域的适老化改造，鼓励、支持、推动老旧住宅小区加装电梯。
并列两项任务
-/
def check_4c8ef561e37f_29 : Rule := ⟨"市、县（市、区）人民政府", "推进社区公共区域的适老化改造", "鼓励、支持、推动老旧住宅小区加装电梯", []⟩
theorem rule_4c8ef561e37f_29 (x : Record) :
    review check_4c8ef561e37f_29 x = .missing ↔ gap check_4c8ef561e37f_29 x :=
  missing_iff check_4c8ef561e37f_29 x
example : tests check_4c8ef561e37f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强居家养老服务标准体系建设，组织相关行政主管部门和单位落实养老服务国家标准、行业标准，组织制定居家养老服务地方标准。
并列三项任务
-/
def check_4c8ef561e37f_30 : Rule := ⟨"市、县（市、区）人民政府", "加强居家养老服务标准体系建设", "组织相关行政主管部门和单位落实养老服务国家标准、行业标准", ["组织制定居家养老服务地方标准"]⟩
theorem rule_4c8ef561e37f_30 (x : Record) :
    review check_4c8ef561e37f_30 x = .missing ↔ gap check_4c8ef561e37f_30 x :=
  missing_iff check_4c8ef561e37f_30 x
example : tests check_4c8ef561e37f_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第三十二条（节选）　卫生健康部门应当加强老年病专科建设，促进老年病的早期发现、诊断和治疗。
并列两项任务
-/
def check_4c8ef561e37f_32 : Rule := ⟨"卫生健康部门", "加强老年病专科建设", "促进老年病的早期发现、诊断和治疗", []⟩
theorem rule_4c8ef561e37f_32 (x : Record) :
    review check_4c8ef561e37f_32 x = .missing ↔ gap check_4c8ef561e37f_32 x :=
  missing_iff check_4c8ef561e37f_32 x
example : tests check_4c8ef561e37f_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第三十四条（节选）　养老服务机构应当加强对养老服务人员的岗位培训、专业考核，提高养老服务人员职业道德和业务技术水平。
并列两项任务
-/
def check_4c8ef561e37f_34 : Rule := ⟨"养老服务机构", "加强对养老服务人员的岗位培训、专业考核", "提高养老服务人员职业道德和业务技术水平", []⟩
theorem rule_4c8ef561e37f_34 (x : Record) :
    review check_4c8ef561e37f_34 x = .missing ↔ gap check_4c8ef561e37f_34 x :=
  missing_iff check_4c8ef561e37f_34 x
example : tests check_4c8ef561e37f_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第四十一条（节选）　市人民政府、区人民政府、市功能区管理委员会应当组织相关行政执法部门，建立健全综合治理工作机制和查处协调联动机制，开展联合执法、重点监管、普法宣传等工作。
并列三项任务
-/
def check_0512061ac914_41 : Rule := ⟨"市人民政府、区人民政府、市功能区管理委员会", "组织相关行政执法部门", "建立健全综合治理工作机制和查处协调联动机制", ["开展联合执法、重点监管、普法宣传等工作"]⟩
theorem rule_0512061ac914_41 (x : Record) :
    review check_0512061ac914_41 x = .missing ↔ gap check_0512061ac914_41 x :=
  missing_iff check_0512061ac914_41 x
example : tests check_0512061ac914_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当制定扬尘污染防治工作规范，协调处理有关扬尘污染防治工作中的重大问题。
并列两项任务
-/
def check_6a78c034ec17_25 : Rule := ⟨"市、县（市、区）人民政府", "制定扬尘污染防治工作规范", "协调处理有关扬尘污染防治工作中的重大问题", []⟩
theorem rule_6a78c034ec17_25 (x : Record) :
    review check_6a78c034ec17_25 x = .missing ↔ gap check_6a78c034ec17_25 x :=
  missing_iff check_6a78c034ec17_25 x
example : tests check_6a78c034ec17_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对旅游促进工作的领导，建立健全考核激励制度。
并列两项任务
-/
def check_b96a6069c042_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对旅游促进工作的领导", "建立健全考核激励制度", []⟩
theorem rule_b96a6069c042_4 (x : Record) :
    review check_b96a6069c042_4 x = .missing ↔ gap check_b96a6069c042_4 x :=
  missing_iff check_b96a6069c042_4 x
example : tests check_b96a6069c042_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第十五条（节选）　市、县（市、区）人民政府应当保护、利用大运河扬州段文化旅游资源，建设大运河文化旅游扬州样板。
并列两项任务
-/
def check_b96a6069c042_15 : Rule := ⟨"市、县（市、区）人民政府", "保护、利用大运河扬州段文化旅游资源", "建设大运河文化旅游扬州样板", []⟩
theorem rule_b96a6069c042_15 (x : Record) :
    review check_b96a6069c042_15 x = .missing ↔ gap check_b96a6069c042_15 x :=
  missing_iff check_b96a6069c042_15 x
example : tests check_b96a6069c042_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当制定相关政策，支持符合扬州旅游业发展的旅游项目、产品开发和旅游基础设施建设。
并列两项任务
-/
def check_b96a6069c042_27 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策", "支持符合扬州旅游业发展的旅游项目、产品开发和旅游基础设施建设", []⟩
theorem rule_b96a6069c042_27 (x : Record) :
    review check_b96a6069c042_27 x = .missing ↔ gap check_b96a6069c042_27 x :=
  missing_iff check_b96a6069c042_27 x
example : tests check_b96a6069c042_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当培育和组建符合现代企业制度的旅游集团，实施旅游资源整体开发利用和集团经营。
并列两项任务
-/
def check_b96a6069c042_28 : Rule := ⟨"市、县（市、区）人民政府", "培育和组建符合现代企业制度的旅游集团", "实施旅游资源整体开发利用和集团经营", []⟩
theorem rule_b96a6069c042_28 (x : Record) :
    review check_b96a6069c042_28 x = .missing ↔ gap check_b96a6069c042_28 x :=
  missing_iff check_b96a6069c042_28 x
example : tests check_b96a6069c042_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当建立旅游市场综合执法机制、旅游执法信息共享机制和投诉、举报案件的快速反应机制，加强对旅游市场管理的指导和监督。
并列两项任务
-/
def check_b96a6069c042_43 : Rule := ⟨"市、县（市、区）人民政府", "建立旅游市场综合执法机制、旅游执法信息共享机制和投诉、举报案件的快速反应机制", "加强对旅游市场管理的指导和监督", []⟩
theorem rule_b96a6069c042_43 (x : Record) :
    review check_b96a6069c042_43 x = .missing ↔ gap check_b96a6069c042_43 x :=
  missing_iff check_b96a6069c042_43 x
example : tests check_b96a6069c042_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当设立旅游服务热线，实行二十四小时专人值班制度，受理旅游咨询、投诉和求助。
并列三项任务
-/
def check_b96a6069c042_44 : Rule := ⟨"市、县（市、区）人民政府", "设立旅游服务热线", "实行二十四小时专人值班制度", ["受理旅游咨询、投诉和求助"]⟩
theorem rule_b96a6069c042_44 (x : Record) :
    review check_b96a6069c042_44 x = .missing ↔ gap check_b96a6069c042_44 x :=
  missing_iff check_b96a6069c042_44 x
example : tests check_b96a6069c042_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十四条（节选）　市、县（市、区）水行政主管部门、管理委员会应当组织河道保护、整治、利用的调查和评价，建立并完善河道登记制度和管理信息系统。
并列两项任务
-/
def check_dbd6dfd775c8_14 : Rule := ⟨"市、县（市、区）水行政主管部门、管理委员会", "组织河道保护、整治、利用的调查和评价", "建立并完善河道登记制度和管理信息系统", []⟩
theorem rule_dbd6dfd775c8_14 (x : Record) :
    review check_dbd6dfd775c8_14 x = .missing ↔ gap check_dbd6dfd775c8_14 x :=
  missing_iff check_dbd6dfd775c8_14 x
example : tests check_dbd6dfd775c8_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第七条（节选）　机关、团体、企业、事业等单位应当落实消防安全主体责任，依法履行国家和省、市规定的消防安全职责，实行消防安全标准化管理，建立消防安全风险自查、隐患自除工作机制。
并列四项任务
-/
def check_7479e7864e22_7 : Rule := ⟨"机关、团体、企业、事业等单位", "落实消防安全主体责任", "依法履行国家和省、市规定的消防安全职责", ["实行消防安全标准化管理", "建立消防安全风险自查、隐患自除工作机制"]⟩
theorem rule_7479e7864e22_7 (x : Record) :
    review check_7479e7864e22_7 x = .missing ↔ gap check_7479e7864e22_7 x :=
  missing_iff check_7479e7864e22_7 x
example : tests check_7479e7864e22_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当加强消防战勤保障基地和消防保障体系建设，完善基地指挥调度、战勤保障、执勤训练等功能，提升应急响应效率、实战救援能力和综合保障水平。
并列三项任务
-/
def check_7479e7864e22_38 : Rule := ⟨"市、县（市、区）人民政府", "加强消防战勤保障基地和消防保障体系建设", "完善基地指挥调度、战勤保障、执勤训练等功能", ["提升应急响应效率、实战救援能力和综合保障水平"]⟩
theorem rule_7479e7864e22_38 (x : Record) :
    review check_7479e7864e22_38 x = .missing ↔ gap check_7479e7864e22_38 x :=
  missing_iff check_7479e7864e22_38 x
example : tests check_7479e7864e22_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第三十八条（节选）　行业协会应当发挥引导示范作用，制定本行业生活垃圾减量、分类工作措施，督促企业执行生活垃圾源头减量和分类的相关法律、法规和标准规范。
并列三项任务
-/
def check_de53272b50a8_38 : Rule := ⟨"行业协会", "发挥引导示范作用", "制定本行业生活垃圾减量、分类工作措施", ["督促企业执行生活垃圾源头减量和分类的相关法律、法规和标准规范"]⟩
theorem rule_de53272b50a8_38 (x : Record) :
    review check_de53272b50a8_38 x = .missing ↔ gap check_de53272b50a8_38 x :=
  missing_iff check_de53272b50a8_38 x
example : tests check_de53272b50a8_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立激励机制，促进和引导单位、个人正确分类投放生活垃圾。
并列两项任务
-/
def check_de53272b50a8_39 : Rule := ⟨"市、县（市、区）人民政府", "建立激励机制", "促进和引导单位、个人正确分类投放生活垃圾", []⟩
theorem rule_de53272b50a8_39 (x : Record) :
    review check_de53272b50a8_39 x = .missing ↔ gap check_de53272b50a8_39 x :=
  missing_iff check_de53272b50a8_39 x
example : tests check_de53272b50a8_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二十条（节选）　市、县（市、区）人民政府应当支持发展面向失能、认知障碍老年人提供专业护理服务的养老机构，增加护理型养老床位有效供给。
并列两项任务
-/
def check_cf29c02bb1a5_20 : Rule := ⟨"市、县（市、区）人民政府", "支持发展面向失能、认知障碍老年人提供专业护理服务的养老机构", "增加护理型养老床位有效供给", []⟩
theorem rule_cf29c02bb1a5_20 (x : Record) :
    review check_cf29c02bb1a5_20 x = .missing ↔ gap check_cf29c02bb1a5_20 x :=
  missing_iff check_cf29c02bb1a5_20 x
example : tests check_cf29c02bb1a5_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二十一条（节选）　卫生健康、民政、医疗保障部门应当发挥中医药在健康养老中的作用，推广应用适用于老年人的中医药技术、方法和中医特色医养结合服务。
并列两项任务
-/
def check_cf29c02bb1a5_21 : Rule := ⟨"卫生健康、民政、医疗保障部门", "发挥中医药在健康养老中的作用", "推广应用适用于老年人的中医药技术、方法和中医特色医养结合服务", []⟩
theorem rule_cf29c02bb1a5_21 (x : Record) :
    review check_cf29c02bb1a5_21 x = .missing ↔ gap check_cf29c02bb1a5_21 x :=
  missing_iff check_cf29c02bb1a5_21 x
example : tests check_cf29c02bb1a5_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强对非物质文化遗产保护工作的宣传，提高全社会保护非物质文化遗产的意识。
并列两项任务
-/
def check_c75f1b44cabf_18 : Rule := ⟨"市、县（市、区）人民政府", "加强对非物质文化遗产保护工作的宣传", "提高全社会保护非物质文化遗产的意识", []⟩
theorem rule_c75f1b44cabf_18 (x : Record) :
    review check_c75f1b44cabf_18 x = .missing ↔ gap check_c75f1b44cabf_18 x :=
  missing_iff check_c75f1b44cabf_18 x
example : tests check_c75f1b44cabf_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
