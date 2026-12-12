import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十条（节选）　市人民代表大会及其常务委员会应当加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_e2c60e2ae236_10 : Rule := ⟨"市人民代表大会及其常务委员会", "加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_e2c60e2ae236_10 (x : Record) :
    review check_e2c60e2ae236_10 x = .missing ↔ gap check_e2c60e2ae236_10 x :=
  missing_iff check_e2c60e2ae236_10 x
example : tests check_e2c60e2ae236_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强对古桂花树保护的宣传、教育、引导，普及保护知识，提高全社会保护意识。
并列三项任务
-/
def check_1d395759dc42_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强对古桂花树保护的宣传、教育、引导", "普及保护知识", ["提高全社会保护意识"]⟩
theorem rule_1d395759dc42_7 (x : Record) :
    review check_1d395759dc42_7 x = .missing ↔ gap check_1d395759dc42_7 x :=
  missing_iff check_1d395759dc42_7 x
example : tests check_1d395759dc42_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第八条（节选）　市、县（市、区）绿化委员会应当组织古桂花树主管部门每五年对本行政区域内古桂花树资源进行一次普查，建立古桂花树资源档案和数据库。
并列两项任务
-/
def check_1d395759dc42_8 : Rule := ⟨"市、县（市、区）绿化委员会", "组织古桂花树主管部门每五年对本行政区域内古桂花树资源进行一次普查", "建立古桂花树资源档案和数据库", []⟩
theorem rule_1d395759dc42_8 (x : Record) :
    review check_1d395759dc42_8 x = .missing ↔ gap check_1d395759dc42_8 x :=
  missing_iff check_1d395759dc42_8 x
example : tests check_1d395759dc42_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立健全古桂花树林业有害生物、火灾等监测预警机制，制定应急预案，做好防灾减灾工作。
并列三项任务
-/
def check_1d395759dc42_18 : Rule := ⟨"市、县（市、区）人民政府", "建立健全古桂花树林业有害生物、火灾等监测预警机制", "制定应急预案", ["做好防灾减灾工作"]⟩
theorem rule_1d395759dc42_18 (x : Record) :
    review check_1d395759dc42_18 x = .missing ↔ gap check_1d395759dc42_18 x :=
  missing_iff check_1d395759dc42_18 x
example : tests check_1d395759dc42_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当鼓励和支持利用古民居资源研究开发特色民俗文化项目，发展旅游、文化产业。
并列两项任务
-/
def check_d2cb3a6c9dc7_32 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持利用古民居资源研究开发特色民俗文化项目", "发展旅游、文化产业", []⟩
theorem rule_d2cb3a6c9dc7_32 (x : Record) :
    review check_d2cb3a6c9dc7_32 x = .missing ↔ gap check_d2cb3a6c9dc7_32 x :=
  missing_iff check_d2cb3a6c9dc7_32 x
example : tests check_d2cb3a6c9dc7_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第八条（节选）　市、县（市、区）人民政府应当鼓励和支持城市管理志愿服务，建立健全城市管理志愿服务组织协调机制和宣传动员、组织管理、激励扶持等制度。
并列两项任务
-/
def check_750efd66a66d_8 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持城市管理志愿服务", "建立健全城市管理志愿服务组织协调机制和宣传动员、组织管理、激励扶持等制度", []⟩
theorem rule_750efd66a66d_8 (x : Record) :
    review check_750efd66a66d_8 x = .missing ↔ gap check_750efd66a66d_8 x :=
  missing_iff check_750efd66a66d_8 x
example : tests check_750efd66a66d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立健全城市管理应急响应机制，做好应急避难场所、设施设备管理和应急物资储备，加强专业应急救援力量建设，提高城市应急保障能力。
并列四项任务
-/
def check_750efd66a66d_39 : Rule := ⟨"市、县（市、区）人民政府", "建立健全城市管理应急响应机制", "做好应急避难场所、设施设备管理和应急物资储备", ["加强专业应急救援力量建设", "提高城市应急保障能力"]⟩
theorem rule_750efd66a66d_39 (x : Record) :
    review check_750efd66a66d_39 x = .missing ↔ gap check_750efd66a66d_39 x :=
  missing_iff check_750efd66a66d_39 x
example : tests check_750efd66a66d_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十五条（节选）　市、县（市、区）人民政府和精神文明建设指导机构应当组织开展文明城市、文明单位、文明村镇、文明校园、文明家庭等精神文明创建活动，推动文明行为促进工作。
并列两项任务
-/
def check_fadb820f5d6d_35 : Rule := ⟨"市、县（市、区）人民政府和精神文明建设指导机构", "组织开展文明城市、文明单位、文明村镇、文明校园、文明家庭等精神文明创建活动", "推动文明行为促进工作", []⟩
theorem rule_fadb820f5d6d_35 (x : Record) :
    review check_fadb820f5d6d_35 x = .missing ↔ gap check_fadb820f5d6d_35 x :=
  missing_iff check_fadb820f5d6d_35 x
example : tests check_fadb820f5d6d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十六条（节选）　市、县（市、区）人民政府和精神文明建设指导机构应当整合公共服务资源，建设覆盖城乡的新时代文明实践中心（所、站）等平台，组织开展文明实践活动，培育具有地方特色的文明品牌。
并列四项任务
-/
def check_fadb820f5d6d_36 : Rule := ⟨"市、县（市、区）人民政府和精神文明建设指导机构", "整合公共服务资源", "建设覆盖城乡的新时代文明实践中心（所、站）等平台", ["组织开展文明实践活动", "培育具有地方特色的文明品牌"]⟩
theorem rule_fadb820f5d6d_36 (x : Record) :
    review check_fadb820f5d6d_36 x = .missing ↔ gap check_fadb820f5d6d_36 x :=
  missing_iff check_fadb820f5d6d_36 x
example : tests check_fadb820f5d6d_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第四条（节选）　市、县（市、区）人民政府应当统筹推进既有住宅加装电梯工作，建立健全部门协作机制，制定支持政策并督促落实，协调解决工作推进中的重大问题。
并列四项任务
-/
def check_d9457914818a_4 : Rule := ⟨"市、县（市、区）人民政府", "统筹推进既有住宅加装电梯工作", "建立健全部门协作机制", ["制定支持政策并督促落实", "协调解决工作推进中的重大问题"]⟩
theorem rule_d9457914818a_4 (x : Record) :
    review check_d9457914818a_4 x = .missing ↔ gap check_d9457914818a_4 x :=
  missing_iff check_d9457914818a_4 x
example : tests check_d9457914818a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立健全加装电梯工作投诉、举报制度，收集对加装电梯工作的意见和建议，督促相关单位依法处理。
并列三项任务
-/
def check_d9457914818a_23 : Rule := ⟨"市、县（市、区）人民政府", "建立健全加装电梯工作投诉、举报制度", "收集对加装电梯工作的意见和建议", ["督促相关单位依法处理"]⟩
theorem rule_d9457914818a_23 (x : Record) :
    review check_d9457914818a_23 x = .missing ↔ gap check_d9457914818a_23 x :=
  missing_iff check_d9457914818a_23 x
example : tests check_d9457914818a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第二十七条（节选）　市、县（市、区）人民政府住房、城乡建设、市场监督管理等部门应当建立健全既有住宅加装电梯守信联合激励和失信联合惩戒机制，强化对相关单位和从业人员的监督管理，优化加装电梯市场环境。
并列三项任务
-/
def check_d9457914818a_27 : Rule := ⟨"市、县（市、区）人民政府住房、城乡建设、市场监督管理等部门", "建立健全既有住宅加装电梯守信联合激励和失信联合惩戒机制", "强化对相关单位和从业人员的监督管理", ["优化加装电梯市场环境"]⟩
theorem rule_d9457914818a_27 (x : Record) :
    review check_d9457914818a_27 x = .missing ↔ gap check_d9457914818a_27 x :=
  missing_iff check_d9457914818a_27 x
example : tests check_d9457914818a_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十二条（节选）　市、流域区（县）人民政府应当加强淦河流域畜禽养殖的监督管理，明确畜禽规模以下养殖者污染治理要求和责任，推进畜禽养殖废弃物综合利用和无害化处理。
并列三项任务
-/
def check_a89886fb643f_12 : Rule := ⟨"市、流域区（县）人民政府", "加强淦河流域畜禽养殖的监督管理", "明确畜禽规模以下养殖者污染治理要求和责任", ["推进畜禽养殖废弃物综合利用和无害化处理"]⟩
theorem rule_a89886fb643f_12 (x : Record) :
    review check_a89886fb643f_12 x = .missing ↔ gap check_a89886fb643f_12 x :=
  missing_iff check_a89886fb643f_12 x
example : tests check_a89886fb643f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十七条（节选）　市人民政府应当组织生态环境、自然资源和城乡建设等主管部门和流域区（县）人民政府编制淦河流域生态环境保护与修复规划，统筹实施生态环境保护与修复工程，提高生态系统和资源环境承载能力。
并列三项任务
-/
def check_a89886fb643f_17 : Rule := ⟨"市人民政府", "组织生态环境、自然资源和城乡建设等主管部门和流域区（县）人民政府编制淦河流域生态环境保护与修复规划", "统筹实施生态环境保护与修复工程", ["提高生态系统和资源环境承载能力"]⟩
theorem rule_a89886fb643f_17 (x : Record) :
    review check_a89886fb643f_17 x = .missing ↔ gap check_a89886fb643f_17 x :=
  missing_iff check_a89886fb643f_17 x
example : tests check_a89886fb643f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十八条（节选）　市、流域区（县）人民政府应当采取建设水源涵养林、保护天然林等措施，推进淦河源头、饮用水水源地生态环境修复。
并列两项任务
-/
def check_a89886fb643f_18 : Rule := ⟨"市、流域区（县）人民政府", "采取建设水源涵养林、保护天然林等措施", "推进淦河源头、饮用水水源地生态环境修复", []⟩
theorem rule_a89886fb643f_18 (x : Record) :
    review check_a89886fb643f_18 x = .missing ↔ gap check_a89886fb643f_18 x :=
  missing_iff check_a89886fb643f_18 x
example : tests check_a89886fb643f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十四条（节选）　市、流域区（县）人民政府应当统筹新型城镇化和乡村振兴，推进城乡基础设施建设和产业发展，健全基本公共服务体系，改善城乡人居环境，促进淦河流域城乡融合发展。
并列五项任务
-/
def check_a89886fb643f_24 : Rule := ⟨"市、流域区（县）人民政府", "统筹新型城镇化和乡村振兴", "推进城乡基础设施建设和产业发展", ["健全基本公共服务体系", "改善城乡人居环境", "促进淦河流域城乡融合发展"]⟩
theorem rule_a89886fb643f_24 (x : Record) :
    review check_a89886fb643f_24 x = .missing ↔ gap check_a89886fb643f_24 x :=
  missing_iff check_a89886fb643f_24 x
example : tests check_a89886fb643f_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十六条（节选）　市、流域区（县）人民政府应当加快海绵城市建设，完善淦河流域防洪抗旱减灾体系，提高水旱灾害防御能力。
并列三项任务
-/
def check_a89886fb643f_26 : Rule := ⟨"市、流域区（县）人民政府", "加快海绵城市建设", "完善淦河流域防洪抗旱减灾体系", ["提高水旱灾害防御能力"]⟩
theorem rule_a89886fb643f_26 (x : Record) :
    review check_a89886fb643f_26 x = .missing ↔ gap check_a89886fb643f_26 x :=
  missing_iff check_a89886fb643f_26 x
example : tests check_a89886fb643f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第六条（节选）　市人民政府应当建立健全西凉湖流域生态补偿机制，实施生态保护和修复奖励政策，加大生态补偿资金投入，督促流域县（市、区）人民政府落实生态保护补偿资金。
并列四项任务
-/
def check_d9d13e4a2565_6 : Rule := ⟨"市人民政府", "建立健全西凉湖流域生态补偿机制", "实施生态保护和修复奖励政策", ["加大生态补偿资金投入", "督促流域县（市、区）人民政府落实生态保护补偿资金"]⟩
theorem rule_d9d13e4a2565_6 (x : Record) :
    review check_d9d13e4a2565_6 x = .missing ↔ gap check_d9d13e4a2565_6 x :=
  missing_iff check_d9d13e4a2565_6 x
example : tests check_d9d13e4a2565_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十三条（节选）　市、流域县（市、区）人民政府应当加强西凉湖流域畜禽养殖的监督管理，明确畜禽规模以下养殖者污染治理要求和责任，推进畜禽养殖废弃物综合利用和无害化处理。
并列三项任务
-/
def check_d9d13e4a2565_13 : Rule := ⟨"市、流域县（市、区）人民政府", "加强西凉湖流域畜禽养殖的监督管理", "明确畜禽规模以下养殖者污染治理要求和责任", ["推进畜禽养殖废弃物综合利用和无害化处理"]⟩
theorem rule_d9d13e4a2565_13 (x : Record) :
    review check_d9d13e4a2565_13 x = .missing ↔ gap check_d9d13e4a2565_13 x :=
  missing_iff check_d9d13e4a2565_13 x
example : tests check_d9d13e4a2565_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十七条（节选）　市、流域县（市、区）人民政府应当组织开展西凉湖流域生物多样性保护，构建生物多样性调查、监测和评估体系，建立健全生物物种资源数据库，优化生物多样性保护空间格局。
并列四项任务
-/
def check_d9d13e4a2565_17 : Rule := ⟨"市、流域县（市、区）人民政府", "组织开展西凉湖流域生物多样性保护", "构建生物多样性调查、监测和评估体系", ["建立健全生物物种资源数据库", "优化生物多样性保护空间格局"]⟩
theorem rule_d9d13e4a2565_17 (x : Record) :
    review check_d9d13e4a2565_17 x = .missing ↔ gap check_d9d13e4a2565_17 x :=
  missing_iff check_d9d13e4a2565_17 x
example : tests check_d9d13e4a2565_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第二十七条（节选）　市、流域县（市）人民政府农业农村、生态环境主管部门应当加强化肥农药使用指导、服务工作，制定化肥农药使用过程中环境保护和污染防治的技术指导，引导化肥农药减量增效，推进农业绿色发展。
并列四项任务
-/
def check_4f9ed77475b2_27 : Rule := ⟨"市、流域县（市）人民政府农业农村、生态环境主管部门", "加强化肥农药使用指导、服务工作", "制定化肥农药使用过程中环境保护和污染防治的技术指导", ["引导化肥农药减量增效", "推进农业绿色发展"]⟩
theorem rule_4f9ed77475b2_27 (x : Record) :
    review check_4f9ed77475b2_27 x = .missing ↔ gap check_4f9ed77475b2_27 x :=
  missing_iff check_4f9ed77475b2_27 x
example : tests check_4f9ed77475b2_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十一条（节选）　市、流域县（市）人民政府应当建立健全城乡生活垃圾分类投放、收集、运输和处理体系，实行城乡生活垃圾减量化、资源化、无害化处理。
并列两项任务
-/
def check_4f9ed77475b2_31 : Rule := ⟨"市、流域县（市）人民政府", "建立健全城乡生活垃圾分类投放、收集、运输和处理体系", "实行城乡生活垃圾减量化、资源化、无害化处理", []⟩
theorem rule_4f9ed77475b2_31 (x : Record) :
    review check_4f9ed77475b2_31 x = .missing ↔ gap check_4f9ed77475b2_31 x :=
  missing_iff check_4f9ed77475b2_31 x
example : tests check_4f9ed77475b2_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十五条（节选）　市、流域县（市）人民政府应当统筹陆水流域山水林田湖草系统保护工作，建立健全水生态环境保护与修复长效机制，提高流域生态环境承载能力。
并列三项任务
-/
def check_4f9ed77475b2_35 : Rule := ⟨"市、流域县（市）人民政府", "统筹陆水流域山水林田湖草系统保护工作", "建立健全水生态环境保护与修复长效机制", ["提高流域生态环境承载能力"]⟩
theorem rule_4f9ed77475b2_35 (x : Record) :
    review check_4f9ed77475b2_35 x = .missing ↔ gap check_4f9ed77475b2_35 x :=
  missing_iff check_4f9ed77475b2_35 x
example : tests check_4f9ed77475b2_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
