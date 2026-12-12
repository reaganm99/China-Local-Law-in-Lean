import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十条（节选）　市、区（市）人民政府应当制定和完善创业扶持政策，优化创业环境，支持创办各类中小企业。
并列三项任务
-/
def check_a7b60cb15b17_10 : Rule := ⟨"市、区（市）人民政府", "制定和完善创业扶持政策", "优化创业环境", ["支持创办各类中小企业"]⟩
theorem rule_a7b60cb15b17_10 (x : Record) :
    review check_a7b60cb15b17_10 x = .missing ↔ gap check_a7b60cb15b17_10 x :=
  missing_iff check_a7b60cb15b17_10 x
example : tests check_a7b60cb15b17_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十七条（节选）　市、区（市）人民政府及其有关部门应当建立健全中小企业梯度培育体系，制定分层分类的扶持政策，引导中小企业专业化、精细化、特色化、新颖化发展。
并列三项任务
-/
def check_a7b60cb15b17_17 : Rule := ⟨"市、区（市）人民政府及其有关部门", "建立健全中小企业梯度培育体系", "制定分层分类的扶持政策", ["引导中小企业专业化、精细化、特色化、新颖化发展"]⟩
theorem rule_a7b60cb15b17_17 (x : Record) :
    review check_a7b60cb15b17_17 x = .missing ↔ gap check_a7b60cb15b17_17 x :=
  missing_iff check_a7b60cb15b17_17 x
example : tests check_a7b60cb15b17_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十八条（节选）　市、区（市）人民政府及其有关部门应当制定和完善中小企业产业集群发展的政策措施，提升中小企业产业集群化发展水平。
并列两项任务
-/
def check_a7b60cb15b17_18 : Rule := ⟨"市、区（市）人民政府及其有关部门", "制定和完善中小企业产业集群发展的政策措施", "提升中小企业产业集群化发展水平", []⟩
theorem rule_a7b60cb15b17_18 (x : Record) :
    review check_a7b60cb15b17_18 x = .missing ↔ gap check_a7b60cb15b17_18 x :=
  missing_iff check_a7b60cb15b17_18 x
example : tests check_a7b60cb15b17_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十条（节选）　市、区（市）人民政府应当建立健全政府性融资担保体系，完善资本金补充、风险补偿和业务奖补机制，引导政府性融资担保机构、再担保机构加大对小型微型企业融资增信的支持力度。
并列三项任务
-/
def check_a7b60cb15b17_30 : Rule := ⟨"市、区（市）人民政府", "建立健全政府性融资担保体系", "完善资本金补充、风险补偿和业务奖补机制", ["引导政府性融资担保机构、再担保机构加大对小型微型企业融资增信的支持力度"]⟩
theorem rule_a7b60cb15b17_30 (x : Record) :
    review check_a7b60cb15b17_30 x = .missing ↔ gap check_a7b60cb15b17_30 x :=
  missing_iff check_a7b60cb15b17_30 x
example : tests check_a7b60cb15b17_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十四条（节选）　市、区（市）人民政府及其有关部门应当加强中小企业上市资源培育工作，鼓励和引导证券、会计、法律等专业服务机构为中小企业直接融资提供服务。
并列两项任务
-/
def check_a7b60cb15b17_34 : Rule := ⟨"市、区（市）人民政府及其有关部门", "加强中小企业上市资源培育工作", "鼓励和引导证券、会计、法律等专业服务机构为中小企业直接融资提供服务", []⟩
theorem rule_a7b60cb15b17_34 (x : Record) :
    review check_a7b60cb15b17_34 x = .missing ↔ gap check_a7b60cb15b17_34 x :=
  missing_iff check_a7b60cb15b17_34 x
example : tests check_a7b60cb15b17_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十五条（节选）　市发展改革、地方金融监管、大数据、中小企业发展等部门应当完善融资服务平台建设，优化融资对接、信息共享等功能，提高融资服务效率。
并列三项任务
-/
def check_a7b60cb15b17_35 : Rule := ⟨"市发展改革、地方金融监管、大数据、中小企业发展等部门", "完善融资服务平台建设", "优化融资对接、信息共享等功能", ["提高融资服务效率"]⟩
theorem rule_a7b60cb15b17_35 (x : Record) :
    review check_a7b60cb15b17_35 x = .missing ↔ gap check_a7b60cb15b17_35 x :=
  missing_iff check_a7b60cb15b17_35 x
example : tests check_a7b60cb15b17_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十三条（节选）　市、区（市）人民政府及其有关部门应当完善政策措施，支持各类服务机构为中小企业提供信息咨询、投资融资、创业培训与辅导、技术、法律、检验检测、人力资源、管理咨询、市场开拓等服务。
并列两项任务
-/
def check_a7b60cb15b17_43 : Rule := ⟨"市、区（市）人民政府及其有关部门", "完善政策措施", "支持各类服务机构为中小企业提供信息咨询、投资融资、创业培训与辅导、技术、法律、检验检测、人力资源、管理咨询、市场开拓等服务", []⟩
theorem rule_a7b60cb15b17_43 (x : Record) :
    review check_a7b60cb15b17_43 x = .missing ↔ gap check_a7b60cb15b17_43 x :=
  missing_iff check_a7b60cb15b17_43 x
example : tests check_a7b60cb15b17_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十五条（节选）　市、区（市）人民政府及其有关部门应当建立便利、畅通的渠道，受理有关中小企业的咨询、投诉和举报。
并列两项任务
-/
def check_a7b60cb15b17_45 : Rule := ⟨"市、区（市）人民政府及其有关部门", "建立便利、畅通的渠道", "受理有关中小企业的咨询、投诉和举报", []⟩
theorem rule_a7b60cb15b17_45 (x : Record) :
    review check_a7b60cb15b17_45 x = .missing ↔ gap check_a7b60cb15b17_45 x :=
  missing_iff check_a7b60cb15b17_45 x
example : tests check_a7b60cb15b17_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第十八条（节选）　市、区（市）人民政府应当健全公共就业服务体系，建设统一开放、竞争有序的人力资源市场，促进产业工人供给与市场需求有效配置。
并列三项任务
-/
def check_e801fdbc44eb_18 : Rule := ⟨"市、区（市）人民政府", "健全公共就业服务体系", "建设统一开放、竞争有序的人力资源市场", ["促进产业工人供给与市场需求有效配置"]⟩
theorem rule_e801fdbc44eb_18 (x : Record) :
    review check_e801fdbc44eb_18 x = .missing ↔ gap check_e801fdbc44eb_18 x :=
  missing_iff check_e801fdbc44eb_18 x
example : tests check_e801fdbc44eb_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十条（节选）　人力资源和社会保障部门应当建立职业技能人才评价服务指导和质量监督工作体系，加强对技能人才评价工作的统筹指导和监督。
并列两项任务
-/
def check_e801fdbc44eb_20 : Rule := ⟨"人力资源和社会保障部门", "建立职业技能人才评价服务指导和质量监督工作体系", "加强对技能人才评价工作的统筹指导和监督", []⟩
theorem rule_e801fdbc44eb_20 (x : Record) :
    review check_e801fdbc44eb_20 x = .missing ↔ gap check_e801fdbc44eb_20 x :=
  missing_iff check_e801fdbc44eb_20 x
example : tests check_e801fdbc44eb_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十二条（节选）　市、区（市）人民政府有关部门应当健全完善企业技能人才自主评价制度，鼓励职业技能等级在企业间互通互认。
并列两项任务
-/
def check_e801fdbc44eb_22 : Rule := ⟨"市、区（市）人民政府有关部门", "健全完善企业技能人才自主评价制度", "鼓励职业技能等级在企业间互通互认", []⟩
theorem rule_e801fdbc44eb_22 (x : Record) :
    review check_e801fdbc44eb_22 x = .missing ↔ gap check_e801fdbc44eb_22 x :=
  missing_iff check_e801fdbc44eb_22 x
example : tests check_e801fdbc44eb_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十六条（节选）　市、区（市）人民政府应当统筹就业创业专项资金、人才资金等财政资金，支持产业工人队伍建设。
并列两项任务
-/
def check_e801fdbc44eb_26 : Rule := ⟨"市、区（市）人民政府", "统筹就业创业专项资金、人才资金等财政资金", "支持产业工人队伍建设", []⟩
theorem rule_e801fdbc44eb_26 (x : Record) :
    review check_e801fdbc44eb_26 x = .missing ↔ gap check_e801fdbc44eb_26 x :=
  missing_iff check_e801fdbc44eb_26 x
example : tests check_e801fdbc44eb_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十九条（节选）　市、区（市）人民政府应当建立劳动争议纠纷多元化解机制，推动劳动争议调解与仲裁、诉讼相衔接。
并列两项任务
-/
def check_e801fdbc44eb_39 : Rule := ⟨"市、区（市）人民政府", "建立劳动争议纠纷多元化解机制", "推动劳动争议调解与仲裁、诉讼相衔接", []⟩
theorem rule_e801fdbc44eb_39 (x : Record) :
    review check_e801fdbc44eb_39 x = .missing ↔ gap check_e801fdbc44eb_39 x :=
  missing_iff check_e801fdbc44eb_39 x
example : tests check_e801fdbc44eb_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第四十一条（节选）　市、区（市）人民政府应当建立产业工人队伍建设工作监督检查和信息反馈机制，督促各相关部门按照职责分工，定期组织开展相关监督检查。
并列三项任务
-/
def check_e801fdbc44eb_41 : Rule := ⟨"市、区（市）人民政府", "建立产业工人队伍建设工作监督检查和信息反馈机制", "督促各相关部门按照职责分工", ["定期组织开展相关监督检查"]⟩
theorem rule_e801fdbc44eb_41 (x : Record) :
    review check_e801fdbc44eb_41 x = .missing ↔ gap check_e801fdbc44eb_41 x :=
  missing_iff check_e801fdbc44eb_41 x
example : tests check_e801fdbc44eb_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第五条（节选）　价格主管部门应当建立健全价格监测机构，配备价格监测工作人员，加强价格监测网络建设，完善价格监测工作制度。
并列四项任务
-/
def check_daec50664faf_5 : Rule := ⟨"价格主管部门", "建立健全价格监测机构", "配备价格监测工作人员", ["加强价格监测网络建设", "完善价格监测工作制度"]⟩
theorem rule_daec50664faf_5 (x : Record) :
    review check_daec50664faf_5 x = .missing ↔ gap check_daec50664faf_5 x :=
  missing_iff check_daec50664faf_5 x
example : tests check_daec50664faf_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第十三条（节选）　市、区（市）人民政府应当组织建立知识产权侵权预警、维权援助和快速协同保护机制，完善行政机关之间、行政机关与司法机关之间的案件移送和线索通报制度。
并列两项任务
-/
def check_b9ee649dd88f_13 : Rule := ⟨"市、区（市）人民政府", "组织建立知识产权侵权预警、维权援助和快速协同保护机制", "完善行政机关之间、行政机关与司法机关之间的案件移送和线索通报制度", []⟩
theorem rule_b9ee649dd88f_13 (x : Record) :
    review check_b9ee649dd88f_13 x = .missing ↔ gap check_b9ee649dd88f_13 x :=
  missing_iff check_b9ee649dd88f_13 x
example : tests check_b9ee649dd88f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第十六条（节选）　市、区（市）人民政府应当制定政策措施，鼓励企业发起成立行业协会商会，鼓励各类行业协会商会发展。
并列三项任务
-/
def check_b9ee649dd88f_16 : Rule := ⟨"市、区（市）人民政府", "制定政策措施", "鼓励企业发起成立行业协会商会", ["鼓励各类行业协会商会发展"]⟩
theorem rule_b9ee649dd88f_16 (x : Record) :
    review check_b9ee649dd88f_16 x = .missing ↔ gap check_b9ee649dd88f_16 x :=
  missing_iff check_b9ee649dd88f_16 x
example : tests check_b9ee649dd88f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第四十七条（节选）　行政机关、司法机关、调解组织、仲裁机构应当加强协调配合，完善调解、仲裁与诉讼相衔接的商事纠纷多元化解机制。
并列两项任务
-/
def check_b9ee649dd88f_47 : Rule := ⟨"行政机关、司法机关、调解组织、仲裁机构", "加强协调配合", "完善调解、仲裁与诉讼相衔接的商事纠纷多元化解机制", []⟩
theorem rule_b9ee649dd88f_47 (x : Record) :
    review check_b9ee649dd88f_47 x = .missing ↔ gap check_b9ee649dd88f_47 x :=
  missing_iff check_b9ee649dd88f_47 x
example : tests check_b9ee649dd88f_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第四十八条（节选）　人民代表大会常务委员会应当采取听取和审议专项工作报告、执法检查、专题询问、质询、特定问题调查、备案审查等方式，加强对优化营商环境工作的监督。
并列两项任务
-/
def check_b9ee649dd88f_48 : Rule := ⟨"人民代表大会常务委员会", "采取听取和审议专项工作报告、执法检查、专题询问、质询、特定问题调查、备案审查等方式", "加强对优化营商环境工作的监督", []⟩
theorem rule_b9ee649dd88f_48 (x : Record) :
    review check_b9ee649dd88f_48 x = .missing ↔ gap check_b9ee649dd88f_48 x :=
  missing_iff check_b9ee649dd88f_48 x
example : tests check_b9ee649dd88f_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第五条（节选）　市、区（市）人民政府应当建立全民健身工作协调机制，协调处理全民健身工作中的重大事项，统筹推动全民健身事业发展。
并列三项任务
-/
def check_ee8c890a4a03_5 : Rule := ⟨"市、区（市）人民政府", "建立全民健身工作协调机制", "协调处理全民健身工作中的重大事项", ["统筹推动全民健身事业发展"]⟩
theorem rule_ee8c890a4a03_5 (x : Record) :
    review check_ee8c890a4a03_5 x = .missing ↔ gap check_ee8c890a4a03_5 x :=
  missing_iff check_ee8c890a4a03_5 x
example : tests check_ee8c890a4a03_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四十一条（节选）　体育、民政部门应当鼓励和支持体育组织发展，规范体育组织管理，提升体育组织的公共服务能力。
并列三项任务
-/
def check_ee8c890a4a03_41 : Rule := ⟨"体育、民政部门", "鼓励和支持体育组织发展", "规范体育组织管理", ["提升体育组织的公共服务能力"]⟩
theorem rule_ee8c890a4a03_41 (x : Record) :
    review check_ee8c890a4a03_41 x = .missing ↔ gap check_ee8c890a4a03_41 x :=
  missing_iff check_ee8c890a4a03_41 x
example : tests check_ee8c890a4a03_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第四条（节选）　居民委员会、业主委员会和物业服务企业应当协助管理部门开展宣传工作，引导、督促养犬人遵守文明养犬的行为规范。
并列两项任务
-/
def check_6c7afb5ef876_4 : Rule := ⟨"居民委员会、业主委员会和物业服务企业", "协助管理部门开展宣传工作", "引导、督促养犬人遵守文明养犬的行为规范", []⟩
theorem rule_6c7afb5ef876_4 (x : Record) :
    review check_6c7afb5ef876_4 x = .missing ↔ gap check_6c7afb5ef876_4 x :=
  missing_iff check_6c7afb5ef876_4 x
example : tests check_6c7afb5ef876_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第四条（节选）　市、区（市）人民政府应当加强对品牌建设工作的领导，建立健全质量和品牌建设工作协调机制，整合优化品牌建设资源，协调解决品牌建设工作中的重大问题。
并列四项任务
-/
def check_c76aa3e69189_4 : Rule := ⟨"市、区（市）人民政府", "加强对品牌建设工作的领导", "建立健全质量和品牌建设工作协调机制", ["整合优化品牌建设资源", "协调解决品牌建设工作中的重大问题"]⟩
theorem rule_c76aa3e69189_4 (x : Record) :
    review check_c76aa3e69189_4 x = .missing ↔ gap check_c76aa3e69189_4 x :=
  missing_iff check_c76aa3e69189_4 x
example : tests check_c76aa3e69189_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第九条（节选）　市、区（市）人民政府及其农业农村等部门应当建立健全农产品质量安全服务体系，引导、推广农产品标准化生产，推动绿色食品、有机农产品认证和地理标志农产品保护，培育品质优良、特色突出、竞争力强的知名农产品品牌和农业品牌。
并列四项任务
-/
def check_c76aa3e69189_9 : Rule := ⟨"市、区（市）人民政府及其农业农村等部门", "建立健全农产品质量安全服务体系", "引导、推广农产品标准化生产", ["推动绿色食品、有机农产品认证和地理标志农产品保护", "培育品质优良、特色突出、竞争力强的知名农产品品牌和农业品牌"]⟩
theorem rule_c76aa3e69189_9 (x : Record) :
    review check_c76aa3e69189_9 x = .missing ↔ gap check_c76aa3e69189_9 x :=
  missing_iff check_c76aa3e69189_9 x
example : tests check_c76aa3e69189_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第十一条（节选）　市、区（市）人民政府及其住房城乡建设部门应当采取措施，推动提升建设工程标准化、工业化、信息化和精细化水平，培育安全、优质的建筑业品牌。
并列三项任务
-/
def check_c76aa3e69189_11 : Rule := ⟨"市、区（市）人民政府及其住房城乡建设部门", "采取措施", "推动提升建设工程标准化、工业化、信息化和精细化水平", ["培育安全、优质的建筑业品牌"]⟩
theorem rule_c76aa3e69189_11 (x : Record) :
    review check_c76aa3e69189_11 x = .missing ↔ gap check_c76aa3e69189_11 x :=
  missing_iff check_c76aa3e69189_11 x
example : tests check_c76aa3e69189_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第十二条（节选）　市、区（市）人民政府及其发展改革等部门应当推动提升生产性服务业专业化水平，提高生活性服务业品质，推进服务业标准化建设，培育知名服务品牌。
并列四项任务
-/
def check_c76aa3e69189_12 : Rule := ⟨"市、区（市）人民政府及其发展改革等部门", "推动提升生产性服务业专业化水平", "提高生活性服务业品质", ["推进服务业标准化建设", "培育知名服务品牌"]⟩
theorem rule_c76aa3e69189_12 (x : Record) :
    review check_c76aa3e69189_12 x = .missing ↔ gap check_c76aa3e69189_12 x :=
  missing_iff check_c76aa3e69189_12 x
example : tests check_c76aa3e69189_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第十三条（节选）　市、区（市）人民政府及其文化和旅游等部门应当推动旅游业态创新，支持开发海上旅游项目，推进历史城区整体性保护与活化利用，推动文化和旅游深度融合，培育文化特色鲜明的旅游休闲街区品牌和新场景品牌。
并列五项任务
-/
def check_c76aa3e69189_13 : Rule := ⟨"市、区（市）人民政府及其文化和旅游等部门", "推动旅游业态创新", "支持开发海上旅游项目", ["推进历史城区整体性保护与活化利用", "推动文化和旅游深度融合", "培育文化特色鲜明的旅游休闲街区品牌和新场景品牌"]⟩
theorem rule_c76aa3e69189_13 (x : Record) :
    review check_c76aa3e69189_13 x = .missing ↔ gap check_c76aa3e69189_13 x :=
  missing_iff check_c76aa3e69189_13 x
example : tests check_c76aa3e69189_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第十七条（节选）　市、区（市）人民政府及其市场监督管理等部门应当加强地理标志运用、保护和管理，推动地理标志与特色产业发展、生态文明建设、历史文化传承、乡村振兴等有机融合。
并列两项任务
-/
def check_c76aa3e69189_17 : Rule := ⟨"市、区（市）人民政府及其市场监督管理等部门", "加强地理标志运用、保护和管理", "推动地理标志与特色产业发展、生态文明建设、历史文化传承、乡村振兴等有机融合", []⟩
theorem rule_c76aa3e69189_17 (x : Record) :
    review check_c76aa3e69189_17 x = .missing ↔ gap check_c76aa3e69189_17 x :=
  missing_iff check_c76aa3e69189_17 x
example : tests check_c76aa3e69189_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十四条（节选）　市、区（市）人民政府及其市场监督管理等部门应当采取措施，引导、支持经营主体开展商标、专利海外布局，提高品牌国际化运营能力。
并列三项任务
-/
def check_c76aa3e69189_24 : Rule := ⟨"市、区（市）人民政府及其市场监督管理等部门", "采取措施", "引导、支持经营主体开展商标、专利海外布局", ["提高品牌国际化运营能力"]⟩
theorem rule_c76aa3e69189_24 (x : Record) :
    review check_c76aa3e69189_24 x = .missing ↔ gap check_c76aa3e69189_24 x :=
  missing_iff check_c76aa3e69189_24 x
example : tests check_c76aa3e69189_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十五条（节选）　市、区（市）人民政府应当统筹用好相关资金，提高资金使用效益，发挥资金激励、保障作用，鼓励和引导社会资本参与品牌建设。
并列四项任务
-/
def check_c76aa3e69189_25 : Rule := ⟨"市、区（市）人民政府", "统筹用好相关资金", "提高资金使用效益", ["发挥资金激励、保障作用", "鼓励和引导社会资本参与品牌建设"]⟩
theorem rule_c76aa3e69189_25 (x : Record) :
    review check_c76aa3e69189_25 x = .missing ↔ gap check_c76aa3e69189_25 x :=
  missing_iff check_c76aa3e69189_25 x
example : tests check_c76aa3e69189_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第三十条（节选）　市、区（市）人民政府及其有关部门应当建设品牌数字化管理平台，推动质量、品牌等数据资源的开放、共享和利用。
并列两项任务
-/
def check_c76aa3e69189_30 : Rule := ⟨"市、区（市）人民政府及其有关部门", "建设品牌数字化管理平台", "推动质量、品牌等数据资源的开放、共享和利用", []⟩
theorem rule_c76aa3e69189_30 (x : Record) :
    review check_c76aa3e69189_30 x = .missing ↔ gap check_c76aa3e69189_30 x :=
  missing_iff check_c76aa3e69189_30 x
example : tests check_c76aa3e69189_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第三十一条（节选）　市、区（市）人民政府及其市场监督管理等部门应当加强品牌标准体系建设，鼓励品牌建设标准研究和标准化活动国际合作。
并列两项任务
-/
def check_c76aa3e69189_31 : Rule := ⟨"市、区（市）人民政府及其市场监督管理等部门", "加强品牌标准体系建设", "鼓励品牌建设标准研究和标准化活动国际合作", []⟩
theorem rule_c76aa3e69189_31 (x : Record) :
    review check_c76aa3e69189_31 x = .missing ↔ gap check_c76aa3e69189_31 x :=
  missing_iff check_c76aa3e69189_31 x
example : tests check_c76aa3e69189_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第三十三条（节选）　市、区（市）人民政府及其有关部门应当加强品牌信用体系建设，建立品牌信用信息收集和公开公示等制度，健全对经营主体的品牌信用激励和分类管理。
并列三项任务
-/
def check_c76aa3e69189_33 : Rule := ⟨"市、区（市）人民政府及其有关部门", "加强品牌信用体系建设", "建立品牌信用信息收集和公开公示等制度", ["健全对经营主体的品牌信用激励和分类管理"]⟩
theorem rule_c76aa3e69189_33 (x : Record) :
    review check_c76aa3e69189_33 x = .missing ↔ gap check_c76aa3e69189_33 x :=
  missing_iff check_c76aa3e69189_33 x
example : tests check_c76aa3e69189_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第三十七条（节选）　市、区（市）人民政府应当组织市场监督管理、农业农村、文化和旅游等部门建立联合执法机制，推进品牌保护的快速响应和协同协作，健全品牌违法线索通报、案件移送、执法联动、检验鉴定结果互认等制度。
并列三项任务
-/
def check_c76aa3e69189_37 : Rule := ⟨"市、区（市）人民政府", "组织市场监督管理、农业农村、文化和旅游等部门建立联合执法机制", "推进品牌保护的快速响应和协同协作", ["健全品牌违法线索通报、案件移送、执法联动、检验鉴定结果互认等制度"]⟩
theorem rule_c76aa3e69189_37 (x : Record) :
    review check_c76aa3e69189_37 x = .missing ↔ gap check_c76aa3e69189_37 x :=
  missing_iff check_c76aa3e69189_37 x
example : tests check_c76aa3e69189_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十四条（节选）　市、区（市）人民政府应当统筹协调，保障农产品批发市场、集贸市场、物流中心等基础性商品流通市场的配置和建设。
并列两项任务
-/
def check_6334d38d8d0a_14 : Rule := ⟨"市、区（市）人民政府", "统筹协调", "保障农产品批发市场、集贸市场、物流中心等基础性商品流通市场的配置和建设", []⟩
theorem rule_6334d38d8d0a_14 (x : Record) :
    review check_6334d38d8d0a_14 x = .missing ↔ gap check_6334d38d8d0a_14 x :=
  missing_iff check_6334d38d8d0a_14 x
example : tests check_6334d38d8d0a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十三条（节选）　市、区（市）人民政府应当加强城市共同配送体系建设，推进商品配送信息化、标准化、集约化发展。
并列两项任务
-/
def check_6334d38d8d0a_23 : Rule := ⟨"市、区（市）人民政府", "加强城市共同配送体系建设", "推进商品配送信息化、标准化、集约化发展", []⟩
theorem rule_6334d38d8d0a_23 (x : Record) :
    review check_6334d38d8d0a_23 x = .missing ↔ gap check_6334d38d8d0a_23 x :=
  missing_iff check_6334d38d8d0a_23 x
example : tests check_6334d38d8d0a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第五条（节选）　市、区（市）人民政府应当加强对地下空间开发利用管理工作的领导，建立综合协调机制，协调解决地下空间开发利用中的重大事项。
并列三项任务
-/
def check_6ec6308781b3_5 : Rule := ⟨"市、区（市）人民政府", "加强对地下空间开发利用管理工作的领导", "建立综合协调机制", ["协调解决地下空间开发利用中的重大事项"]⟩
theorem rule_6ec6308781b3_5 (x : Record) :
    review check_6ec6308781b3_5 x = .missing ↔ gap check_6ec6308781b3_5 x :=
  missing_iff check_6ec6308781b3_5 x
example : tests check_6ec6308781b3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第四条（节选）　市、区（市）人民政府应当加强对地下管线管理工作的领导，建立综合协调机制，协调解决地下管线规划、建设和管理工作中的重大事项。
并列三项任务
-/
def check_73108cbece54_4 : Rule := ⟨"市、区（市）人民政府", "加强对地下管线管理工作的领导", "建立综合协调机制", ["协调解决地下管线规划、建设和管理工作中的重大事项"]⟩
theorem rule_73108cbece54_4 (x : Record) :
    review check_73108cbece54_4 x = .missing ↔ gap check_73108cbece54_4 x :=
  missing_iff check_73108cbece54_4 x
example : tests check_73108cbece54_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二十六条（节选）　市、区（市）人民政府应当加强地下管线安全监督管理，组织有关部门和单位编制地下管线安全应急综合预案。
并列两项任务
-/
def check_73108cbece54_26 : Rule := ⟨"市、区（市）人民政府", "加强地下管线安全监督管理", "组织有关部门和单位编制地下管线安全应急综合预案", []⟩
theorem rule_73108cbece54_26 (x : Record) :
    review check_73108cbece54_26 x = .missing ↔ gap check_73108cbece54_26 x :=
  missing_iff check_73108cbece54_26 x
example : tests check_73108cbece54_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第三十六条（节选）　市、区（市）人民政府应当加强对城市管理综合行政执法工作的监督，督促综合行政执法部门和有关行政管理部门依法履行职责。
并列两项任务
-/
def check_606dcbaa7d03_36 : Rule := ⟨"市、区（市）人民政府", "加强对城市管理综合行政执法工作的监督", "督促综合行政执法部门和有关行政管理部门依法履行职责", []⟩
theorem rule_606dcbaa7d03_36 (x : Record) :
    review check_606dcbaa7d03_36 x = .missing ↔ gap check_606dcbaa7d03_36 x :=
  missing_iff check_606dcbaa7d03_36 x
example : tests check_606dcbaa7d03_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第六条（节选）　城市园林绿化行政主管部门应当加强城市绿化科学研究，推广绿化建设、养护先进技术以及微喷、滴灌、渗灌等节水技术，组织培育、应用本市适宜植物种类。
并列三项任务
-/
def check_12abdb80a507_6 : Rule := ⟨"城市园林绿化行政主管部门", "加强城市绿化科学研究", "推广绿化建设、养护先进技术以及微喷、滴灌、渗灌等节水技术", ["组织培育、应用本市适宜植物种类"]⟩
theorem rule_12abdb80a507_6 (x : Record) :
    review check_12abdb80a507_6 x = .missing ↔ gap check_12abdb80a507_6 x :=
  missing_iff check_12abdb80a507_6 x
example : tests check_12abdb80a507_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第六条（节选）　市、区（市）人民政府应当鼓励、支持排水科学技术研究，推广应用先进适用的技术、工艺、设备和材料，促进污水的再生利用和污泥、雨水的资源化利用。
并列三项任务
-/
def check_4b3429cc2146_6 : Rule := ⟨"市、区（市）人民政府", "鼓励、支持排水科学技术研究", "推广应用先进适用的技术、工艺、设备和材料", ["促进污水的再生利用和污泥、雨水的资源化利用"]⟩
theorem rule_4b3429cc2146_6 (x : Record) :
    review check_4b3429cc2146_6 x = .missing ↔ gap check_4b3429cc2146_6 x :=
  missing_iff check_4b3429cc2146_6 x
example : tests check_4b3429cc2146_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第十条（节选）　市、区（市）人民政府应当采取措施，加强城镇排涝设施建设，增加易涝区域排水设施，完善区域排水系统，提高内涝防治能力。
并列五项任务
-/
def check_4b3429cc2146_10 : Rule := ⟨"市、区（市）人民政府", "采取措施", "加强城镇排涝设施建设", ["增加易涝区域排水设施", "完善区域排水系统", "提高内涝防治能力"]⟩
theorem rule_4b3429cc2146_10 (x : Record) :
    review check_4b3429cc2146_10 x = .missing ↔ gap check_4b3429cc2146_10 x :=
  missing_iff check_4b3429cc2146_10 x
example : tests check_4b3429cc2146_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第九条（节选）　各级人民政府应当鼓励和支持大气污染防治的科学技术研究，推广先进适用的大气污染防治技术；
并列两项任务
-/
def check_1f8d1c09cb9c_9 : Rule := ⟨"各级人民政府", "鼓励和支持大气污染防治的科学技术研究", "推广先进适用的大气污染防治技术", []⟩
theorem rule_1f8d1c09cb9c_9 (x : Record) :
    review check_1f8d1c09cb9c_9 x = .missing ↔ gap check_1f8d1c09cb9c_9 x :=
  missing_iff check_1f8d1c09cb9c_9 x
example : tests check_1f8d1c09cb9c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第三条（节选）　市、区（市）人民政府应当加强对学前教育工作的领导，统筹协调学前教育发展的重大事项，保障学前教育事业的发展。
并列三项任务
-/
def check_a2ace94286c2_3 : Rule := ⟨"市、区（市）人民政府", "加强对学前教育工作的领导", "统筹协调学前教育发展的重大事项", ["保障学前教育事业的发展"]⟩
theorem rule_a2ace94286c2_3 (x : Record) :
    review check_a2ace94286c2_3 x = .missing ↔ gap check_a2ace94286c2_3 x :=
  missing_iff check_a2ace94286c2_3 x
example : tests check_a2ace94286c2_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第三十五条（节选）　市、区（市）教育行政部门应当加强对早期教育指导机构的管理，建立早期教育指导机构管理人员、专任教师培训和考核制度。
并列两项任务
-/
def check_a2ace94286c2_35 : Rule := ⟨"市、区（市）教育行政部门", "加强对早期教育指导机构的管理", "建立早期教育指导机构管理人员、专任教师培训和考核制度", []⟩
theorem rule_a2ace94286c2_35 (x : Record) :
    review check_a2ace94286c2_35 x = .missing ↔ gap check_a2ace94286c2_35 x :=
  missing_iff check_a2ace94286c2_35 x
example : tests check_a2ace94286c2_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第三十九条（节选）　市、区（市）人民政府应当组织有关部门依法编制安全生产权责清单并向社会公布，实行动态管理。
并列两项任务
-/
def check_95956739203e_39 : Rule := ⟨"市、区（市）人民政府", "组织有关部门依法编制安全生产权责清单并向社会公布", "实行动态管理", []⟩
theorem rule_95956739203e_39 (x : Record) :
    review check_95956739203e_39 x = .missing ↔ gap check_95956739203e_39 x :=
  missing_iff check_95956739203e_39 x
example : tests check_95956739203e_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第二十四条（节选）　教育、劳动和社会保障、人事等行政部门应当建立完善人事代理等制度，促进教师的合理流动。
并列两项任务
-/
def check_05729b110018_24 : Rule := ⟨"教育、劳动和社会保障、人事等行政部门", "建立完善人事代理等制度", "促进教师的合理流动", []⟩
theorem rule_05729b110018_24 (x : Record) :
    review check_05729b110018_24 x = .missing ↔ gap check_05729b110018_24 x :=
  missing_iff check_05729b110018_24 x
example : tests check_05729b110018_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第二十五条（节选）　民办学校应当加强教师队伍建设，建立教师培训制度，鼓励和支持教师参加科学研究、技术创新、学术交流和社会实践。
并列三项任务
-/
def check_05729b110018_25 : Rule := ⟨"民办学校", "加强教师队伍建设", "建立教师培训制度", ["鼓励和支持教师参加科学研究、技术创新、学术交流和社会实践"]⟩
theorem rule_05729b110018_25 (x : Record) :
    review check_05729b110018_25 x = .missing ↔ gap check_05729b110018_25 x :=
  missing_iff check_05729b110018_25 x
example : tests check_05729b110018_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第八条（节选）　卫生健康行政部门应当开展献血宣传，普及献血、临床合理用血等科学知识，并指导、协调有关单位和部门开展献血宣传。
并列三项任务
-/
def check_64e46ae96f62_8 : Rule := ⟨"卫生健康行政部门", "开展献血宣传", "普及献血、临床合理用血等科学知识", ["并指导、协调有关单位和部门开展献血宣传"]⟩
theorem rule_64e46ae96f62_8 (x : Record) :
    review check_64e46ae96f62_8 x = .missing ↔ gap check_64e46ae96f62_8 x :=
  missing_iff check_64e46ae96f62_8 x
example : tests check_64e46ae96f62_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第五条（节选）　市、区（市）人民政府应当组织有关部门和社会力量发展社区服务，开展适应老年人需要的居家养老、医疗保健、体育健身、文化教育、家政、法律等服务活动。
并列两项任务
-/
def check_18ac2ae92b39_5 : Rule := ⟨"市、区（市）人民政府", "组织有关部门和社会力量发展社区服务", "开展适应老年人需要的居家养老、医疗保健、体育健身、文化教育、家政、法律等服务活动", []⟩
theorem rule_18ac2ae92b39_5 (x : Record) :
    review check_18ac2ae92b39_5 x = .missing ↔ gap check_18ac2ae92b39_5 x :=
  missing_iff check_18ac2ae92b39_5 x
example : tests check_18ac2ae92b39_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第七条（节选）　政府及有关部门应当采取措施，鼓励、推广使用新能源和清洁能源车辆从事出租汽车经营。
并列两项任务
-/
def check_ad6801cd932a_7 : Rule := ⟨"政府及有关部门", "采取措施", "鼓励、推广使用新能源和清洁能源车辆从事出租汽车经营", []⟩
theorem rule_ad6801cd932a_7 (x : Record) :
    review check_ad6801cd932a_7 x = .missing ↔ gap check_ad6801cd932a_7 x :=
  missing_iff check_ad6801cd932a_7 x
example : tests check_ad6801cd932a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第十五条（节选）　市、区（市）人民政府应当制定政策、宣传推广，鼓励使用建筑废弃物再生产品，提高建筑废弃物再生产品在建设工程项目中的使用比例。
并列三项任务
-/
def check_47a0a6bebe7d_15 : Rule := ⟨"市、区（市）人民政府", "制定政策、宣传推广", "鼓励使用建筑废弃物再生产品", ["提高建筑废弃物再生产品在建设工程项目中的使用比例"]⟩
theorem rule_47a0a6bebe7d_15 (x : Record) :
    review check_47a0a6bebe7d_15 x = .missing ↔ gap check_47a0a6bebe7d_15 x :=
  missing_iff check_47a0a6bebe7d_15 x
example : tests check_47a0a6bebe7d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第五条（节选）　市、区（市）人民政府应当建立教育督导工作协调机制，统筹、指导本行政区域内的教育督导工作，协调解决教育督导工作中的重大问题。
并列三项任务
-/
def check_b1ab4f580d0f_5 : Rule := ⟨"市、区（市）人民政府", "建立教育督导工作协调机制", "统筹、指导本行政区域内的教育督导工作", ["协调解决教育督导工作中的重大问题"]⟩
theorem rule_b1ab4f580d0f_5 (x : Record) :
    review check_b1ab4f580d0f_5 x = .missing ↔ gap check_b1ab4f580d0f_5 x :=
  missing_iff check_b1ab4f580d0f_5 x
example : tests check_b1ab4f580d0f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十八条（节选）　城市管理、城乡建设、环境保护、水利等部门应当及时制止城乡建设和管理中的不文明行为，依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体空气等违法行为。
并列两项任务
-/
def check_4d9f38e8a458_28 : Rule := ⟨"城市管理、城乡建设、环境保护、水利等部门", "及时制止城乡建设和管理中的不文明行为", "依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体空气等违法行为", []⟩
theorem rule_4d9f38e8a458_28 (x : Record) :
    review check_4d9f38e8a458_28 x = .missing ↔ gap check_4d9f38e8a458_28 x :=
  missing_iff check_4d9f38e8a458_28 x
example : tests check_4d9f38e8a458_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十九条（节选）　公安交通管理、交通运输管理等部门应当加强道路视频监控系统建设，及时制止交通出行不文明行为，查处违法行为。
并列三项任务
-/
def check_4d9f38e8a458_29 : Rule := ⟨"公安交通管理、交通运输管理等部门", "加强道路视频监控系统建设", "及时制止交通出行不文明行为", ["查处违法行为"]⟩
theorem rule_4d9f38e8a458_29 (x : Record) :
    review check_4d9f38e8a458_29 x = .missing ↔ gap check_4d9f38e8a458_29 x :=
  missing_iff check_4d9f38e8a458_29 x
example : tests check_4d9f38e8a458_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三十一条（节选）　工商行政管理、食品药品监管、质量监督、物价、商务、旅游等部门应当加强工作协调配合，及时处理投诉、举报，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。
并列四项任务
-/
def check_4d9f38e8a458_31 : Rule := ⟨"工商行政管理、食品药品监管、质量监督、物价、商务、旅游等部门", "加强工作协调配合", "及时处理投诉、举报", ["制止不文明经营行为", "依法查处欺诈消费者等违法经营行为"]⟩
theorem rule_4d9f38e8a458_31 (x : Record) :
    review check_4d9f38e8a458_31 x = .missing ↔ gap check_4d9f38e8a458_31 x :=
  missing_iff check_4d9f38e8a458_31 x
example : tests check_4d9f38e8a458_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三十二条（节选）　公安机关应当依法查处违反社会治安管理和网络安全违法犯罪行为，配合有关部门依法制止扰乱公共秩序的行为。
并列两项任务
-/
def check_4d9f38e8a458_32 : Rule := ⟨"公安机关", "依法查处违反社会治安管理和网络安全违法犯罪行为", "配合有关部门依法制止扰乱公共秩序的行为", []⟩
theorem rule_4d9f38e8a458_32 (x : Record) :
    review check_4d9f38e8a458_32 x = .missing ↔ gap check_4d9f38e8a458_32 x :=
  missing_iff check_4d9f38e8a458_32 x
example : tests check_4d9f38e8a458_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第七条（节选）　市、区（市）人民政府及其有关部门应当加强旅游资源和生态环境保护以及文明旅游的宣传，倡导绿色、低碳、环保旅游。
并列两项任务
-/
def check_bf7935d78eee_7 : Rule := ⟨"市、区（市）人民政府及其有关部门", "加强旅游资源和生态环境保护以及文明旅游的宣传", "倡导绿色、低碳、环保旅游", []⟩
theorem rule_bf7935d78eee_7 (x : Record) :
    review check_bf7935d78eee_7 x = .missing ↔ gap check_bf7935d78eee_7 x :=
  missing_iff check_bf7935d78eee_7 x
example : tests check_bf7935d78eee_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第十二条（节选）　市、区（市）人民政府应当统筹安排旅游业发展用地，保障重大旅游项目、旅游基础设施和公共服务设施用地。
并列两项任务
-/
def check_bf7935d78eee_12 : Rule := ⟨"市、区（市）人民政府", "统筹安排旅游业发展用地", "保障重大旅游项目、旅游基础设施和公共服务设施用地", []⟩
theorem rule_bf7935d78eee_12 (x : Record) :
    review check_bf7935d78eee_12 x = .missing ↔ gap check_bf7935d78eee_12 x :=
  missing_iff check_bf7935d78eee_12 x
example : tests check_bf7935d78eee_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第十四条（节选）　市、区（市）人民政府应当加强旅游交通基础设施统筹规划和建设，推动增加与主要客源地的车次、航线、航班，支持铁路、航空、邮轮等联程联运，构建畅通便捷的旅游交通网络。
并列四项任务
-/
def check_bf7935d78eee_14 : Rule := ⟨"市、区（市）人民政府", "加强旅游交通基础设施统筹规划和建设", "推动增加与主要客源地的车次、航线、航班", ["支持铁路、航空、邮轮等联程联运", "构建畅通便捷的旅游交通网络"]⟩
theorem rule_bf7935d78eee_14 (x : Record) :
    review check_bf7935d78eee_14 x = .missing ↔ gap check_bf7935d78eee_14 x :=
  missing_iff check_bf7935d78eee_14 x
example : tests check_bf7935d78eee_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第十八条（节选）　市、区（市）人民政府应当培育、壮大旅游市场主体，支持旅游企业规模化、品牌化发展。
并列两项任务
-/
def check_bf7935d78eee_18 : Rule := ⟨"市、区（市）人民政府", "培育、壮大旅游市场主体", "支持旅游企业规模化、品牌化发展", []⟩
theorem rule_bf7935d78eee_18 (x : Record) :
    review check_bf7935d78eee_18 x = .missing ↔ gap check_bf7935d78eee_18 x :=
  missing_iff check_bf7935d78eee_18 x
example : tests check_bf7935d78eee_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十条（节选）　文化和旅游等部门应当支持社会力量建设博物馆，支持打造海洋文化、历史建筑、工业遗产、乡村记忆等方面的特色博物馆，推动考古遗址公园建设。
并列三项任务
-/
def check_bf7935d78eee_20 : Rule := ⟨"文化和旅游等部门", "支持社会力量建设博物馆", "支持打造海洋文化、历史建筑、工业遗产、乡村记忆等方面的特色博物馆", ["推动考古遗址公园建设"]⟩
theorem rule_bf7935d78eee_20 (x : Record) :
    review check_bf7935d78eee_20 x = .missing ↔ gap check_bf7935d78eee_20 x :=
  missing_iff check_bf7935d78eee_20 x
example : tests check_bf7935d78eee_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十七条（节选）　文化和旅游、体育等部门应当引导和支持发展低空观光、低空飞行体验、低空赛事、低空运动等低空消费业态，拓展低空旅游示范应用场景。
并列两项任务
-/
def check_bf7935d78eee_27 : Rule := ⟨"文化和旅游、体育等部门", "引导和支持发展低空观光、低空飞行体验、低空赛事、低空运动等低空消费业态", "拓展低空旅游示范应用场景", []⟩
theorem rule_bf7935d78eee_27 (x : Record) :
    review check_bf7935d78eee_27 x = .missing ↔ gap check_bf7935d78eee_27 x :=
  missing_iff check_bf7935d78eee_27 x
example : tests check_bf7935d78eee_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第二十九条（节选）　文化和旅游、科技、大数据等部门应当支持智慧旅游开发与运营，推动智慧景区、智慧文博场馆以及其他数字化应用场景建设。
并列两项任务
-/
def check_bf7935d78eee_29 : Rule := ⟨"文化和旅游、科技、大数据等部门", "支持智慧旅游开发与运营", "推动智慧景区、智慧文博场馆以及其他数字化应用场景建设", []⟩
theorem rule_bf7935d78eee_29 (x : Record) :
    review check_bf7935d78eee_29 x = .missing ↔ gap check_bf7935d78eee_29 x :=
  missing_iff check_bf7935d78eee_29 x
example : tests check_bf7935d78eee_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第四十六条（节选）　市、沿海区（市）人民政府应当支持开发海洋主题公园、海上观光游览、海上休闲运动、海上低空旅游等海洋旅游业态和产品，培育海洋旅游特色品牌。
并列两项任务
-/
def check_bf7935d78eee_46 : Rule := ⟨"市、沿海区（市）人民政府", "支持开发海洋主题公园、海上观光游览、海上休闲运动、海上低空旅游等海洋旅游业态和产品", "培育海洋旅游特色品牌", []⟩
theorem rule_bf7935d78eee_46 (x : Record) :
    review check_bf7935d78eee_46 x = .missing ↔ gap check_bf7935d78eee_46 x :=
  missing_iff check_bf7935d78eee_46 x
example : tests check_bf7935d78eee_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第五十八条（节选）　市、区（市）人民政府及其教育、人力资源社会保障、文化和旅游等部门应当支持高等学校、职业院校开展旅游学科和专业建设，发展旅游职业教育和继续教育，开展旅游从业人员职业培训，引进和培育旅游策划、管理、营销等专业人才，加强涉外旅游人才培养。
并列五项任务
-/
def check_bf7935d78eee_58 : Rule := ⟨"市、区（市）人民政府及其教育、人力资源社会保障、文化和旅游等部门", "支持高等学校、职业院校开展旅游学科和专业建设", "发展旅游职业教育和继续教育", ["开展旅游从业人员职业培训", "引进和培育旅游策划、管理、营销等专业人才", "加强涉外旅游人才培养"]⟩
theorem rule_bf7935d78eee_58 (x : Record) :
    review check_bf7935d78eee_58 x = .missing ↔ gap check_bf7935d78eee_58 x :=
  missing_iff check_bf7935d78eee_58 x
example : tests check_bf7935d78eee_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第六十条（节选）　市、区（市）人民政府应当加强旅游市场监督管理统筹协调，完善综合监管机制，强化部门协同联动，定期组织开展旅游市场专项整治，规范旅游市场秩序。
并列五项任务
-/
def check_bf7935d78eee_60 : Rule := ⟨"市、区（市）人民政府", "加强旅游市场监督管理统筹协调", "完善综合监管机制", ["强化部门协同联动", "定期组织开展旅游市场专项整治", "规范旅游市场秩序"]⟩
theorem rule_bf7935d78eee_60 (x : Record) :
    review check_bf7935d78eee_60 x = .missing ↔ gap check_bf7935d78eee_60 x :=
  missing_iff check_bf7935d78eee_60 x
example : tests check_bf7935d78eee_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第六十二条（节选）　文化和旅游、公安、市场监管、交通运输、体育、海洋发展、综合执法等部门应当建立旅游联合执法工作机制，加强旅游执法信息共享、联动响应和执行协作，依法查处旅游违法行为。
并列三项任务
-/
def check_bf7935d78eee_62 : Rule := ⟨"文化和旅游、公安、市场监管、交通运输、体育、海洋发展、综合执法等部门", "建立旅游联合执法工作机制", "加强旅游执法信息共享、联动响应和执行协作", ["依法查处旅游违法行为"]⟩
theorem rule_bf7935d78eee_62 (x : Record) :
    review check_bf7935d78eee_62 x = .missing ↔ gap check_bf7935d78eee_62 x :=
  missing_iff check_bf7935d78eee_62 x
example : tests check_bf7935d78eee_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第十条（节选）　市、区（市）人民政府应当制定和实施残疾预防行动计划，建立健全出生缺陷预防和早期发现、早期治疗、应急处理和医疗急救等机制。
并列两项任务
-/
def check_99d386e0fb91_10 : Rule := ⟨"市、区（市）人民政府", "制定和实施残疾预防行动计划", "建立健全出生缺陷预防和早期发现、早期治疗、应急处理和医疗急救等机制", []⟩
theorem rule_99d386e0fb91_10 (x : Record) :
    review check_99d386e0fb91_10 x = .missing ↔ gap check_99d386e0fb91_10 x :=
  missing_iff check_99d386e0fb91_10 x
example : tests check_99d386e0fb91_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十二条（节选）　市、区（市）人民政府应当组织有关部门提供适合残疾人需求的公共文化体育服务，建设方便残疾人活动的文化体育场所。
并列两项任务
-/
def check_99d386e0fb91_32 : Rule := ⟨"市、区（市）人民政府", "组织有关部门提供适合残疾人需求的公共文化体育服务", "建设方便残疾人活动的文化体育场所", []⟩
theorem rule_99d386e0fb91_32 (x : Record) :
    review check_99d386e0fb91_32 x = .missing ↔ gap check_99d386e0fb91_32 x :=
  missing_iff check_99d386e0fb91_32 x
example : tests check_99d386e0fb91_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二十五条（节选）　市、区（市）人民政府应当制定优惠和扶持政策，鼓励社会资金采用多种模式投资既有民用建筑的节能改造，提供民用建筑节能服务。
并列三项任务
-/
def check_f571ba7bf12b_25 : Rule := ⟨"市、区（市）人民政府", "制定优惠和扶持政策", "鼓励社会资金采用多种模式投资既有民用建筑的节能改造", ["提供民用建筑节能服务"]⟩
theorem rule_f571ba7bf12b_25 (x : Record) :
    review check_f571ba7bf12b_25 x = .missing ↔ gap check_f571ba7bf12b_25 x :=
  missing_iff check_f571ba7bf12b_25 x
example : tests check_f571ba7bf12b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第四条（节选）　市、区（市）人民政府应当加强对气象灾害防御工作的组织、领导和协调，建立健全气象灾害防御工作机制，统筹解决气象灾害防御工作中的重大问题。
并列三项任务
-/
def check_b8060134f688_4 : Rule := ⟨"市、区（市）人民政府", "加强对气象灾害防御工作的组织、领导和协调", "建立健全气象灾害防御工作机制", ["统筹解决气象灾害防御工作中的重大问题"]⟩
theorem rule_b8060134f688_4 (x : Record) :
    review check_b8060134f688_4 x = .missing ↔ gap check_b8060134f688_4 x :=
  missing_iff check_b8060134f688_4 x
example : tests check_b8060134f688_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第八条（节选）　市、区（市）人民政府以及有关部门应当加强与周边地区人民政府、有关部门在气象信息共享、灾害防御、科研科普等方面的协同协作，建立区域联防联动机制。
并列两项任务
-/
def check_b8060134f688_8 : Rule := ⟨"市、区（市）人民政府以及有关部门", "加强与周边地区人民政府、有关部门在气象信息共享、灾害防御、科研科普等方面的协同协作", "建立区域联防联动机制", []⟩
theorem rule_b8060134f688_8 (x : Record) :
    review check_b8060134f688_8 x = .missing ↔ gap check_b8060134f688_8 x :=
  missing_iff check_b8060134f688_8 x
example : tests check_b8060134f688_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第七条（节选）　市、沿海区（市）人民政府应当加强海岸带的科学研究和先进技术的推广应用工作，提升海岸带保护与利用的能力和水平。
并列两项任务
-/
def check_c4af96de9cfd_7 : Rule := ⟨"市、沿海区（市）人民政府", "加强海岸带的科学研究和先进技术的推广应用工作", "提升海岸带保护与利用的能力和水平", []⟩
theorem rule_c4af96de9cfd_7 (x : Record) :
    review check_c4af96de9cfd_7 x = .missing ↔ gap check_c4af96de9cfd_7 x :=
  missing_iff check_c4af96de9cfd_7 x
example : tests check_c4af96de9cfd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二十二条（节选）　市人民政府应当健全自然岸线保有率管控制度，确定沿海区（市）人民政府、经济功能区管理机构自然岸线保有率目标任务。
并列两项任务
-/
def check_c4af96de9cfd_22 : Rule := ⟨"市人民政府", "健全自然岸线保有率管控制度", "确定沿海区（市）人民政府、经济功能区管理机构自然岸线保有率目标任务", []⟩
theorem rule_c4af96de9cfd_22 (x : Record) :
    review check_c4af96de9cfd_22 x = .missing ↔ gap check_c4af96de9cfd_22 x :=
  missing_iff check_c4af96de9cfd_22 x
example : tests check_c4af96de9cfd_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十七条（节选）　海洋牧场经营者应当制定安全生产制度和应急预案，定期组织开展安全生产教育和应急演练。
并列两项任务
-/
def check_639bd327ba7c_17 : Rule := ⟨"海洋牧场经营者", "制定安全生产制度和应急预案", "定期组织开展安全生产教育和应急演练", []⟩
theorem rule_639bd327ba7c_17 (x : Record) :
    review check_639bd327ba7c_17 x = .missing ↔ gap check_639bd327ba7c_17 x :=
  missing_iff check_639bd327ba7c_17 x
example : tests check_639bd327ba7c_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四条（节选）　市人民政府应当完善促进海洋经济发展体制机制，统筹海洋经济发展重大决策，协调解决重大问题。
并列三项任务
-/
def check_911482436ee2_4 : Rule := ⟨"市人民政府", "完善促进海洋经济发展体制机制", "统筹海洋经济发展重大决策", ["协调解决重大问题"]⟩
theorem rule_911482436ee2_4 (x : Record) :
    review check_911482436ee2_4 x = .missing ↔ gap check_911482436ee2_4 x :=
  missing_iff check_911482436ee2_4 x
example : tests check_911482436ee2_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第十一条（节选）　市、区（市）人民政府应当统筹推进现代海洋特色产业园区、集聚区建设，做好产业规划、平台服务、设施配套等，创新发展模式，吸引要素资源，促进海洋产业集聚发展。
并列五项任务
-/
def check_911482436ee2_11 : Rule := ⟨"市、区（市）人民政府", "统筹推进现代海洋特色产业园区、集聚区建设", "做好产业规划、平台服务、设施配套等", ["创新发展模式", "吸引要素资源", "促进海洋产业集聚发展"]⟩
theorem rule_911482436ee2_11 (x : Record) :
    review check_911482436ee2_11 x = .missing ↔ gap check_911482436ee2_11 x :=
  missing_iff check_911482436ee2_11 x
example : tests check_911482436ee2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第十二条（节选）　工业和信息化、海洋发展等部门应当推动船舶、海洋工程装备等产业发展，提升高端化、智能化、无人化、绿色化水平，鼓励船舶与海洋工程装备研发设计、总装建造、产业配套、运维服务全产业链发展。
并列三项任务
-/
def check_911482436ee2_12 : Rule := ⟨"工业和信息化、海洋发展等部门", "推动船舶、海洋工程装备等产业发展", "提升高端化、智能化、无人化、绿色化水平", ["鼓励船舶与海洋工程装备研发设计、总装建造、产业配套、运维服务全产业链发展"]⟩
theorem rule_911482436ee2_12 (x : Record) :
    review check_911482436ee2_12 x = .missing ↔ gap check_911482436ee2_12 x :=
  missing_iff check_911482436ee2_12 x
example : tests check_911482436ee2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十条（节选）　市、区（市）人民政府应当加强深海开发产业布局，发挥深海重大平台支撑作用，推动深海资源勘探、资源开发、装备制造、环境保护等领域的创新要素集聚和产业应用示范，发展深海油气、深海矿产等深海资源开发与空间利用产业。
并列四项任务
-/
def check_911482436ee2_20 : Rule := ⟨"市、区（市）人民政府", "加强深海开发产业布局", "发挥深海重大平台支撑作用", ["推动深海资源勘探、资源开发、装备制造、环境保护等领域的创新要素集聚和产业应用示范", "发展深海油气、深海矿产等深海资源开发与空间利用产业"]⟩
theorem rule_911482436ee2_20 (x : Record) :
    review check_911482436ee2_20 x = .missing ↔ gap check_911482436ee2_20 x :=
  missing_iff check_911482436ee2_20 x
example : tests check_911482436ee2_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十一条（节选）　海洋发展、发展改革、科技、工业和信息化、大数据等部门应当支持开展智能超算和大数据协同创新，建设海洋人工智能大模型产业集聚区，推动海洋数字关键技术研发和产业化。
并列三项任务
-/
def check_911482436ee2_21 : Rule := ⟨"海洋发展、发展改革、科技、工业和信息化、大数据等部门", "支持开展智能超算和大数据协同创新", "建设海洋人工智能大模型产业集聚区", ["推动海洋数字关键技术研发和产业化"]⟩
theorem rule_911482436ee2_21 (x : Record) :
    review check_911482436ee2_21 x = .missing ↔ gap check_911482436ee2_21 x :=
  missing_iff check_911482436ee2_21 x
example : tests check_911482436ee2_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十二条（节选）　市发展改革、交通运输、海洋发展等部门应当推动发展涉海空中交通、低空物流、全空间无人体系，加大低空飞行器在水上救援、搜寻搜救、医疗转运、海洋巡检等领域的示范应用，支持在海岛、滨海发展低空经济新兴消费项目。
并列三项任务
-/
def check_911482436ee2_22 : Rule := ⟨"市发展改革、交通运输、海洋发展等部门", "推动发展涉海空中交通、低空物流、全空间无人体系", "加大低空飞行器在水上救援、搜寻搜救、医疗转运、海洋巡检等领域的示范应用", ["支持在海岛、滨海发展低空经济新兴消费项目"]⟩
theorem rule_911482436ee2_22 (x : Record) :
    review check_911482436ee2_22 x = .missing ↔ gap check_911482436ee2_22 x :=
  missing_iff check_911482436ee2_22 x
example : tests check_911482436ee2_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十八条（节选）　科技、海洋发展等部门应当建立海洋科技成果转化跟踪对接、评价激励和联合服务机制，推动职务科技成果单列管理。
并列两项任务
-/
def check_911482436ee2_28 : Rule := ⟨"科技、海洋发展等部门", "建立海洋科技成果转化跟踪对接、评价激励和联合服务机制", "推动职务科技成果单列管理", []⟩
theorem rule_911482436ee2_28 (x : Record) :
    review check_911482436ee2_28 x = .missing ↔ gap check_911482436ee2_28 x :=
  missing_iff check_911482436ee2_28 x
example : tests check_911482436ee2_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第三十一条（节选）　市、沿海区（市）人民政府应当完善海洋生态系统调查、监测与评估机制，统筹实施沿海防护林、河口、岸滩、海湾、湿地、海岛等保护修复工程，加强海洋生态保护与修复。
并列三项任务
-/
def check_911482436ee2_31 : Rule := ⟨"市、沿海区（市）人民政府", "完善海洋生态系统调查、监测与评估机制", "统筹实施沿海防护林、河口、岸滩、海湾、湿地、海岛等保护修复工程", ["加强海洋生态保护与修复"]⟩
theorem rule_911482436ee2_31 (x : Record) :
    review check_911482436ee2_31 x = .missing ↔ gap check_911482436ee2_31 x :=
  missing_iff check_911482436ee2_31 x
example : tests check_911482436ee2_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第三十二条（节选）　市、沿海区（市）人民政府有关部门应当健全海洋灾害监测预警、动态评估和常态化防控机制，加强浒苔绿潮等海洋生态灾害协同联动处置，提高海洋生态环境风险防控、污染应急处置、海上搜救协同等海域综合治理能力。
并列三项任务
-/
def check_911482436ee2_32 : Rule := ⟨"市、沿海区（市）人民政府有关部门", "健全海洋灾害监测预警、动态评估和常态化防控机制", "加强浒苔绿潮等海洋生态灾害协同联动处置", ["提高海洋生态环境风险防控、污染应急处置、海上搜救协同等海域综合治理能力"]⟩
theorem rule_911482436ee2_32 (x : Record) :
    review check_911482436ee2_32 x = .missing ↔ gap check_911482436ee2_32 x :=
  missing_iff check_911482436ee2_32 x
example : tests check_911482436ee2_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第三十三条（节选）　市、沿海区（市）人民政府应当加强海域、海岛和海岸带国土空间用途管制，建立低效用海退出机制，促进海洋空间资源集约节约高效利用。
并列三项任务
-/
def check_911482436ee2_33 : Rule := ⟨"市、沿海区（市）人民政府", "加强海域、海岛和海岸带国土空间用途管制", "建立低效用海退出机制", ["促进海洋空间资源集约节约高效利用"]⟩
theorem rule_911482436ee2_33 (x : Record) :
    review check_911482436ee2_33 x = .missing ↔ gap check_911482436ee2_33 x :=
  missing_iff check_911482436ee2_33 x
example : tests check_911482436ee2_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第三十八条（节选）　市、区（市）人民政府应当推动青岛都市圈海洋经济融合发展，加强与周边沿海城市协同联动，促进海洋领域基础设施互联互通、产业创新融合协同、开放合作互利共赢、生态环境共保共治。
并列三项任务
-/
def check_911482436ee2_38 : Rule := ⟨"市、区（市）人民政府", "推动青岛都市圈海洋经济融合发展", "加强与周边沿海城市协同联动", ["促进海洋领域基础设施互联互通、产业创新融合协同、开放合作互利共赢、生态环境共保共治"]⟩
theorem rule_911482436ee2_38 (x : Record) :
    review check_911482436ee2_38 x = .missing ↔ gap check_911482436ee2_38 x :=
  missing_iff check_911482436ee2_38 x
example : tests check_911482436ee2_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十三条（节选）　有关部门应当建立涉海项目全生命周期管理服务机制，探索对重点项目在基础设施建设、技术攻关、人才以及团队引育等方面给予综合性政策支持。
并列两项任务
-/
def check_911482436ee2_43 : Rule := ⟨"有关部门", "建立涉海项目全生命周期管理服务机制", "探索对重点项目在基础设施建设、技术攻关、人才以及团队引育等方面给予综合性政策支持", []⟩
theorem rule_911482436ee2_43 (x : Record) :
    review check_911482436ee2_43 x = .missing ↔ gap check_911482436ee2_43 x :=
  missing_iff check_911482436ee2_43 x
example : tests check_911482436ee2_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十五条（节选）　市、区（市）人民政府应当统筹安排资金，支持海洋产业发展、海洋基础研究、关键技术攻关和成果转化，保障重点项目实施。
并列三项任务
-/
def check_911482436ee2_45 : Rule := ⟨"市、区（市）人民政府", "统筹安排资金", "支持海洋产业发展、海洋基础研究、关键技术攻关和成果转化", ["保障重点项目实施"]⟩
theorem rule_911482436ee2_45 (x : Record) :
    review check_911482436ee2_45 x = .missing ↔ gap check_911482436ee2_45 x :=
  missing_iff check_911482436ee2_45 x
example : tests check_911482436ee2_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十六条（节选）　市、区（市）人民政府及其有关部门应当完善政策性融资支持措施，引导金融机构加大对海洋产业发展的支持力度。
并列两项任务
-/
def check_911482436ee2_46 : Rule := ⟨"市、区（市）人民政府及其有关部门", "完善政策性融资支持措施", "引导金融机构加大对海洋产业发展的支持力度", []⟩
theorem rule_911482436ee2_46 (x : Record) :
    review check_911482436ee2_46 x = .missing ↔ gap check_911482436ee2_46 x :=
  missing_iff check_911482436ee2_46 x
example : tests check_911482436ee2_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十七条（节选）　市、区（市）人民政府应当完善海洋人才培养、发现、引进、使用工作机制，加强海洋人才队伍梯度建设，推动高端人才集聚、紧缺人才培育、青年人才储备。
并列三项任务
-/
def check_911482436ee2_47 : Rule := ⟨"市、区（市）人民政府", "完善海洋人才培养、发现、引进、使用工作机制", "加强海洋人才队伍梯度建设", ["推动高端人才集聚、紧缺人才培育、青年人才储备"]⟩
theorem rule_911482436ee2_47 (x : Record) :
    review check_911482436ee2_47 x = .missing ↔ gap check_911482436ee2_47 x :=
  missing_iff check_911482436ee2_47 x
example : tests check_911482436ee2_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十八条（节选）　市、区（市）人民政府及其教育行政部门应当支持涉海高等学校完善海洋学科体系，促进海洋基础学科与应用学科交叉融合，提升海洋学科建设水平。
并列三项任务
-/
def check_911482436ee2_48 : Rule := ⟨"市、区（市）人民政府及其教育行政部门", "支持涉海高等学校完善海洋学科体系", "促进海洋基础学科与应用学科交叉融合", ["提升海洋学科建设水平"]⟩
theorem rule_911482436ee2_48 (x : Record) :
    review check_911482436ee2_48 x = .missing ↔ gap check_911482436ee2_48 x :=
  missing_iff check_911482436ee2_48 x
example : tests check_911482436ee2_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第五十条（节选）　市、区（市）人民政府应当加强海洋技术服务机构培育、发展，支持其开展海洋资源勘查、海域使用论证和海洋环境影响评价、检验检测认证、海洋环境监测等专业服务。
并列两项任务
-/
def check_911482436ee2_50 : Rule := ⟨"市、区（市）人民政府", "加强海洋技术服务机构培育、发展", "支持其开展海洋资源勘查、海域使用论证和海洋环境影响评价、检验检测认证、海洋环境监测等专业服务", []⟩
theorem rule_911482436ee2_50 (x : Record) :
    review check_911482436ee2_50 x = .missing ↔ gap check_911482436ee2_50 x :=
  missing_iff check_911482436ee2_50 x
example : tests check_911482436ee2_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第五十三条（节选）　市、区（市）人民政府应当加强涉海企业和海上作业的安全生产监督管理，健全海上船舶管理协同配合机制，构建海上安全综合治理体系。
并列三项任务
-/
def check_911482436ee2_53 : Rule := ⟨"市、区（市）人民政府", "加强涉海企业和海上作业的安全生产监督管理", "健全海上船舶管理协同配合机制", ["构建海上安全综合治理体系"]⟩
theorem rule_911482436ee2_53 (x : Record) :
    review check_911482436ee2_53 x = .missing ↔ gap check_911482436ee2_53 x :=
  missing_iff check_911482436ee2_53 x
example : tests check_911482436ee2_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第五条（节选）　城市管理部门以及其他有关部门、燃气经营者应当加强燃气法律、法规和安全知识宣传，提高公众燃气安全意识。
并列两项任务
-/
def check_802428894222_5 : Rule := ⟨"城市管理部门以及其他有关部门、燃气经营者", "加强燃气法律、法规和安全知识宣传", "提高公众燃气安全意识", []⟩
theorem rule_802428894222_5 (x : Record) :
    review check_802428894222_5 x = .missing ↔ gap check_802428894222_5 x :=
  missing_iff check_802428894222_5 x
example : tests check_802428894222_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第十三条（节选）　市、区（市）人民政府应当建立燃气应急储备制度，确定应急储备气源的布局、总量、启用要求等，并组织建设应急气源储备设施，保障燃气供应。
并列四项任务
-/
def check_802428894222_13 : Rule := ⟨"市、区（市）人民政府", "建立燃气应急储备制度", "确定应急储备气源的布局、总量、启用要求等", ["并组织建设应急气源储备设施", "保障燃气供应"]⟩
theorem rule_802428894222_13 (x : Record) :
    review check_802428894222_13 x = .missing ↔ gap check_802428894222_13 x :=
  missing_iff check_802428894222_13 x
example : tests check_802428894222_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第六十八条（节选）　市、区（市）物业主管部门应当建立物业服务企业和物业服务项目经理信用信息档案，记录涉及物业管理的违法行为、行政处罚决定等有关信息。
并列两项任务
-/
def check_8eaa158c8689_68 : Rule := ⟨"市、区（市）物业主管部门", "建立物业服务企业和物业服务项目经理信用信息档案", "记录涉及物业管理的违法行为、行政处罚决定等有关信息", []⟩
theorem rule_8eaa158c8689_68 (x : Record) :
    review check_8eaa158c8689_68 x = .missing ↔ gap check_8eaa158c8689_68 x :=
  missing_iff check_8eaa158c8689_68 x
example : tests check_8eaa158c8689_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第四条（节选）　民政部门应当组织推广网络祭扫、鲜花祭扫、植树缅怀、社区公祭、家庭追思等祭奠方式和活动，培育和引导文明祭奠礼仪。
并列两项任务
-/
def check_c6e3c9b6baa3_4 : Rule := ⟨"民政部门", "组织推广网络祭扫、鲜花祭扫、植树缅怀、社区公祭、家庭追思等祭奠方式和活动", "培育和引导文明祭奠礼仪", []⟩
theorem rule_c6e3c9b6baa3_4 (x : Record) :
    review check_c6e3c9b6baa3_4 x = .missing ↔ gap check_c6e3c9b6baa3_4 x :=
  missing_iff check_c6e3c9b6baa3_4 x
example : tests check_c6e3c9b6baa3_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第十五条（节选）　市、区（市）人民政府应当建立完善以市场为导向的种业科研成果转移转化机制，充分发挥企业在成果推广应用中的主导作用，提高种业科研成果转移转化效能。
并列三项任务
-/
def check_1136f1144e33_15 : Rule := ⟨"市、区（市）人民政府", "建立完善以市场为导向的种业科研成果转移转化机制", "充分发挥企业在成果推广应用中的主导作用", ["提高种业科研成果转移转化效能"]⟩
theorem rule_1136f1144e33_15 (x : Record) :
    review check_1136f1144e33_15 x = .missing ↔ gap check_1136f1144e33_15 x :=
  missing_iff check_1136f1144e33_15 x
example : tests check_1136f1144e33_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十条（节选）　市、区（市）人民政府应当加强特色地方品种的开发利用，支持种业企业对特色地方品种提纯复壮和产业化开发，支持特色地方品种申请地理标志产品保护。
并列三项任务
-/
def check_1136f1144e33_20 : Rule := ⟨"市、区（市）人民政府", "加强特色地方品种的开发利用", "支持种业企业对特色地方品种提纯复壮和产业化开发", ["支持特色地方品种申请地理标志产品保护"]⟩
theorem rule_1136f1144e33_20 (x : Record) :
    review check_1136f1144e33_20 x = .missing ↔ gap check_1136f1144e33_20 x :=
  missing_iff check_1136f1144e33_20 x
example : tests check_1136f1144e33_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十三条（节选）　市、区（市）人民政府应当加大种业发展财政支持力度，统筹安排财政资金用于种质资源保护、育种科技创新、良种繁育和示范推广等工作。
并列两项任务
-/
def check_1136f1144e33_23 : Rule := ⟨"市、区（市）人民政府", "加大种业发展财政支持力度", "统筹安排财政资金用于种质资源保护、育种科技创新、良种繁育和示范推广等工作", []⟩
theorem rule_1136f1144e33_23 (x : Record) :
    review check_1136f1144e33_23 x = .missing ↔ gap check_1136f1144e33_23 x :=
  missing_iff check_1136f1144e33_23 x
example : tests check_1136f1144e33_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十五条（节选）　市、区（市）人民政府应当采取政府性融资担保机构增信、贷款贴息、保险费补贴等方式，引导和支持金融机构为种业相关企业和个人提供金融服务。
并列两项任务
-/
def check_1136f1144e33_25 : Rule := ⟨"市、区（市）人民政府", "采取政府性融资担保机构增信、贷款贴息、保险费补贴等方式", "引导和支持金融机构为种业相关企业和个人提供金融服务", []⟩
theorem rule_1136f1144e33_25 (x : Record) :
    review check_1136f1144e33_25 x = .missing ↔ gap check_1136f1144e33_25 x :=
  missing_iff check_1136f1144e33_25 x
example : tests check_1136f1144e33_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十八条（节选）　市、区（市）人民政府及其相关部门应当采取措施，加强种业科技人才培养和引进，推进创新型种业科技人才队伍建设。
并列三项任务
-/
def check_1136f1144e33_28 : Rule := ⟨"市、区（市）人民政府及其相关部门", "采取措施", "加强种业科技人才培养和引进", ["推进创新型种业科技人才队伍建设"]⟩
theorem rule_1136f1144e33_28 (x : Record) :
    review check_1136f1144e33_28 x = .missing ↔ gap check_1136f1144e33_28 x :=
  missing_iff check_1136f1144e33_28 x
example : tests check_1136f1144e33_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十三条（节选）　市、区（市）人民政府及其有关部门应当支持公益性农业科研机构和农业技术推广机构建设农业科技基地，推广先进适用的农业技术成果。
并列两项任务
-/
def check_ab0717cf7995_23 : Rule := ⟨"市、区（市）人民政府及其有关部门", "支持公益性农业科研机构和农业技术推广机构建设农业科技基地", "推广先进适用的农业技术成果", []⟩
theorem rule_ab0717cf7995_23 (x : Record) :
    review check_ab0717cf7995_23 x = .missing ↔ gap check_ab0717cf7995_23 x :=
  missing_iff check_ab0717cf7995_23 x
example : tests check_ab0717cf7995_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十六条（节选）　市、区（市）人民政府应当建立科技型企业梯次培育体系，加大对科技型中小企业、高新技术企业等企业的扶持力度，培育具有影响力和竞争力的科技领军企业。
并列三项任务
-/
def check_ab0717cf7995_26 : Rule := ⟨"市、区（市）人民政府", "建立科技型企业梯次培育体系", "加大对科技型中小企业、高新技术企业等企业的扶持力度", ["培育具有影响力和竞争力的科技领军企业"]⟩
theorem rule_ab0717cf7995_26 (x : Record) :
    review check_ab0717cf7995_26 x = .missing ↔ gap check_ab0717cf7995_26 x :=
  missing_iff check_ab0717cf7995_26 x
example : tests check_ab0717cf7995_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第三十七条（节选）　市、区（市）人民政府应当引导和支持多元化投资主体创办科技产业园、大学科技园、孵化器、众创空间等孵化载体，推动孵化载体特色化、专业化、规模化发展。
并列两项任务
-/
def check_ab0717cf7995_37 : Rule := ⟨"市、区（市）人民政府", "引导和支持多元化投资主体创办科技产业园、大学科技园、孵化器、众创空间等孵化载体", "推动孵化载体特色化、专业化、规模化发展", []⟩
theorem rule_ab0717cf7995_37 (x : Record) :
    review check_ab0717cf7995_37 x = .missing ↔ gap check_ab0717cf7995_37 x :=
  missing_iff check_ab0717cf7995_37 x
example : tests check_ab0717cf7995_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第三十八条（节选）　市、区（市）人民政府应当制定和实施人才发展规划，完善科技创新人才的培养、发现、引进、使用、评价、激励机制，支持战略科学家、科技领军人才和创新团队、青年科技人才、卓越工程师、大国工匠、高技能人才等队伍建设。
并列三项任务
-/
def check_ab0717cf7995_38 : Rule := ⟨"市、区（市）人民政府", "制定和实施人才发展规划", "完善科技创新人才的培养、发现、引进、使用、评价、激励机制", ["支持战略科学家、科技领军人才和创新团队、青年科技人才、卓越工程师、大国工匠、高技能人才等队伍建设"]⟩
theorem rule_ab0717cf7995_38 (x : Record) :
    review check_ab0717cf7995_38 x = .missing ↔ gap check_ab0717cf7995_38 x :=
  missing_iff check_ab0717cf7995_38 x
example : tests check_ab0717cf7995_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四十一条（节选）　人才工作、人力资源社会保障、科学技术、知识产权、司法行政等部门应当完善相关政策，支持科技项目经理人、园区运营管理人才、创业孵化人才、知识产权人才、技术转移转化人才和法律服务人才等科技服务人才的培养和引进。
并列两项任务
-/
def check_ab0717cf7995_41 : Rule := ⟨"人才工作、人力资源社会保障、科学技术、知识产权、司法行政等部门", "完善相关政策", "支持科技项目经理人、园区运营管理人才、创业孵化人才、知识产权人才、技术转移转化人才和法律服务人才等科技服务人才的培养和引进", []⟩
theorem rule_ab0717cf7995_41 (x : Record) :
    review check_ab0717cf7995_41 x = .missing ↔ gap check_ab0717cf7995_41 x :=
  missing_iff check_ab0717cf7995_41 x
example : tests check_ab0717cf7995_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第五十条（节选）　市、区（市）人民政府及其有关部门应当建立科技型企业上市资源培育机制，加强分类指导，推动科技型企业在境内外上市挂牌。
并列三项任务
-/
def check_ab0717cf7995_50 : Rule := ⟨"市、区（市）人民政府及其有关部门", "建立科技型企业上市资源培育机制", "加强分类指导", ["推动科技型企业在境内外上市挂牌"]⟩
theorem rule_ab0717cf7995_50 (x : Record) :
    review check_ab0717cf7995_50 x = .missing ↔ gap check_ab0717cf7995_50 x :=
  missing_iff check_ab0717cf7995_50 x
example : tests check_ab0717cf7995_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第五十三条（节选）　市、区（市）人民政府应当优化科技研发和产业的空间布局，支持科技创新产业园区、战略性新兴产业基地等园区和基地建设，推进高新技术产业集群化发展。
并列三项任务
-/
def check_ab0717cf7995_53 : Rule := ⟨"市、区（市）人民政府", "优化科技研发和产业的空间布局", "支持科技创新产业园区、战略性新兴产业基地等园区和基地建设", ["推进高新技术产业集群化发展"]⟩
theorem rule_ab0717cf7995_53 (x : Record) :
    review check_ab0717cf7995_53 x = .missing ↔ gap check_ab0717cf7995_53 x :=
  missing_iff check_ab0717cf7995_53 x
example : tests check_ab0717cf7995_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第五十八条（节选）　市、区（市）人民政府应当组织编制科技创新规划，明确科技创新发展的总体思路、发展目标、主要任务和保障措施等。
并列两项任务
-/
def check_ab0717cf7995_58 : Rule := ⟨"市、区（市）人民政府", "组织编制科技创新规划", "明确科技创新发展的总体思路、发展目标、主要任务和保障措施等", []⟩
theorem rule_ab0717cf7995_58 (x : Record) :
    review check_ab0717cf7995_58 x = .missing ↔ gap check_ab0717cf7995_58 x :=
  missing_iff check_ab0717cf7995_58 x
example : tests check_ab0717cf7995_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第六十三条（节选）　市、区（市）人民政府及其有关部门应当建立完善知识产权扶持、资助和奖励制度，引导科研机构、高等学校、企业提高创造、运用、保护、管理和服务知识产权的能力。
并列两项任务
-/
def check_ab0717cf7995_63 : Rule := ⟨"市、区（市）人民政府及其有关部门", "建立完善知识产权扶持、资助和奖励制度", "引导科研机构、高等学校、企业提高创造、运用、保护、管理和服务知识产权的能力", []⟩
theorem rule_ab0717cf7995_63 (x : Record) :
    review check_ab0717cf7995_63 x = .missing ↔ gap check_ab0717cf7995_63 x :=
  missing_iff check_ab0717cf7995_63 x
example : tests check_ab0717cf7995_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第三条（节选）　市、区（市）人民政府应当加强对本行政区域内税收征收协助工作的组织、协调，建立健全工作机制，保障工作经费。
并列三项任务
-/
def check_d320533aa587_3 : Rule := ⟨"市、区（市）人民政府", "加强对本行政区域内税收征收协助工作的组织、协调", "建立健全工作机制", ["保障工作经费"]⟩
theorem rule_d320533aa587_3 (x : Record) :
    review check_d320533aa587_3 x = .missing ↔ gap check_d320533aa587_3 x :=
  missing_iff check_d320533aa587_3 x
example : tests check_d320533aa587_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第八条（节选）　市、区（市）人民政府应当采取措施，鼓励和支持用于突发事件预防、监测、预警、应急处置与救援的新技术、新设备和新工具的研究开发。
并列两项任务
-/
def check_4cd48f082797_8 : Rule := ⟨"市、区（市）人民政府", "采取措施", "鼓励和支持用于突发事件预防、监测、预警、应急处置与救援的新技术、新设备和新工具的研究开发", []⟩
theorem rule_4cd48f082797_8 (x : Record) :
    review check_4cd48f082797_8 x = .missing ↔ gap check_4cd48f082797_8 x :=
  missing_iff check_4cd48f082797_8 x
example : tests check_4cd48f082797_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十四条（节选）　市、区(市)人民政府应当完善交通运输应急保障体系，加强铁路、道路、轨道交通、水路、航空等运输经营管理单位的联动以及资源共享，保障突发事件救援运输。
并列三项任务
-/
def check_4cd48f082797_24 : Rule := ⟨"市、区(市)人民政府", "完善交通运输应急保障体系", "加强铁路、道路、轨道交通、水路、航空等运输经营管理单位的联动以及资源共享", ["保障突发事件救援运输"]⟩
theorem rule_4cd48f082797_24 (x : Record) :
    review check_4cd48f082797_24 x = .missing ↔ gap check_4cd48f082797_24 x :=
  missing_iff check_4cd48f082797_24 x
example : tests check_4cd48f082797_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第十八条（节选）　市、区（市）人民政府应当支持红十字会依法参与、推动无偿献血、遗体和人体器官（角膜）捐献以及参与开展造血干细胞捐献的相关工作，制定并落实对捐献者及其相关人员的激励优待政策。
并列两项任务
-/
def check_f178e0000861_18 : Rule := ⟨"市、区（市）人民政府", "支持红十字会依法参与、推动无偿献血、遗体和人体器官（角膜）捐献以及参与开展造血干细胞捐献的相关工作", "制定并落实对捐献者及其相关人员的激励优待政策", []⟩
theorem rule_f178e0000861_18 (x : Record) :
    review check_f178e0000861_18 x = .missing ↔ gap check_f178e0000861_18 x :=
  missing_iff check_f178e0000861_18 x
example : tests check_f178e0000861_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十八条（节选）　市、区（市）人民政府应当建立健全以职业学校、企业和职业培训机构为依托的职业培训体系，组织开展面向社会的就业技能培训、岗位技能提升培训、创业培训等多种形式的职业培训。
并列两项任务
-/
def check_7b4a8b7eb0a5_38 : Rule := ⟨"市、区（市）人民政府", "建立健全以职业学校、企业和职业培训机构为依托的职业培训体系", "组织开展面向社会的就业技能培训、岗位技能提升培训、创业培训等多种形式的职业培训", []⟩
theorem rule_7b4a8b7eb0a5_38 (x : Record) :
    review check_7b4a8b7eb0a5_38 x = .missing ↔ gap check_7b4a8b7eb0a5_38 x :=
  missing_iff check_7b4a8b7eb0a5_38 x
example : tests check_7b4a8b7eb0a5_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三十七条（节选）　环胶州湾有关区（市）人民政府、经济功能区管理机构和入胶州湾河流流经区域的区（市）人民政府应当建立和完善农村社区保洁及生活垃圾处理机制，实行收集、清运和处置责任制。
并列两项任务
-/
def check_d42550b1628a_37 : Rule := ⟨"环胶州湾有关区（市）人民政府、经济功能区管理机构和入胶州湾河流流经区域的区（市）人民政府", "建立和完善农村社区保洁及生活垃圾处理机制", "实行收集、清运和处置责任制", []⟩
theorem rule_d42550b1628a_37 (x : Record) :
    review check_d42550b1628a_37 x = .missing ↔ gap check_d42550b1628a_37 x :=
  missing_iff check_d42550b1628a_37 x
example : tests check_d42550b1628a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第五十三条（节选）　市人民政府应当加大财政投入，提升胶州湾保护相关调查、监视、监测等的装备能力和技术水平。
并列两项任务
-/
def check_d42550b1628a_53 : Rule := ⟨"市人民政府", "加大财政投入", "提升胶州湾保护相关调查、监视、监测等的装备能力和技术水平", []⟩
theorem rule_d42550b1628a_53 (x : Record) :
    review check_d42550b1628a_53 x = .missing ↔ gap check_d42550b1628a_53 x :=
  missing_iff check_d42550b1628a_53 x
example : tests check_d42550b1628a_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第七条（节选）　市、区（市）人民政府及有关部门应当制定具体措施，支持、引导服务于蓝色经济、科技创新、资源节约和环境保护、农村经济、中小微型企业、外向型经济的金融机构、金融组织的设立和发展。
并列两项任务
-/
def check_c7aa265ed432_7 : Rule := ⟨"市、区（市）人民政府及有关部门", "制定具体措施", "支持、引导服务于蓝色经济、科技创新、资源节约和环境保护、农村经济、中小微型企业、外向型经济的金融机构、金融组织的设立和发展", []⟩
theorem rule_c7aa265ed432_7 (x : Record) :
    review check_c7aa265ed432_7 x = .missing ↔ gap check_c7aa265ed432_7 x :=
  missing_iff check_c7aa265ed432_7 x
example : tests check_c7aa265ed432_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十条（节选）　市、区（市）人民政府应当鼓励、支持和引导金融机构在县域和农村设立营业网点，鼓励设立村镇银行、贷款公司、农村资金互助社等新型农村金融机构，完善农村金融服务体系，扩大农村金融服务覆盖面。
并列四项任务
-/
def check_c7aa265ed432_20 : Rule := ⟨"市、区（市）人民政府", "鼓励、支持和引导金融机构在县域和农村设立营业网点", "鼓励设立村镇银行、贷款公司、农村资金互助社等新型农村金融机构", ["完善农村金融服务体系", "扩大农村金融服务覆盖面"]⟩
theorem rule_c7aa265ed432_20 (x : Record) :
    review check_c7aa265ed432_20 x = .missing ↔ gap check_c7aa265ed432_20 x :=
  missing_iff check_c7aa265ed432_20 x
example : tests check_c7aa265ed432_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十六条（节选）　市、区（市）人民政府有关部门应当配合国家金融管理部门，建设统一的征信平台，扩大信用信息采集的覆盖面和数据量，改善信用信息查询服务。
并列四项任务
-/
def check_c7aa265ed432_26 : Rule := ⟨"市、区（市）人民政府有关部门", "配合国家金融管理部门", "建设统一的征信平台", ["扩大信用信息采集的覆盖面和数据量", "改善信用信息查询服务"]⟩
theorem rule_c7aa265ed432_26 (x : Record) :
    review check_c7aa265ed432_26 x = .missing ↔ gap check_c7aa265ed432_26 x :=
  missing_iff check_c7aa265ed432_26 x
example : tests check_c7aa265ed432_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十九条（节选）　市、区（市）人民政府应当建立金融稳定协调机制，制定金融风险应急预案，完善金融风险防控体系，并设立金融风险应急准备金。
并列四项任务
-/
def check_c7aa265ed432_29 : Rule := ⟨"市、区（市）人民政府", "建立金融稳定协调机制", "制定金融风险应急预案", ["完善金融风险防控体系", "并设立金融风险应急准备金"]⟩
theorem rule_c7aa265ed432_29 (x : Record) :
    review check_c7aa265ed432_29 x = .missing ↔ gap check_c7aa265ed432_29 x :=
  missing_iff check_c7aa265ed432_29 x
example : tests check_c7aa265ed432_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第四条（节选）　市、区（市）人民政府应当加强对预算绩效管理工作的领导，建立预算绩效管理工作机制。
并列两项任务
-/
def check_a4cb8e30f921_4 : Rule := ⟨"市、区（市）人民政府", "加强对预算绩效管理工作的领导", "建立预算绩效管理工作机制", []⟩
theorem rule_a4cb8e30f921_4 (x : Record) :
    review check_a4cb8e30f921_4 x = .missing ↔ gap check_a4cb8e30f921_4 x :=
  missing_iff check_a4cb8e30f921_4 x
example : tests check_a4cb8e30f921_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
