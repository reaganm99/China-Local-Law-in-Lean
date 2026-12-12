import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第五条（节选）　市、区人民政府应当建立农贸市场管理协调机制，制定相关政策，统筹解决农贸市场管理中的重大问题，支持农贸市场建设和升级改造，推动农贸市场规范化、信息化、智慧化发展。
并列五项任务
-/
def check_a2056ca709d1_5 : Rule := ⟨"市、区人民政府", "建立农贸市场管理协调机制", "制定相关政策", ["统筹解决农贸市场管理中的重大问题", "支持农贸市场建设和升级改造", "推动农贸市场规范化、信息化、智慧化发展"]⟩
theorem rule_a2056ca709d1_5 (x : Record) :
    review check_a2056ca709d1_5 x = .missing ↔ gap check_a2056ca709d1_5 x :=
  missing_iff check_a2056ca709d1_5 x
example : tests check_a2056ca709d1_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十条（节选）　市人民代表大会及其常务委员会应当加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_cfaec50ad22c_10 : Rule := ⟨"市人民代表大会及其常务委员会", "加强专门委员会和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_cfaec50ad22c_10 (x : Record) :
    review check_cfaec50ad22c_10 x = .missing ↔ gap check_cfaec50ad22c_10 x :=
  missing_iff check_cfaec50ad22c_10 x
example : tests check_cfaec50ad22c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第三十条（节选）　市、区人民政府应当建立工程建设领域信息共享、监督管理联动和查处违法建设信息抄告反馈等制度，记录和查处违反城乡规划的建设活动。
并列两项任务
-/
def check_19c1c03c1a7a_30 : Rule := ⟨"市、区人民政府", "建立工程建设领域信息共享、监督管理联动和查处违法建设信息抄告反馈等制度", "记录和查处违反城乡规划的建设活动", []⟩
theorem rule_19c1c03c1a7a_30 (x : Record) :
    review check_19c1c03c1a7a_30 x = .missing ↔ gap check_19c1c03c1a7a_30 x :=
  missing_iff check_19c1c03c1a7a_30 x
example : tests check_19c1c03c1a7a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第二十一条（节选）　市、区人民政府应当采取必要措施，保障城市绿化用水，建设绿化用水泵房和专用管线。
并列三项任务
-/
def check_bf6d1108ee5d_21 : Rule := ⟨"市、区人民政府", "采取必要措施", "保障城市绿化用水", ["建设绿化用水泵房和专用管线"]⟩
theorem rule_bf6d1108ee5d_21 (x : Record) :
    review check_bf6d1108ee5d_21 x = .missing ↔ gap check_bf6d1108ee5d_21 x :=
  missing_iff check_bf6d1108ee5d_21 x
example : tests check_bf6d1108ee5d_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第四条（节选）　市、区人民政府应当加强对智慧城市建设工作的统一领导，建立健全相关工作机制，推进适数化改革，统筹协调解决智慧城市建设中的重大事项、重大问题。
并列四项任务
-/
def check_5c48229f8231_4 : Rule := ⟨"市、区人民政府", "加强对智慧城市建设工作的统一领导", "建立健全相关工作机制", ["推进适数化改革", "统筹协调解决智慧城市建设中的重大事项、重大问题"]⟩
theorem rule_5c48229f8231_4 (x : Record) :
    review check_5c48229f8231_4 x = .missing ↔ gap check_5c48229f8231_4 x :=
  missing_iff check_5c48229f8231_4 x
example : tests check_5c48229f8231_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十一条（节选）　市、区人民政府应当推动公共数据资源开发利用，鼓励和支持自然人、法人和非法人组织利用公共数据资源创新产品、技术和服务。
并列两项任务
-/
def check_5c48229f8231_11 : Rule := ⟨"市、区人民政府", "推动公共数据资源开发利用", "鼓励和支持自然人、法人和非法人组织利用公共数据资源创新产品、技术和服务", []⟩
theorem rule_5c48229f8231_11 (x : Record) :
    review check_5c48229f8231_11 x = .missing ↔ gap check_5c48229f8231_11 x :=
  missing_iff check_5c48229f8231_11 x
example : tests check_5c48229f8231_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十四条（节选）　数字化发展、财政、市场监管、司法行政、统计等部门应当探索建立数据资产评估、登记、保护、争议裁决和统计等制度，推动数据资产凭证生成、存储、归集、流转和应用的全流程管理。
并列两项任务
-/
def check_5c48229f8231_14 : Rule := ⟨"数字化发展、财政、市场监管、司法行政、统计等部门", "探索建立数据资产评估、登记、保护、争议裁决和统计等制度", "推动数据资产凭证生成、存储、归集、流转和应用的全流程管理", []⟩
theorem rule_5c48229f8231_14 (x : Record) :
    review check_5c48229f8231_14 x = .missing ↔ gap check_5c48229f8231_14 x :=
  missing_iff check_5c48229f8231_14 x
example : tests check_5c48229f8231_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十七条（节选）　市、区人民政府应当统筹用好科技、人才等专项资金，重点支持关键技术研发、应用场景示范、公共服务平台等智慧城市建设项目。
并列两项任务
-/
def check_5c48229f8231_27 : Rule := ⟨"市、区人民政府", "统筹用好科技、人才等专项资金", "重点支持关键技术研发、应用场景示范、公共服务平台等智慧城市建设项目", []⟩
theorem rule_5c48229f8231_27 (x : Record) :
    review check_5c48229f8231_27 x = .missing ↔ gap check_5c48229f8231_27 x :=
  missing_iff check_5c48229f8231_27 x
example : tests check_5c48229f8231_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十八条（节选）　市、区人民政府应当加强政府投资的智慧城市建设项目的审批立项、资金申请、政府采购、资金拨付等流程管理，加快项目实施。
并列两项任务
-/
def check_5c48229f8231_28 : Rule := ⟨"市、区人民政府", "加强政府投资的智慧城市建设项目的审批立项、资金申请、政府采购、资金拨付等流程管理", "加快项目实施", []⟩
theorem rule_5c48229f8231_28 (x : Record) :
    review check_5c48229f8231_28 x = .missing ↔ gap check_5c48229f8231_28 x :=
  missing_iff check_5c48229f8231_28 x
example : tests check_5c48229f8231_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第三十三条（节选）　市、区人民政府应当定期开展智慧城市建设评估，建立目标考核管理体系，推动智慧城市建设目标落实。
并列三项任务
-/
def check_5c48229f8231_33 : Rule := ⟨"市、区人民政府", "定期开展智慧城市建设评估", "建立目标考核管理体系", ["推动智慧城市建设目标落实"]⟩
theorem rule_5c48229f8231_33 (x : Record) :
    review check_5c48229f8231_33 x = .missing ↔ gap check_5c48229f8231_33 x :=
  missing_iff check_5c48229f8231_33 x
example : tests check_5c48229f8231_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第二十条（节选）　石油工业遗产保护责任人应当开展石油工业遗产安全防卫、防护加固、维护修缮等日常保护工作，建立遗产管理档案，记录石油工业遗产的收集、日常保护和发展利用等情况。
并列三项任务
-/
def check_14f25fe57614_20 : Rule := ⟨"石油工业遗产保护责任人", "开展石油工业遗产安全防卫、防护加固、维护修缮等日常保护工作", "建立遗产管理档案", ["记录石油工业遗产的收集、日常保护和发展利用等情况"]⟩
theorem rule_14f25fe57614_20 (x : Record) :
    review check_14f25fe57614_20 x = .missing ↔ gap check_14f25fe57614_20 x :=
  missing_iff check_14f25fe57614_20 x
example : tests check_14f25fe57614_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第三十条（节选）　市、区人民政府应当制定财政、土地等优惠政策以及产业发展政策，引导石油工业遗产保护责任人进行综合开发利用。
并列两项任务
-/
def check_14f25fe57614_30 : Rule := ⟨"市、区人民政府", "制定财政、土地等优惠政策以及产业发展政策", "引导石油工业遗产保护责任人进行综合开发利用", []⟩
theorem rule_14f25fe57614_30 (x : Record) :
    review check_14f25fe57614_30 x = .missing ↔ gap check_14f25fe57614_30 x :=
  missing_iff check_14f25fe57614_30 x
example : tests check_14f25fe57614_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第七条（节选）　市、区人民政府应当加强诚信文化宣传和社会公德、家庭美德教育，鼓励开展社会信用示范区、示范行业等创建活动，建设诚信街道（乡镇）、诚信社区（村），提高公众守法诚信意识。
并列四项任务
-/
def check_7d8aeb5944ad_7 : Rule := ⟨"市、区人民政府", "加强诚信文化宣传和社会公德、家庭美德教育", "鼓励开展社会信用示范区、示范行业等创建活动", ["建设诚信街道（乡镇）、诚信社区（村）", "提高公众守法诚信意识"]⟩
theorem rule_7d8aeb5944ad_7 (x : Record) :
    review check_7d8aeb5944ad_7 x = .missing ↔ gap check_7d8aeb5944ad_7 x :=
  missing_iff check_7d8aeb5944ad_7 x
example : tests check_7d8aeb5944ad_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十六条（节选）　市发展和改革部门应当建设、运行和维护全市统一的公共信用信息共享平台，推动其与政务服务、公共资源等相关信息系统的开放合作，促进公共信用信息和市场信用信息互动融合；
并列三项任务
-/
def check_7d8aeb5944ad_16 : Rule := ⟨"市发展和改革部门", "建设、运行和维护全市统一的公共信用信息共享平台", "推动其与政务服务、公共资源等相关信息系统的开放合作", ["促进公共信用信息和市场信用信息互动融合"]⟩
theorem rule_7d8aeb5944ad_16 (x : Record) :
    review check_7d8aeb5944ad_16 x = .missing ↔ gap check_7d8aeb5944ad_16 x :=
  missing_iff check_7d8aeb5944ad_16 x
example : tests check_7d8aeb5944ad_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
