import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第七条（节选）　中医药行业组织应当建立健全行业规范，加强行业自律，维护行业合法权益，组织开展行业交流。
并列四项任务
-/
def check_e13ee705a9d1_7 : Rule := ⟨"中医药行业组织", "建立健全行业规范", "加强行业自律", ["维护行业合法权益", "组织开展行业交流"]⟩
theorem rule_e13ee705a9d1_7 (x : Record) :
    review check_e13ee705a9d1_7 x = .missing ↔ gap check_e13ee705a9d1_7 x :=
  missing_iff check_e13ee705a9d1_7 x
example : tests check_e13ee705a9d1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第二十四条（节选）　省人民政府应当组织制定吉林特色农产品、畜禽产品标准规范，引导和支持涉农企业、农民专业合作社、家庭农场、种养户、加工户实行标准化生产。
并列两项任务
-/
def check_445e192f3103_24 : Rule := ⟨"省人民政府", "组织制定吉林特色农产品、畜禽产品标准规范", "引导和支持涉农企业、农民专业合作社、家庭农场、种养户、加工户实行标准化生产", []⟩
theorem rule_445e192f3103_24 (x : Record) :
    review check_445e192f3103_24 x = .missing ↔ gap check_445e192f3103_24 x :=
  missing_iff check_445e192f3103_24 x
example : tests check_445e192f3103_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第三十五条（节选）　各级人民政府应当推动通过土地流转、土地入股、土地托管、代耕代种、联耕联种等多种形式发展适度规模经营，统筹兼顾培育新型农业经营主体和扶持小农户；
并列两项任务
-/
def check_445e192f3103_35 : Rule := ⟨"各级人民政府", "推动通过土地流转、土地入股、土地托管、代耕代种、联耕联种等多种形式发展适度规模经营", "统筹兼顾培育新型农业经营主体和扶持小农户", []⟩
theorem rule_445e192f3103_35 (x : Record) :
    review check_445e192f3103_35 x = .missing ↔ gap check_445e192f3103_35 x :=
  missing_iff check_445e192f3103_35 x
example : tests check_445e192f3103_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第三十八条（节选）　各级人民政府应当培育和发展农业职业经理人，加强农业职业经理人教育培训、评价管理；
并列两项任务
-/
def check_445e192f3103_38 : Rule := ⟨"各级人民政府", "培育和发展农业职业经理人", "加强农业职业经理人教育培训、评价管理", []⟩
theorem rule_445e192f3103_38 (x : Record) :
    review check_445e192f3103_38 x = .missing ↔ gap check_445e192f3103_38 x :=
  missing_iff check_445e192f3103_38 x
example : tests check_445e192f3103_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第六十二条（节选）　有关部门应当统筹县乡机关工作人员待遇，提高乡镇机关工作人员补贴标准，保障乡镇机关工作人员收入水平适当提升；
并列三项任务
-/
def check_445e192f3103_62 : Rule := ⟨"有关部门", "统筹县乡机关工作人员待遇", "提高乡镇机关工作人员补贴标准", ["保障乡镇机关工作人员收入水平适当提升"]⟩
theorem rule_445e192f3103_62 (x : Record) :
    review check_445e192f3103_62 x = .missing ↔ gap check_445e192f3103_62 x :=
  missing_iff check_445e192f3103_62 x
example : tests check_445e192f3103_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第六十七条（节选）　各级人民政府应当推进法治乡村建设，开展民主法治示范村创建和法治宣传教育；
并列两项任务
-/
def check_445e192f3103_67 : Rule := ⟨"各级人民政府", "推进法治乡村建设", "开展民主法治示范村创建和法治宣传教育", []⟩
theorem rule_445e192f3103_67 (x : Record) :
    review check_445e192f3103_67 x = .missing ↔ gap check_445e192f3103_67 x :=
  missing_iff check_445e192f3103_67 x
example : tests check_445e192f3103_67 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第十二条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府及其有关部门应当健全人参育繁推体系，加强种质资源保护、种质资源创新和良种选育。
并列两项任务
-/
def check_2e4d9cf7473b_12 : Rule := ⟨"省人民政府和有关的市（州）、县（市、区）人民政府及其有关部门", "健全人参育繁推体系", "加强种质资源保护、种质资源创新和良种选育", []⟩
theorem rule_2e4d9cf7473b_12 (x : Record) :
    review check_2e4d9cf7473b_12 x = .missing ↔ gap check_2e4d9cf7473b_12 x :=
  missing_iff check_2e4d9cf7473b_12 x
example : tests check_2e4d9cf7473b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十五条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府应当鼓励和支持农民专业合作经济组织和人参行业协会的发展，发挥农民专业合作经济组织和人参行业协会自律作用，促进人参产业健康发展。
并列三项任务
-/
def check_2e4d9cf7473b_35 : Rule := ⟨"省人民政府和有关的市（州）、县（市、区）人民政府", "鼓励和支持农民专业合作经济组织和人参行业协会的发展", "发挥农民专业合作经济组织和人参行业协会自律作用", ["促进人参产业健康发展"]⟩
theorem rule_2e4d9cf7473b_35 (x : Record) :
    review check_2e4d9cf7473b_35 x = .missing ↔ gap check_2e4d9cf7473b_35 x :=
  missing_iff check_2e4d9cf7473b_35 x
example : tests check_2e4d9cf7473b_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第四十四条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府应当鼓励和支持人参加工经营企业建立健全营销网络体系，拓宽网络销售渠道，加强线下实体平台建设。
并列三项任务
-/
def check_2e4d9cf7473b_44 : Rule := ⟨"省人民政府和有关的市（州）、县（市、区）人民政府", "鼓励和支持人参加工经营企业建立健全营销网络体系", "拓宽网络销售渠道", ["加强线下实体平台建设"]⟩
theorem rule_2e4d9cf7473b_44 (x : Record) :
    review check_2e4d9cf7473b_44 x = .missing ↔ gap check_2e4d9cf7473b_44 x :=
  missing_iff check_2e4d9cf7473b_44 x
example : tests check_2e4d9cf7473b_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第六十一条（节选）　县级以上人民政府和有关部门应当加强企业上市培育，支持符合产业政策导向、技术含量高、具有发展潜力的企业上市挂牌融资，扩大直接融资规模；
并列三项任务
-/
def check_f3f86511181f_61 : Rule := ⟨"县级以上人民政府和有关部门", "加强企业上市培育", "支持符合产业政策导向、技术含量高、具有发展潜力的企业上市挂牌融资", ["扩大直接融资规模"]⟩
theorem rule_f3f86511181f_61 (x : Record) :
    review check_f3f86511181f_61 x = .missing ↔ gap check_f3f86511181f_61 x :=
  missing_iff check_f3f86511181f_61 x
example : tests check_f3f86511181f_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第十七条（节选）　县级以上人民政府及其有关部门、人民团体、企事业单位和其他社会组织应当开展全民阅读公益宣传，引导公民树立终身阅读理念。
并列两项任务
-/
def check_e2c4a707c4fe_17 : Rule := ⟨"县级以上人民政府及其有关部门、人民团体、企事业单位和其他社会组织", "开展全民阅读公益宣传", "引导公民树立终身阅读理念", []⟩
theorem rule_e2c4a707c4fe_17 (x : Record) :
    review check_e2c4a707c4fe_17 x = .missing ↔ gap check_e2c4a707c4fe_17 x :=
  missing_iff check_e2c4a707c4fe_17 x
example : tests check_e2c4a707c4fe_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第十八条（节选）　各类学校应当设置阅读场所，提供阅读条件。
并列两项任务
-/
def check_e2c4a707c4fe_18 : Rule := ⟨"各类学校", "设置阅读场所", "提供阅读条件", []⟩
theorem rule_e2c4a707c4fe_18 (x : Record) :
    review check_e2c4a707c4fe_18 x = .missing ↔ gap check_e2c4a707c4fe_18 x :=
  missing_iff check_e2c4a707c4fe_18 x
example : tests check_e2c4a707c4fe_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三十二条（节选）　公路管理机构、公路经营企业应当设立养护公告牌，公示养护单位、养护作业单位的名称、养护路段、养护类别和联系方式。
并列两项任务
-/
def check_7a7bb120f123_32 : Rule := ⟨"公路管理机构、公路经营企业", "设立养护公告牌", "公示养护单位、养护作业单位的名称、养护路段、养护类别和联系方式", []⟩
theorem rule_7a7bb120f123_32 (x : Record) :
    review check_7a7bb120f123_32 x = .missing ↔ gap check_7a7bb120f123_32 x :=
  missing_iff check_7a7bb120f123_32 x
example : tests check_7a7bb120f123_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第六十七条（节选）　家庭服务机构应当建立家庭服务员工作档案，建立服务质量跟踪管理制度。
并列两项任务
-/
def check_7b8e5a0b6768_67 : Rule := ⟨"家庭服务机构", "建立家庭服务员工作档案", "建立服务质量跟踪管理制度", []⟩
theorem rule_7b8e5a0b6768_67 (x : Record) :
    review check_7b8e5a0b6768_67 x = .missing ↔ gap check_7b8e5a0b6768_67 x :=
  missing_iff check_7b8e5a0b6768_67 x
example : tests check_7b8e5a0b6768_67 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十三条（节选）　农村公路建设项目的建设、设计、施工和监理单位应当明确安全和质量管理责任，落实安全和质量保证措施。
并列两项任务
-/
def check_2bc483dbde76_13 : Rule := ⟨"农村公路建设项目的建设、设计、施工和监理单位", "明确安全和质量管理责任", "落实安全和质量保证措施", []⟩
theorem rule_2bc483dbde76_13 (x : Record) :
    review check_2bc483dbde76_13 x = .missing ↔ gap check_2bc483dbde76_13 x :=
  missing_iff check_2bc483dbde76_13 x
example : tests check_2bc483dbde76_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十六条（节选）　村民委员会应当引导村民自觉护路，维护农村公路的路容、路貌。
并列两项任务
-/
def check_2bc483dbde76_16 : Rule := ⟨"村民委员会", "引导村民自觉护路", "维护农村公路的路容、路貌", []⟩
theorem rule_2bc483dbde76_16 (x : Record) :
    review check_2bc483dbde76_16 x = .missing ↔ gap check_2bc483dbde76_16 x :=
  missing_iff check_2bc483dbde76_16 x
example : tests check_2bc483dbde76_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第三十四条（节选）　县级以上人民政府应当建立危险废物污染环境公共监测预警机制，组织制定预警方案；
并列两项任务
-/
def check_d09ea93f6dae_34 : Rule := ⟨"县级以上人民政府", "建立危险废物污染环境公共监测预警机制", "组织制定预警方案", []⟩
theorem rule_d09ea93f6dae_34 (x : Record) :
    review check_d09ea93f6dae_34 x = .missing ↔ gap check_d09ea93f6dae_34 x :=
  missing_iff check_d09ea93f6dae_34 x
example : tests check_d09ea93f6dae_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第三十九条（节选）　生态环境主管部门及其他有关部门、公安机关和人民检察院、人民法院应当开展协作，建立线索通报、案件移送、资源共享和信息发布等工作机制。
并列两项任务
-/
def check_d09ea93f6dae_39 : Rule := ⟨"生态环境主管部门及其他有关部门、公安机关和人民检察院、人民法院", "开展协作", "建立线索通报、案件移送、资源共享和信息发布等工作机制", []⟩
theorem rule_d09ea93f6dae_39 (x : Record) :
    review check_d09ea93f6dae_39 x = .missing ↔ gap check_d09ea93f6dae_39 x :=
  missing_iff check_d09ea93f6dae_39 x
example : tests check_d09ea93f6dae_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第四十条（节选）　省人民政府应当组织市（州）、县（市、区）人民政府建立危险废物污染环境防治联动和协商机制，加强区域合作和协调配合，研究解决区域危险废物污染环境防治有关问题。
并列三项任务
-/
def check_d09ea93f6dae_40 : Rule := ⟨"省人民政府", "组织市（州）、县（市、区）人民政府建立危险废物污染环境防治联动和协商机制", "加强区域合作和协调配合", ["研究解决区域危险废物污染环境防治有关问题"]⟩
theorem rule_d09ea93f6dae_40 (x : Record) :
    review check_d09ea93f6dae_40 x = .missing ↔ gap check_d09ea93f6dae_40 x :=
  missing_iff check_d09ea93f6dae_40 x
example : tests check_d09ea93f6dae_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十三条（节选）　历史文化名城、名镇、名村以及历史文化街区、历史地段的保护责任人应当组织相关部门制定应急处置预案，提高防灾、减灾、救灾能力。
并列两项任务
-/
def check_cb72b751a051_33 : Rule := ⟨"历史文化名城、名镇、名村以及历史文化街区、历史地段的保护责任人", "组织相关部门制定应急处置预案", "提高防灾、减灾、救灾能力", []⟩
theorem rule_cb72b751a051_33 (x : Record) :
    review check_cb72b751a051_33 x = .missing ↔ gap check_cb72b751a051_33 x :=
  missing_iff check_cb72b751a051_33 x
example : tests check_cb72b751a051_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十六条（节选）　人大常委会应当加强备案审查队伍建设，配备专业人员，探索完善备案审查机制和方式方法，提高备案审查能力和工作质量。
并列四项任务
-/
def check_cb0b626188a9_46 : Rule := ⟨"人大常委会", "加强备案审查队伍建设", "配备专业人员", ["探索完善备案审查机制和方式方法", "提高备案审查能力和工作质量"]⟩
theorem rule_cb0b626188a9_46 (x : Record) :
    review check_cb0b626188a9_46 x = .missing ↔ gap check_cb0b626188a9_46 x :=
  missing_iff check_cb0b626188a9_46 x
example : tests check_cb0b626188a9_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十九条（节选）　人大常委会应当加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，推动备案审查工作高质量发展。
并列两项任务
-/
def check_cb0b626188a9_49 : Rule := ⟨"人大常委会", "加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督", "推动备案审查工作高质量发展", []⟩
theorem rule_cb0b626188a9_49 (x : Record) :
    review check_cb0b626188a9_49 x = .missing ↔ gap check_cb0b626188a9_49 x :=
  missing_iff check_cb0b626188a9_49 x
example : tests check_cb0b626188a9_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第十四条（节选）　人大常委会应当运用执法检查、听取和审议专项工作报告、专题询问、组织代表视察和专题调研等方式，加强对决议、决定贯彻实施情况的监督。
并列两项任务
-/
def check_f34db8474072_14 : Rule := ⟨"人大常委会", "运用执法检查、听取和审议专项工作报告、专题询问、组织代表视察和专题调研等方式", "加强对决议、决定贯彻实施情况的监督", []⟩
theorem rule_f34db8474072_14 (x : Record) :
    review check_f34db8474072_14 x = .missing ↔ gap check_f34db8474072_14 x :=
  missing_iff check_f34db8474072_14 x
example : tests check_f34db8474072_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第十六条（节选）　哲学社会科学类的学会、协会、研究会等社会组织应当发挥自身优势，开展哲学社会科学普及活动。
并列两项任务
-/
def check_1496b6826732_16 : Rule := ⟨"哲学社会科学类的学会、协会、研究会等社会组织", "发挥自身优势", "开展哲学社会科学普及活动", []⟩
theorem rule_1496b6826732_16 (x : Record) :
    review check_1496b6826732_16 x = .missing ↔ gap check_1496b6826732_16 x :=
  missing_iff check_1496b6826732_16 x
example : tests check_1496b6826732_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第四条（节选）　省人民政府应当建立健全地方金融监督管理体制，完善地方政府金融工作议事协调机制，统筹地方金融改革发展稳定重大事项，协调解决地方金融监督管理、金融风险防范与处置工作中的重大问题，落实属地金融监督管理责任、金融风险防范与处置责任以及处置非法集资第一责任人的责任，并接受国务院金融稳定发展委员会的指导和监督。
并列六项任务
-/
def check_3654ed5b08b4_4 : Rule := ⟨"省人民政府", "建立健全地方金融监督管理体制", "完善地方政府金融工作议事协调机制", ["统筹地方金融改革发展稳定重大事项", "协调解决地方金融监督管理、金融风险防范与处置工作中的重大问题", "落实属地金融监督管理责任、金融风险防范与处置责任以及处置非法集资第一责任人的责任", "并接受国务院金融稳定发展委员会的指导和监督"]⟩
theorem rule_3654ed5b08b4_4 (x : Record) :
    review check_3654ed5b08b4_4 x = .missing ↔ gap check_3654ed5b08b4_4 x :=
  missing_iff check_3654ed5b08b4_4 x
example : tests check_3654ed5b08b4_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第十八条（节选）　地方金融组织应当建立方便快捷的争议处理机制，完善投诉处理程序，妥善处理与金融消费者的争议。
并列三项任务
-/
def check_3654ed5b08b4_18 : Rule := ⟨"地方金融组织", "建立方便快捷的争议处理机制", "完善投诉处理程序", ["妥善处理与金融消费者的争议"]⟩
theorem rule_3654ed5b08b4_18 (x : Record) :
    review check_3654ed5b08b4_18 x = .missing ↔ gap check_3654ed5b08b4_18 x :=
  missing_iff check_3654ed5b08b4_18 x
example : tests check_3654ed5b08b4_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第十一条（节选）　省人民政府城乡规划主管部门应当建立城乡规划监测系统，加强对全省城乡规划实施的动态监督管理。
并列两项任务
-/
def check_65f2c8c814b3_11 : Rule := ⟨"省人民政府城乡规划主管部门", "建立城乡规划监测系统", "加强对全省城乡规划实施的动态监督管理", []⟩
theorem rule_65f2c8c814b3_11 (x : Record) :
    review check_65f2c8c814b3_11 x = .missing ↔ gap check_65f2c8c814b3_11 x :=
  missing_iff check_65f2c8c814b3_11 x
example : tests check_65f2c8c814b3_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第六条（节选）　城市交通运输主管部门应当制定城市公共客运服务规范，提高行业服务质量。
并列两项任务
-/
def check_4f7b9d5e80c3_6 : Rule := ⟨"城市交通运输主管部门", "制定城市公共客运服务规范", "提高行业服务质量", []⟩
theorem rule_4f7b9d5e80c3_6 (x : Record) :
    review check_4f7b9d5e80c3_6 x = .missing ↔ gap check_4f7b9d5e80c3_6 x :=
  missing_iff check_4f7b9d5e80c3_6 x
example : tests check_4f7b9d5e80c3_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十二条（节选）　省、市（州）人民政府城市市容和环境卫生主管部门应当制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，发布生活垃圾分类指导目录，加强监督管理。
并列三项任务
-/
def check_fc175734a1ee_42 : Rule := ⟨"省、市（州）人民政府城市市容和环境卫生主管部门", "制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范", "发布生活垃圾分类指导目录", ["加强监督管理"]⟩
theorem rule_fc175734a1ee_42 (x : Record) :
    review check_fc175734a1ee_42 x = .missing ↔ gap check_fc175734a1ee_42 x :=
  missing_iff check_fc175734a1ee_42 x
example : tests check_fc175734a1ee_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第三十八条（节选）　省人民政府生态环境、水行政等有关部门以及流域、区域有关人民政府应当建立健全执法协作机制，提高跨界城镇饮用水水源污染防治监督管理水平。
并列两项任务
-/
def check_38d11e89674b_38 : Rule := ⟨"省人民政府生态环境、水行政等有关部门以及流域、区域有关人民政府", "建立健全执法协作机制", "提高跨界城镇饮用水水源污染防治监督管理水平", []⟩
theorem rule_38d11e89674b_38 (x : Record) :
    review check_38d11e89674b_38 x = .missing ↔ gap check_38d11e89674b_38 x :=
  missing_iff check_38d11e89674b_38 x
example : tests check_38d11e89674b_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第十三条（节选）　司法行政机关应当指导人民调解、行政调解、行业性专业性调解工作，推动调解组织和调解员队伍建设；
并列两项任务
-/
def check_7e9aa5386f95_13 : Rule := ⟨"司法行政机关", "指导人民调解、行政调解、行业性专业性调解工作", "推动调解组织和调解员队伍建设", []⟩
theorem rule_7e9aa5386f95_13 (x : Record) :
    review check_7e9aa5386f95_13 x = .missing ↔ gap check_7e9aa5386f95_13 x :=
  missing_iff check_7e9aa5386f95_13 x
example : tests check_7e9aa5386f95_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三条（节选）　省人民政府应当推进数据要素治理体系建设，推动构建政府监管与市场自律、法治与行业自治协同的数据要素治理模式。
并列两项任务
-/
def check_d64efb7df639_3 : Rule := ⟨"省人民政府", "推进数据要素治理体系建设", "推动构建政府监管与市场自律、法治与行业自治协同的数据要素治理模式", []⟩
theorem rule_d64efb7df639_3 (x : Record) :
    review check_d64efb7df639_3 x = .missing ↔ gap check_d64efb7df639_3 x :=
  missing_iff check_d64efb7df639_3 x
example : tests check_d64efb7df639_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十六条（节选）　县级以上地方各级人民代表大会常务委员会应当建立健全联系代表制度，加强同本级人民代表大会代表的联系，组织本级人民代表大会代表和受委托的上级人民代表大会代表开展活动，扩大代表对本级人民代表大会常务委员会组织活动的参与范围。
并列四项任务
-/
def check_1ff4c66268bc_46 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会", "建立健全联系代表制度", "加强同本级人民代表大会代表的联系", ["组织本级人民代表大会代表和受委托的上级人民代表大会代表开展活动", "扩大代表对本级人民代表大会常务委员会组织活动的参与范围"]⟩
theorem rule_1ff4c66268bc_46 (x : Record) :
    review check_1ff4c66268bc_46 x = .missing ↔ gap check_1ff4c66268bc_46 x :=
  missing_iff check_1ff4c66268bc_46 x
example : tests check_1ff4c66268bc_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第十七条（节选）　各级农业技术推广机构应当建立健全岗位责任制，实行目标管理；
并列两项任务
-/
def check_d713a09afa9a_17 : Rule := ⟨"各级农业技术推广机构", "建立健全岗位责任制", "实行目标管理", []⟩
theorem rule_d713a09afa9a_17 (x : Record) :
    review check_d713a09afa9a_17 x = .missing ↔ gap check_d713a09afa9a_17 x :=
  missing_iff check_d713a09afa9a_17 x
example : tests check_d713a09afa9a_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十一条（节选）　各级人民政府应当采取措施，保障和改善从事农业技术推广工作的专业技术人员的工作条件和生活条件；
并列两项任务
-/
def check_d713a09afa9a_21 : Rule := ⟨"各级人民政府", "采取措施", "保障和改善从事农业技术推广工作的专业技术人员的工作条件和生活条件", []⟩
theorem rule_d713a09afa9a_21 (x : Record) :
    review check_d713a09afa9a_21 x = .missing ↔ gap check_d713a09afa9a_21 x :=
  missing_iff check_d713a09afa9a_21 x
example : tests check_d713a09afa9a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第十条（节选）　档案主管部门应当制定档案人才教育培训计划，组织开展教育培训，健全档案专家选拔、培养、使用、管理机制。
并列三项任务
-/
def check_beb67fa0e75a_10 : Rule := ⟨"档案主管部门", "制定档案人才教育培训计划", "组织开展教育培训", ["健全档案专家选拔、培养、使用、管理机制"]⟩
theorem rule_beb67fa0e75a_10 (x : Record) :
    review check_beb67fa0e75a_10 x = .missing ↔ gap check_beb67fa0e75a_10 x :=
  missing_iff check_beb67fa0e75a_10 x
example : tests check_beb67fa0e75a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第二十三条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案安全管理制度，制定安全风险管控措施和应急处置预案，定期组织应急演练，提高档案安全应急处置能力。
并列四项任务
-/
def check_beb67fa0e75a_23 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "建立健全档案安全管理制度", "制定安全风险管控措施和应急处置预案", ["定期组织应急演练", "提高档案安全应急处置能力"]⟩
theorem rule_beb67fa0e75a_23 (x : Record) :
    review check_beb67fa0e75a_23 x = .missing ↔ gap check_beb67fa0e75a_23 x :=
  missing_iff check_beb67fa0e75a_23 x
example : tests check_beb67fa0e75a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二十二条（节选）　省、辖有自治县的市人民政府应当加大对民族自治地方文化、体育方面的资金投入，支持、帮助民族自治地方发展民族文化、体育事业。
并列两项任务
-/
def check_a412bed22c86_22 : Rule := ⟨"省、辖有自治县的市人民政府", "加大对民族自治地方文化、体育方面的资金投入", "支持、帮助民族自治地方发展民族文化、体育事业", []⟩
theorem rule_a412bed22c86_22 (x : Record) :
    review check_a412bed22c86_22 x = .missing ↔ gap check_a412bed22c86_22 x :=
  missing_iff check_a412bed22c86_22 x
example : tests check_a412bed22c86_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五条（节选）　县级以上人民政府应当组织公安、建设、规划、交通运输等有关部门根据城乡建设总体规划，编制道路交通规划、道路交通安全管理规划，并组织实施；
并列三项任务
-/
def check_cf489207f45e_5 : Rule := ⟨"县级以上人民政府", "组织公安、建设、规划、交通运输等有关部门根据城乡建设总体规划", "编制道路交通规划、道路交通安全管理规划", ["并组织实施"]⟩
theorem rule_cf489207f45e_5 (x : Record) :
    review check_cf489207f45e_5 x = .missing ↔ gap check_cf489207f45e_5 x :=
  missing_iff check_cf489207f45e_5 x
example : tests check_cf489207f45e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、其他组织应当鼓励和支持志愿服务活动，宣传志愿服务精神，维护志愿者和志愿服务组织的合法权益。
并列三项任务
-/
def check_00447b73b3b8_6 : Rule := ⟨"国家机关、社会团体、企业事业单位、其他组织", "鼓励和支持志愿服务活动", "宣传志愿服务精神", ["维护志愿者和志愿服务组织的合法权益"]⟩
theorem rule_00447b73b3b8_6 (x : Record) :
    review check_00447b73b3b8_6 x = .missing ↔ gap check_00447b73b3b8_6 x :=
  missing_iff check_00447b73b3b8_6 x
example : tests check_00447b73b3b8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第七条（节选）　县级以上人民政府应当加强城市功能的布局规划，优化道路设置和公共交通设施，保障人行道和非机动车道的连续、畅通；
并列三项任务
-/
def check_d42be48565b9_7 : Rule := ⟨"县级以上人民政府", "加强城市功能的布局规划", "优化道路设置和公共交通设施", ["保障人行道和非机动车道的连续、畅通"]⟩
theorem rule_d42be48565b9_7 (x : Record) :
    review check_d42be48565b9_7 x = .missing ↔ gap check_d42be48565b9_7 x :=
  missing_iff check_d42be48565b9_7 x
example : tests check_d42be48565b9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十三条（节选）　旅游风景主管部门应当加强对旅游事业的管理，教育旅游服务单位和旅游者增强保护意识，遵守保护区管理的有关规定。
并列三项任务
-/
def check_bed2be018281_23 : Rule := ⟨"旅游风景主管部门", "加强对旅游事业的管理", "教育旅游服务单位和旅游者增强保护意识", ["遵守保护区管理的有关规定"]⟩
theorem rule_bed2be018281_23 (x : Record) :
    review check_bed2be018281_23 x = .missing ↔ gap check_bed2be018281_23 x :=
  missing_iff check_bed2be018281_23 x
example : tests check_bed2be018281_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第二十条（节选）　松花江流域县级以上人民政府应当统筹考虑经济社会发展用水需求、节水标准和产业政策，制定本行政区域农业、工业、生活、生态等用水量控制指标。
并列两项任务
-/
def check_d30df981da4e_20 : Rule := ⟨"松花江流域县级以上人民政府", "统筹考虑经济社会发展用水需求、节水标准和产业政策", "制定本行政区域农业、工业、生活、生态等用水量控制指标", []⟩
theorem rule_d30df981da4e_20 (x : Record) :
    review check_d30df981da4e_20 x = .missing ↔ gap check_d30df981da4e_20 x :=
  missing_iff check_d30df981da4e_20 x
example : tests check_d30df981da4e_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第四十四条（节选）　松花江流域县级以上人民政府及其生态环境、水行政、自然资源、农业农村、林业和草原等有关部门应当加强流域水生态保护与修复，推进山水林田湖草沙综合治理，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，建立健全生态保护长效机制。
并列四项任务
-/
def check_d30df981da4e_44 : Rule := ⟨"松花江流域县级以上人民政府及其生态环境、水行政、自然资源、农业农村、林业和草原等有关部门", "加强流域水生态保护与修复", "推进山水林田湖草沙综合治理", ["实行自然恢复为主、自然恢复与人工修复相结合的系统治理", "建立健全生态保护长效机制"]⟩
theorem rule_d30df981da4e_44 (x : Record) :
    review check_d30df981da4e_44 x = .missing ↔ gap check_d30df981da4e_44 x :=
  missing_iff check_d30df981da4e_44 x
example : tests check_d30df981da4e_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十条（节选）　县级以上人民政府应当建立重大科技项目与标准化工作联动机制，支持关键标准研制；
并列两项任务
-/
def check_ba6f621dd53e_10 : Rule := ⟨"县级以上人民政府", "建立重大科技项目与标准化工作联动机制", "支持关键标准研制", []⟩
theorem rule_ba6f621dd53e_10 (x : Record) :
    review check_ba6f621dd53e_10 x = .missing ↔ gap check_ba6f621dd53e_10 x :=
  missing_iff check_ba6f621dd53e_10 x
example : tests check_ba6f621dd53e_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第二十七条（节选）　县级以上人民政府标准化主管部门和有关部门应当采取措施，推动取得良好实施效益且符合地方标准管理要求的团体标准、企业标准转化为地方标准；
并列两项任务
-/
def check_ba6f621dd53e_27 : Rule := ⟨"县级以上人民政府标准化主管部门和有关部门", "采取措施", "推动取得良好实施效益且符合地方标准管理要求的团体标准、企业标准转化为地方标准", []⟩
theorem rule_ba6f621dd53e_27 (x : Record) :
    review check_ba6f621dd53e_27 x = .missing ↔ gap check_ba6f621dd53e_27 x :=
  missing_iff check_ba6f621dd53e_27 x
example : tests check_ba6f621dd53e_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第八条（节选）　各级人民政府应当支持森林防火的科学研究，推广和运用先进技术，提高科学防火灭火能力；
并列三项任务
-/
def check_016e878c4211_8 : Rule := ⟨"各级人民政府", "支持森林防火的科学研究", "推广和运用先进技术", ["提高科学防火灭火能力"]⟩
theorem rule_016e878c4211_8 (x : Record) :
    review check_016e878c4211_8 x = .missing ↔ gap check_016e878c4211_8 x :=
  missing_iff check_016e878c4211_8 x
example : tests check_016e878c4211_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十六条（节选）　林区的中小学校应当开展森林防火知识教育，提高中小学生的森林防火意识。
并列两项任务
-/
def check_016e878c4211_26 : Rule := ⟨"林区的中小学校", "开展森林防火知识教育", "提高中小学生的森林防火意识", []⟩
theorem rule_016e878c4211_26 (x : Record) :
    review check_016e878c4211_26 x = .missing ↔ gap check_016e878c4211_26 x :=
  missing_iff check_016e878c4211_26 x
example : tests check_016e878c4211_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第四条（节选）　县级以上人民政府应当加强对物业管理工作的组织和领导，建立健全物业管理工作综合协调机制和目标责任制；
并列两项任务
-/
def check_98bb4f2a7df6_4 : Rule := ⟨"县级以上人民政府", "加强对物业管理工作的组织和领导", "建立健全物业管理工作综合协调机制和目标责任制", []⟩
theorem rule_98bb4f2a7df6_4 (x : Record) :
    review check_98bb4f2a7df6_4 x = .missing ↔ gap check_98bb4f2a7df6_4 x :=
  missing_iff check_98bb4f2a7df6_4 x
example : tests check_98bb4f2a7df6_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第三十五条（节选）　人民检察院应当加强知识产权民事、刑事、行政案件法律监督，开展知识产权领域的公益诉讼。
并列两项任务
-/
def check_ac3a896e93af_35 : Rule := ⟨"人民检察院", "加强知识产权民事、刑事、行政案件法律监督", "开展知识产权领域的公益诉讼", []⟩
theorem rule_ac3a896e93af_35 (x : Record) :
    review check_ac3a896e93af_35 x = .missing ↔ gap check_ac3a896e93af_35 x :=
  missing_iff check_ac3a896e93af_35 x
example : tests check_ac3a896e93af_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第三十七条（节选）　县级以上知识产权管理部门、有关部门和司法机关应当建立健全知识产权行政保护和司法保护衔接机制，推动知识产权领域行政执法和刑事司法立案标准协调衔接，完善案件移送要求和证据标准，加强在违法线索、监测数据、典型案例等方面信息互通共享。
并列四项任务
-/
def check_ac3a896e93af_37 : Rule := ⟨"县级以上知识产权管理部门、有关部门和司法机关", "建立健全知识产权行政保护和司法保护衔接机制", "推动知识产权领域行政执法和刑事司法立案标准协调衔接", ["完善案件移送要求和证据标准", "加强在违法线索、监测数据、典型案例等方面信息互通共享"]⟩
theorem rule_ac3a896e93af_37 (x : Record) :
    review check_ac3a896e93af_37 x = .missing ↔ gap check_ac3a896e93af_37 x :=
  missing_iff check_ac3a896e93af_37 x
example : tests check_ac3a896e93af_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第十条（节选）　科学技术协会应当促进科学技术的普及和推广，协助政府及其有关部门开展科学技术普及工作。
并列两项任务
-/
def check_513a1b55672b_10 : Rule := ⟨"科学技术协会", "促进科学技术的普及和推广", "协助政府及其有关部门开展科学技术普及工作", []⟩
theorem rule_513a1b55672b_10 (x : Record) :
    review check_513a1b55672b_10 x = .missing ↔ gap check_513a1b55672b_10 x :=
  missing_iff check_513a1b55672b_10 x
example : tests check_513a1b55672b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三十四条（节选）　药品上市许可持有人、药品生产企业、药品经营企业和医疗机构应当遵守国家关于药品价格管理的规定，制定和标明药品零售价格。
并列两项任务
-/
def check_2ec210b2fe84_34 : Rule := ⟨"药品上市许可持有人、药品生产企业、药品经营企业和医疗机构", "遵守国家关于药品价格管理的规定", "制定和标明药品零售价格", []⟩
theorem rule_2ec210b2fe84_34 (x : Record) :
    review check_2ec210b2fe84_34 x = .missing ↔ gap check_2ec210b2fe84_34 x :=
  missing_iff check_2ec210b2fe84_34 x
example : tests check_2ec210b2fe84_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第四条（节选）　省人民政府和市、县（市）人民政府应当加强流域水环境保护工作的组织领导，研究解决流域水环境保护的重大问题和有关问题。
并列两项任务
-/
def check_219ff7648ca9_4 : Rule := ⟨"省人民政府和市、县（市）人民政府", "加强流域水环境保护工作的组织领导", "研究解决流域水环境保护的重大问题和有关问题", []⟩
theorem rule_219ff7648ca9_4 (x : Record) :
    review check_219ff7648ca9_4 x = .missing ↔ gap check_219ff7648ca9_4 x :=
  missing_iff check_219ff7648ca9_4 x
example : tests check_219ff7648ca9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第四十二条（节选）　邮政企业、快递企业应当遵守安全生产的法律、法规，落实安全生产主体责任，建立健全全员安全生产责任制，加强安全生产管理和安全防范、风险排查和隐患治理。
并列四项任务
-/
def check_efd5e265efff_42 : Rule := ⟨"邮政企业、快递企业", "遵守安全生产的法律、法规", "落实安全生产主体责任", ["建立健全全员安全生产责任制", "加强安全生产管理和安全防范、风险排查和隐患治理"]⟩
theorem rule_efd5e265efff_42 (x : Record) :
    review check_efd5e265efff_42 x = .missing ↔ gap check_efd5e265efff_42 x :=
  missing_iff check_efd5e265efff_42 x
example : tests check_efd5e265efff_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第四十三条（节选）　邮政企业、快递企业应当依法制定突发事件应急预案，定期开展突发事件应急演练；
并列两项任务
-/
def check_efd5e265efff_43 : Rule := ⟨"邮政企业、快递企业", "依法制定突发事件应急预案", "定期开展突发事件应急演练", []⟩
theorem rule_efd5e265efff_43 (x : Record) :
    review check_efd5e265efff_43 x = .missing ↔ gap check_efd5e265efff_43 x :=
  missing_iff check_efd5e265efff_43 x
example : tests check_efd5e265efff_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第三条（节选）　县级以上人民代表大会及其常务委员会、乡（镇）人民代表大会应当采取多种形式，充分发挥人大代表在预算审查监督中的作用。
并列两项任务
-/
def check_18f635aab24a_3 : Rule := ⟨"县级以上人民代表大会及其常务委员会、乡（镇）人民代表大会", "采取多种形式", "充分发挥人大代表在预算审查监督中的作用", []⟩
theorem rule_18f635aab24a_3 (x : Record) :
    review check_18f635aab24a_3 x = .missing ↔ gap check_18f635aab24a_3 x :=
  missing_iff check_18f635aab24a_3 x
example : tests check_18f635aab24a_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十八条（节选）　文化、新闻出版广电、网站等单位应当采取多种方式，做好预防职务犯罪的宣传教育工作，促进社会各界积极参与预防职务犯罪活动。
并列三项任务
-/
def check_8459f33416d3_18 : Rule := ⟨"文化、新闻出版广电、网站等单位", "采取多种方式", "做好预防职务犯罪的宣传教育工作", ["促进社会各界积极参与预防职务犯罪活动"]⟩
theorem rule_8459f33416d3_18 (x : Record) :
    review check_8459f33416d3_18 x = .missing ↔ gap check_8459f33416d3_18 x :=
  missing_iff check_8459f33416d3_18 x
example : tests check_8459f33416d3_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第七条（节选）　市（州）、县（市、区）人民政府及其相关部门应当支持黑土地保护、利用、治理、修复科技创新，组织农业技术推广机构联合高等院校、科研机构等协同开展黑土地保护技术和装备的创新、集成、试验、示范，加强成果转化与推广应用。
并列三项任务
-/
def check_39b7b0810824_7 : Rule := ⟨"市（州）、县（市、区）人民政府及其相关部门", "支持黑土地保护、利用、治理、修复科技创新", "组织农业技术推广机构联合高等院校、科研机构等协同开展黑土地保护技术和装备的创新、集成、试验、示范", ["加强成果转化与推广应用"]⟩
theorem rule_39b7b0810824_7 (x : Record) :
    review check_39b7b0810824_7 x = .missing ↔ gap check_39b7b0810824_7 x :=
  missing_iff check_39b7b0810824_7 x
example : tests check_39b7b0810824_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第四十四条（节选）　县级以上人民政府自然资源主管部门会同农业农村、水行政、公安、交通运输、市场监督管理等部门应当建立健全保护黑土地资源监督管理制度，提高对盗挖、滥挖、非法买卖黑土和其他破坏黑土地资源、生态环境行为的综合治理能力。
并列两项任务
-/
def check_39b7b0810824_44 : Rule := ⟨"县级以上人民政府自然资源主管部门会同农业农村、水行政、公安、交通运输、市场监督管理等部门", "建立健全保护黑土地资源监督管理制度", "提高对盗挖、滥挖、非法买卖黑土和其他破坏黑土地资源、生态环境行为的综合治理能力", []⟩
theorem rule_39b7b0810824_44 (x : Record) :
    review check_39b7b0810824_44 x = .missing ↔ gap check_39b7b0810824_44 x :=
  missing_iff check_39b7b0810824_44 x
example : tests check_39b7b0810824_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
