import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第十一条（节选）　处置国有资产涉及专利资产产权变动的，应当依法进行专利资产评估。
条件义务
-/
def check_d30c9db2523d_11 : Clause := .duty "处置国有资产涉及专利资产产权变动的" "" "依法进行专利资产评估"
theorem rule_d30c9db2523d_11 (f : Key → Fact) :
    evaluate check_d30c9db2523d_11 f = .opposed ↔ Opposed check_d30c9db2523d_11 f :=
  opposed_iff _ _
example : probes check_d30c9db2523d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第十四条（节选）　学校举办者为学校购买学生人身伤害校方责任险的，不得向学生收取保险费。
条件禁止
-/
def check_0db562e02bfe_14 : Clause := .ban "学校举办者为学校购买学生人身伤害校方责任险的" "" "向学生收取保险费"
theorem rule_0db562e02bfe_14 (f : Key → Fact) :
    evaluate check_0db562e02bfe_14 f = .opposed ↔ Opposed check_0db562e02bfe_14 f :=
  opposed_iff _ _
example : probes check_0db562e02bfe_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第十六条（节选）　市人民政府、市中级人民法院、市人民检察院应当加强对代表建议、批评和意见办理工作的领导和协调，并向市人大常委会报告办理情况。
并列义务
-/
def check_a35e949f4005_16 : Clause := .both "市人民政府、市中级人民法院、市人民检察院" "加强对代表建议、批评和意见办理工作的领导和协调" "向市人大常委会报告办理情况"
theorem rule_a35e949f4005_16 (f : Key → Fact) :
    evaluate check_a35e949f4005_16 f = .opposed ↔ Opposed check_a35e949f4005_16 f :=
  opposed_iff _ _
example : probes check_a35e949f4005_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第十九条（节选）　承办单位对代表要求当面反映情况的，应当及时安排接谈。
条件义务
-/
def check_a35e949f4005_19 : Clause := .duty "承办单位对代表要求当面反映情况的" "" "及时安排接谈"
theorem rule_a35e949f4005_19 (f : Key → Fact) :
    evaluate check_a35e949f4005_19 f = .opposed ↔ Opposed check_a35e949f4005_19 f :=
  opposed_iff _ _
example : probes check_a35e949f4005_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第二十二条（节选）　代表建议、批评和意见由两个以上承办单位分办的，承办单位应当分别办理并答复代表。
条件义务
-/
def check_a35e949f4005_22 : Clause := .duty "代表建议、批评和意见由两个以上承办单位分办的" "承办单位" "分别办理并答复代表"
theorem rule_a35e949f4005_22 (f : Key → Fact) :
    evaluate check_a35e949f4005_22 f = .opposed ↔ Opposed check_a35e949f4005_22 f :=
  opposed_iff _ _
example : probes check_a35e949f4005_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_9a18f0e06cd7_30 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_9a18f0e06cd7_30 (f : Key → Fact) :
    evaluate check_9a18f0e06cd7_30 f = .opposed ↔ Opposed check_9a18f0e06cd7_30 f :=
  opposed_iff _ _
example : probes check_9a18f0e06cd7_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第四十二条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会、常务委员会有关工作机构反馈。
条件义务
-/
def check_9a18f0e06cd7_42 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会、常务委员会有关工作机构反馈"
theorem rule_9a18f0e06cd7_42 (f : Key → Fact) :
    evaluate check_9a18f0e06cd7_42 f = .opposed ↔ Opposed check_9a18f0e06cd7_42 f :=
  opposed_iff _ _
example : probes check_9a18f0e06cd7_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第五十七条（节选）　本市地方性法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_9a18f0e06cd7_57 : Clause := .duty "本市地方性法规被修改的" "" "公布新的法规文本"
theorem rule_9a18f0e06cd7_57 (f : Key → Fact) :
    evaluate check_9a18f0e06cd7_57 f = .opposed ↔ Opposed check_9a18f0e06cd7_57 f :=
  opposed_iff _ _
example : probes check_9a18f0e06cd7_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十八条（节选）　地方性法规明确要求市人民政府以及有关部门对专门事项作出配套的具体规定的，市人民政府以及有关部门应当在地方性法规施行之日起六个月内作出规定。
条件义务
-/
def check_9a18f0e06cd7_68 : Clause := .duty "地方性法规明确要求市人民政府以及有关部门对专门事项作出配套的具体规定的" "市人民政府以及有关部门" "在地方性法规施行之日起六个月内作出规定"
theorem rule_9a18f0e06cd7_68 (f : Key → Fact) :
    evaluate check_9a18f0e06cd7_68 f = .opposed ↔ Opposed check_9a18f0e06cd7_68 f :=
  opposed_iff _ _
example : probes check_9a18f0e06cd7_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十二条（节选）　提请任命新设置机构人员职务的，必须附批准机关的文件。
条件义务
-/
def check_06b594e3f5ab_12 : Clause := .duty "提请任命新设置机构人员职务的" "" "附批准机关的文件"
theorem rule_06b594e3f5ab_12 (f : Key → Fact) :
    evaluate check_06b594e3f5ab_12 f = .opposed ↔ Opposed check_06b594e3f5ab_12 f :=
  opposed_iff _ _
example : probes check_06b594e3f5ab_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十五条（节选）　主任会议认为对拟任免人员情况需作补充说明的，提名机关应当按照主任会议的要求到会或者书面作出说明。
条件义务
-/
def check_06b594e3f5ab_15 : Clause := .duty "主任会议认为对拟任免人员情况需作补充说明的" "提名机关" "按照主任会议的要求到会或者书面作出说明"
theorem rule_06b594e3f5ab_15 (f : Key → Fact) :
    evaluate check_06b594e3f5ab_15 f = .opposed ↔ Opposed check_06b594e3f5ab_15 f :=
  opposed_iff _ _
example : probes check_06b594e3f5ab_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十六条（节选）　由主任会议提名的，应当确定一名主任会议成员作提请任免议案及说明。
条件义务
-/
def check_06b594e3f5ab_16 : Clause := .duty "由主任会议提名的" "" "确定一名主任会议成员作提请任免议案及说明"
theorem rule_06b594e3f5ab_16 (f : Key → Fact) :
    evaluate check_06b594e3f5ab_16 f = .opposed ↔ Opposed check_06b594e3f5ab_16 f :=
  opposed_iff _ _
example : probes check_06b594e3f5ab_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第十七条（节选）　陈述人需要延长发言时间或者补充发言的，应当征得主持人的同意。
条件义务
-/
def check_71a1000ee845_17 : Clause := .duty "陈述人需要延长发言时间或者补充发言的" "" "征得主持人的同意"
theorem rule_71a1000ee845_17 (f : Key → Fact) :
    evaluate check_71a1000ee845_17 f = .opposed ↔ Opposed check_71a1000ee845_17 f :=
  opposed_iff _ _
example : probes check_71a1000ee845_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第七条（节选）　常务委员会、市人民政府、市中级人民法院、市人民检察院应当征求代表对拟提请会议审议的工作报告稿的意见，并在会议举行前将工作报告印发代表。
并列义务
-/
def check_89354d4785b3_7 : Clause := .both "常务委员会、市人民政府、市中级人民法院、市人民检察院" "征求代表对拟提请会议审议的工作报告稿的意见" "在会议举行前将工作报告印发代表"
theorem rule_89354d4785b3_7 (f : Key → Fact) :
    evaluate check_89354d4785b3_7 f = .opposed ↔ Opposed check_89354d4785b3_7 f :=
  opposed_iff _ _
example : probes check_89354d4785b3_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_89354d4785b3_56 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_89354d4785b3_56 (f : Key → Fact) :
    evaluate check_89354d4785b3_56 f = .opposed ↔ Opposed check_89354d4785b3_56 f :=
  opposed_iff _ _
example : probes check_89354d4785b3_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文节选
第七条（节选）　新建、改建、扩建的建筑物被确定为警报设施设置点的，建设单位应当按照规划要求在该建筑物顶层提供警报设施专用房、专用线路管孔和电源。
条件义务
-/
def check_1e290012bfb2_7 : Clause := .duty "新建、改建、扩建的建筑物被确定为警报设施设置点的" "建设单位" "按照规划要求在该建筑物顶层提供警报设施专用房、专用线路管孔和电源"
theorem rule_1e290012bfb2_7 (f : Key → Fact) :
    evaluate check_1e290012bfb2_7 f = .opposed ↔ Opposed check_1e290012bfb2_7 f :=
  opposed_iff _ _
example : probes check_1e290012bfb2_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三十四条（节选）　市、县（市、区）住房和城乡建设主管部门代为管理住宅专项维修资金的，审计部门应当定期开展专项审计监督。
条件义务
-/
def check_a7b399073dfb_34 : Clause := .duty "市、县（市、区）住房和城乡建设主管部门代为管理住宅专项维修资金的" "审计部门" "定期开展专项审计监督"
theorem rule_a7b399073dfb_34 (f : Key → Fact) :
    evaluate check_a7b399073dfb_34 f = .opposed ↔ Opposed check_a7b399073dfb_34 f :=
  opposed_iff _ _
example : probes check_a7b399073dfb_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第七条（节选）　建设项目按照规划需要配套建设中学、小学、幼儿园的，市国土资源主管部门应当在国有建设用地使用权出让公告、出让合同或者划拨决定书等文件中明确中学、小学、幼儿园的用地面积和权利归属。
条件义务
-/
def check_1979440c2432_7 : Clause := .duty "建设项目按照规划需要配套建设中学、小学、幼儿园的" "市国土资源主管部门" "在国有建设用地使用权出让公告、出让合同或者划拨决定书等文件中明确中学、小学、幼儿园的用地面积和权利归属"
theorem rule_1979440c2432_7 (f : Key → Fact) :
    evaluate check_1979440c2432_7 f = .opposed ↔ Opposed check_1979440c2432_7 f :=
  opposed_iff _ _
example : probes check_1979440c2432_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十四条（节选）　市、县（市、区）人民政府应当编制本行政区域的防洪规划，并将防御台风和风暴潮纳入防洪规划。
并列义务
-/
def check_7b43cc60864e_14 : Clause := .both "市、县（市、区）人民政府" "编制本行政区域的防洪规划" "将防御台风和风暴潮纳入防洪规划"
theorem rule_7b43cc60864e_14 (f : Key → Fact) :
    evaluate check_7b43cc60864e_14 f = .opposed ↔ Opposed check_7b43cc60864e_14 f :=
  opposed_iff _ _
example : probes check_7b43cc60864e_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三十条（节选）　市、县（市、区）人民政府应当统筹规划、建设农村地区污水处理设施，并保障其正常运行。
并列义务
-/
def check_7b43cc60864e_30 : Clause := .both "市、县（市、区）人民政府" "统筹规划、建设农村地区污水处理设施" "保障其正常运行"
theorem rule_7b43cc60864e_30 (f : Key → Fact) :
    evaluate check_7b43cc60864e_30 f = .opposed ↔ Opposed check_7b43cc60864e_30 f :=
  opposed_iff _ _
example : probes check_7b43cc60864e_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十九条（节选）　教育、人事行政部门应当将民办学校的教师资格确认和职称评定工作纳入统一管理，并根据公办学校教师同等条件评审民办学校教师专业技术职务。
并列义务
-/
def check_03b79c1e8901_19 : Clause := .both "教育、人事行政部门" "将民办学校的教师资格确认和职称评定工作纳入统一管理" "根据公办学校教师同等条件评审民办学校教师专业技术职务"
theorem rule_03b79c1e8901_19 (f : Key → Fact) :
    evaluate check_03b79c1e8901_19 f = .opposed ↔ Opposed check_03b79c1e8901_19 f :=
  opposed_iff _ _
example : probes check_03b79c1e8901_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第二十九条（节选）　民办学校根据学校章程终止的，应当在终止前六个月向负责审批的教育行政部门提出申请并提交终止方案。
条件义务
-/
def check_03b79c1e8901_29 : Clause := .duty "民办学校根据学校章程终止的" "" "在终止前六个月向负责审批的教育行政部门提出申请并提交终止方案"
theorem rule_03b79c1e8901_29 (f : Key → Fact) :
    evaluate check_03b79c1e8901_29 f = .opposed ↔ Opposed check_03b79c1e8901_29 f :=
  opposed_iff _ _
example : probes check_03b79c1e8901_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第二十三条（节选）　因建设项目施工给古树名木生长造成损害的，建设单位应当承担相应的树木损失费、养护复壮费。
条件义务
-/
def check_b3096f3b2d62_23 : Clause := .duty "因建设项目施工给古树名木生长造成损害的" "建设单位" "承担相应的树木损失费、养护复壮费"
theorem rule_b3096f3b2d62_23 (f : Key → Fact) :
    evaluate check_b3096f3b2d62_23 f = .opposed ↔ Opposed check_b3096f3b2d62_23 f :=
  opposed_iff _ _
example : probes check_b3096f3b2d62_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第九条（节选）　城市绿地系统规划在实施中因城市建设确需调整的，应当按照原审批程序重新报批。
条件义务
-/
def check_29311054c9b5_9 : Clause := .duty "城市绿地系统规划在实施中因城市建设确需调整的" "" "按照原审批程序重新报批"
theorem rule_29311054c9b5_9 (f : Key → Fact) :
    evaluate check_29311054c9b5_9 f = .opposed ↔ Opposed check_29311054c9b5_9 f :=
  opposed_iff _ _
example : probes check_29311054c9b5_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第十条（节选）　因绿线调整减少原规划园林绿地面积的，城乡规划主管部门应当会同园林绿化主管部门补足园林绿地面积。
条件义务
-/
def check_29311054c9b5_10 : Clause := .duty "因绿线调整减少原规划园林绿地面积的" "城乡规划主管部门" "会同园林绿化主管部门补足园林绿地面积"
theorem rule_29311054c9b5_10 (f : Key → Fact) :
    evaluate check_29311054c9b5_10 f = .opposed ↔ Opposed check_29311054c9b5_10 f :=
  opposed_iff _ _
example : probes check_29311054c9b5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第三十一条（节选）　需占用农用地的，应当依法办理农用地转用审批手续。
条件义务
-/
def check_563a7d952d40_31 : Clause := .duty "需占用农用地的" "" "依法办理农用地转用审批手续"
theorem rule_563a7d952d40_31 (f : Key → Fact) :
    evaluate check_563a7d952d40_31 f = .opposed ↔ Opposed check_563a7d952d40_31 f :=
  opposed_iff _ _
example : probes check_563a7d952d40_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第三十三条（节选）　需要变更规划许可证规定进行建设的，应当经原发证机关批准后方可实施。
条件义务
-/
def check_563a7d952d40_33 : Clause := .duty "需要变更规划许可证规定进行建设的" "" "经原发证机关批准后方可实施"
theorem rule_563a7d952d40_33 (f : Key → Fact) :
    evaluate check_563a7d952d40_33 f = .opposed ↔ Opposed check_563a7d952d40_33 f :=
  opposed_iff _ _
example : probes check_563a7d952d40_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第三十四条（节选）　农村村民使用原有宅基地建设村民住宅项目的，应当经核发乡村建设规划许可证的单位组织验线合格后方可开工建设。
条件义务
-/
def check_563a7d952d40_34 : Clause := .duty "农村村民使用原有宅基地建设村民住宅项目的" "" "经核发乡村建设规划许可证的单位组织验线合格后方可开工建设"
theorem rule_563a7d952d40_34 (f : Key → Fact) :
    evaluate check_563a7d952d40_34 f = .opposed ↔ Opposed check_563a7d952d40_34 f :=
  opposed_iff _ _
example : probes check_563a7d952d40_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第四十四条（节选）　控制性详细规划修改涉及总体规划强制性内容的，应当先修改总体规划。
条件义务
-/
def check_563a7d952d40_44 : Clause := .duty "控制性详细规划修改涉及总体规划强制性内容的" "" "先修改总体规划"
theorem rule_563a7d952d40_44 (f : Key → Fact) :
    evaluate check_563a7d952d40_44 f = .opposed ↔ Opposed check_563a7d952d40_44 f :=
  opposed_iff _ _
example : probes check_563a7d952d40_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二十二条（节选）　未分别装表计量的，应当从高适用水价。
条件义务
-/
def check_d57f67a8d2c5_22 : Clause := .duty "未分别装表计量的" "" "从高适用水价"
theorem rule_d57f67a8d2c5_22 (f : Key → Fact) :
    evaluate check_d57f67a8d2c5_22 f = .opposed ↔ Opposed check_d57f67a8d2c5_22 f :=
  opposed_iff _ _
example : probes check_d57f67a8d2c5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第十四条（节选）　养犬人申请养犬登记的，所在地的区城市管理部门应当受理。
条件义务
-/
def check_a9d12d9a9870_14 : Clause := .duty "养犬人申请养犬登记的" "所在地的区城市管理部门" "受理"
theorem rule_a9d12d9a9870_14 (f : Key → Fact) :
    evaluate check_a9d12d9a9870_14 f = .opposed ↔ Opposed check_a9d12d9a9870_14 f :=
  opposed_iff _ _
example : probes check_a9d12d9a9870_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第三十五条（节选）　领养犬只的，应当依法办理养犬登记。
条件义务
-/
def check_a9d12d9a9870_35 : Clause := .duty "领养犬只的" "" "依法办理养犬登记"
theorem rule_a9d12d9a9870_35 (f : Key → Fact) :
    evaluate check_a9d12d9a9870_35 f = .opposed ↔ Opposed check_a9d12d9a9870_35 f :=
  opposed_iff _ _
example : probes check_a9d12d9a9870_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第三十七条（节选）　个人留养被救助犬只的，应当依法办理养犬登记。
条件义务
-/
def check_a9d12d9a9870_37 : Clause := .duty "个人留养被救助犬只的" "" "依法办理养犬登记"
theorem rule_a9d12d9a9870_37 (f : Key → Fact) :
    evaluate check_a9d12d9a9870_37 f = .opposed ↔ Opposed check_a9d12d9a9870_37 f :=
  opposed_iff _ _
example : probes check_a9d12d9a9870_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十条（节选）　新建、改建、扩建城市排水设施涉及公共排水设施的，应当按照基本建设程序办理审批手续。
条件义务
-/
def check_148c18c0bd02_10 : Clause := .duty "新建、改建、扩建城市排水设施涉及公共排水设施的" "" "按照基本建设程序办理审批手续"
theorem rule_148c18c0bd02_10 (f : Key → Fact) :
    evaluate check_148c18c0bd02_10 f = .opposed ↔ Opposed check_148c18c0bd02_10 f :=
  opposed_iff _ _
example : probes check_148c18c0bd02_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十二条（节选）　未经验收或验收不合格的，不得投入使用。
条件禁止
-/
def check_148c18c0bd02_12 : Clause := .ban "未经验收或验收不合格的" "" "投入使用"
theorem rule_148c18c0bd02_12 (f : Key → Fact) :
    evaluate check_148c18c0bd02_12 f = .opposed ↔ Opposed check_148c18c0bd02_12 f :=
  opposed_iff _ _
example : probes check_148c18c0bd02_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第四条（节选）　市、县（市）、区人民政府应当制定市容和环境卫生事业及城市基础设施建设规划，并纳入城市总体规划、国民经济和社会发展计划。
并列义务
-/
def check_37220ab34002_4 : Clause := .both "市、县（市）、区人民政府" "制定市容和环境卫生事业及城市基础设施建设规划" "纳入城市总体规划、国民经济和社会发展计划"
theorem rule_37220ab34002_4 (f : Key → Fact) :
    evaluate check_37220ab34002_4 f = .opposed ↔ Opposed check_37220ab34002_4 f :=
  opposed_iff _ _
example : probes check_37220ab34002_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第十四条（节选）　破损陈旧的，设置或者管理单位必须及时维修、更新或者拆除。
条件义务
-/
def check_37220ab34002_14 : Clause := .duty "破损陈旧的" "设置或者管理单位" "及时维修、更新或者拆除"
theorem rule_37220ab34002_14 (f : Key → Fact) :
    evaluate check_37220ab34002_14 f = .opposed ↔ Opposed check_37220ab34002_14 f :=
  opposed_iff _ _
example : probes check_37220ab34002_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第十五条（节选）　在城市市区设立机动车辆清洗站（场）的，应当符合城市容貌标准和环境卫生要求。
条件义务
-/
def check_37220ab34002_15 : Clause := .duty "在城市市区设立机动车辆清洗站（场）的" "" "符合城市容貌标准和环境卫生要求"
theorem rule_37220ab34002_15 (f : Key → Fact) :
    evaluate check_37220ab34002_15 f = .opposed ↔ Opposed check_37220ab34002_15 f :=
  opposed_iff _ _
example : probes check_37220ab34002_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第四条（节选）　单位或者个人运输建筑垃圾的，应当委托具有建筑垃圾准运资格的企业承运。
条件义务
-/
def check_f4ed72f05a64_4 : Clause := .duty "单位或者个人运输建筑垃圾的" "" "委托具有建筑垃圾准运资格的企业承运"
theorem rule_f4ed72f05a64_4 (f : Key → Fact) :
    evaluate check_f4ed72f05a64_4 f = .opposed ↔ Opposed check_f4ed72f05a64_4 f :=
  opposed_iff _ _
example : probes check_f4ed72f05a64_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第八条（节选）　市市容环境卫生行政主管部门应当告知建设单位、施工单位、运输企业市容环境卫生责任，并向运输企业配发运输单。
并列义务
-/
def check_f4ed72f05a64_8 : Clause := .both "市市容环境卫生行政主管部门" "告知建设单位、施工单位、运输企业市容环境卫生责任" "向运输企业配发运输单"
theorem rule_f4ed72f05a64_8 (f : Key → Fact) :
    evaluate check_f4ed72f05a64_8 f = .opposed ↔ Opposed check_f4ed72f05a64_8 f :=
  opposed_iff _ _
example : probes check_f4ed72f05a64_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第十条（节选）　申请成立志愿服务组织的，应当依法向民政部门登记。
条件义务
-/
def check_7493a0f21be0_10 : Clause := .duty "申请成立志愿服务组织的" "" "依法向民政部门登记"
theorem rule_7493a0f21be0_10 (f : Key → Fact) :
    evaluate check_7493a0f21be0_10 f = .opposed ↔ Opposed check_7493a0f21be0_10 f :=
  opposed_iff _ _
example : probes check_7493a0f21be0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第十二条（节选）　市、县（市、区）人民政府应当确定和公布摩崖石刻保护管理责任人，并为保护管理责任人提供必要的保护设备、设施。
并列义务
-/
def check_f727615c6232_12 : Clause := .both "市、县（市、区）人民政府" "确定和公布摩崖石刻保护管理责任人" "为保护管理责任人提供必要的保护设备、设施"
theorem rule_f727615c6232_12 (f : Key → Fact) :
    evaluate check_f727615c6232_12 f = .opposed ↔ Opposed check_f727615c6232_12 f :=
  opposed_iff _ _
example : probes check_f727615c6232_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二十五条（节选）　因摩崖石刻保存状况和其本体特点不适宜拓印的，不得拓印。
条件禁止
-/
def check_f727615c6232_25 : Clause := .ban "因摩崖石刻保存状况和其本体特点不适宜拓印的" "" "拓印"
theorem rule_f727615c6232_25 (f : Key → Fact) :
    evaluate check_f727615c6232_25 f = .opposed ↔ Opposed check_f727615c6232_25 f :=
  opposed_iff _ _
example : probes check_f727615c6232_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十九条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持。
条件义务
-/
def check_f90cb62a7e56_19 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予支持"
theorem rule_f90cb62a7e56_19 (f : Key → Fact) :
    evaluate check_f90cb62a7e56_19 f = .opposed ↔ Opposed check_f90cb62a7e56_19 f :=
  opposed_iff _ _
example : probes check_f90cb62a7e56_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立文明行为促进工作综合考评制度，并将综合考评结果纳入其所属工作部门以及下一级政府的绩效考评指标。
并列义务
-/
def check_f90cb62a7e56_29 : Clause := .both "市、县（市、区）人民政府" "建立文明行为促进工作综合考评制度" "将综合考评结果纳入其所属工作部门以及下一级政府的绩效考评指标"
theorem rule_f90cb62a7e56_29 (f : Key → Fact) :
    evaluate check_f90cb62a7e56_29 f = .opposed ↔ Opposed check_f90cb62a7e56_29 f :=
  opposed_iff _ _
example : probes check_f90cb62a7e56_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三十二条（节选）　国家机关、企业事业单位应当将文明行为规范纳入本单位职业规范要求，并将文明行为培训纳入本单位入职培训、岗位培训内容。
并列义务
-/
def check_f90cb62a7e56_32 : Clause := .both "国家机关、企业事业单位" "将文明行为规范纳入本单位职业规范要求" "将文明行为培训纳入本单位入职培训、岗位培训内容"
theorem rule_f90cb62a7e56_32 (f : Key → Fact) :
    evaluate check_f90cb62a7e56_32 f = .opposed ↔ Opposed check_f90cb62a7e56_32 f :=
  opposed_iff _ _
example : probes check_f90cb62a7e56_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第九条（节选）　市、县（市、区）气象主管机构应当将重点单位气象探测设施建设纳入气象发展规划，并指导重点单位建设气象探测设施。
并列义务
-/
def check_f0340ce2a788_9 : Clause := .both "市、县（市、区）气象主管机构" "将重点单位气象探测设施建设纳入气象发展规划" "指导重点单位建设气象探测设施"
theorem rule_f0340ce2a788_9 (f : Key → Fact) :
    evaluate check_f0340ce2a788_9 f = .opposed ↔ Opposed check_f0340ce2a788_9 f :=
  opposed_iff _ _
example : probes check_f0340ce2a788_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十二条（节选）　市、县（市、区）气象主管机构应当通过重点单位智慧管理平台发布气象灾害预警信息，并确保预警信息及时、准确、有效。
并列义务
-/
def check_f0340ce2a788_12 : Clause := .both "市、县（市、区）气象主管机构" "通过重点单位智慧管理平台发布气象灾害预警信息" "确保预警信息及时、准确、有效"
theorem rule_f0340ce2a788_12 (f : Key → Fact) :
    evaluate check_f0340ce2a788_12 f = .opposed ↔ Opposed check_f0340ce2a788_12 f :=
  opposed_iff _ _
example : probes check_f0340ce2a788_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第十条（节选）　未经验收合格的，不得投入使用。
条件禁止
-/
def check_2a1923a44b40_10 : Clause := .ban "未经验收合格的" "" "投入使用"
theorem rule_2a1923a44b40_10 (f : Key → Fact) :
    evaluate check_2a1923a44b40_10 f = .opposed ↔ Opposed check_2a1923a44b40_10 f :=
  opposed_iff _ _
example : probes check_2a1923a44b40_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第十一条（节选）　市、县(市)水行政主管部门应当按《福建省水法实施办法》划定防洪岸线的管理和保护范围，并设置标志。
并列义务
-/
def check_934be0f954a0_11 : Clause := .both "市、县(市)水行政主管部门" "按《福建省水法实施办法》划定防洪岸线的管理和保护范围" "设置标志"
theorem rule_934be0f954a0_11 (f : Key → Fact) :
    evaluate check_934be0f954a0_11 f = .opposed ↔ Opposed check_934be0f954a0_11 f :=
  opposed_iff _ _
example : probes check_934be0f954a0_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第十二条（节选）　市文物行政主管部门应当根据保护名录建立档案数据库，并及时更新完善。
并列义务
-/
def check_04200050cec4_12 : Clause := .both "市文物行政主管部门" "根据保护名录建立档案数据库" "及时更新完善"
theorem rule_04200050cec4_12 (f : Key → Fact) :
    evaluate check_04200050cec4_12 f = .opposed ↔ Opposed check_04200050cec4_12 f :=
  opposed_iff _ _
example : probes check_04200050cec4_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第十七条（节选）　确因生产、生活需要在缓冲区和建设控制地带内进行建设的，应当符合保护规划并依法报批。
条件义务
-/
def check_04200050cec4_17 : Clause := .duty "确因生产、生活需要在缓冲区和建设控制地带内进行建设的" "" "符合保护规划并依法报批"
theorem rule_04200050cec4_17 (f : Key → Fact) :
    evaluate check_04200050cec4_17 f = .opposed ↔ Opposed check_04200050cec4_17 f :=
  opposed_iff _ _
example : probes check_04200050cec4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十条（节选）　从事移动式平台、浮船坞等大型海上设施拖带作业的，应当采取符合海上交通安全要求的保障措施。
条件义务
-/
def check_229fb5a4feb6_20 : Clause := .duty "从事移动式平台、浮船坞等大型海上设施拖带作业的" "" "采取符合海上交通安全要求的保障措施"
theorem rule_229fb5a4feb6_20 (f : Key → Fact) :
    evaluate check_229fb5a4feb6_20 f = .opposed ↔ Opposed check_229fb5a4feb6_20 f :=
  opposed_iff _ _
example : probes check_229fb5a4feb6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第十二条（节选）　市、县（市、区）消防救援机构应当在每年年初归集、确定本行政区域内的消防安全重点单位，并向社会公开。
并列义务
-/
def check_31bbeea1599a_12 : Clause := .both "市、县（市、区）消防救援机构" "在每年年初归集、确定本行政区域内的消防安全重点单位" "向社会公开"
theorem rule_31bbeea1599a_12 (f : Key → Fact) :
    evaluate check_31bbeea1599a_12 f = .opposed ↔ Opposed check_31bbeea1599a_12 f :=
  opposed_iff _ _
example : probes check_31bbeea1599a_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十三条（节选）　专职消防队撤销或者重新改造、组建的，应当报所在地县（市、区）消防救援机构备案。
条件义务
-/
def check_31bbeea1599a_33 : Clause := .duty "专职消防队撤销或者重新改造、组建的" "" "报所在地县（市、区）消防救援机构备案"
theorem rule_31bbeea1599a_33 (f : Key → Fact) :
    evaluate check_31bbeea1599a_33 f = .opposed ↔ Opposed check_31bbeea1599a_33 f :=
  opposed_iff _ _
example : probes check_31bbeea1599a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文节选
第十五条（节选）　无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者监护人委托的完全民事行为能力人陪同看护。
条件义务
-/
def check_4e10b88741b1_15 : Clause := .duty "无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的" "" "由监护人或者监护人委托的完全民事行为能力人陪同看护"
theorem rule_4e10b88741b1_15 (f : Key → Fact) :
    evaluate check_4e10b88741b1_15 f = .opposed ↔ Opposed check_4e10b88741b1_15 f :=
  opposed_iff _ _
example : probes check_4e10b88741b1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第十一条（节选）　未经资质审查或不具备资质的，不得从事燃气经营活动。
条件禁止
-/
def check_101afdfa5aa6_11 : Clause := .ban "未经资质审查或不具备资质的" "" "从事燃气经营活动"
theorem rule_101afdfa5aa6_11 (f : Key → Fact) :
    evaluate check_101afdfa5aa6_11 f = .opposed ↔ Opposed check_101afdfa5aa6_11 f :=
  opposed_iff _ _
example : probes check_101afdfa5aa6_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二十四条（节选）　建设单位应当在物业销售时将临时管理规约向物业买受人明示，并予以说明。
并列义务
-/
def check_e2cc5eec283e_24 : Clause := .both "建设单位" "在物业销售时将临时管理规约向物业买受人明示" "予以说明"
theorem rule_e2cc5eec283e_24 (f : Key → Fact) :
    evaluate check_e2cc5eec283e_24 f = .opposed ↔ Opposed check_e2cc5eec283e_24 f :=
  opposed_iff _ _
example : probes check_e2cc5eec283e_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十条（节选）　物业服务企业为业主提供合同约定以外有偿服务的，应当征得业主同意。
条件义务
-/
def check_e2cc5eec283e_30 : Clause := .duty "物业服务企业为业主提供合同约定以外有偿服务的" "" "征得业主同意"
theorem rule_e2cc5eec283e_30 (f : Key → Fact) :
    evaluate check_e2cc5eec283e_30 f = .opposed ↔ Opposed check_e2cc5eec283e_30 f :=
  opposed_iff _ _
example : probes check_e2cc5eec283e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第四十条（节选）　业主或者物业使用人装饰装修房屋的，应当遵守法律法规的有关规定。
条件义务
-/
def check_e2cc5eec283e_40 : Clause := .duty "业主或者物业使用人装饰装修房屋的" "" "遵守法律法规的有关规定"
theorem rule_e2cc5eec283e_40 (f : Key → Fact) :
    evaluate check_e2cc5eec283e_40 f = .opposed ↔ Opposed check_e2cc5eec283e_40 f :=
  opposed_iff _ _
example : probes check_e2cc5eec283e_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第八条（节选）　销售新建居民住宅的，应当明示住宅的建筑隔声情况及所在地声环境影响现状评价结论。
条件义务
-/
def check_64e94754a8af_8 : Clause := .duty "销售新建居民住宅的" "" "明示住宅的建筑隔声情况及所在地声环境影响现状评价结论"
theorem rule_64e94754a8af_8 (f : Key → Fact) :
    evaluate check_64e94754a8af_8 f = .opposed ↔ Opposed check_64e94754a8af_8 f :=
  opposed_iff _ _
example : probes check_64e94754a8af_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当建立和完善生活垃圾分类管理工作的综合考评制度，并将生活垃圾分类管理综合考核结果纳入所属部门、下一级人民政府的绩效考核指标。
并列义务
-/
def check_f7489d76a3d3_42 : Clause := .both "市、县（市、区）人民政府" "建立和完善生活垃圾分类管理工作的综合考评制度" "将生活垃圾分类管理综合考核结果纳入所属部门、下一级人民政府的绩效考核指标"
theorem rule_f7489d76a3d3_42 (f : Key → Fact) :
    evaluate check_f7489d76a3d3_42 f = .opposed ↔ Opposed check_f7489d76a3d3_42 f :=
  opposed_iff _ _
example : probes check_f7489d76a3d3_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十七条（节选）　私营企业应当依法与从业人员签订劳动合同，并按规定为从业人员办理社会保险。
并列义务
-/
def check_25865606be1a_17 : Clause := .both "私营企业" "依法与从业人员签订劳动合同" "按规定为从业人员办理社会保险"
theorem rule_25865606be1a_17 (f : Key → Fact) :
    evaluate check_25865606be1a_17 f = .opposed ↔ Opposed check_25865606be1a_17 f :=
  opposed_iff _ _
example : probes check_25865606be1a_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当对本级人民政府有关部门、下级人民政府履行老年教育工作职责进行督导，并向社会公布督导结果。
并列义务
-/
def check_d7bf4fdee09a_24 : Clause := .both "市、县（市、区）人民政府" "对本级人民政府有关部门、下级人民政府履行老年教育工作职责进行督导" "向社会公布督导结果"
theorem rule_d7bf4fdee09a_24 (f : Key → Fact) :
    evaluate check_d7bf4fdee09a_24 f = .opposed ↔ Opposed check_d7bf4fdee09a_24 f :=
  opposed_iff _ _
example : probes check_d7bf4fdee09a_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第四十二条（节选）　轨道交通应急信息发布需要广播电视、通信等单位支持的，相关单位应当予以优先支持。
条件义务
-/
def check_c1c8ed7b74ac_42 : Clause := .duty "轨道交通应急信息发布需要广播电视、通信等单位支持的" "相关单位" "予以优先支持"
theorem rule_c1c8ed7b74ac_42 (f : Key → Fact) :
    evaluate check_c1c8ed7b74ac_42 f = .opposed ↔ Opposed check_c1c8ed7b74ac_42 f :=
  opposed_iff _ _
example : probes check_c1c8ed7b74ac_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第九条（节选）　市、县（市、区）文化主管部门对列入本级代表性项目名录的，应当确定负责项目日常保护工作的代表性项目保护单位（以下简称保护单位）。
条件义务
-/
def check_f3a21e21da68_9 : Clause := .duty "市、县（市、区）文化主管部门对列入本级代表性项目名录的" "" "确定负责项目日常保护工作的代表性项目保护单位（以下简称保护单位）"
theorem rule_f3a21e21da68_9 (f : Key → Fact) :
    evaluate check_f3a21e21da68_9 f = .opposed ↔ Opposed check_f3a21e21da68_9 f :=
  opposed_iff _ _
example : probes check_f3a21e21da68_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十条（节选）　以代表性传承人、保护单位的名义开展非物质文化遗产传承、传播活动的，应当取得相应的代表性传承人资格、保护单位资格。
条件义务
-/
def check_f3a21e21da68_10 : Clause := .duty "以代表性传承人、保护单位的名义开展非物质文化遗产传承、传播活动的" "" "取得相应的代表性传承人资格、保护单位资格"
theorem rule_f3a21e21da68_10 (f : Key → Fact) :
    evaluate check_f3a21e21da68_10 f = .opposed ↔ Opposed check_f3a21e21da68_10 f :=
  opposed_iff _ _
example : probes check_f3a21e21da68_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十八条（节选）　涉及历史文化名城、名镇、名村、街区的，应当协调好物质文化遗产保护、非物质文化遗产保护和自然生态环境之间的关系。
条件义务
-/
def check_f3a21e21da68_18 : Clause := .duty "涉及历史文化名城、名镇、名村、街区的" "" "协调好物质文化遗产保护、非物质文化遗产保护和自然生态环境之间的关系"
theorem rule_f3a21e21da68_18 (f : Key → Fact) :
    evaluate check_f3a21e21da68_18 f = .opposed ↔ Opposed check_f3a21e21da68_18 f :=
  opposed_iff _ _
example : probes check_f3a21e21da68_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十条（节选）　确需调整的，应当报原审批机关批准。
条件义务
-/
def check_f0449ff03fe0_10 : Clause := .duty "确需调整的" "" "报原审批机关批准"
theorem rule_f0449ff03fe0_10 (f : Key → Fact) :
    evaluate check_f0449ff03fe0_10 f = .opposed ↔ Opposed check_f0449ff03fe0_10 f :=
  opposed_iff _ _
example : probes check_f0449ff03fe0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第十九条（节选）　系留升空物体飞失的，应当立即向当地空中交通管理部门报告。
条件义务
-/
def check_e74110da441e_19 : Clause := .duty "系留升空物体飞失的" "" "立即向当地空中交通管理部门报告"
theorem rule_e74110da441e_19 (f : Key → Fact) :
    evaluate check_e74110da441e_19 f = .opposed ↔ Opposed check_e74110da441e_19 f :=
  opposed_iff _ _
example : probes check_e74110da441e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
