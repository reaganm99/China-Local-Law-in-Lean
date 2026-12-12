import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第三条（节选）　社区居（村）民委员会应当指导和监督业主自治，协助并配合街道办事处（镇人民政府）做好住宅物业管理相关工作。
并列两项任务
-/
def check_80715d826da0_3 : Rule := ⟨"社区居（村）民委员会", "指导和监督业主自治", "协助并配合街道办事处（镇人民政府）做好住宅物业管理相关工作", []⟩
theorem rule_80715d826da0_3 (x : Record) :
    review check_80715d826da0_3 x = .missing ↔ gap check_80715d826da0_3 x :=
  missing_iff check_80715d826da0_3 x
example : tests check_80715d826da0_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第五十七条（节选）　市、县（市）、区人民政府应当制定老旧住宅小区物业整治改造规划和年度实施计划，完善配套基础设施和公共服务设施。
并列两项任务
-/
def check_80715d826da0_57 : Rule := ⟨"市、县（市）、区人民政府", "制定老旧住宅小区物业整治改造规划和年度实施计划", "完善配套基础设施和公共服务设施", []⟩
theorem rule_80715d826da0_57 (x : Record) :
    review check_80715d826da0_57 x = .missing ↔ gap check_80715d826da0_57 x :=
  missing_iff check_80715d826da0_57 x
example : tests check_80715d826da0_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第二十一条（节选）　农业农村部门应当提高安全监督管理能力，配备相应执法装备。
并列两项任务
-/
def check_98023ace6ed6_21 : Rule := ⟨"农业农村部门", "提高安全监督管理能力", "配备相应执法装备", []⟩
theorem rule_98023ace6ed6_21 (x : Record) :
    review check_98023ace6ed6_21 x = .missing ↔ gap check_98023ace6ed6_21 x :=
  missing_iff check_98023ace6ed6_21 x
example : tests check_98023ace6ed6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第十六条（节选）　货物装载源头单位的监管部门应当加强对货物装载源头单位的监督检查，依法查处违法行为。
并列两项任务
-/
def check_80198ae73d36_16 : Rule := ⟨"货物装载源头单位的监管部门", "加强对货物装载源头单位的监督检查", "依法查处违法行为", []⟩
theorem rule_80198ae73d36_16 (x : Record) :
    review check_80198ae73d36_16 x = .missing ↔ gap check_80198ae73d36_16 x :=
  missing_iff check_80198ae73d36_16 x
example : tests check_80198ae73d36_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当制定历史文化街区、名镇、名村和传统村落内居民生活环境改善计划，加大设施配套、住房改造、环境整治等方面的投入，改善居民居住条件和生活环境。
并列三项任务
-/
def check_ce53811ab09c_36 : Rule := ⟨"市、县（市、区）人民政府", "制定历史文化街区、名镇、名村和传统村落内居民生活环境改善计划", "加大设施配套、住房改造、环境整治等方面的投入", ["改善居民居住条件和生活环境"]⟩
theorem rule_ce53811ab09c_36 (x : Record) :
    review check_ce53811ab09c_36 x = .missing ↔ gap check_ce53811ab09c_36 x :=
  missing_iff check_ce53811ab09c_36 x
example : tests check_ce53811ab09c_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当指导开发历史文化名城旅游线路、景点景区，培育历史文化名城旅游品牌，深化区域旅游合作，促进历史文化名城旅游与乡村旅游、研学旅游、科技旅游等融合发展。
并列四项任务
-/
def check_ce53811ab09c_43 : Rule := ⟨"市、县（市、区）人民政府", "指导开发历史文化名城旅游线路、景点景区", "培育历史文化名城旅游品牌", ["深化区域旅游合作", "促进历史文化名城旅游与乡村旅游、研学旅游、科技旅游等融合发展"]⟩
theorem rule_ce53811ab09c_43 (x : Record) :
    review check_ce53811ab09c_43 x = .missing ↔ gap check_ce53811ab09c_43 x :=
  missing_iff check_ce53811ab09c_43 x
example : tests check_ce53811ab09c_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第五十条（节选）　科技等部门应当支持开展历史文化名城保护关键技术攻关和应用示范，完善相关技术要求。
并列两项任务
-/
def check_ce53811ab09c_50 : Rule := ⟨"科技等部门", "支持开展历史文化名城保护关键技术攻关和应用示范", "完善相关技术要求", []⟩
theorem rule_ce53811ab09c_50 (x : Record) :
    review check_ce53811ab09c_50 x = .missing ↔ gap check_ce53811ab09c_50 x :=
  missing_iff check_ce53811ab09c_50 x
example : tests check_ce53811ab09c_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第二十六条（节选）　市、县人民政府应当做好原水管线的安全保护工作，明确管理主体，履行日常保护和管理职责。
并列三项任务
-/
def check_150bbff7aa16_26 : Rule := ⟨"市、县人民政府", "做好原水管线的安全保护工作", "明确管理主体", ["履行日常保护和管理职责"]⟩
theorem rule_150bbff7aa16_26 (x : Record) :
    review check_150bbff7aa16_26 x = .missing ↔ gap check_150bbff7aa16_26 x :=
  missing_iff check_150bbff7aa16_26 x
example : tests check_150bbff7aa16_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十二条（节选）　市、县（市）、区教研机构应当构建跨学段、跨学科的教研机制，加强学段融通、学科融合研究，指导学校将德智体美劳全面培养的要求融入教育教学全过程。
并列三项任务
-/
def check_66676db82969_32 : Rule := ⟨"市、县（市）、区教研机构", "构建跨学段、跨学科的教研机制", "加强学段融通、学科融合研究", ["指导学校将德智体美劳全面培养的要求融入教育教学全过程"]⟩
theorem rule_66676db82969_32 (x : Record) :
    review check_66676db82969_32 x = .missing ↔ gap check_66676db82969_32 x :=
  missing_iff check_66676db82969_32 x
example : tests check_66676db82969_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十三条（节选）　县（市）、区教育主管部门应当建立健全幼儿园服务区制度，公示本行政区域内登记注册的幼儿园，指导家长到相对就近的幼儿园报名。
并列三项任务
-/
def check_66676db82969_33 : Rule := ⟨"县（市）、区教育主管部门", "建立健全幼儿园服务区制度", "公示本行政区域内登记注册的幼儿园", ["指导家长到相对就近的幼儿园报名"]⟩
theorem rule_66676db82969_33 (x : Record) :
    review check_66676db82969_33 x = .missing ↔ gap check_66676db82969_33 x :=
  missing_iff check_66676db82969_33 x
example : tests check_66676db82969_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十一条（节选）　市、县（市）、区人民政府应当指导家庭教育工作，建立健全家庭学校社会协同育人机制。
并列两项任务
-/
def check_66676db82969_41 : Rule := ⟨"市、县（市）、区人民政府", "指导家庭教育工作", "建立健全家庭学校社会协同育人机制", []⟩
theorem rule_66676db82969_41 (x : Record) :
    review check_66676db82969_41 x = .missing ↔ gap check_66676db82969_41 x :=
  missing_iff check_66676db82969_41 x
example : tests check_66676db82969_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第八条（节选）　市、县（市、区）人民政府应当设立安全教育实践基地，创新安全生产教育形式。
并列两项任务
-/
def check_5de143724a26_8 : Rule := ⟨"市、县（市、区）人民政府", "设立安全教育实践基地", "创新安全生产教育形式", []⟩
theorem rule_5de143724a26_8 (x : Record) :
    review check_5de143724a26_8 x = .missing ↔ gap check_5de143724a26_8 x :=
  missing_iff check_5de143724a26_8 x
example : tests check_5de143724a26_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第二十六条（节选）　保险机构应当强化事故预防技术服务，建立健全事故快速理赔和预赔付等机制。
并列两项任务
-/
def check_5de143724a26_26 : Rule := ⟨"保险机构", "强化事故预防技术服务", "建立健全事故快速理赔和预赔付等机制", []⟩
theorem rule_5de143724a26_26 (x : Record) :
    review check_5de143724a26_26 x = .missing ↔ gap check_5de143724a26_26 x :=
  missing_iff check_5de143724a26_26 x
example : tests check_5de143724a26_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当加强对矿山安全生产工作的领导，督促各有关部门依法履行矿山安全生产工作职责，做好对辖区内矿山企业的生产安全和地面消防、燃气、房屋、电力、特种设备等安全的监督管理。
并列三项任务
-/
def check_5de143724a26_37 : Rule := ⟨"市、县（市、区）人民政府", "加强对矿山安全生产工作的领导", "督促各有关部门依法履行矿山安全生产工作职责", ["做好对辖区内矿山企业的生产安全和地面消防、燃气、房屋、电力、特种设备等安全的监督管理"]⟩
theorem rule_5de143724a26_37 (x : Record) :
    review check_5de143724a26_37 x = .missing ↔ gap check_5de143724a26_37 x :=
  missing_iff check_5de143724a26_37 x
example : tests check_5de143724a26_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第五条（节选）　市、区人民政府应当建立农贸市场管理协调机制，组织商务、市场监督管理、城市管理、农业农村、卫生健康、自然资源和规划、住房和城乡建设、财政、应急管理等部门，研究、协调、解决农贸市场建设、管理中的重大问题。
并列三项任务
-/
def check_43566d1db24d_5 : Rule := ⟨"市、区人民政府", "建立农贸市场管理协调机制", "组织商务、市场监督管理、城市管理、农业农村、卫生健康、自然资源和规划、住房和城乡建设、财政、应急管理等部门", ["研究、协调、解决农贸市场建设、管理中的重大问题"]⟩
theorem rule_43566d1db24d_5 (x : Record) :
    review check_43566d1db24d_5 x = .missing ↔ gap check_43566d1db24d_5 x :=
  missing_iff check_43566d1db24d_5 x
example : tests check_43566d1db24d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二十条（节选）　邮政管理、国家安全、海关等部门和单位应当建立协作机制，加强进出境快件管理，发挥徐州国际邮件互换局（交换站）作用，提升快件进出境综合服务能力，推动快件便捷通关。
并列五项任务
-/
def check_6d93102ff9e3_20 : Rule := ⟨"邮政管理、国家安全、海关等部门和单位", "建立协作机制", "加强进出境快件管理", ["发挥徐州国际邮件互换局（交换站）作用", "提升快件进出境综合服务能力", "推动快件便捷通关"]⟩
theorem rule_6d93102ff9e3_20 (x : Record) :
    review check_6d93102ff9e3_20 x = .missing ↔ gap check_6d93102ff9e3_20 x :=
  missing_iff check_6d93102ff9e3_20 x
example : tests check_6d93102ff9e3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立健全全市一体化数据资源体系，加强公共数据高质量供给，支持企业数据开放流通，促进个人信息相关数据合理利用。
并列四项任务
-/
def check_bbd1aecc70a7_10 : Rule := ⟨"市、县（市、区）人民政府", "建立健全全市一体化数据资源体系", "加强公共数据高质量供给", ["支持企业数据开放流通", "促进个人信息相关数据合理利用"]⟩
theorem rule_bbd1aecc70a7_10 (x : Record) :
    review check_bbd1aecc70a7_10 x = .missing ↔ gap check_bbd1aecc70a7_10 x :=
  missing_iff check_bbd1aecc70a7_10 x
example : tests check_bbd1aecc70a7_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当培育数据专业服务生态，发展数据合规、安全审计、资产评估、争议仲裁、风险评估等服务业态。
并列两项任务
-/
def check_bbd1aecc70a7_31 : Rule := ⟨"市、县（市、区）人民政府", "培育数据专业服务生态", "发展数据合规、安全审计、资产评估、争议仲裁、风险评估等服务业态", []⟩
theorem rule_bbd1aecc70a7_31 (x : Record) :
    review check_bbd1aecc70a7_31 x = .missing ↔ gap check_bbd1aecc70a7_31 x :=
  missing_iff check_bbd1aecc70a7_31 x
example : tests check_bbd1aecc70a7_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当制定扶持政策，推进数据标注产业发展，培育科技型数据标注企业，构建数据标注产业生态体系。
并列四项任务
-/
def check_bbd1aecc70a7_38 : Rule := ⟨"市、县（市、区）人民政府", "制定扶持政策", "推进数据标注产业发展", ["培育科技型数据标注企业", "构建数据标注产业生态体系"]⟩
theorem rule_bbd1aecc70a7_38 (x : Record) :
    review check_bbd1aecc70a7_38 x = .missing ↔ gap check_bbd1aecc70a7_38 x :=
  missing_iff check_bbd1aecc70a7_38 x
example : tests check_bbd1aecc70a7_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十五条（节选）　红十字会组织应当开展社会化救护培训，提升公民救护能力。
并列两项任务
-/
def check_ff3fe3fcde9a_25 : Rule := ⟨"红十字会组织", "开展社会化救护培训", "提升公民救护能力", []⟩
theorem rule_ff3fe3fcde9a_25 (x : Record) :
    review check_ff3fe3fcde9a_25 x = .missing ↔ gap check_ff3fe3fcde9a_25 x :=
  missing_iff check_ff3fe3fcde9a_25 x
example : tests check_ff3fe3fcde9a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十一条（节选）　市、县（市）、区人民政府应当整合旅游资源，吸引资金投入，引导建设符合市场需求的旅游品牌项目。
并列三项任务
-/
def check_fd78f67ece92_11 : Rule := ⟨"市、县（市）、区人民政府", "整合旅游资源", "吸引资金投入", ["引导建设符合市场需求的旅游品牌项目"]⟩
theorem rule_fd78f67ece92_11 (x : Record) :
    review check_fd78f67ece92_11 x = .missing ↔ gap check_fd78f67ece92_11 x :=
  missing_iff check_fd78f67ece92_11 x
example : tests check_fd78f67ece92_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第三十七条（节选）　市、县（市）、区人民政府应当建立节假日、双休日旅游安全协调机制，组织旅游主管部门以及公安、城市管理、交通运输、应急管理等部门做好节假日、双休日旅游安全监督管理工作。
并列两项任务
-/
def check_fd78f67ece92_37 : Rule := ⟨"市、县（市）、区人民政府", "建立节假日、双休日旅游安全协调机制", "组织旅游主管部门以及公安、城市管理、交通运输、应急管理等部门做好节假日、双休日旅游安全监督管理工作", []⟩
theorem rule_fd78f67ece92_37 (x : Record) :
    review check_fd78f67ece92_37 x = .missing ↔ gap check_fd78f67ece92_37 x :=
  missing_iff check_fd78f67ece92_37 x
example : tests check_fd78f67ece92_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第十条（节选）　市、县（市）、区人民政府应当加强残疾人教育机构建设，采取特殊教育与普通教育相结合的方式，发展与残疾儿童少年生活能力和智力水平相适应的学前教育、义务教育、普通高中和职业教育。
并列三项任务
-/
def check_77dfcd2e29d2_10 : Rule := ⟨"市、县（市）、区人民政府", "加强残疾人教育机构建设", "采取特殊教育与普通教育相结合的方式", ["发展与残疾儿童少年生活能力和智力水平相适应的学前教育、义务教育、普通高中和职业教育"]⟩
theorem rule_77dfcd2e29d2_10 (x : Record) :
    review check_77dfcd2e29d2_10 x = .missing ↔ gap check_77dfcd2e29d2_10 x :=
  missing_iff check_77dfcd2e29d2_10 x
example : tests check_77dfcd2e29d2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第三十九条（节选）　市、县（市）、区人民政府应当加快港口资源整合，推动重点码头作业区港口能力扩容和功能提升，引导港口间分工协作和运营联合，提升徐州港作为内河水运枢纽港的港口规模和枢纽能级。
并列四项任务
-/
def check_ce61188afabf_39 : Rule := ⟨"市、县（市）、区人民政府", "加快港口资源整合", "推动重点码头作业区港口能力扩容和功能提升", ["引导港口间分工协作和运营联合", "提升徐州港作为内河水运枢纽港的港口规模和枢纽能级"]⟩
theorem rule_ce61188afabf_39 (x : Record) :
    review check_ce61188afabf_39 x = .missing ↔ gap check_ce61188afabf_39 x :=
  missing_iff check_ce61188afabf_39 x
example : tests check_ce61188afabf_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第四十一条（节选）　市、县（市）、区人民政府应当推广水路交通应用基础设施全方位感知、动态化监测技术，提升多维监测、精准管控、协同服务能力，推动传统水路交通基础设施转型升级。
并列三项任务
-/
def check_ce61188afabf_41 : Rule := ⟨"市、县（市）、区人民政府", "推广水路交通应用基础设施全方位感知、动态化监测技术", "提升多维监测、精准管控、协同服务能力", ["推动传统水路交通基础设施转型升级"]⟩
theorem rule_ce61188afabf_41 (x : Record) :
    review check_ce61188afabf_41 x = .missing ↔ gap check_ce61188afabf_41 x :=
  missing_iff check_ce61188afabf_41 x
example : tests check_ce61188afabf_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当组织开展示范河湖建设，实施清淤疏浚、控源截污、连通水系、营造景观、修建堤防道路等工程，建设生态美丽幸福河湖。
并列三项任务
-/
def check_1e49854159e3_21 : Rule := ⟨"市、县（市）、区人民政府", "组织开展示范河湖建设", "实施清淤疏浚、控源截污、连通水系、营造景观、修建堤防道路等工程", ["建设生态美丽幸福河湖"]⟩
theorem rule_1e49854159e3_21 (x : Record) :
    review check_1e49854159e3_21 x = .missing ↔ gap check_1e49854159e3_21 x :=
  missing_iff check_1e49854159e3_21 x
example : tests check_1e49854159e3_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第十五条（节选）　水行政主管部门和流域管理机构、国土资源行政主管部门应当建立健全日常监督检查制度，加强采砂现场管理；
并列两项任务
-/
def check_0080b88d8c11_15 : Rule := ⟨"水行政主管部门和流域管理机构、国土资源行政主管部门", "建立健全日常监督检查制度", "加强采砂现场管理", []⟩
theorem rule_0080b88d8c11_15 (x : Record) :
    review check_0080b88d8c11_15 x = .missing ↔ gap check_0080b88d8c11_15 x :=
  missing_iff check_0080b88d8c11_15 x
example : tests check_0080b88d8c11_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十一条（节选）　轨道交通运营单位应当建立健全重点部位消防安全管理制度，配备相适应的灭火救援装备、器材，建立专业应急救援队伍，完善应急值守和报告制度，定期组织全要素演练。
并列五项任务
-/
def check_87418de26d2b_21 : Rule := ⟨"轨道交通运营单位", "建立健全重点部位消防安全管理制度", "配备相适应的灭火救援装备、器材", ["建立专业应急救援队伍", "完善应急值守和报告制度", "定期组织全要素演练"]⟩
theorem rule_87418de26d2b_21 (x : Record) :
    review check_87418de26d2b_21 x = .missing ↔ gap check_87418de26d2b_21 x :=
  missing_iff check_87418de26d2b_21 x
example : tests check_87418de26d2b_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十八条（节选）　市、县（市）、区人民政府及有关部门应当加强电动自行车生产、销售、登记、停放、充电等方面的全链条监督管理，推动电动自行车集中停放场所建设。
并列两项任务
-/
def check_87418de26d2b_28 : Rule := ⟨"市、县（市）、区人民政府及有关部门", "加强电动自行车生产、销售、登记、停放、充电等方面的全链条监督管理", "推动电动自行车集中停放场所建设", []⟩
theorem rule_87418de26d2b_28 (x : Record) :
    review check_87418de26d2b_28 x = .missing ↔ gap check_87418de26d2b_28 x :=
  missing_iff check_87418de26d2b_28 x
example : tests check_87418de26d2b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四十九条（节选）　市和相关县（市、区）人民政府及其有关部门、淮海战役红色资源相关管理单位应当加强红色资源保护传承领域人才培养和队伍建设，发挥淮海战役烈士纪念塔管理机构资源优势和支撑作用，组织开展管理人员、保护修复人员、讲解人员业务能力培训，提高职业素养和服务能力。
并列四项任务
-/
def check_735915ceab09_49 : Rule := ⟨"市和相关县（市、区）人民政府及其有关部门、淮海战役红色资源相关管理单位", "加强红色资源保护传承领域人才培养和队伍建设", "发挥淮海战役烈士纪念塔管理机构资源优势和支撑作用", ["组织开展管理人员、保护修复人员、讲解人员业务能力培训", "提高职业素养和服务能力"]⟩
theorem rule_735915ceab09_49 (x : Record) :
    review check_735915ceab09_49 x = .missing ↔ gap check_735915ceab09_49 x :=
  missing_iff check_735915ceab09_49 x
example : tests check_735915ceab09_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第五十一条（节选）　市和相关县（市、区）人民政府应当建立健全淮海战役红色资源保护传承多元投入机制，鼓励社会资本通过捐赠、资助、依法设立基金等方式参与淮海战役红色资源保护。
并列两项任务
-/
def check_735915ceab09_51 : Rule := ⟨"市和相关县（市、区）人民政府", "建立健全淮海战役红色资源保护传承多元投入机制", "鼓励社会资本通过捐赠、资助、依法设立基金等方式参与淮海战役红色资源保护", []⟩
theorem rule_735915ceab09_51 (x : Record) :
    review check_735915ceab09_51 x = .missing ↔ gap check_735915ceab09_51 x :=
  missing_iff check_735915ceab09_51 x
example : tests check_735915ceab09_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第二十四条（节选）　各部门、各单位应当建立健全卫生管理责任制和监督检查制度，完善自我管理监督体系。
并列两项任务
-/
def check_e049e6c4dd10_24 : Rule := ⟨"各部门、各单位", "建立健全卫生管理责任制和监督检查制度", "完善自我管理监督体系", []⟩
theorem rule_e049e6c4dd10_24 (x : Record) :
    review check_e049e6c4dd10_24 x = .missing ↔ gap check_e049e6c4dd10_24 x :=
  missing_iff check_e049e6c4dd10_24 x
example : tests check_e049e6c4dd10_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第九条（节选）　市、县（市）、区人民政府应当建立奖励制度，促进单位、家庭和个人开展生活垃圾减量和分类工作。
并列两项任务
-/
def check_ccf36245318f_9 : Rule := ⟨"市、县（市）、区人民政府", "建立奖励制度", "促进单位、家庭和个人开展生活垃圾减量和分类工作", []⟩
theorem rule_ccf36245318f_9 (x : Record) :
    review check_ccf36245318f_9 x = .missing ↔ gap check_ccf36245318f_9 x :=
  missing_iff check_ccf36245318f_9 x
example : tests check_ccf36245318f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第十四条（节选）　市、县（市）人民政府应当建立生活垃圾源头减量工作机制，制定生活垃圾焚烧、填埋处置总量控制计划，落实生活垃圾源头减量和资源化利用措施。
并列三项任务
-/
def check_ccf36245318f_14 : Rule := ⟨"市、县（市）人民政府", "建立生活垃圾源头减量工作机制", "制定生活垃圾焚烧、填埋处置总量控制计划", ["落实生活垃圾源头减量和资源化利用措施"]⟩
theorem rule_ccf36245318f_14 (x : Record) :
    review check_ccf36245318f_14 x = .missing ↔ gap check_ccf36245318f_14 x :=
  missing_iff check_ccf36245318f_14 x
example : tests check_ccf36245318f_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第八条（节选）　人民检察院应当依法履行法律监督职责，健全公益诉讼、检调对接等制度，完善参与矛盾纠纷预防化解工作机制。
并列三项任务
-/
def check_a94ebaa7eec6_8 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "健全公益诉讼、检调对接等制度", ["完善参与矛盾纠纷预防化解工作机制"]⟩
theorem rule_a94ebaa7eec6_8 (x : Record) :
    review check_a94ebaa7eec6_8 x = .missing ↔ gap check_a94ebaa7eec6_8 x :=
  missing_iff check_a94ebaa7eec6_8 x
example : tests check_a94ebaa7eec6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第二十三条（节选）　县（市）、区人民政府、镇人民政府（街道办事处）、村（居）民委员会应当设立人民调解委员会，鼓励大中型企业、电子商务平台、产业园区等设立人民调解委员会。
并列两项任务
-/
def check_a94ebaa7eec6_23 : Rule := ⟨"县（市）、区人民政府、镇人民政府（街道办事处）、村（居）民委员会", "设立人民调解委员会", "鼓励大中型企业、电子商务平台、产业园区等设立人民调解委员会", []⟩
theorem rule_a94ebaa7eec6_23 (x : Record) :
    review check_a94ebaa7eec6_23 x = .missing ↔ gap check_a94ebaa7eec6_23 x :=
  missing_iff check_a94ebaa7eec6_23 x
example : tests check_a94ebaa7eec6_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十五条（节选）　人民法院应当提高审判质效，做好判后答疑，加大矛盾纠纷预防化解力度，促进案结事了。
并列四项任务
-/
def check_a94ebaa7eec6_35 : Rule := ⟨"人民法院", "提高审判质效", "做好判后答疑", ["加大矛盾纠纷预防化解力度", "促进案结事了"]⟩
theorem rule_a94ebaa7eec6_35 (x : Record) :
    review check_a94ebaa7eec6_35 x = .missing ↔ gap check_a94ebaa7eec6_35 x :=
  missing_iff check_a94ebaa7eec6_35 x
example : tests check_a94ebaa7eec6_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第二十六条（节选）　拥有自备水源的单位应当采取防渗、防漏措施，加强内部用水管理和供水管网的维护。
并列两项任务
-/
def check_0ff0dd7d5023_26 : Rule := ⟨"拥有自备水源的单位", "采取防渗、防漏措施", "加强内部用水管理和供水管网的维护", []⟩
theorem rule_0ff0dd7d5023_26 (x : Record) :
    review check_0ff0dd7d5023_26 x = .missing ↔ gap check_0ff0dd7d5023_26 x :=
  missing_iff check_0ff0dd7d5023_26 x
example : tests check_0ff0dd7d5023_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第二十九条（节选）　水行政主管部门和农业农村、科技等行政主管部门以及其他相关单位应当加强对农业节约用水的技术指导、培训和推广，培育生产农业节约用水设施的骨干企业。
并列两项任务
-/
def check_0ff0dd7d5023_29 : Rule := ⟨"水行政主管部门和农业农村、科技等行政主管部门以及其他相关单位", "加强对农业节约用水的技术指导、培训和推广", "培育生产农业节约用水设施的骨干企业", []⟩
theorem rule_0ff0dd7d5023_29 (x : Record) :
    review check_0ff0dd7d5023_29 x = .missing ↔ gap check_0ff0dd7d5023_29 x :=
  missing_iff check_0ff0dd7d5023_29 x
example : tests check_0ff0dd7d5023_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第四条（节选）　市、县（市、区）人民政府和市人民政府所属工作部门应当加强法制工作机构建设，配备与行政执法监督工作相适应的人员，并提供必要的工作保障。
并列三项任务
-/
def check_e3947e19bafc_4 : Rule := ⟨"市、县（市、区）人民政府和市人民政府所属工作部门", "加强法制工作机构建设", "配备与行政执法监督工作相适应的人员", ["并提供必要的工作保障"]⟩
theorem rule_e3947e19bafc_4 (x : Record) :
    review check_e3947e19bafc_4 x = .missing ↔ gap check_e3947e19bafc_4 x :=
  missing_iff check_e3947e19bafc_4 x
example : tests check_e3947e19bafc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十九条（节选）　市、县（市）、区人民政府应当建立中小微企业质量公共服务平台，制定实施产品研发、标准升级、精益生产、工艺改造、智能化提升、互联网融合应用、商业模式创新等支持措施，促进中小微企业质量提升。
并列三项任务
-/
def check_aa4c9ac8c224_19 : Rule := ⟨"市、县（市）、区人民政府", "建立中小微企业质量公共服务平台", "制定实施产品研发、标准升级、精益生产、工艺改造、智能化提升、互联网融合应用、商业模式创新等支持措施", ["促进中小微企业质量提升"]⟩
theorem rule_aa4c9ac8c224_19 (x : Record) :
    review check_aa4c9ac8c224_19 x = .missing ↔ gap check_aa4c9ac8c224_19 x :=
  missing_iff check_aa4c9ac8c224_19 x
example : tests check_aa4c9ac8c224_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第七条（节选）　供水、排水、供电、供气、供热、通信等相关单位应当配合轨道交通经营单位，保障轨道交通建设和运营。
并列两项任务
-/
def check_9394495c249c_7 : Rule := ⟨"供水、排水、供电、供气、供热、通信等相关单位", "配合轨道交通经营单位", "保障轨道交通建设和运营", []⟩
theorem rule_9394495c249c_7 (x : Record) :
    review check_9394495c249c_7 x = .missing ↔ gap check_9394495c249c_7 x :=
  missing_iff check_9394495c249c_7 x
example : tests check_9394495c249c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第四十四条（节选）　轨道交通经营单位应当建立风险分级管控和隐患排查治理预防制度，建立风险数据库和隐患排查手册；
并列两项任务
-/
def check_9394495c249c_44 : Rule := ⟨"轨道交通经营单位", "建立风险分级管控和隐患排查治理预防制度", "建立风险数据库和隐患排查手册", []⟩
theorem rule_9394495c249c_44 (x : Record) :
    review check_9394495c249c_44 x = .missing ↔ gap check_9394495c249c_44 x :=
  missing_iff check_9394495c249c_44 x
example : tests check_9394495c249c_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第五条（节选）　工会、妇女联合会、残疾人联合会、归国华侨联合会、工商业联合会、科学技术协会等群团组织应当发挥自身优势，做好相关领域的青年发展促进工作。
并列两项任务
-/
def check_2dc5c7b23265_5 : Rule := ⟨"工会、妇女联合会、残疾人联合会、归国华侨联合会、工商业联合会、科学技术协会等群团组织", "发挥自身优势", "做好相关领域的青年发展促进工作", []⟩
theorem rule_2dc5c7b23265_5 (x : Record) :
    review check_2dc5c7b23265_5 x = .missing ↔ gap check_2dc5c7b23265_5 x :=
  missing_iff check_2dc5c7b23265_5 x
example : tests check_2dc5c7b23265_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十四条（节选）　教育部门应当指导学校开展心理健康教育，推动学校配备心理健康辅导室和专兼职心理教师，完善学生心理健康测评、咨询指导与分类干预机制。
并列三项任务
-/
def check_2dc5c7b23265_14 : Rule := ⟨"教育部门", "指导学校开展心理健康教育", "推动学校配备心理健康辅导室和专兼职心理教师", ["完善学生心理健康测评、咨询指导与分类干预机制"]⟩
theorem rule_2dc5c7b23265_14 (x : Record) :
    review check_2dc5c7b23265_14 x = .missing ↔ gap check_2dc5c7b23265_14 x :=
  missing_iff check_2dc5c7b23265_14 x
example : tests check_2dc5c7b23265_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十七条（节选）　高等院校、职业学校应当建立健全就业创业促进机制，采取多种形式为学生提供职业规划、职业体验、求职指导等就业创业服务。
并列两项任务
-/
def check_2dc5c7b23265_17 : Rule := ⟨"高等院校、职业学校", "建立健全就业创业促进机制", "采取多种形式为学生提供职业规划、职业体验、求职指导等就业创业服务", []⟩
theorem rule_2dc5c7b23265_17 (x : Record) :
    review check_2dc5c7b23265_17 x = .missing ↔ gap check_2dc5c7b23265_17 x :=
  missing_iff check_2dc5c7b23265_17 x
example : tests check_2dc5c7b23265_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立就业见习制度，鼓励和引导各类单位接收无就业经历的青年劳动者参加就业见习。
并列两项任务
-/
def check_2dc5c7b23265_20 : Rule := ⟨"市、县（市、区）人民政府", "建立就业见习制度", "鼓励和引导各类单位接收无就业经历的青年劳动者参加就业见习", []⟩
theorem rule_2dc5c7b23265_20 (x : Record) :
    review check_2dc5c7b23265_20 x = .missing ↔ gap check_2dc5c7b23265_20 x :=
  missing_iff check_2dc5c7b23265_20 x
example : tests check_2dc5c7b23265_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当统筹制定生育、养育、教育、养老等支持政策，完善成本合理分担机制，提升青年家庭生活质量。
并列三项任务
-/
def check_2dc5c7b23265_28 : Rule := ⟨"市、县（市、区）人民政府", "统筹制定生育、养育、教育、养老等支持政策", "完善成本合理分担机制", ["提升青年家庭生活质量"]⟩
theorem rule_2dc5c7b23265_28 (x : Record) :
    review check_2dc5c7b23265_28 x = .missing ↔ gap check_2dc5c7b23265_28 x :=
  missing_iff check_2dc5c7b23265_28 x
example : tests check_2dc5c7b23265_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十条（节选）　女职工人数较多的单位应当建立孕妇休息室、哺乳室，配备必要的母婴设施。
并列两项任务
-/
def check_2dc5c7b23265_30 : Rule := ⟨"女职工人数较多的单位", "建立孕妇休息室、哺乳室", "配备必要的母婴设施", []⟩
theorem rule_2dc5c7b23265_30 (x : Record) :
    review check_2dc5c7b23265_30 x = .missing ↔ gap check_2dc5c7b23265_30 x :=
  missing_iff check_2dc5c7b23265_30 x
example : tests check_2dc5c7b23265_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全托育服务体系，增加普惠托育服务供给，加大婴幼儿照护机构建设力度。
并列三项任务
-/
def check_2dc5c7b23265_31 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "建立健全托育服务体系", "增加普惠托育服务供给", ["加大婴幼儿照护机构建设力度"]⟩
theorem rule_2dc5c7b23265_31 (x : Record) :
    review check_2dc5c7b23265_31 x = .missing ↔ gap check_2dc5c7b23265_31 x :=
  missing_iff check_2dc5c7b23265_31 x
example : tests check_2dc5c7b23265_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当提升教育公共服务质量和水平，推进学前教育优质普惠发展和义务教育优质均衡发展。
并列两项任务
-/
def check_2dc5c7b23265_32 : Rule := ⟨"市、县（市、区）人民政府", "提升教育公共服务质量和水平", "推进学前教育优质普惠发展和义务教育优质均衡发展", []⟩
theorem rule_2dc5c7b23265_32 (x : Record) :
    review check_2dc5c7b23265_32 x = .missing ↔ gap check_2dc5c7b23265_32 x :=
  missing_iff check_2dc5c7b23265_32 x
example : tests check_2dc5c7b23265_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十三条（节选）　住房和城乡建设部门应当推动建立多主体供给、多渠道保障、租购并举的住房制度，鼓励产业园、大学科技园、企业事业单位等通过新建、筹集、回购等方式增加保障性租赁住房供给。
并列两项任务
-/
def check_2dc5c7b23265_33 : Rule := ⟨"住房和城乡建设部门", "推动建立多主体供给、多渠道保障、租购并举的住房制度", "鼓励产业园、大学科技园、企业事业单位等通过新建、筹集、回购等方式增加保障性租赁住房供给", []⟩
theorem rule_2dc5c7b23265_33 (x : Record) :
    review check_2dc5c7b23265_33 x = .missing ↔ gap check_2dc5c7b23265_33 x :=
  missing_iff check_2dc5c7b23265_33 x
example : tests check_2dc5c7b23265_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第四十条（节选）　民政、人力资源社会保障、教育、残疾人联合会、工会、共产主义青年团、妇女联合会等部门和单位应当健全困境、残疾等青年群体关爱机制，加大帮扶力度，优化保障措施，拓展关爱服务内容。
并列四项任务
-/
def check_2dc5c7b23265_40 : Rule := ⟨"民政、人力资源社会保障、教育、残疾人联合会、工会、共产主义青年团、妇女联合会等部门和单位", "健全困境、残疾等青年群体关爱机制", "加大帮扶力度", ["优化保障措施", "拓展关爱服务内容"]⟩
theorem rule_2dc5c7b23265_40 (x : Record) :
    review check_2dc5c7b23265_40 x = .missing ↔ gap check_2dc5c7b23265_40 x :=
  missing_iff check_2dc5c7b23265_40 x
example : tests check_2dc5c7b23265_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第十三条（节选）　信鸽、航模、风筝等协会应当加强组织管理，发挥统筹协调、宣传引导作用，协助有关部门做好观音机场净空保护的相关工作。
并列三项任务
-/
def check_7d45c635e10f_13 : Rule := ⟨"信鸽、航模、风筝等协会", "加强组织管理", "发挥统筹协调、宣传引导作用", ["协助有关部门做好观音机场净空保护的相关工作"]⟩
theorem rule_7d45c635e10f_13 (x : Record) :
    review check_7d45c635e10f_13 x = .missing ↔ gap check_7d45c635e10f_13 x :=
  missing_iff check_7d45c635e10f_13 x
example : tests check_7d45c635e10f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
