import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强数字政府建设，统筹推进各行业各领域政务应用系统集约建设、互联互通、协同联动；
并列两项任务
-/
def check_6712f5221ae7_5 : Rule := ⟨"市、县（市、区）人民政府", "加强数字政府建设", "统筹推进各行业各领域政务应用系统集约建设、互联互通、协同联动", []⟩
theorem rule_6712f5221ae7_5 (x : Record) :
    review check_6712f5221ae7_5 x = .missing ↔ gap check_6712f5221ae7_5 x :=
  missing_iff check_6712f5221ae7_5 x
example : tests check_6712f5221ae7_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第九条（节选）　市、县（市、区）人民政府自然资源、农业农村、生态环境、金融、投资促进、电力管理等部门应当建立健全土地规划、土地供应、生态环境安全、金融支持、招商引资、用电需求等信息互联互通机制，指导、服务企业办理项目落地所需的审批事项，促进企业落地投产。
并列三项任务
-/
def check_6712f5221ae7_9 : Rule := ⟨"市、县（市、区）人民政府自然资源、农业农村、生态环境、金融、投资促进、电力管理等部门", "建立健全土地规划、土地供应、生态环境安全、金融支持、招商引资、用电需求等信息互联互通机制", "指导、服务企业办理项目落地所需的审批事项", ["促进企业落地投产"]⟩
theorem rule_6712f5221ae7_9 (x : Record) :
    review check_6712f5221ae7_9 x = .missing ↔ gap check_6712f5221ae7_9 x :=
  missing_iff check_6712f5221ae7_9 x
example : tests check_6712f5221ae7_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十一条（节选）　市、县（市、区）人民政府自然资源部门及有关部门应当优化对用地规划、项目招商、土地供应、供后管理和退出等各环节的协同监管，实行产业用地全周期管理机制。
并列两项任务
-/
def check_6712f5221ae7_21 : Rule := ⟨"市、县（市、区）人民政府自然资源部门及有关部门", "优化对用地规划、项目招商、土地供应、供后管理和退出等各环节的协同监管", "实行产业用地全周期管理机制", []⟩
theorem rule_6712f5221ae7_21 (x : Record) :
    review check_6712f5221ae7_21 x = .missing ↔ gap check_6712f5221ae7_21 x :=
  missing_iff check_6712f5221ae7_21 x
example : tests check_6712f5221ae7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其教育、科技、人力资源和社会保障等有关部门应当推进教学与产业深度融合，支持普通高等学校、职业学校（技工学校）根据本地产业需求建立校企合作人才培养使用机制。
并列两项任务
-/
def check_6712f5221ae7_22 : Rule := ⟨"市、县（市、区）人民政府及其教育、科技、人力资源和社会保障等有关部门", "推进教学与产业深度融合", "支持普通高等学校、职业学校（技工学校）根据本地产业需求建立校企合作人才培养使用机制", []⟩
theorem rule_6712f5221ae7_22 (x : Record) :
    review check_6712f5221ae7_22 x = .missing ↔ gap check_6712f5221ae7_22 x :=
  missing_iff check_6712f5221ae7_22 x
example : tests check_6712f5221ae7_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全知识产权公共服务体系，完善一站式知识产权公共服务供给机制，指导和帮助市场主体规范内部知识产权管理，提升市场主体创造、运用和保护知识产权的能力。
并列四项任务
-/
def check_6712f5221ae7_23 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "建立健全知识产权公共服务体系", "完善一站式知识产权公共服务供给机制", ["指导和帮助市场主体规范内部知识产权管理", "提升市场主体创造、运用和保护知识产权的能力"]⟩
theorem rule_6712f5221ae7_23 (x : Record) :
    review check_6712f5221ae7_23 x = .missing ↔ gap check_6712f5221ae7_23 x :=
  missing_iff check_6712f5221ae7_23 x
example : tests check_6712f5221ae7_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当制定和完善引导中小企业专业化、精细化、特色化、创新型发展的政策措施，支持中小企业融入、服务国家、省和市发展战略，推动企业聚焦主业加快转型升级，提升创新能力和发展水平。
并列四项任务
-/
def check_6712f5221ae7_25 : Rule := ⟨"市、县（市、区）人民政府", "制定和完善引导中小企业专业化、精细化、特色化、创新型发展的政策措施", "支持中小企业融入、服务国家、省和市发展战略", ["推动企业聚焦主业加快转型升级", "提升创新能力和发展水平"]⟩
theorem rule_6712f5221ae7_25 (x : Record) :
    review check_6712f5221ae7_25 x = .missing ↔ gap check_6712f5221ae7_25 x :=
  missing_iff check_6712f5221ae7_25 x
example : tests check_6712f5221ae7_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当完善政务服务数据采集与共享机制，推进本地区政务服务平台互联互通，促进政务服务跨区域、跨部门、跨层级数据共享和业务协同。
并列三项任务
-/
def check_6712f5221ae7_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "完善政务服务数据采集与共享机制", "推进本地区政务服务平台互联互通", ["促进政务服务跨区域、跨部门、跨层级数据共享和业务协同"]⟩
theorem rule_6712f5221ae7_29 (x : Record) :
    review check_6712f5221ae7_29 x = .missing ↔ gap check_6712f5221ae7_29 x :=
  missing_iff check_6712f5221ae7_29 x
example : tests check_6712f5221ae7_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第二十一条（节选）　开展居家社区养老服务的生活服务企业、组织应当建立养老服务专业人员队伍，加强岗前培训及定期培训。
并列两项任务
-/
def check_f491f052fffd_21 : Rule := ⟨"开展居家社区养老服务的生活服务企业、组织", "建立养老服务专业人员队伍", "加强岗前培训及定期培训", []⟩
theorem rule_f491f052fffd_21 (x : Record) :
    review check_f491f052fffd_21 x = .missing ↔ gap check_f491f052fffd_21 x :=
  missing_iff check_f491f052fffd_21 x
example : tests check_f491f052fffd_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当健全养老服务人才引进、培养、管理使用、岗位晋升、激励评价机制，提高养老服务人员专业化水平。
并列两项任务
-/
def check_f491f052fffd_36 : Rule := ⟨"市、县（市、区）人民政府", "健全养老服务人才引进、培养、管理使用、岗位晋升、激励评价机制", "提高养老服务人员专业化水平", []⟩
theorem rule_f491f052fffd_36 (x : Record) :
    review check_f491f052fffd_36 x = .missing ↔ gap check_f491f052fffd_36 x :=
  missing_iff check_f491f052fffd_36 x
example : tests check_f491f052fffd_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当制定养老产业发展扶持政策，引导支持市场主体发挥作用，扩大多层次、多样化、个性化养老服务和产品供给。
并列三项任务
-/
def check_f491f052fffd_37 : Rule := ⟨"市、县（市、区）人民政府", "制定养老产业发展扶持政策", "引导支持市场主体发挥作用", ["扩大多层次、多样化、个性化养老服务和产品供给"]⟩
theorem rule_f491f052fffd_37 (x : Record) :
    review check_f491f052fffd_37 x = .missing ↔ gap check_f491f052fffd_37 x :=
  missing_iff check_f491f052fffd_37 x
example : tests check_f491f052fffd_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第四十五条（节选）　市、县（市、区）人民政府民政、公安、金融监管等部门应当加强对养老服务领域非法集资、诈骗等违法行为的监测和分析，强化风险防范、预警工作。
并列两项任务
-/
def check_f491f052fffd_45 : Rule := ⟨"市、县（市、区）人民政府民政、公安、金融监管等部门", "加强对养老服务领域非法集资、诈骗等违法行为的监测和分析", "强化风险防范、预警工作", []⟩
theorem rule_f491f052fffd_45 (x : Record) :
    review check_f491f052fffd_45 x = .missing ↔ gap check_f491f052fffd_45 x :=
  missing_iff check_f491f052fffd_45 x
example : tests check_f491f052fffd_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第二十条（节选）　市、县（市、区）人民政府应当采取财政支持和金融、科技、人才扶持等措施，引导社会主体参与农业水污染防治工作。
并列两项任务
-/
def check_9a6424013e15_20 : Rule := ⟨"市、县（市、区）人民政府", "采取财政支持和金融、科技、人才扶持等措施", "引导社会主体参与农业水污染防治工作", []⟩
theorem rule_9a6424013e15_20 (x : Record) :
    review check_9a6424013e15_20 x = .missing ↔ gap check_9a6424013e15_20 x :=
  missing_iff check_9a6424013e15_20 x
example : tests check_9a6424013e15_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当建立健全财政补助、村集体及村民自筹、受益主体付费、社会资金支持的多元化投入机制，采取奖励、补助等措施，支持农村人居环境治理中的基础设施和公共服务设施建设。
并列三项任务
-/
def check_2049b3595901_49 : Rule := ⟨"市、县（市、区）人民政府", "建立健全财政补助、村集体及村民自筹、受益主体付费、社会资金支持的多元化投入机制", "采取奖励、补助等措施", ["支持农村人居环境治理中的基础设施和公共服务设施建设"]⟩
theorem rule_2049b3595901_49 (x : Record) :
    review check_2049b3595901_49 x = .missing ↔ gap check_2049b3595901_49 x :=
  missing_iff check_2049b3595901_49 x
example : tests check_2049b3595901_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十五条（节选）　市、县（市、区）人民政府应当制定农村人居环境治理（美丽乡村）示范乡镇（街道）、示范村标准，组织开展示范创建活动。
并列两项任务
-/
def check_2049b3595901_55 : Rule := ⟨"市、县（市、区）人民政府", "制定农村人居环境治理（美丽乡村）示范乡镇（街道）、示范村标准", "组织开展示范创建活动", []⟩
theorem rule_2049b3595901_55 (x : Record) :
    review check_2049b3595901_55 x = .missing ↔ gap check_2049b3595901_55 x :=
  missing_iff check_2049b3595901_55 x
example : tests check_2049b3595901_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十六条（节选）　村民委员会应当发挥和谐共建会等组织的作用，引导其参与农村人居环境治理工作。
并列两项任务
-/
def check_2049b3595901_56 : Rule := ⟨"村民委员会", "发挥和谐共建会等组织的作用", "引导其参与农村人居环境治理工作", []⟩
theorem rule_2049b3595901_56 (x : Record) :
    review check_2049b3595901_56 x = .missing ↔ gap check_2049b3595901_56 x :=
  missing_iff check_2049b3595901_56 x
example : tests check_2049b3595901_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第十条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_b2c79f8cedf7_10 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_b2c79f8cedf7_10 (x : Record) :
    review check_b2c79f8cedf7_10 x = .missing ↔ gap check_b2c79f8cedf7_10 x :=
  missing_iff check_b2c79f8cedf7_10 x
example : tests check_b2c79f8cedf7_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第八条（节选）　工会、共青团、妇联等群团组织以及社会团体、社会服务机构等社会组织应当发挥各自优势，宣传生活垃圾分类知识，开展社会实践活动，推动全社会参与生活垃圾分类投放、源头减量工作。
并列四项任务
-/
def check_6b16d6615c3e_8 : Rule := ⟨"工会、共青团、妇联等群团组织以及社会团体、社会服务机构等社会组织", "发挥各自优势", "宣传生活垃圾分类知识", ["开展社会实践活动", "推动全社会参与生活垃圾分类投放、源头减量工作"]⟩
theorem rule_6b16d6615c3e_8 (x : Record) :
    review check_6b16d6615c3e_8 x = .missing ↔ gap check_6b16d6615c3e_8 x :=
  missing_iff check_6b16d6615c3e_8 x
example : tests check_6b16d6615c3e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十九条（节选）　市、县（市、区）人民政府农业农村、商务、市场监督管理等有关主管部门应当加强对果蔬生产基地、农贸市场、菜市场、超市等场所的管理，组织净菜上市和洁净农副产品进城。
并列两项任务
-/
def check_6b16d6615c3e_29 : Rule := ⟨"市、县（市、区）人民政府农业农村、商务、市场监督管理等有关主管部门", "加强对果蔬生产基地、农贸市场、菜市场、超市等场所的管理", "组织净菜上市和洁净农副产品进城", []⟩
theorem rule_6b16d6615c3e_29 (x : Record) :
    review check_6b16d6615c3e_29 x = .missing ↔ gap check_6b16d6615c3e_29 x :=
  missing_iff check_6b16d6615c3e_29 x
example : tests check_6b16d6615c3e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第七条（节选）　工会、共青团、妇联、残联等群团组织应当发挥各自职能作用，组织开展具有群体特色的文明行为促进活动。
并列两项任务
-/
def check_72aa8655c830_7 : Rule := ⟨"工会、共青团、妇联、残联等群团组织", "发挥各自职能作用", "组织开展具有群体特色的文明行为促进活动", []⟩
theorem rule_72aa8655c830_7 (x : Record) :
    review check_72aa8655c830_7 x = .missing ↔ gap check_72aa8655c830_7 x :=
  missing_iff check_72aa8655c830_7 x
example : tests check_72aa8655c830_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第三十三条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设工作机构应当组织开展文明城市（县城）、文明村镇（社区）、文明单位、文明家庭、文明校园等群众性精神文明创建活动，建立健全评比制度，推动文明行为促进工作。
并列三项任务
-/
def check_72aa8655c830_33 : Rule := ⟨"市、县（市、区）人民政府及有关部门、精神文明建设工作机构", "组织开展文明城市（县城）、文明村镇（社区）、文明单位、文明家庭、文明校园等群众性精神文明创建活动", "建立健全评比制度", ["推动文明行为促进工作"]⟩
theorem rule_72aa8655c830_33 (x : Record) :
    review check_72aa8655c830_33 x = .missing ↔ gap check_72aa8655c830_33 x :=
  missing_iff check_72aa8655c830_33 x
example : tests check_72aa8655c830_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立暴雨灾害抢险救援资金保障机制，保障灾前转移、应急救援和灾后复产。
并列两项任务
-/
def check_05738ec084b0_21 : Rule := ⟨"市、县（市、区）人民政府", "建立暴雨灾害抢险救援资金保障机制", "保障灾前转移、应急救援和灾后复产", []⟩
theorem rule_05738ec084b0_21 (x : Record) :
    review check_05738ec084b0_21 x = .missing ↔ gap check_05738ec084b0_21 x :=
  missing_iff check_05738ec084b0_21 x
example : tests check_05738ec084b0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十四条（节选）　应急避难场所管理单位应当落实管理职责，做好应急避难场所的日常维护、启用运行和关闭工作。
并列两项任务
-/
def check_05738ec084b0_24 : Rule := ⟨"应急避难场所管理单位", "落实管理职责", "做好应急避难场所的日常维护、启用运行和关闭工作", []⟩
theorem rule_05738ec084b0_24 (x : Record) :
    review check_05738ec084b0_24 x = .missing ↔ gap check_05738ec084b0_24 x :=
  missing_iff check_05738ec084b0_24 x
example : tests check_05738ec084b0_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十五条（节选）　电力、供水部门应当建立用电、供水重点保障单位名录，保障应急抢险、通信、医疗等单位的电力供应、用水需求。
并列两项任务
-/
def check_05738ec084b0_25 : Rule := ⟨"电力、供水部门", "建立用电、供水重点保障单位名录", "保障应急抢险、通信、医疗等单位的电力供应、用水需求", []⟩
theorem rule_05738ec084b0_25 (x : Record) :
    review check_05738ec084b0_25 x = .missing ↔ gap check_05738ec084b0_25 x :=
  missing_iff check_05738ec084b0_25 x
example : tests check_05738ec084b0_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当组织气象、水利、自然资源、水文等部门和机构加强暴雨灾害预测预报能力建设，加强对暴雨灾害发生机理、预测预报等领域的科学研究和技术攻关，促进相关科学技术成果的应用和推广。
并列三项任务
-/
def check_05738ec084b0_28 : Rule := ⟨"市、县（市、区）人民政府", "组织气象、水利、自然资源、水文等部门和机构加强暴雨灾害预测预报能力建设", "加强对暴雨灾害发生机理、预测预报等领域的科学研究和技术攻关", ["促进相关科学技术成果的应用和推广"]⟩
theorem rule_05738ec084b0_28 (x : Record) :
    review check_05738ec084b0_28 x = .missing ↔ gap check_05738ec084b0_28 x :=
  missing_iff check_05738ec084b0_28 x
example : tests check_05738ec084b0_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第十条（节选）　市、县（市、区）燃气主管部门及有关部门、燃气经营企业应当加强燃气法律、法规和安全知识宣传，普及燃气设施规范使用和事故紧急处置等基本常识，提高全民的燃气安全意识和应急技能。
并列三项任务
-/
def check_bffdb70d1a41_10 : Rule := ⟨"市、县（市、区）燃气主管部门及有关部门、燃气经营企业", "加强燃气法律、法规和安全知识宣传", "普及燃气设施规范使用和事故紧急处置等基本常识", ["提高全民的燃气安全意识和应急技能"]⟩
theorem rule_bffdb70d1a41_10 (x : Record) :
    review check_bffdb70d1a41_10 x = .missing ↔ gap check_bffdb70d1a41_10 x :=
  missing_iff check_bffdb70d1a41_10 x
example : tests check_bffdb70d1a41_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当加强燃气经营、使用以及燃气设施建设的安全管理，明确相关部门安全管理职责分工，加强对相关部门履行燃气管理职责的监督管理。
并列三项任务
-/
def check_bffdb70d1a41_39 : Rule := ⟨"市、县（市、区）人民政府", "加强燃气经营、使用以及燃气设施建设的安全管理", "明确相关部门安全管理职责分工", ["加强对相关部门履行燃气管理职责的监督管理"]⟩
theorem rule_bffdb70d1a41_39 (x : Record) :
    review check_bffdb70d1a41_39 x = .missing ↔ gap check_bffdb70d1a41_39 x :=
  missing_iff check_bffdb70d1a41_39 x
example : tests check_bffdb70d1a41_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
