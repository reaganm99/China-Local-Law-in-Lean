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

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三条（节选）　古城保护范围内涉及文物、世界文化遗产、非物质文化遗产、宗教场所和古树名木保护的，应当执行国家和省文物、文化遗产、宗教场所和古树名木管理等相关法律法规的规定。
条件义务
-/
def check_d94837381a7b_3 : Clause := .duty "古城保护范围内涉及文物、世界文化遗产、非物质文化遗产、宗教场所和古树名木保护的" "" "执行国家和省文物、文化遗产、宗教场所和古树名木管理等相关法律法规的规定"
theorem rule_d94837381a7b_3 (f : Key → Fact) :
    evaluate check_d94837381a7b_3 f = .opposed ↔ Opposed check_d94837381a7b_3 f :=
  opposed_iff _ _
example : probes check_d94837381a7b_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十一条（节选）　古城内的供水、排水、排污、燃气等地下管网和电力、通讯、有线电视等线网设施新建、改造的，应当与道路改造统一规划、同步实施、入地埋设。
条件义务
-/
def check_d94837381a7b_31 : Clause := .duty "古城内的供水、排水、排污、燃气等地下管网和电力、通讯、有线电视等线网设施新建、改造的" "" "与道路改造统一规划、同步实施、入地埋设"
theorem rule_d94837381a7b_31 (f : Key → Fact) :
    evaluate check_d94837381a7b_31 f = .opposed ↔ Opposed check_d94837381a7b_31 f :=
  opposed_iff _ _
example : probes check_d94837381a7b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第六条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_1d643f0b43b8_6 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_1d643f0b43b8_6 (f : Key → Fact) :
    evaluate check_1d643f0b43b8_6 f = .opposed ↔ Opposed check_1d643f0b43b8_6 f :=
  opposed_iff _ _
example : probes check_1d643f0b43b8_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第七条（节选）　申报列入市人民代表大会常务委员会年度立法计划的立法项目的，应当按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料。
条件义务
-/
def check_1d643f0b43b8_7 : Clause := .duty "申报列入市人民代表大会常务委员会年度立法计划的立法项目的" "" "按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料"
theorem rule_1d643f0b43b8_7 (f : Key → Fact) :
    evaluate check_1d643f0b43b8_7 f = .opposed ↔ Opposed check_1d643f0b43b8_7 f :=
  opposed_iff _ _
example : probes check_1d643f0b43b8_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第十一条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_1d643f0b43b8_11 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_1d643f0b43b8_11 (f : Key → Fact) :
    evaluate check_1d643f0b43b8_11 f = .opposed ↔ Opposed check_1d643f0b43b8_11 f :=
  opposed_iff _ _
example : probes check_1d643f0b43b8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第二十五条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_1d643f0b43b8_25 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_1d643f0b43b8_25 (f : Key → Fact) :
    evaluate check_1d643f0b43b8_25 f = .opposed ↔ Opposed check_1d643f0b43b8_25 f :=
  opposed_iff _ _
example : probes check_1d643f0b43b8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第三十六条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_1d643f0b43b8_36 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_1d643f0b43b8_36 (f : Key → Fact) :
    evaluate check_1d643f0b43b8_36 f = .opposed ↔ Opposed check_1d643f0b43b8_36 f :=
  opposed_iff _ _
example : probes check_1d643f0b43b8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第五十条（节选）　期满未作出配套具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_1d643f0b43b8_50 : Clause := .duty "期满未作出配套具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_1d643f0b43b8_50 (f : Key → Fact) :
    evaluate check_1d643f0b43b8_50 f = .opposed ↔ Opposed check_1d643f0b43b8_50 f :=
  opposed_iff _ _
example : probes check_1d643f0b43b8_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第十五条（节选）　城市轨道交通建设依法使用相邻土地地表、地下、地上空间的，有关单位和个人应当提供必要的便利。
条件义务
-/
def check_1cd8e404c84f_15 : Clause := .duty "城市轨道交通建设依法使用相邻土地地表、地下、地上空间的" "有关单位和个人" "提供必要的便利"
theorem rule_1cd8e404c84f_15 (f : Key → Fact) :
    evaluate check_1cd8e404c84f_15 f = .opposed ↔ Opposed check_1cd8e404c84f_15 f :=
  opposed_iff _ _
example : probes check_1cd8e404c84f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第二十二条（节选）　评估认为作业活动影响城市轨道交通安全的，作业单位或者个人应当及时采取必要措施。
条件义务
-/
def check_1cd8e404c84f_22 : Clause := .duty "评估认为作业活动影响城市轨道交通安全的" "作业单位或者个人" "及时采取必要措施"
theorem rule_1cd8e404c84f_22 (f : Key → Fact) :
    evaluate check_1cd8e404c84f_22 f = .opposed ↔ Opposed check_1cd8e404c84f_22 f :=
  opposed_iff _ _
example : probes check_1cd8e404c84f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第三十条（节选）　乘客超程乘车的，应当补交超过部分相应票款。
条件义务
-/
def check_1cd8e404c84f_30 : Clause := .duty "乘客超程乘车的" "" "补交超过部分相应票款"
theorem rule_1cd8e404c84f_30 (f : Key → Fact) :
    evaluate check_1cd8e404c84f_30 f = .opposed ↔ Opposed check_1cd8e404c84f_30 f :=
  opposed_iff _ _
example : probes check_1cd8e404c84f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第三十一条（节选）　城市轨道交通设备设施发生故障的，运营单位应当及时排除。
条件义务
-/
def check_1cd8e404c84f_31 : Clause := .duty "城市轨道交通设备设施发生故障的" "运营单位" "及时排除"
theorem rule_1cd8e404c84f_31 (f : Key → Fact) :
    evaluate check_1cd8e404c84f_31 f = .opposed ↔ Opposed check_1cd8e404c84f_31 f :=
  opposed_iff _ _
example : probes check_1cd8e404c84f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第二十七条（节选）　新建住宅小区、商住综合楼依法规划餐饮服务用房的，应当建设专用烟道。
条件义务
-/
def check_94a8a79196ed_27 : Clause := .duty "新建住宅小区、商住综合楼依法规划餐饮服务用房的" "" "建设专用烟道"
theorem rule_94a8a79196ed_27 (f : Key → Fact) :
    evaluate check_94a8a79196ed_27 f = .opposed ↔ Opposed check_94a8a79196ed_27 f :=
  opposed_iff _ _
example : probes check_94a8a79196ed_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第八条（节选）　市和区、县（市）人民政府应当依法对主要街道和重点区域制定有关街景的修建性详细规划，并有序组织实施。
并列义务
-/
def check_a1d6f6b3aecc_8 : Clause := .both "市和区、县（市）人民政府" "依法对主要街道和重点区域制定有关街景的修建性详细规划" "有序组织实施"
theorem rule_a1d6f6b3aecc_8 (f : Key → Fact) :
    evaluate check_a1d6f6b3aecc_8 f = .opposed ↔ Opposed check_a1d6f6b3aecc_8 f :=
  opposed_iff _ _
example : probes check_a1d6f6b3aecc_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第七条（节选）　村庄规划期限届满或者行政村调整的，应当重新编制村庄规划。
条件义务
-/
def check_bdb1d17e94fa_7 : Clause := .duty "村庄规划期限届满或者行政村调整的" "" "重新编制村庄规划"
theorem rule_bdb1d17e94fa_7 (f : Key → Fact) :
    evaluate check_bdb1d17e94fa_7 f = .opposed ↔ Opposed check_bdb1d17e94fa_7 f :=
  opposed_iff _ _
example : probes check_bdb1d17e94fa_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第十七条（节选）　在村庄规划区内使用集体土地进行乡村公共设施、公益事业、农村住房建设和工业、商业等经营性建设的，应当依法取得乡村建设规划许可证。
条件义务
-/
def check_bdb1d17e94fa_17 : Clause := .duty "在村庄规划区内使用集体土地进行乡村公共设施、公益事业、农村住房建设和工业、商业等经营性建设的" "" "依法取得乡村建设规划许可证"
theorem rule_bdb1d17e94fa_17 (f : Key → Fact) :
    evaluate check_bdb1d17e94fa_17 f = .opposed ↔ Opposed check_bdb1d17e94fa_17 f :=
  opposed_iff _ _
example : probes check_bdb1d17e94fa_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第八条（节选）　建设单位应当将物业管理区域范围向物业买受人明示，并在物业买卖合同中载明。
并列义务
-/
def check_c234ef54cf3c_8 : Clause := .both "建设单位" "将物业管理区域范围向物业买受人明示" "在物业买卖合同中载明"
theorem rule_c234ef54cf3c_8 (f : Key → Fact) :
    evaluate check_c234ef54cf3c_8 f = .opposed ↔ Opposed check_c234ef54cf3c_8 f :=
  opposed_iff _ _
example : probes check_c234ef54cf3c_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第三十二条（节选）　街道办事处、乡镇人民政府应当为物业服务人提供必要的物资支持，并给予相应的补助。
并列义务
-/
def check_c234ef54cf3c_32 : Clause := .both "街道办事处、乡镇人民政府" "为物业服务人提供必要的物资支持" "给予相应的补助"
theorem rule_c234ef54cf3c_32 (f : Key → Fact) :
    evaluate check_c234ef54cf3c_32 f = .opposed ↔ Opposed check_c234ef54cf3c_32 f :=
  opposed_iff _ _
example : probes check_c234ef54cf3c_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第三十三条（节选）　业主对公示内容提出异议的，物业服务人应当及时答复。
条件义务
-/
def check_c234ef54cf3c_33 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "及时答复"
theorem rule_c234ef54cf3c_33 (f : Key → Fact) :
    evaluate check_c234ef54cf3c_33 f = .opposed ↔ Opposed check_c234ef54cf3c_33 f :=
  opposed_iff _ _
example : probes check_c234ef54cf3c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第三十六条（节选）　因未尽管理义务造成电梯、消防、监控等共用设施设备无法正常使用的，原物业服务人应当组织修复或者承担相应责任。
条件义务
-/
def check_c234ef54cf3c_36 : Clause := .duty "因未尽管理义务造成电梯、消防、监控等共用设施设备无法正常使用的" "原物业服务人" "组织修复或者承担相应责任"
theorem rule_c234ef54cf3c_36 (f : Key → Fact) :
    evaluate check_c234ef54cf3c_36 f = .opposed ↔ Opposed check_c234ef54cf3c_36 f :=
  opposed_iff _ _
example : probes check_c234ef54cf3c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第三十七条（节选）　物业费包括电梯和消防设施维修维护、公共水电等费用的，应当列明具体费用和标准。
条件义务
-/
def check_c234ef54cf3c_37 : Clause := .duty "物业费包括电梯和消防设施维修维护、公共水电等费用的" "" "列明具体费用和标准"
theorem rule_c234ef54cf3c_37 (f : Key → Fact) :
    evaluate check_c234ef54cf3c_37 f = .opposed ↔ Opposed check_c234ef54cf3c_37 f :=
  opposed_iff _ _
example : probes check_c234ef54cf3c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四十九条（节选）　物业服务人发现业主、物业使用人使用的窗户、阳台、搁置物、悬挂物存在安全隐患的，应当通知业主或者物业使用人及时处理。
条件义务
-/
def check_c234ef54cf3c_49 : Clause := .duty "物业服务人发现业主、物业使用人使用的窗户、阳台、搁置物、悬挂物存在安全隐患的" "" "通知业主或者物业使用人及时处理"
theorem rule_c234ef54cf3c_49 (f : Key → Fact) :
    evaluate check_c234ef54cf3c_49 f = .opposed ↔ Opposed check_c234ef54cf3c_49 f :=
  opposed_iff _ _
example : probes check_c234ef54cf3c_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第十七条（节选）　符合条件的，应当依法申报或者确定为历史文化街区、文物保护单位和历史建筑等。
条件义务
-/
def check_bb72ebc40a63_17 : Clause := .duty "符合条件的" "" "依法申报或者确定为历史文化街区、文物保护单位和历史建筑等"
theorem rule_bb72ebc40a63_17 (f : Key → Fact) :
    evaluate check_bb72ebc40a63_17 f = .opposed ↔ Opposed check_bb72ebc40a63_17 f :=
  opposed_iff _ _
example : probes check_bb72ebc40a63_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第十条（节选）　符合条件的，绍兴市黄酒行业协会应当依法准许其使用并发放证明商标使用证。
条件义务
-/
def check_6d4f9e0783da_10 : Clause := .duty "符合条件的" "绍兴市黄酒行业协会" "依法准许其使用并发放证明商标使用证"
theorem rule_6d4f9e0783da_10 (f : Key → Fact) :
    evaluate check_6d4f9e0783da_10 f = .opposed ↔ Opposed check_6d4f9e0783da_10 f :=
  opposed_iff _ _
example : probes check_6d4f9e0783da_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
