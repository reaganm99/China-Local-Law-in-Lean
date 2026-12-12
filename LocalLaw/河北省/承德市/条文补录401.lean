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

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第九条（节选）　提出废止法规项目的，应当说明废止理由和废止后相关的社会关系调整的替代处理措施。
条件义务
-/
def check_76f97ed2bf2d_9 : Clause := .duty "提出废止法规项目的" "" "说明废止理由和废止后相关的社会关系调整的替代处理措施"
theorem rule_76f97ed2bf2d_9 (f : Key → Fact) :
    evaluate check_76f97ed2bf2d_9 f = .opposed ↔ Opposed check_76f97ed2bf2d_9 f :=
  opposed_iff _ _
example : probes check_76f97ed2bf2d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第十条（节选）　提出立法调研项目建议的，应当在申请立项报告中对立法必要性、规范的主要内容和需要解决的主要问题、法律法规政策依据和立法调研安排等作出说明。
条件义务
-/
def check_76f97ed2bf2d_10 : Clause := .duty "提出立法调研项目建议的" "" "在申请立项报告中对立法必要性、规范的主要内容和需要解决的主要问题、法律法规政策依据和立法调研安排等作出说明"
theorem rule_76f97ed2bf2d_10 (f : Key → Fact) :
    evaluate check_76f97ed2bf2d_10 f = .opposed ↔ Opposed check_76f97ed2bf2d_10 f :=
  opposed_iff _ _
example : probes check_76f97ed2bf2d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第十二条（节选）　年度立法计划确需调整的，应当报经主任会议决定。
条件义务
-/
def check_76f97ed2bf2d_12 : Clause := .duty "年度立法计划确需调整的" "" "报经主任会议决定"
theorem rule_76f97ed2bf2d_12 (f : Key → Fact) :
    evaluate check_76f97ed2bf2d_12 f = .opposed ↔ Opposed check_76f97ed2bf2d_12 f :=
  opposed_iff _ _
example : probes check_76f97ed2bf2d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第十七条（节选）　承担起草职责的有关机关和部门不能按照立法计划按时提请审议的，应当向主任会议报告未提请审议原因和有关情况。
条件义务
-/
def check_76f97ed2bf2d_17 : Clause := .duty "承担起草职责的有关机关和部门不能按照立法计划按时提请审议的" "" "向主任会议报告未提请审议原因和有关情况"
theorem rule_76f97ed2bf2d_17 (f : Key → Fact) :
    evaluate check_76f97ed2bf2d_17 f = .opposed ↔ Opposed check_76f97ed2bf2d_17 f :=
  opposed_iff _ _
example : probes check_76f97ed2bf2d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第四十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_76f97ed2bf2d_45 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_76f97ed2bf2d_45 (f : Key → Fact) :
    evaluate check_76f97ed2bf2d_45 f = .opposed ↔ Opposed check_76f97ed2bf2d_45 f :=
  opposed_iff _ _
example : probes check_76f97ed2bf2d_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第十五条（节选）　农田灌溉用水不符合相应水质标准的，县级人民政府应当依法采取措施限期整治。
条件义务
-/
def check_4d5eaad957ba_15 : Clause := .duty "农田灌溉用水不符合相应水质标准的" "县级人民政府" "依法采取措施限期整治"
theorem rule_4d5eaad957ba_15 (f : Key → Fact) :
    evaluate check_4d5eaad957ba_15 f = .opposed ↔ Opposed check_4d5eaad957ba_15 f :=
  opposed_iff _ _
example : probes check_4d5eaad957ba_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第二十三条（节选）　连续停止供热２４小时以上的，供热单位应当依据停供时间相应减收热用户热费。
条件义务
-/
def check_8bd86154a2e1_23 : Clause := .duty "连续停止供热２４小时以上的" "供热单位" "依据停供时间相应减收热用户热费"
theorem rule_8bd86154a2e1_23 (f : Key → Fact) :
    evaluate check_8bd86154a2e1_23 f = .opposed ↔ Opposed check_8bd86154a2e1_23 f :=
  opposed_iff _ _
example : probes check_8bd86154a2e1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第三十一条（节选）　确需临时堆放物料、搭建非永久性建（构）筑物或者其他设施的，应当依法办理审批手续。
条件义务
-/
def check_08bf0beaa2b4_31 : Clause := .duty "确需临时堆放物料、搭建非永久性建（构）筑物或者其他设施的" "" "依法办理审批手续"
theorem rule_08bf0beaa2b4_31 (f : Key → Fact) :
    evaluate check_08bf0beaa2b4_31 f = .opposed ↔ Opposed check_08bf0beaa2b4_31 f :=
  opposed_iff _ _
example : probes check_08bf0beaa2b4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第十一条（节选）　市、县（市、区）文物主管部门应当会同有关部门组织开展工业遗存普查、建立工业遗产建议名录，并对拟认定为工业遗产的工业遗存开展调查。
并列义务
-/
def check_0e2179c0ff4c_11 : Clause := .both "市、县（市、区）文物主管部门" "会同有关部门组织开展工业遗存普查、建立工业遗产建议名录" "对拟认定为工业遗产的工业遗存开展调查"
theorem rule_0e2179c0ff4c_11 (f : Key → Fact) :
    evaluate check_0e2179c0ff4c_11 f = .opposed ↔ Opposed check_0e2179c0ff4c_11 f :=
  opposed_iff _ _
example : probes check_0e2179c0ff4c_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第十七条（节选）　工业遗产权属变更的，工业遗产权属变更后的权利人应当及时将变更情况报市文物主管部门备案。
条件义务
-/
def check_0e2179c0ff4c_17 : Clause := .duty "工业遗产权属变更的" "工业遗产权属变更后的权利人" "及时将变更情况报市文物主管部门备案"
theorem rule_0e2179c0ff4c_17 (f : Key → Fact) :
    evaluate check_0e2179c0ff4c_17 f = .opposed ↔ Opposed check_0e2179c0ff4c_17 f :=
  opposed_iff _ _
example : probes check_0e2179c0ff4c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第十九条（节选）　工业遗产保护责任人应当在文物主管部门指导下做好工业遗产的分类、登记、修复、保管和评估等工作，并建立完备的工业遗产档案。
并列义务
-/
def check_0e2179c0ff4c_19 : Clause := .both "工业遗产保护责任人" "在文物主管部门指导下做好工业遗产的分类、登记、修复、保管和评估等工作" "建立完备的工业遗产档案"
theorem rule_0e2179c0ff4c_19 (f : Key → Fact) :
    evaluate check_0e2179c0ff4c_19 f = .opposed ↔ Opposed check_0e2179c0ff4c_19 f :=
  opposed_iff _ _
example : probes check_0e2179c0ff4c_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十四条（节选）　发生突发事件、自然灾害等情形危及工业遗产安全的，市、县（市、区）人民政府及其工业遗产保护责任人应当及时采取相应处置措施。
条件义务
-/
def check_0e2179c0ff4c_24 : Clause := .duty "发生突发事件、自然灾害等情形危及工业遗产安全的" "市、县（市、区）人民政府及其工业遗产保护责任人" "及时采取相应处置措施"
theorem rule_0e2179c0ff4c_24 (f : Key → Fact) :
    evaluate check_0e2179c0ff4c_24 f = .opposed ↔ Opposed check_0e2179c0ff4c_24 f :=
  opposed_iff _ _
example : probes check_0e2179c0ff4c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第二十一条（节选）　相关信息发生变更的，应当及时更新。
条件义务
-/
def check_b1d9a93b99b6_21 : Clause := .duty "相关信息发生变更的" "" "及时更新"
theorem rule_b1d9a93b99b6_21 (f : Key → Fact) :
    evaluate check_b1d9a93b99b6_21 f = .opposed ↔ Opposed check_b1d9a93b99b6_21 f :=
  opposed_iff _ _
example : probes check_b1d9a93b99b6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第十七条（节选）　单位和个人应当加强杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的日常管理，并主动参加爱卫会组织的杀灭活动。
并列义务
-/
def check_aab4eb1745e5_17 : Clause := .both "单位和个人" "加强杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的日常管理" "主动参加爱卫会组织的杀灭活动"
theorem rule_aab4eb1745e5_17 (f : Key → Fact) :
    evaluate check_aab4eb1745e5_17 f = .opposed ↔ Opposed check_aab4eb1745e5_17 f :=
  opposed_iff _ _
example : probes check_aab4eb1745e5_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第二十四条（节选）　法人、非法人组织等被认定为严重失信主体的，应当依照国家有关规定将其法定代表人、主要负责人、实际控制人纳入失信记录。
条件义务
-/
def check_c9bfc578c8ab_24 : Clause := .duty "法人、非法人组织等被认定为严重失信主体的" "" "依照国家有关规定将其法定代表人、主要负责人、实际控制人纳入失信记录"
theorem rule_c9bfc578c8ab_24 (f : Key → Fact) :
    evaluate check_c9bfc578c8ab_24 f = .opposed ↔ Opposed check_c9bfc578c8ab_24 f :=
  opposed_iff _ _
example : probes check_c9bfc578c8ab_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
