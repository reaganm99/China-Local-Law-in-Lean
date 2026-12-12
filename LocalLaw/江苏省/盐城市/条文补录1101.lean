import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立帮办代办服务专班，健全帮办代办与综合受理工作联动机制。
并列两项任务
-/
def check_6933ba02e798_30 : Rule := ⟨"市、县（市、区）人民政府", "建立帮办代办服务专班", "健全帮办代办与综合受理工作联动机制", []⟩
theorem rule_6933ba02e798_30 (x : Record) :
    review check_6933ba02e798_30 x = .missing ↔ gap check_6933ba02e798_30 x :=
  missing_iff check_6933ba02e798_30 x
example : tests check_6933ba02e798_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当完善促进消费政策体系，培育发展数字消费、网络消费等新模式、新业态，促进消费线上线下融合，构建多元化消费场景。
并列四项任务
-/
def check_6933ba02e798_46 : Rule := ⟨"市、县（市、区）人民政府", "完善促进消费政策体系", "培育发展数字消费、网络消费等新模式、新业态", ["促进消费线上线下融合", "构建多元化消费场景"]⟩
theorem rule_6933ba02e798_46 (x : Record) :
    review check_6933ba02e798_46 x = .missing ↔ gap check_6933ba02e798_46 x :=
  missing_iff check_6933ba02e798_46 x
example : tests check_6933ba02e798_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十条（节选）　行业主管部门应当引导行业协会商会加强人民调解组织建设，推动纠纷以非诉讼方式化解。
并列两项任务
-/
def check_6933ba02e798_60 : Rule := ⟨"行业主管部门", "引导行业协会商会加强人民调解组织建设", "推动纠纷以非诉讼方式化解", []⟩
theorem rule_6933ba02e798_60 (x : Record) :
    review check_6933ba02e798_60 x = .missing ↔ gap check_6933ba02e798_60 x :=
  missing_iff check_6933ba02e798_60 x
example : tests check_6933ba02e798_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十二条（节选）　人民法院应当加强一站式诉讼服务中心建设，完善综合诉讼服务平台，提高民商事案件诉讼指引、审判事务、诉讼监督等诉讼服务网上办理水平。
并列三项任务
-/
def check_6933ba02e798_62 : Rule := ⟨"人民法院", "加强一站式诉讼服务中心建设", "完善综合诉讼服务平台", ["提高民商事案件诉讼指引、审判事务、诉讼监督等诉讼服务网上办理水平"]⟩
theorem rule_6933ba02e798_62 (x : Record) :
    review check_6933ba02e798_62 x = .missing ↔ gap check_6933ba02e798_62 x :=
  missing_iff check_6933ba02e798_62 x
example : tests check_6933ba02e798_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十三条（节选）　市、县（市、区）人民政府有关部门、企事业单位应当配合人民法院依法查询经营主体的身份、财产、交易、联系方式等信息，协助人民法院查找被执行人，支持人民法院实施网络查控和处置，提高财产查控和执行效率。
并列四项任务
-/
def check_6933ba02e798_63 : Rule := ⟨"市、县（市、区）人民政府有关部门、企事业单位", "配合人民法院依法查询经营主体的身份、财产、交易、联系方式等信息", "协助人民法院查找被执行人", ["支持人民法院实施网络查控和处置", "提高财产查控和执行效率"]⟩
theorem rule_6933ba02e798_63 (x : Record) :
    review check_6933ba02e798_63 x = .missing ↔ gap check_6933ba02e798_63 x :=
  missing_iff check_6933ba02e798_63 x
example : tests check_6933ba02e798_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十四条（节选）　人民法院应当加强破产审判专业化建设，健全执行案件移送破产审判工作机制，探索建立重整识别、预重整等破产拯救机制，帮助具有发展前景和挽救价值的危困企业进行重整、重组。
并列四项任务
-/
def check_6933ba02e798_64 : Rule := ⟨"人民法院", "加强破产审判专业化建设", "健全执行案件移送破产审判工作机制", ["探索建立重整识别、预重整等破产拯救机制", "帮助具有发展前景和挽救价值的危困企业进行重整、重组"]⟩
theorem rule_6933ba02e798_64 (x : Record) :
    review check_6933ba02e798_64 x = .missing ↔ gap check_6933ba02e798_64 x :=
  missing_iff check_6933ba02e798_64 x
example : tests check_6933ba02e798_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立养老服务联席会议机制，统筹协调养老服务工作，推动信息共享和资源整合，研究解决养老服务重大事项。
并列四项任务
-/
def check_b2f8fe3a0bd9_4 : Rule := ⟨"市、县（市、区）人民政府", "建立养老服务联席会议机制", "统筹协调养老服务工作", ["推动信息共享和资源整合", "研究解决养老服务重大事项"]⟩
theorem rule_b2f8fe3a0bd9_4 (x : Record) :
    review check_b2f8fe3a0bd9_4 x = .missing ↔ gap check_b2f8fe3a0bd9_4 x :=
  missing_iff check_b2f8fe3a0bd9_4 x
example : tests check_b2f8fe3a0bd9_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第八条（节选）　行业协会应当加强行业自律和诚信建设，开展业务培训、信息咨询、第三方评估，参与标准制定、质量监督等活动，发挥第三方社会组织的作用，引导和规范养老服务发展。
并列五项任务
-/
def check_b2f8fe3a0bd9_8 : Rule := ⟨"行业协会", "加强行业自律和诚信建设", "开展业务培训、信息咨询、第三方评估", ["参与标准制定、质量监督等活动", "发挥第三方社会组织的作用", "引导和规范养老服务发展"]⟩
theorem rule_b2f8fe3a0bd9_8 (x : Record) :
    review check_b2f8fe3a0bd9_8 x = .missing ↔ gap check_b2f8fe3a0bd9_8 x :=
  missing_iff check_b2f8fe3a0bd9_8 x
example : tests check_b2f8fe3a0bd9_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第二十条（节选）　市、县（市、区）人民政府及其住房和城乡建设部门应当推进适老化住宅小区建设，开展老旧住宅小区的坡道、公厕、楼梯扶手等公共服务设施的无障碍改造。
并列两项任务
-/
def check_b2f8fe3a0bd9_20 : Rule := ⟨"市、县（市、区）人民政府及其住房和城乡建设部门", "推进适老化住宅小区建设", "开展老旧住宅小区的坡道、公厕、楼梯扶手等公共服务设施的无障碍改造", []⟩
theorem rule_b2f8fe3a0bd9_20 (x : Record) :
    review check_b2f8fe3a0bd9_20 x = .missing ↔ gap check_b2f8fe3a0bd9_20 x :=
  missing_iff check_b2f8fe3a0bd9_20 x
example : tests check_b2f8fe3a0bd9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十七条（节选）　市、县（市、区）人民政府应当完善扶持政策，构建养老现代服务产业体系，引导、支持社会力量参与养老服务产业。
并列三项任务
-/
def check_b2f8fe3a0bd9_57 : Rule := ⟨"市、县（市、区）人民政府", "完善扶持政策", "构建养老现代服务产业体系", ["引导、支持社会力量参与养老服务产业"]⟩
theorem rule_b2f8fe3a0bd9_57 (x : Record) :
    review check_b2f8fe3a0bd9_57 x = .missing ↔ gap check_b2f8fe3a0bd9_57 x :=
  missing_iff check_b2f8fe3a0bd9_57 x
example : tests check_b2f8fe3a0bd9_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第六十三条（节选）　市、县（市、区）人民政府及其有关部门应当推广智慧养老服务，提高老年人运用智能技术能力，帮助老年人融入智慧社会。
并列三项任务
-/
def check_b2f8fe3a0bd9_63 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推广智慧养老服务", "提高老年人运用智能技术能力", ["帮助老年人融入智慧社会"]⟩
theorem rule_b2f8fe3a0bd9_63 (x : Record) :
    review check_b2f8fe3a0bd9_63 x = .missing ↔ gap check_b2f8fe3a0bd9_63 x :=
  missing_iff check_b2f8fe3a0bd9_63 x
example : tests check_b2f8fe3a0bd9_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第六十七条（节选）　市、县（市、区）人民政府应当完善养老服务综合监管制度，建立各司其职、各尽其责的跨部门协同监管机制，加强事中事后监管。
并列三项任务
-/
def check_b2f8fe3a0bd9_67 : Rule := ⟨"市、县（市、区）人民政府", "完善养老服务综合监管制度", "建立各司其职、各尽其责的跨部门协同监管机制", ["加强事中事后监管"]⟩
theorem rule_b2f8fe3a0bd9_67 (x : Record) :
    review check_b2f8fe3a0bd9_67 x = .missing ↔ gap check_b2f8fe3a0bd9_67 x :=
  missing_iff check_b2f8fe3a0bd9_67 x
example : tests check_b2f8fe3a0bd9_67 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第六十八条（节选）　民政部门应当建立养老服务机构服务质量评估制度，定期组织对养老服务机构的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估。
并列两项任务
-/
def check_b2f8fe3a0bd9_68 : Rule := ⟨"民政部门", "建立养老服务机构服务质量评估制度", "定期组织对养老服务机构的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等事项进行综合评估", []⟩
theorem rule_b2f8fe3a0bd9_68 (x : Record) :
    review check_b2f8fe3a0bd9_68 x = .missing ↔ gap check_b2f8fe3a0bd9_68 x :=
  missing_iff check_b2f8fe3a0bd9_68 x
example : tests check_b2f8fe3a0bd9_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第二十六条（节选）　市、县（市、区）人民政府农业农村部门应当运用国家秸秆资源信息平台，发布秸秆资源供需信息，引导和推进秸秆综合利用。
并列三项任务
-/
def check_d2944538e56a_26 : Rule := ⟨"市、县（市、区）人民政府农业农村部门", "运用国家秸秆资源信息平台", "发布秸秆资源供需信息", ["引导和推进秸秆综合利用"]⟩
theorem rule_d2944538e56a_26 (x : Record) :
    review check_d2944538e56a_26 x = .missing ↔ gap check_d2944538e56a_26 x :=
  missing_iff check_d2944538e56a_26 x
example : tests check_d2944538e56a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第十四条（节选）　食品、餐饮等相关行业协会应当加强行业自律，依法制定、实施反食品浪费等相关团体标准和行业自律规范，引导会员自觉开展反食品浪费活动。
并列三项任务
-/
def check_fed31ad9f2e7_14 : Rule := ⟨"食品、餐饮等相关行业协会", "加强行业自律", "依法制定、实施反食品浪费等相关团体标准和行业自律规范", ["引导会员自觉开展反食品浪费活动"]⟩
theorem rule_fed31ad9f2e7_14 (x : Record) :
    review check_fed31ad9f2e7_14 x = .missing ↔ gap check_fed31ad9f2e7_14 x :=
  missing_iff check_fed31ad9f2e7_14 x
example : tests check_fed31ad9f2e7_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第四十六条（节选）　市、县（市）人民政府城乡规划主管部门应当建立、完善城乡规划公众参与制度，公开城乡规划信息，保障公民、法人和其他组织依法监督城乡规划的制定、修改和实施。
并列三项任务
-/
def check_28c886dec12c_46 : Rule := ⟨"市、县（市）人民政府城乡规划主管部门", "建立、完善城乡规划公众参与制度", "公开城乡规划信息", ["保障公民、法人和其他组织依法监督城乡规划的制定、修改和实施"]⟩
theorem rule_28c886dec12c_46 (x : Record) :
    review check_28c886dec12c_46 x = .missing ↔ gap check_28c886dec12c_46 x :=
  missing_iff check_28c886dec12c_46 x
example : tests check_28c886dec12c_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三十四条（节选）　市、县（市、区）人民政府负有安全生产监督管理职责的部门应当加强对海上风电建设、运营的监督管理，督促建设和运营单位履行安全生产责任。
并列两项任务
-/
def check_0919c8706069_34 : Rule := ⟨"市、县（市、区）人民政府负有安全生产监督管理职责的部门", "加强对海上风电建设、运营的监督管理", "督促建设和运营单位履行安全生产责任", []⟩
theorem rule_0919c8706069_34 (x : Record) :
    review check_0919c8706069_34 x = .missing ↔ gap check_0919c8706069_34 x :=
  missing_iff check_0919c8706069_34 x
example : tests check_0919c8706069_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三十九条（节选）　市、县（市、区）人民政府负有安全生产监督管理职责的部门应当建立执法行为审议制度和重大行政执法决策机制，评估执法效果，完善安全生产执法纠错和执法信息公开制度。
并列三项任务
-/
def check_0919c8706069_39 : Rule := ⟨"市、县（市、区）人民政府负有安全生产监督管理职责的部门", "建立执法行为审议制度和重大行政执法决策机制", "评估执法效果", ["完善安全生产执法纠错和执法信息公开制度"]⟩
theorem rule_0919c8706069_39 (x : Record) :
    review check_0919c8706069_39 x = .missing ↔ gap check_0919c8706069_39 x :=
  missing_iff check_0919c8706069_39 x
example : tests check_0919c8706069_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当加强安全生产信息化建设，整合信息资源，建立一体化、全覆盖的安全生产综合监督管理信息平台。
并列三项任务
-/
def check_0919c8706069_44 : Rule := ⟨"市、县（市、区）人民政府", "加强安全生产信息化建设", "整合信息资源", ["建立一体化、全覆盖的安全生产综合监督管理信息平台"]⟩
theorem rule_0919c8706069_44 (x : Record) :
    review check_0919c8706069_44 x = .missing ↔ gap check_0919c8706069_44 x :=
  missing_iff check_0919c8706069_44 x
example : tests check_0919c8706069_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第五十一条（节选）　市、县（市、区）人民政府负有安全生产监督管理职责的部门应当加强与法院、检察机关、公安机关的协调配合，完善安全生产违法案件移送、案情通报、信息共享等工作机制。
并列两项任务
-/
def check_0919c8706069_51 : Rule := ⟨"市、县（市、区）人民政府负有安全生产监督管理职责的部门", "加强与法院、检察机关、公安机关的协调配合", "完善安全生产违法案件移送、案情通报、信息共享等工作机制", []⟩
theorem rule_0919c8706069_51 (x : Record) :
    review check_0919c8706069_51 x = .missing ↔ gap check_0919c8706069_51 x :=
  missing_iff check_0919c8706069_51 x
example : tests check_0919c8706069_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当加强应急物资储备，建设生产安全事故应急救援信息系统，提升生产安全事故应急能力。
并列三项任务
-/
def check_0919c8706069_54 : Rule := ⟨"市、县（市、区）人民政府", "加强应急物资储备", "建设生产安全事故应急救援信息系统", ["提升生产安全事故应急能力"]⟩
theorem rule_0919c8706069_54 (x : Record) :
    review check_0919c8706069_54 x = .missing ↔ gap check_0919c8706069_54 x :=
  missing_iff check_0919c8706069_54 x
example : tests check_0919c8706069_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第七条（节选）　市、县（市、区）人民政府以及有关部门应当加强扬尘污染防治宣传，普及扬尘污染防治法律、法规和科学知识，提高公众的大气环境保护意识，推动公众参与。
并列四项任务
-/
def check_7cea6337b33b_7 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "加强扬尘污染防治宣传", "普及扬尘污染防治法律、法规和科学知识", ["提高公众的大气环境保护意识", "推动公众参与"]⟩
theorem rule_7cea6337b33b_7 (x : Record) :
    review check_7cea6337b33b_7 x = .missing ↔ gap check_7cea6337b33b_7 x :=
  missing_iff check_7cea6337b33b_7 x
example : tests check_7cea6337b33b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第十一条（节选）　参与工程建设的施工单位、运输单位应当制定施工、运输扬尘污染防治实施方案，采取有效防尘措施。
并列两项任务
-/
def check_7cea6337b33b_11 : Rule := ⟨"参与工程建设的施工单位、运输单位", "制定施工、运输扬尘污染防治实施方案", "采取有效防尘措施", []⟩
theorem rule_7cea6337b33b_11 (x : Record) :
    review check_7cea6337b33b_11 x = .missing ↔ gap check_7cea6337b33b_11 x :=
  missing_iff check_7cea6337b33b_11 x
example : tests check_7cea6337b33b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强排水工作的宣传，普及排水知识，提高全社会科学、安全、规范排水和环境保护的意识。
并列三项任务
-/
def check_3f62efd9da1e_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强排水工作的宣传", "普及排水知识", ["提高全社会科学、安全、规范排水和环境保护的意识"]⟩
theorem rule_3f62efd9da1e_8 (x : Record) :
    review check_3f62efd9da1e_8 x = .missing ↔ gap check_3f62efd9da1e_8 x :=
  missing_iff check_3f62efd9da1e_8 x
example : tests check_3f62efd9da1e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第三十条（节选）　市、县（市、区）人民政府应当设置公益广告专用设施，建立好人馆、荣誉墙等道德宣传教育场所。
并列两项任务
-/
def check_cee220edd7db_30 : Rule := ⟨"市、县（市、区）人民政府", "设置公益广告专用设施", "建立好人馆、荣誉墙等道德宣传教育场所", []⟩
theorem rule_cee220edd7db_30 (x : Record) :
    review check_cee220edd7db_30 x = .missing ↔ gap check_cee220edd7db_30 x :=
  missing_iff check_cee220edd7db_30 x
example : tests check_cee220edd7db_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对旅游业发展的组织和领导，建立旅游业发展综合协调机制,统筹解决旅游业发展的重大问题，促进旅游业与相关产业相互协调、融合发展。
并列三项任务
-/
def check_823df23ae0bf_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对旅游业发展的组织和领导", "建立旅游业发展综合协调机制,统筹解决旅游业发展的重大问题", ["促进旅游业与相关产业相互协调、融合发展"]⟩
theorem rule_823df23ae0bf_4 (x : Record) :
    review check_823df23ae0bf_4 x = .missing ↔ gap check_823df23ae0bf_4 x :=
  missing_iff check_823df23ae0bf_4 x
example : tests check_823df23ae0bf_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当加强城市形象宣传和旅游品牌推介，开展对外交流合作。
并列两项任务
-/
def check_823df23ae0bf_32 : Rule := ⟨"市、县（市、区）人民政府", "加强城市形象宣传和旅游品牌推介", "开展对外交流合作", []⟩
theorem rule_823df23ae0bf_32 (x : Record) :
    review check_823df23ae0bf_32 x = .missing ↔ gap check_823df23ae0bf_32 x :=
  missing_iff check_823df23ae0bf_32 x
example : tests check_823df23ae0bf_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十四条（节选）　市、县（市、区）人民政府及其有关部门应当建立布局合理、指向清晰的旅游引导标识体系，规范使用符合国家标准的公共信息图形符号。
并列两项任务
-/
def check_823df23ae0bf_34 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "建立布局合理、指向清晰的旅游引导标识体系", "规范使用符合国家标准的公共信息图形符号", []⟩
theorem rule_823df23ae0bf_34 (x : Record) :
    review check_823df23ae0bf_34 x = .missing ↔ gap check_823df23ae0bf_34 x :=
  missing_iff check_823df23ae0bf_34 x
example : tests check_823df23ae0bf_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其有关部门应当鼓励旅游经营者发展旅游电子商务，提供信息查询、预订、支付和评价等在线服务。
并列两项任务
-/
def check_823df23ae0bf_37 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "鼓励旅游经营者发展旅游电子商务", "提供信息查询、预订、支付和评价等在线服务", []⟩
theorem rule_823df23ae0bf_37 (x : Record) :
    review check_823df23ae0bf_37 x = .missing ↔ gap check_823df23ae0bf_37 x :=
  missing_iff check_823df23ae0bf_37 x
example : tests check_823df23ae0bf_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十七条（节选）　康复机构应当提供康复治疗、功能训练、辅助器具适配等康复服务，推动建立医康教融合发展机制。
并列两项任务
-/
def check_2b8fd40a3316_17 : Rule := ⟨"康复机构", "提供康复治疗、功能训练、辅助器具适配等康复服务", "推动建立医康教融合发展机制", []⟩
theorem rule_2b8fd40a3316_17 (x : Record) :
    review check_2b8fd40a3316_17 x = .missing ↔ gap check_2b8fd40a3316_17 x :=
  missing_iff check_2b8fd40a3316_17 x
example : tests check_2b8fd40a3316_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十条（节选）　市、县（市、区）人民政府应当健全完善残疾人社会保障制度，保障残疾人参加社会保险、获得社会救助和享受优惠的权利。
并列两项任务
-/
def check_2b8fd40a3316_40 : Rule := ⟨"市、县（市、区）人民政府", "健全完善残疾人社会保障制度", "保障残疾人参加社会保险、获得社会救助和享受优惠的权利", []⟩
theorem rule_2b8fd40a3316_40 (x : Record) :
    review check_2b8fd40a3316_40 x = .missing ↔ gap check_2b8fd40a3316_40 x :=
  missing_iff check_2b8fd40a3316_40 x
example : tests check_2b8fd40a3316_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第十二条（节选）　市、县（市、区）人民政府应当完善现代化集疏运体系，推动大型化和专业化码头泊位、深水航道、高速公路、铁路支线等重大基础设施项目建设，提升港口基础设施保障能力和资源综合利用效益。
并列三项任务
-/
def check_a50627bafb6b_12 : Rule := ⟨"市、县（市、区）人民政府", "完善现代化集疏运体系", "推动大型化和专业化码头泊位、深水航道、高速公路、铁路支线等重大基础设施项目建设", ["提升港口基础设施保障能力和资源综合利用效益"]⟩
theorem rule_a50627bafb6b_12 (x : Record) :
    review check_a50627bafb6b_12 x = .missing ↔ gap check_a50627bafb6b_12 x :=
  missing_iff check_a50627bafb6b_12 x
example : tests check_a50627bafb6b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二十条（节选）　市、县（市、区）人民政府应当支持海洋数字关键技术研发和产业化，鼓励物联网、大数据、云计算、人工智能等信息技术在海洋领域的应用，推进海洋产业数字化、智能化转型。
并列三项任务
-/
def check_a50627bafb6b_20 : Rule := ⟨"市、县（市、区）人民政府", "支持海洋数字关键技术研发和产业化", "鼓励物联网、大数据、云计算、人工智能等信息技术在海洋领域的应用", ["推进海洋产业数字化、智能化转型"]⟩
theorem rule_a50627bafb6b_20 (x : Record) :
    review check_a50627bafb6b_20 x = .missing ↔ gap check_a50627bafb6b_20 x :=
  missing_iff check_a50627bafb6b_20 x
example : tests check_a50627bafb6b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加大海洋经济研发投入，支持建立专业化涉海科技成果转化机构和技术孵化平台，促进科技成果转化。
并列三项任务
-/
def check_a50627bafb6b_25 : Rule := ⟨"市、县（市、区）人民政府", "加大海洋经济研发投入", "支持建立专业化涉海科技成果转化机构和技术孵化平台", ["促进科技成果转化"]⟩
theorem rule_a50627bafb6b_25 (x : Record) :
    review check_a50627bafb6b_25 x = .missing ↔ gap check_a50627bafb6b_25 x :=
  missing_iff check_a50627bafb6b_25 x
example : tests check_a50627bafb6b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当支持企业、高等院校、科研机构融入长三角一体化发展，加强海洋经济区域协作，拓宽合作领域，推动海洋产业嵌入长三角区域海洋经济产业链、创新链和供给链，吸引重大海洋领域创新成果在本市产业化落地。
并列五项任务
-/
def check_a50627bafb6b_35 : Rule := ⟨"市、县（市、区）人民政府", "支持企业、高等院校、科研机构融入长三角一体化发展", "加强海洋经济区域协作", ["拓宽合作领域", "推动海洋产业嵌入长三角区域海洋经济产业链、创新链和供给链", "吸引重大海洋领域创新成果在本市产业化落地"]⟩
theorem rule_a50627bafb6b_35 (x : Record) :
    review check_a50627bafb6b_35 x = .missing ↔ gap check_a50627bafb6b_35 x :=
  missing_iff check_a50627bafb6b_35 x
example : tests check_a50627bafb6b_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当推动与淮河生态经济带城市和省内沿海城市联动发展，促进基础设施互联共建、产业创新互融共进、资源要素互通共用、生态环境互保共治。
并列两项任务
-/
def check_a50627bafb6b_36 : Rule := ⟨"市、县（市、区）人民政府", "推动与淮河生态经济带城市和省内沿海城市联动发展", "促进基础设施互联共建、产业创新互融共进、资源要素互通共用、生态环境互保共治", []⟩
theorem rule_a50627bafb6b_36 (x : Record) :
    review check_a50627bafb6b_36 x = .missing ↔ gap check_a50627bafb6b_36 x :=
  missing_iff check_a50627bafb6b_36 x
example : tests check_a50627bafb6b_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第四十一条（节选）　市、县（市、区）人民政府及其有关部门应当及时公开有关海洋经济发展的政务信息、科技信息和服务信息，提供政策咨询，优化服务程序，加强行政指导。
并列四项任务
-/
def check_a50627bafb6b_41 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "及时公开有关海洋经济发展的政务信息、科技信息和服务信息", "提供政策咨询", ["优化服务程序", "加强行政指导"]⟩
theorem rule_a50627bafb6b_41 (x : Record) :
    review check_a50627bafb6b_41 x = .missing ↔ gap check_a50627bafb6b_41 x :=
  missing_iff check_a50627bafb6b_41 x
example : tests check_a50627bafb6b_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当建立海洋产业金融综合服务平台，健全完善涉海企业名录和海洋产业融资项目库，引导金融机构加大对海洋产业的信贷支持力度。
并列三项任务
-/
def check_a50627bafb6b_43 : Rule := ⟨"市、县（市、区）人民政府", "建立海洋产业金融综合服务平台", "健全完善涉海企业名录和海洋产业融资项目库", ["引导金融机构加大对海洋产业的信贷支持力度"]⟩
theorem rule_a50627bafb6b_43 (x : Record) :
    review check_a50627bafb6b_43 x = .missing ↔ gap check_a50627bafb6b_43 x :=
  missing_iff check_a50627bafb6b_43 x
example : tests check_a50627bafb6b_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当加强海洋灾害预警报体系建设，健全海上突发事故应急体系，完善应急救援预案，提高航海保障、海洋污染应急处置、海上救生和救助服务水平，提升海洋防灾减灾能力。
并列五项任务
-/
def check_a50627bafb6b_45 : Rule := ⟨"市、县（市、区）人民政府", "加强海洋灾害预警报体系建设", "健全海上突发事故应急体系", ["完善应急救援预案", "提高航海保障、海洋污染应急处置、海上救生和救助服务水平", "提升海洋防灾减灾能力"]⟩
theorem rule_a50627bafb6b_45 (x : Record) :
    review check_a50627bafb6b_45 x = .missing ↔ gap check_a50627bafb6b_45 x :=
  missing_iff check_a50627bafb6b_45 x
example : tests check_a50627bafb6b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第九条（节选）　市、县（市、区）人民政府应当统筹规划、因地制宜建立多种形式的消防组织，建立健全消防救援队伍与其他应急救援队伍协作机制；
并列两项任务
-/
def check_95551916b0be_9 : Rule := ⟨"市、县（市、区）人民政府", "统筹规划、因地制宜建立多种形式的消防组织", "建立健全消防救援队伍与其他应急救援队伍协作机制", []⟩
theorem rule_95551916b0be_9 (x : Record) :
    review check_95551916b0be_9 x = .missing ↔ gap check_95551916b0be_9 x :=
  missing_iff check_95551916b0be_9 x
example : tests check_95551916b0be_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十五条（节选）　市、县（市、区）人民政府应当统筹推进农村消防工作，加强农村公共消防设施建设管理资金投入，改善农村消防条件。
并列三项任务
-/
def check_95551916b0be_15 : Rule := ⟨"市、县（市、区）人民政府", "统筹推进农村消防工作", "加强农村公共消防设施建设管理资金投入", ["改善农村消防条件"]⟩
theorem rule_95551916b0be_15 (x : Record) :
    review check_95551916b0be_15 x = .missing ↔ gap check_95551916b0be_15 x :=
  missing_iff check_95551916b0be_15 x
example : tests check_95551916b0be_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十三条（节选）　通信管理部门应当组织、协调做好公用通信网应急通信保障工作，优先保障现场救援工作的通信需要。
并列两项任务
-/
def check_95551916b0be_33 : Rule := ⟨"通信管理部门", "组织、协调做好公用通信网应急通信保障工作", "优先保障现场救援工作的通信需要", []⟩
theorem rule_95551916b0be_33 (x : Record) :
    review check_95551916b0be_33 x = .missing ↔ gap check_95551916b0be_33 x :=
  missing_iff check_95551916b0be_33 x
example : tests check_95551916b0be_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第十一条（节选）　市、县（市、区）人民政府文化主管部门应当组织淮剧资源状况的调查和相关史料、实物的搜集、整理、研究，建立淮剧资料档案以及数据库。
并列两项任务
-/
def check_d3e36e1a80fc_11 : Rule := ⟨"市、县（市、区）人民政府文化主管部门", "组织淮剧资源状况的调查和相关史料、实物的搜集、整理、研究", "建立淮剧资料档案以及数据库", []⟩
theorem rule_d3e36e1a80fc_11 (x : Record) :
    review check_d3e36e1a80fc_11 x = .missing ↔ gap check_d3e36e1a80fc_11 x :=
  missing_iff check_d3e36e1a80fc_11 x
example : tests check_d3e36e1a80fc_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第十八条（节选）　市、县（市、区）人民政府及其文化主管部门应当加强淮剧保护工作人才队伍建设，完善淮剧保护、管理、研究、传承、创作、表演等专业人才的培养、引进和激励机制。
并列两项任务
-/
def check_d3e36e1a80fc_18 : Rule := ⟨"市、县（市、区）人民政府及其文化主管部门", "加强淮剧保护工作人才队伍建设", "完善淮剧保护、管理、研究、传承、创作、表演等专业人才的培养、引进和激励机制", []⟩
theorem rule_d3e36e1a80fc_18 (x : Record) :
    review check_d3e36e1a80fc_18 x = .missing ↔ gap check_d3e36e1a80fc_18 x :=
  missing_iff check_d3e36e1a80fc_18 x
example : tests check_d3e36e1a80fc_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当设立淮剧保护专项资金，支持和保障淮剧保护工作。
并列两项任务
-/
def check_d3e36e1a80fc_35 : Rule := ⟨"市、县（市、区）人民政府", "设立淮剧保护专项资金", "支持和保障淮剧保护工作", []⟩
theorem rule_d3e36e1a80fc_35 (x : Record) :
    review check_d3e36e1a80fc_35 x = .missing ↔ gap check_d3e36e1a80fc_35 x :=
  missing_iff check_d3e36e1a80fc_35 x
example : tests check_d3e36e1a80fc_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当支持淮剧研究机构和保护单位融合发展，开展创作演出、艺术评论、学术研究、收藏展示等工作。
并列两项任务
-/
def check_d3e36e1a80fc_39 : Rule := ⟨"市、县（市、区）人民政府", "支持淮剧研究机构和保护单位融合发展", "开展创作演出、艺术评论、学术研究、收藏展示等工作", []⟩
theorem rule_d3e36e1a80fc_39 (x : Record) :
    review check_d3e36e1a80fc_39 x = .missing ↔ gap check_d3e36e1a80fc_39 x :=
  missing_iff check_d3e36e1a80fc_39 x
example : tests check_d3e36e1a80fc_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第四十条（节选）　市、县（市、区）人民政府应当加大投入和支持力度，建立完善考核评价机制和引导激励机制，推动和保障国有淮剧表演团体增强实力、活力和抗风险能力，发挥其在淮剧事业发展中的主导和引领作用。
并列四项任务
-/
def check_d3e36e1a80fc_40 : Rule := ⟨"市、县（市、区）人民政府", "加大投入和支持力度", "建立完善考核评价机制和引导激励机制", ["推动和保障国有淮剧表演团体增强实力、活力和抗风险能力", "发挥其在淮剧事业发展中的主导和引领作用"]⟩
theorem rule_d3e36e1a80fc_40 (x : Record) :
    review check_d3e36e1a80fc_40 x = .missing ↔ gap check_d3e36e1a80fc_40 x :=
  missing_iff check_d3e36e1a80fc_40 x
example : tests check_d3e36e1a80fc_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强畜禽养殖污染防治知识的宣传教育，倡导有利于生态环境保护的生产和生活方式。
并列两项任务
-/
def check_7429da386683_6 : Rule := ⟨"市、县（市、区）人民政府", "加强畜禽养殖污染防治知识的宣传教育", "倡导有利于生态环境保护的生产和生活方式", []⟩
theorem rule_7429da386683_6 (x : Record) :
    review check_7429da386683_6 x = .missing ↔ gap check_7429da386683_6 x :=
  missing_iff check_7429da386683_6 x
example : tests check_7429da386683_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对革命遗址和纪念设施的保护，建立由相关职能部门参加的协调机制，研究处理革命遗址和纪念设施保护的重大问题。
并列三项任务
-/
def check_5af94f86c7f5_5 : Rule := ⟨"市、县（市、区）人民政府", "加强对革命遗址和纪念设施的保护", "建立由相关职能部门参加的协调机制", ["研究处理革命遗址和纪念设施保护的重大问题"]⟩
theorem rule_5af94f86c7f5_5 (x : Record) :
    review check_5af94f86c7f5_5 x = .missing ↔ gap check_5af94f86c7f5_5 x :=
  missing_iff check_5af94f86c7f5_5 x
example : tests check_5af94f86c7f5_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第十九条（节选）　市人民政府供水、公安、生态环境、水行政等部门应当加强与跨本行政区域水源地流域管理机构以及有关市县相关部门的沟通协调，处理饮用水安全保护有关问题。
并列两项任务
-/
def check_10e8fa9cbdc0_19 : Rule := ⟨"市人民政府供水、公安、生态环境、水行政等部门", "加强与跨本行政区域水源地流域管理机构以及有关市县相关部门的沟通协调", "处理饮用水安全保护有关问题", []⟩
theorem rule_10e8fa9cbdc0_19 (x : Record) :
    review check_10e8fa9cbdc0_19 x = .missing ↔ gap check_10e8fa9cbdc0_19 x :=
  missing_iff check_10e8fa9cbdc0_19 x
example : tests check_10e8fa9cbdc0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当鼓励和支持开展湿地保护科学研究，推广应用湿地保护科研成果。
并列两项任务
-/
def check_621d53efe274_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "鼓励和支持开展湿地保护科学研究", "推广应用湿地保护科研成果", []⟩
theorem rule_621d53efe274_9 (x : Record) :
    review check_621d53efe274_9 x = .missing ↔ gap check_621d53efe274_9 x :=
  missing_iff check_621d53efe274_9 x
example : tests check_621d53efe274_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当组织林业主管部门以及生态环境、水利、农业农村、住房和城乡建设、公安等部门建立黄海湿地保护执法协作机制，依法查处侵占、破坏黄海湿地等违法行为。
并列两项任务
-/
def check_621d53efe274_31 : Rule := ⟨"市、县（市、区）人民政府", "组织林业主管部门以及生态环境、水利、农业农村、住房和城乡建设、公安等部门建立黄海湿地保护执法协作机制", "依法查处侵占、破坏黄海湿地等违法行为", []⟩
theorem rule_621d53efe274_31 (x : Record) :
    review check_621d53efe274_31 x = .missing ↔ gap check_621d53efe274_31 x :=
  missing_iff check_621d53efe274_31 x
example : tests check_621d53efe274_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
