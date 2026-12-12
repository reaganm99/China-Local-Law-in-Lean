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

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第四十一条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_4bf95396d49a_41 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_4bf95396d49a_41 (f : Key → Fact) :
    evaluate check_4bf95396d49a_41 f = .opposed ↔ Opposed check_4bf95396d49a_41 f :=
  opposed_iff _ _
example : probes check_4bf95396d49a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第六十五条（节选）　法规实施满一年后，组织实施单位应当向市人民代表大会常务委员会报告实施情况。
阶段义务
-/
def check_4bf95396d49a_65 : Clause := .duty "法规实施满一年后" "组织实施单位" "向市人民代表大会常务委员会报告实施情况"
theorem rule_4bf95396d49a_65 (f : Key → Fact) :
    evaluate check_4bf95396d49a_65 f = .opposed ↔ Opposed check_4bf95396d49a_65 f :=
  opposed_iff _ _
example : probes check_4bf95396d49a_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第六条（节选）　市人民政府及其有关部门在制定涉及前山河流域保护的行政规范性文件时，应当书面征求中山市人民政府及其有关部门的意见。
阶段义务
-/
def check_c3a431782db0_6 : Clause := .duty "市人民政府及其有关部门在制定涉及前山河流域保护的行政规范性文件时" "" "书面征求中山市人民政府及其有关部门的意见"
theorem rule_c3a431782db0_6 (f : Key → Fact) :
    evaluate check_c3a431782db0_6 f = .opposed ↔ Opposed check_c3a431782db0_6 f :=
  opposed_iff _ _
example : probes check_c3a431782db0_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十四条（节选）　在刑事案件法庭审理活动中，审判人员应当充分保障辩护律师与公诉人有平等的发言权、辩论权。
阶段义务
-/
def check_13467acd212a_24 : Clause := .duty "在刑事案件法庭审理活动中" "审判人员" "充分保障辩护律师与公诉人有平等的发言权、辩论权"
theorem rule_13467acd212a_24 (f : Key → Fact) :
    evaluate check_13467acd212a_24 f = .opposed ↔ Opposed check_13467acd212a_24 f :=
  opposed_iff _ _
example : probes check_13467acd212a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第八条（节选）　登记机构受理申请后，应当编号并出具回执。
阶段义务
-/
def check_449cd5692bdf_8 : Clause := .duty "登记机构受理申请后" "" "编号并出具回执"
theorem rule_449cd5692bdf_8 (f : Key → Fact) :
    evaluate check_449cd5692bdf_8 f = .opposed ↔ Opposed check_449cd5692bdf_8 f :=
  opposed_iff _ _
example : probes check_449cd5692bdf_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第十三条（节选）　代理人申请登记时，应当向登记机构提交申请人的授权委托书、身份证明和代理人身份证明。
阶段义务
-/
def check_449cd5692bdf_13 : Clause := .duty "代理人申请登记时" "" "向登记机构提交申请人的授权委托书、身份证明和代理人身份证明"
theorem rule_449cd5692bdf_13 (f : Key → Fact) :
    evaluate check_449cd5692bdf_13 f = .opposed ↔ Opposed check_449cd5692bdf_13 f :=
  opposed_iff _ _
example : probes check_449cd5692bdf_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三十三条（节选）　各类广告设施所有者发布广告设施招标计划时，应当将发布一定数量的公益广告作为前提条件。
阶段义务
-/
def check_a7368e6db50d_33 : Clause := .duty "各类广告设施所有者发布广告设施招标计划时" "" "将发布一定数量的公益广告作为前提条件"
theorem rule_a7368e6db50d_33 (f : Key → Fact) :
    evaluate check_a7368e6db50d_33 f = .opposed ↔ Opposed check_a7368e6db50d_33 f :=
  opposed_iff _ _
example : probes check_a7368e6db50d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十九条（节选）　建设项目、科学技术研究、技术改造、重要设备购置和更新等项目验收、鉴定时，应当通知本单位的档案机构对项目档案进行验收。
阶段义务
-/
def check_fe9a5c343e04_19 : Clause := .duty "建设项目、科学技术研究、技术改造、重要设备购置和更新等项目验收、鉴定时" "" "通知本单位的档案机构对项目档案进行验收"
theorem rule_fe9a5c343e04_19 (f : Key → Fact) :
    evaluate check_fe9a5c343e04_19 f = .opposed ↔ Opposed check_fe9a5c343e04_19 f :=
  opposed_iff _ _
example : probes check_fe9a5c343e04_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第二十七条（节选）　向档案馆、文件中心移交档案、文件时，应当将档案、文件目录和其它检索工具、参考资料以及相对应的电子文件一并移交。
阶段义务
-/
def check_fe9a5c343e04_27 : Clause := .duty "向档案馆、文件中心移交档案、文件时" "" "将档案、文件目录和其它检索工具、参考资料以及相对应的电子文件一并移交"
theorem rule_fe9a5c343e04_27 (f : Key → Fact) :
    evaluate check_fe9a5c343e04_27 f = .opposed ↔ Opposed check_fe9a5c343e04_27 f :=
  opposed_iff _ _
example : probes check_fe9a5c343e04_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第二十八条（节选）　工作人员调离时，应当与单位档案机构办理档案、文件交接手续。
阶段义务
-/
def check_fe9a5c343e04_28 : Clause := .duty "工作人员调离时" "" "与单位档案机构办理档案、文件交接手续"
theorem rule_fe9a5c343e04_28 (f : Key → Fact) :
    evaluate check_fe9a5c343e04_28 f = .opposed ↔ Opposed check_fe9a5c343e04_28 f :=
  opposed_iff _ _
example : probes check_fe9a5c343e04_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第四十二条（节选）　利用档案、文件时，不得采用勾抹、描摹、涂改或者伪造、剪裁、抽取等行为改变档案、文件原貌。
阶段禁止
-/
def check_fe9a5c343e04_42 : Clause := .ban "利用档案、文件时" "" "采用勾抹、描摹、涂改或者伪造、剪裁、抽取等行为改变档案、文件原貌"
theorem rule_fe9a5c343e04_42 (f : Key → Fact) :
    evaluate check_fe9a5c343e04_42 f = .opposed ↔ Opposed check_fe9a5c343e04_42 f :=
  opposed_iff _ _
example : probes check_fe9a5c343e04_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第三十四条（节选）　在接到市海上搜救中心的指令参加搜救行动时，必须服从市搜救中心和现场指挥的统一调度和指挥。
阶段义务
-/
def check_3c4dcfe661fa_34 : Clause := .duty "在接到市海上搜救中心的指令参加搜救行动时" "" "服从市搜救中心和现场指挥的统一调度和指挥"
theorem rule_3c4dcfe661fa_34 (f : Key → Fact) :
    evaluate check_3c4dcfe661fa_34 f = .opposed ↔ Opposed check_3c4dcfe661fa_34 f :=
  opposed_iff _ _
example : probes check_3c4dcfe661fa_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
