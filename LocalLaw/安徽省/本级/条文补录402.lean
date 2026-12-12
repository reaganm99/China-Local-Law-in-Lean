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

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第四十九条（节选）　供电企业发现重要电力用户未采取应急安全保护措施或者存在其他用电安全隐患的，应当书面告知用户并督促整改。
条件义务
-/
def check_b06286f3bb1d_49 : Clause := .duty "供电企业发现重要电力用户未采取应急安全保护措施或者存在其他用电安全隐患的" "" "书面告知用户并督促整改"
theorem rule_b06286f3bb1d_49 (f : Key → Fact) :
    evaluate check_b06286f3bb1d_49 f = .opposed ↔ Opposed check_b06286f3bb1d_49 f :=
  opposed_iff _ _
example : probes check_b06286f3bb1d_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十六条（节选）　国家机关为履行法定职责需要调取特定用户数据的，应当符合法律、行政法规规定。
条件义务
-/
def check_b06286f3bb1d_56 : Clause := .duty "国家机关为履行法定职责需要调取特定用户数据的" "" "符合法律、行政法规规定"
theorem rule_b06286f3bb1d_56 (f : Key → Fact) :
    evaluate check_b06286f3bb1d_56 f = .opposed ↔ Opposed check_b06286f3bb1d_56 f :=
  opposed_iff _ _
example : probes check_b06286f3bb1d_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第九条（节选）　安全设施的设计未经劳动行政主管部门参加审查并同意的，矿山企业主管部门不得批准设计。
条件禁止
-/
def check_f641ea2e23fc_9 : Clause := .ban "安全设施的设计未经劳动行政主管部门参加审查并同意的" "矿山企业主管部门" "批准设计"
theorem rule_f641ea2e23fc_9 (f : Key → Fact) :
    evaluate check_f641ea2e23fc_9 f = .opposed ↔ Opposed check_f641ea2e23fc_9 f :=
  opposed_iff _ _
example : probes check_f641ea2e23fc_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第七条（节选）　省人民政府应当组织本级自然资源、农业农村主管部门对补充耕地的数量进行认定、对补充耕地的质量进行验收，并加强耕地质量跟踪评价。
并列义务
-/
def check_6af9ac4b316a_7 : Clause := .both "省人民政府" "组织本级自然资源、农业农村主管部门对补充耕地的数量进行认定、对补充耕地的质量进行验收" "加强耕地质量跟踪评价"
theorem rule_6af9ac4b316a_7 (f : Key → Fact) :
    evaluate check_6af9ac4b316a_7 f = .opposed ↔ Opposed check_6af9ac4b316a_7 f :=
  opposed_iff _ _
example : probes check_6af9ac4b316a_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十五条（节选）　对赡养人、扶养人照顾患病住院或者失能老年人的，应当依法保障其护理假。
条件义务
-/
def check_c7d8836680aa_15 : Clause := .duty "对赡养人、扶养人照顾患病住院或者失能老年人的" "" "依法保障其护理假"
theorem rule_c7d8836680aa_15 (f : Key → Fact) :
    evaluate check_c7d8836680aa_15 f = .opposed ↔ Opposed check_c7d8836680aa_15 f :=
  opposed_iff _ _
example : probes check_c7d8836680aa_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十八条（节选）　赡养人、扶养人不履行赡养、扶养义务的，基层群众性自治组织、老年人组织或者赡养人、扶养人所在单位应当督促其履行。
条件义务
-/
def check_c7d8836680aa_18 : Clause := .duty "赡养人、扶养人不履行赡养、扶养义务的" "基层群众性自治组织、老年人组织或者赡养人、扶养人所在单位" "督促其履行"
theorem rule_c7d8836680aa_18 (f : Key → Fact) :
    evaluate check_c7d8836680aa_18 f = .opposed ↔ Opposed check_c7d8836680aa_18 f :=
  opposed_iff _ _
example : probes check_c7d8836680aa_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第四十九条（节选）　其代理人代为办理的，应当严格审查其代理资格。
条件义务
-/
def check_c7d8836680aa_49 : Clause := .duty "其代理人代为办理的" "" "严格审查其代理资格"
theorem rule_c7d8836680aa_49 (f : Key → Fact) :
    evaluate check_c7d8836680aa_49 f = .opposed ↔ Opposed check_c7d8836680aa_49 f :=
  opposed_iff _ _
example : probes check_c7d8836680aa_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第十四条（节选）　通航建筑物运行单位向过往船舶收取过闸费的，应当报经省人民政府发展改革部门会同交通运输或者水行政部门核定收费标准。
条件义务
-/
def check_b3248b2e4633_14 : Clause := .duty "通航建筑物运行单位向过往船舶收取过闸费的" "" "报经省人民政府发展改革部门会同交通运输或者水行政部门核定收费标准"
theorem rule_b3248b2e4633_14 (f : Key → Fact) :
    evaluate check_b3248b2e4633_14 f = .opposed ↔ Opposed check_b3248b2e4633_14 f :=
  opposed_iff _ _
example : probes check_b3248b2e4633_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第十七条（节选）　在通航河段或者其上游兴建水利工程控制或者引走水源的，建设单位应当保证航道和船闸所需要的通航流量。
条件义务
-/
def check_b3248b2e4633_17 : Clause := .duty "在通航河段或者其上游兴建水利工程控制或者引走水源的" "建设单位" "保证航道和船闸所需要的通航流量"
theorem rule_b3248b2e4633_17 (f : Key → Fact) :
    evaluate check_b3248b2e4633_17 f = .opposed ↔ Opposed check_b3248b2e4633_17 f :=
  opposed_iff _ _
example : probes check_b3248b2e4633_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第二十条（节选）　突发事件涉及通航建筑物的，通航建筑物运行单位应当按照通航建筑物运行突发事件应急预案组织应急抢通。
条件义务
-/
def check_b3248b2e4633_20 : Clause := .duty "突发事件涉及通航建筑物的" "通航建筑物运行单位" "按照通航建筑物运行突发事件应急预案组织应急抢通"
theorem rule_b3248b2e4633_20 (f : Key → Fact) :
    evaluate check_b3248b2e4633_20 f = .opposed ↔ Opposed check_b3248b2e4633_20 f :=
  opposed_iff _ _
example : probes check_b3248b2e4633_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十四条（节选）　高速公路经营者、管理者发现行人、非机动车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车以及其他设计最高时速低于七十公里的机动车从收费站或者服务区进入高速公路的，应当配合公安机关交通管理部门予以阻止。
条件义务
-/
def check_aef7a980b8d3_44 : Clause := .duty "高速公路经营者、管理者发现行人、非机动车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车以及其他设计最高时速低于七十公里的机动车从收费站或者服务区进入高速公路的" "" "配合公安机关交通管理部门予以阻止"
theorem rule_aef7a980b8d3_44 (f : Key → Fact) :
    evaluate check_aef7a980b8d3_44 f = .opposed ↔ Opposed check_aef7a980b8d3_44 f :=
  opposed_iff _ _
example : probes check_aef7a980b8d3_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十七条（节选）　机动车驾驶人发生交通事故后逃逸的，乘车人、车辆所有人和其他事故现场目击人员、知情人员应当向公安机关交通管理部门或者交通警察举报。
条件义务
-/
def check_aef7a980b8d3_47 : Clause := .duty "机动车驾驶人发生交通事故后逃逸的" "乘车人、车辆所有人和其他事故现场目击人员、知情人员" "向公安机关交通管理部门或者交通警察举报"
theorem rule_aef7a980b8d3_47 (f : Key → Fact) :
    evaluate check_aef7a980b8d3_47 f = .opposed ↔ Opposed check_aef7a980b8d3_47 f :=
  opposed_iff _ _
example : probes check_aef7a980b8d3_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第十八条（节选）　有关组织和个人因保护本办法规定保护的野生动物造成人员伤亡、农作物或者其他财产损失的，县级人民政府应当按照省人民政府的有关规定给予补偿。
条件义务
-/
def check_ef072dd92fd9_18 : Clause := .duty "有关组织和个人因保护本办法规定保护的野生动物造成人员伤亡、农作物或者其他财产损失的" "县级人民政府" "按照省人民政府的有关规定给予补偿"
theorem rule_ef072dd92fd9_18 (f : Key → Fact) :
    evaluate check_ef072dd92fd9_18 f = .opposed ↔ Opposed check_ef072dd92fd9_18 f :=
  opposed_iff _ _
example : probes check_ef072dd92fd9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第十九条（节选）　因特殊原因需要猎捕的，应当严格按照有关法律、法规规定经有管理权限的野生动物保护主管部门批准。
条件义务
-/
def check_ef072dd92fd9_19 : Clause := .duty "因特殊原因需要猎捕的" "" "严格按照有关法律、法规规定经有管理权限的野生动物保护主管部门批准"
theorem rule_ef072dd92fd9_19 (f : Key → Fact) :
    evaluate check_ef072dd92fd9_19 f = .opposed ↔ Opposed check_ef072dd92fd9_19 f :=
  opposed_iff _ _
example : probes check_ef072dd92fd9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第三十条（节选）　出售、利用省重点保护和有重要生态、科学、社会价值的陆生野生动物的，应当提供狩猎、人工繁育、进出口等合法来源证明。
条件义务
-/
def check_ef072dd92fd9_30 : Clause := .duty "出售、利用省重点保护和有重要生态、科学、社会价值的陆生野生动物的" "" "提供狩猎、人工繁育、进出口等合法来源证明"
theorem rule_ef072dd92fd9_30 (f : Key → Fact) :
    evaluate check_ef072dd92fd9_30 f = .opposed ↔ Opposed check_ef072dd92fd9_30 f :=
  opposed_iff _ _
example : probes check_ef072dd92fd9_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第三十三条（节选）　从境外引进野生动物物种的，应当采取安全可靠的防范措施。
条件义务
-/
def check_ef072dd92fd9_33 : Clause := .duty "从境外引进野生动物物种的" "" "采取安全可靠的防范措施"
theorem rule_ef072dd92fd9_33 (f : Key → Fact) :
    evaluate check_ef072dd92fd9_33 f = .opposed ↔ Opposed check_ef072dd92fd9_33 f :=
  opposed_iff _ _
example : probes check_ef072dd92fd9_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十五条（节选）　已经围垦的，应当服从河道清障要求。
条件义务
-/
def check_e15fc4cfeab0_15 : Clause := .duty "已经围垦的" "" "服从河道清障要求"
theorem rule_e15fc4cfeab0_15 (f : Key → Fact) :
    evaluate check_e15fc4cfeab0_15 f = .opposed ↔ Opposed check_e15fc4cfeab0_15 f :=
  opposed_iff _ _
example : probes check_e15fc4cfeab0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二十四条（节选）　洪水影响评价报告未经有关水行政主管部门审查批准的，建设单位不得开工建设。
条件禁止
-/
def check_e15fc4cfeab0_24 : Clause := .ban "洪水影响评价报告未经有关水行政主管部门审查批准的" "建设单位" "开工建设"
theorem rule_e15fc4cfeab0_24 (f : Key → Fact) :
    evaluate check_e15fc4cfeab0_24 f = .opposed ↔ Opposed check_e15fc4cfeab0_24 f :=
  opposed_iff _ _
example : probes check_e15fc4cfeab0_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十一条（节选）　社会工作服务机构等社会组织接受委托参与预防未成年人犯罪相关工作的，应当接受委托方的指导、监督。
条件义务
-/
def check_fc1e13203ac4_21 : Clause := .duty "社会工作服务机构等社会组织接受委托参与预防未成年人犯罪相关工作的" "" "接受委托方的指导、监督"
theorem rule_fc1e13203ac4_21 (f : Key → Fact) :
    evaluate check_fc1e13203ac4_21 f = .opposed ↔ Opposed check_fc1e13203ac4_21 f :=
  opposed_iff _ _
example : probes check_fc1e13203ac4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第二十条（节选）　工会劳动法律监督员办理的监督事项与本人或者其近亲属有利害关系的，应当回避。
条件义务
-/
def check_eb2a0b9854ef_20 : Clause := .duty "工会劳动法律监督员办理的监督事项与本人或者其近亲属有利害关系的" "" "回避"
theorem rule_eb2a0b9854ef_20 (f : Key → Fact) :
    evaluate check_eb2a0b9854ef_20 f = .opposed ↔ Opposed check_eb2a0b9854ef_20 f :=
  opposed_iff _ _
example : probes check_eb2a0b9854ef_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第二十七条（节选）　用人单位违反劳动法律法规的，县级以上人民政府有关部门应当依法将其记入企业信用档案。
条件义务
-/
def check_eb2a0b9854ef_27 : Clause := .duty "用人单位违反劳动法律法规的" "县级以上人民政府有关部门" "依法将其记入企业信用档案"
theorem rule_eb2a0b9854ef_27 (f : Key → Fact) :
    evaluate check_eb2a0b9854ef_27 f = .opposed ↔ Opposed check_eb2a0b9854ef_27 f :=
  opposed_iff _ _
example : probes check_eb2a0b9854ef_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十九条（节选）　市政设施建设工程在保修范围和保修期限内发生质量问题的，施工单位应当履行保修义务。
条件义务
-/
def check_e721475e534e_19 : Clause := .duty "市政设施建设工程在保修范围和保修期限内发生质量问题的" "施工单位" "履行保修义务"
theorem rule_e721475e534e_19 (f : Key → Fact) :
    evaluate check_e721475e534e_19 f = .opposed ↔ Opposed check_e721475e534e_19 f :=
  opposed_iff _ _
example : probes check_e721475e534e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第十八条（节选）　用户申请安装、移装有线电视接收设施的，有线广播电视网络运营单位应当在其公布的时限内保证装机开通。
条件义务
-/
def check_a6fb4b4326b4_18 : Clause := .duty "用户申请安装、移装有线电视接收设施的" "有线广播电视网络运营单位" "在其公布的时限内保证装机开通"
theorem rule_a6fb4b4326b4_18 (f : Key → Fact) :
    evaluate check_a6fb4b4326b4_18 f = .opposed ↔ Opposed check_a6fb4b4326b4_18 f :=
  opposed_iff _ _
example : probes check_a6fb4b4326b4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第三十四条（节选）　重大工程项目确实无法避开而需要迁建广播电视设施的，城乡规划行政主管部门应当在审批前征得有关广播电视行政部门同意。
条件义务
-/
def check_a6fb4b4326b4_34 : Clause := .duty "重大工程项目确实无法避开而需要迁建广播电视设施的" "城乡规划行政主管部门" "在审批前征得有关广播电视行政部门同意"
theorem rule_a6fb4b4326b4_34 (f : Key → Fact) :
    evaluate check_a6fb4b4326b4_34 f = .opposed ↔ Opposed check_a6fb4b4326b4_34 f :=
  opposed_iff _ _
example : probes check_a6fb4b4326b4_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第十一条（节选）　建设工程勘察、设计、施工、监理单位发生重组、合并、分立及改制的，应当依法重新核定资质等级。
条件义务
-/
def check_7e4076edc1b0_11 : Clause := .duty "建设工程勘察、设计、施工、监理单位发生重组、合并、分立及改制的" "" "依法重新核定资质等级"
theorem rule_7e4076edc1b0_11 (f : Key → Fact) :
    evaluate check_7e4076edc1b0_11 f = .opposed ↔ Opposed check_7e4076edc1b0_11 f :=
  opposed_iff _ _
example : probes check_7e4076edc1b0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第十三条（节选）　施工现场专业人员应当经过聘用单位组织的岗位培训，并经过职业能力评价。
并列义务
-/
def check_7e4076edc1b0_13 : Clause := .both "施工现场专业人员" "经过聘用单位组织的岗位培训" "经过职业能力评价"
theorem rule_7e4076edc1b0_13 (f : Key → Fact) :
    evaluate check_7e4076edc1b0_13 f = .opposed ↔ Opposed check_7e4076edc1b0_13 f :=
  opposed_iff _ _
example : probes check_7e4076edc1b0_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二十条（节选）　生产企业应当按照发包方的要求加工生产，并对产品质量负责。
并列义务
-/
def check_7e4076edc1b0_20 : Clause := .both "生产企业" "按照发包方的要求加工生产" "对产品质量负责"
theorem rule_7e4076edc1b0_20 (f : Key → Fact) :
    evaluate check_7e4076edc1b0_20 f = .opposed ↔ Opposed check_7e4076edc1b0_20 f :=
  opposed_iff _ _
example : probes check_7e4076edc1b0_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十条（节选）　投标报价低于工程成本或者高于最高投标限价的，评标委员会应当否决投标人的投标。
条件义务
-/
def check_49976b2cb930_10 : Clause := .duty "投标报价低于工程成本或者高于最高投标限价的" "评标委员会" "否决投标人的投标"
theorem rule_49976b2cb930_10 (f : Key → Fact) :
    evaluate check_49976b2cb930_10 f = .opposed ↔ Opposed check_49976b2cb930_10 f :=
  opposed_iff _ _
example : probes check_49976b2cb930_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十四条（节选）　工程建设中确需调整的，应当在调整前报经原审批部门批准。
条件义务
-/
def check_49976b2cb930_14 : Clause := .duty "工程建设中确需调整的" "" "在调整前报经原审批部门批准"
theorem rule_49976b2cb930_14 (f : Key → Fact) :
    evaluate check_49976b2cb930_14 f = .opposed ↔ Opposed check_49976b2cb930_14 f :=
  opposed_iff _ _
example : probes check_49976b2cb930_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第六条（节选）　引江济淮工程建设运营单位应当加强引江济淮工程质量、安全、生态环境保护以及水质保护、供水保障、航运畅通等日常运营维护管理，并接受行业主管部门的指导和监督。
并列义务
-/
def check_69948308459d_6 : Clause := .both "引江济淮工程建设运营单位" "加强引江济淮工程质量、安全、生态环境保护以及水质保护、供水保障、航运畅通等日常运营维护管理" "接受行业主管部门的指导和监督"
theorem rule_69948308459d_6 (f : Key → Fact) :
    evaluate check_69948308459d_6 f = .opposed ↔ Opposed check_69948308459d_6 f :=
  opposed_iff _ _
example : probes check_69948308459d_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二十七条（节选）　企业事业单位和其他组织破产或者被撤销、注销的，人力资源社会保障部门应当优先安排失业的抚恤优待对象参加就业创业培训。
条件义务
-/
def check_95cb8e645411_27 : Clause := .duty "企业事业单位和其他组织破产或者被撤销、注销的" "人力资源社会保障部门" "优先安排失业的抚恤优待对象参加就业创业培训"
theorem rule_95cb8e645411_27 (f : Key → Fact) :
    evaluate check_95cb8e645411_27 f = .opposed ↔ Opposed check_95cb8e645411_27 f :=
  opposed_iff _ _
example : probes check_95cb8e645411_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第三十二条（节选）　符合当地住房保障条件的抚恤优待对象承租、购买保障性住房的，县级以上人民政府有关部门应当给予优先照顾。
条件义务
-/
def check_95cb8e645411_32 : Clause := .duty "符合当地住房保障条件的抚恤优待对象承租、购买保障性住房的" "县级以上人民政府有关部门" "给予优先照顾"
theorem rule_95cb8e645411_32 (f : Key → Fact) :
    evaluate check_95cb8e645411_32 f = .opposed ↔ Opposed check_95cb8e645411_32 f :=
  opposed_iff _ _
example : probes check_95cb8e645411_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第二十二条（节选）　教育督导机构应当调查核实，并及时反馈核实情况。
并列义务
-/
def check_96c7bb66ac1e_22 : Clause := .both "教育督导机构" "调查核实" "及时反馈核实情况"
theorem rule_96c7bb66ac1e_22 (f : Key → Fact) :
    evaluate check_96c7bb66ac1e_22 f = .opposed ↔ Opposed check_96c7bb66ac1e_22 f :=
  opposed_iff _ _
example : probes check_96c7bb66ac1e_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第二十五条（节选）　教育督导机构发现被督导单位在履行教育职责、规范办学、教育教学质量、校园安全等方面存在重大问题的，应当约谈被督导单位主要负责人。
条件义务
-/
def check_96c7bb66ac1e_25 : Clause := .duty "教育督导机构发现被督导单位在履行教育职责、规范办学、教育教学质量、校园安全等方面存在重大问题的" "" "约谈被督导单位主要负责人"
theorem rule_96c7bb66ac1e_25 (f : Key → Fact) :
    evaluate check_96c7bb66ac1e_25 f = .opposed ↔ Opposed check_96c7bb66ac1e_25 f :=
  opposed_iff _ _
example : probes check_96c7bb66ac1e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第九条（节选）　对符合条件的，有关行政部门应当在法定期限内办理手续。
条件义务
-/
def check_fe34fe33036a_9 : Clause := .duty "对符合条件的" "有关行政部门" "在法定期限内办理手续"
theorem rule_fe34fe33036a_9 (f : Key → Fact) :
    evaluate check_fe34fe33036a_9 f = .opposed ↔ Opposed check_fe34fe33036a_9 f :=
  opposed_iff _ _
example : probes check_fe34fe33036a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第十五条（节选）　法律、法规规定从事文化经营活动需办理消防安全、卫生等许可证件的，应当依法办理。
条件义务
-/
def check_fe34fe33036a_15 : Clause := .duty "法律、法规规定从事文化经营活动需办理消防安全、卫生等许可证件的" "" "依法办理"
theorem rule_fe34fe33036a_15 (f : Key → Fact) :
    evaluate check_fe34fe33036a_15 f = .opposed ↔ Opposed check_fe34fe33036a_15 f :=
  opposed_iff _ _
example : probes check_fe34fe33036a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二十九条（节选）　文化经营单位申请延续行政许可有效期的，应当在该行政许可有效期届满30日前向原作出行政许可决定的行政机关提出申请。
条件义务
-/
def check_fe34fe33036a_29 : Clause := .duty "文化经营单位申请延续行政许可有效期的" "" "在该行政许可有效期届满30日前向原作出行政许可决定的行政机关提出申请"
theorem rule_fe34fe33036a_29 (f : Key → Fact) :
    evaluate check_fe34fe33036a_29 f = .opposed ↔ Opposed check_fe34fe33036a_29 f :=
  opposed_iff _ _
example : probes check_fe34fe33036a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第二十二条（节选）　机关、团体、企业事业单位、住宅小区物业服务企业等有条件的，应当为新就业形态劳动者上门服务、交通工具临时停放等提供便利。
条件义务
-/
def check_e09639a590d7_22 : Clause := .duty "机关、团体、企业事业单位、住宅小区物业服务企业等有条件的" "" "为新就业形态劳动者上门服务、交通工具临时停放等提供便利"
theorem rule_e09639a590d7_22 (f : Key → Fact) :
    evaluate check_e09639a590d7_22 f = .opposed ↔ Opposed check_e09639a590d7_22 f :=
  opposed_iff _ _
example : probes check_e09639a590d7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第八条（节选）　因特殊情况确需调整、变更的，应当按照编制程序进行。
条件义务
-/
def check_950f5ebbbdd9_8 : Clause := .duty "因特殊情况确需调整、变更的" "" "按照编制程序进行"
theorem rule_950f5ebbbdd9_8 (f : Key → Fact) :
    evaluate check_950f5ebbbdd9_8 f = .opposed ↔ Opposed check_950f5ebbbdd9_8 f :=
  opposed_iff _ _
example : probes check_950f5ebbbdd9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第十二条（节选）　利用工业、农业、水利、体育等社会资源发展旅游的，应当保持其内容与环境、景观、设施协调统一。
条件义务
-/
def check_950f5ebbbdd9_12 : Clause := .duty "利用工业、农业、水利、体育等社会资源发展旅游的" "" "保持其内容与环境、景观、设施协调统一"
theorem rule_950f5ebbbdd9_12 (f : Key → Fact) :
    evaluate check_950f5ebbbdd9_12 f = .opposed ↔ Opposed check_950f5ebbbdd9_12 f :=
  opposed_iff _ _
example : probes check_950f5ebbbdd9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第十七条（节选）　利用荒山、荒坡、荒滩、废弃矿山、采煤沉陷区开发旅游项目且符合生态环境保护和相关规划要求的，县级以上人民政府应当优先安排新增建设用地指标。
条件义务
-/
def check_950f5ebbbdd9_17 : Clause := .duty "利用荒山、荒坡、荒滩、废弃矿山、采煤沉陷区开发旅游项目且符合生态环境保护和相关规划要求的" "县级以上人民政府" "优先安排新增建设用地指标"
theorem rule_950f5ebbbdd9_17 (f : Key → Fact) :
    evaluate check_950f5ebbbdd9_17 f = .opposed ↔ Opposed check_950f5ebbbdd9_17 f :=
  opposed_iff _ _
example : probes check_950f5ebbbdd9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第四十八条（节选）　通过网络经营旅游交通、住宿、餐饮、游览、娱乐等单项代订业务的，应当选择具有相应经营资质的经营者作为服务提供方。
条件义务
-/
def check_950f5ebbbdd9_48 : Clause := .duty "通过网络经营旅游交通、住宿、餐饮、游览、娱乐等单项代订业务的" "" "选择具有相应经营资质的经营者作为服务提供方"
theorem rule_950f5ebbbdd9_48 (f : Key → Fact) :
    evaluate check_950f5ebbbdd9_48 f = .opposed ↔ Opposed check_950f5ebbbdd9_48 f :=
  opposed_iff _ _
example : probes check_950f5ebbbdd9_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第十三条（节选）　无线电频率使用期限届满后需要继续使用的，应当在期限届满三十个工作日前向作出许可决定的无线电管理机构提出延续申请。
条件义务
-/
def check_679c8df46a00_13 : Clause := .duty "无线电频率使用期限届满后需要继续使用的" "" "在期限届满三十个工作日前向作出许可决定的无线电管理机构提出延续申请"
theorem rule_679c8df46a00_13 (f : Key → Fact) :
    evaluate check_679c8df46a00_13 f = .opposed ↔ Opposed check_679c8df46a00_13 f :=
  opposed_iff _ _
example : probes check_679c8df46a00_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第五十五条（节选）　无正当理由的，不得委托他人代为照护。
条件禁止
-/
def check_c64f875be52e_55 : Clause := .ban "无正当理由的" "" "委托他人代为照护"
theorem rule_c64f875be52e_55 (f : Key → Fact) :
    evaluate check_c64f875be52e_55 f = .opposed ↔ Opposed check_c64f875be52e_55 f :=
  opposed_iff _ _
example : probes check_c64f875be52e_55 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第九条（节选）　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_c9e3feb27a86_9 : Clause := .duty "村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_c9e3feb27a86_9 (f : Key → Fact) :
    evaluate check_c9e3feb27a86_9 f = .opposed ↔ Opposed check_c9e3feb27a86_9 f :=
  opposed_iff _ _
example : probes check_c9e3feb27a86_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第十七条（节选）　不愿意作为村民委员会成员候选人的，应当在选举日七日前向村民选举委员会提出书面申请。
条件义务
-/
def check_c9e3feb27a86_17 : Clause := .duty "不愿意作为村民委员会成员候选人的" "" "在选举日七日前向村民选举委员会提出书面申请"
theorem rule_c9e3feb27a86_17 (f : Key → Fact) :
    evaluate check_c9e3feb27a86_17 f = .opposed ↔ Opposed check_c9e3feb27a86_17 f :=
  opposed_iff _ _
example : probes check_c9e3feb27a86_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第二十条（节选）　设投票站和流动票箱投票的，应当集中到选举大会会场或者中心投票站开箱、唱票、计票。
条件义务
-/
def check_c9e3feb27a86_20 : Clause := .duty "设投票站和流动票箱投票的" "" "集中到选举大会会场或者中心投票站开箱、唱票、计票"
theorem rule_c9e3feb27a86_20 (f : Key → Fact) :
    evaluate check_c9e3feb27a86_20 f = .opposed ↔ Opposed check_c9e3feb27a86_20 f :=
  opposed_iff _ _
example : probes check_c9e3feb27a86_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第二十四条（节选）　从疫区或者疫情发生区调入应检物品的，调入地林检机构应当在三日内进行复检。
条件义务
-/
def check_60c97001bf12_24 : Clause := .duty "从疫区或者疫情发生区调入应检物品的" "调入地林检机构" "在三日内进行复检"
theorem rule_60c97001bf12_24 (f : Key → Fact) :
    evaluate check_60c97001bf12_24 f = .opposed ↔ Opposed check_60c97001bf12_24 f :=
  opposed_iff _ _
example : probes check_60c97001bf12_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第七条（节选）　公民、法人和其他组织取得林权的，应当申请初始登记。
条件义务
-/
def check_bad1e7055965_7 : Clause := .duty "公民、法人和其他组织取得林权的" "" "申请初始登记"
theorem rule_bad1e7055965_7 (f : Key → Fact) :
    evaluate check_bad1e7055965_7 f = .opposed ↔ Opposed check_bad1e7055965_7 f :=
  opposed_iff _ _
example : probes check_bad1e7055965_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第二十五条（节选）　以转包、租赁方式取得林权的流入方再流转林权的，应当经原流出方同意。
条件义务
-/
def check_bad1e7055965_25 : Clause := .duty "以转包、租赁方式取得林权的流入方再流转林权的" "" "经原流出方同意"
theorem rule_bad1e7055965_25 (f : Key → Fact) :
    evaluate check_bad1e7055965_25 f = .opposed ↔ Opposed check_bad1e7055965_25 f :=
  opposed_iff _ _
example : probes check_bad1e7055965_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第十六条（节选）　在已经批准设立的风景名胜区、自然保护区内的实验区、地质公园内申请设立森林公园的，应当报风景名胜区、自然保护区、地质公园批准机关备案。
条件义务
-/
def check_e7ee7db05ead_16 : Clause := .duty "在已经批准设立的风景名胜区、自然保护区内的实验区、地质公园内申请设立森林公园的" "" "报风景名胜区、自然保护区、地质公园批准机关备案"
theorem rule_e7ee7db05ead_16 (f : Key → Fact) :
    evaluate check_e7ee7db05ead_16 f = .opposed ↔ Opposed check_e7ee7db05ead_16 f :=
  opposed_iff _ _
example : probes check_e7ee7db05ead_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第十七条（节选）　因保护、开发和建设森林公园确需对森林公园总体规划进行调整的，应当报原批准机关批准。
条件义务
-/
def check_e7ee7db05ead_17 : Clause := .duty "因保护、开发和建设森林公园确需对森林公园总体规划进行调整的" "" "报原批准机关批准"
theorem rule_e7ee7db05ead_17 (f : Key → Fact) :
    evaluate check_e7ee7db05ead_17 f = .opposed ↔ Opposed check_e7ee7db05ead_17 f :=
  opposed_iff _ _
example : probes check_e7ee7db05ead_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第二十六条（节选）　因挖砂、取土造成植被破坏的，应当负责恢复。
条件义务
-/
def check_e7ee7db05ead_26 : Clause := .duty "因挖砂、取土造成植被破坏的" "" "负责恢复"
theorem rule_e7ee7db05ead_26 (f : Key → Fact) :
    evaluate check_e7ee7db05ead_26 f = .opposed ↔ Opposed check_e7ee7db05ead_26 f :=
  opposed_iff _ _
example : probes check_e7ee7db05ead_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第十三条（节选）　享受最低生活保障的残疾人住院治疗的，应当降低其城镇职工基本医疗保险、城镇居民基本医疗保险或者新型农村合作医疗保险个人承担的住院费用起付标准。
条件义务
-/
def check_37b92f9c4313_13 : Clause := .duty "享受最低生活保障的残疾人住院治疗的" "" "降低其城镇职工基本医疗保险、城镇居民基本医疗保险或者新型农村合作医疗保险个人承担的住院费用起付标准"
theorem rule_37b92f9c4313_13 (f : Key → Fact) :
    evaluate check_37b92f9c4313_13 f = .opposed ↔ Opposed check_37b92f9c4313_13 f :=
  opposed_iff _ _
example : probes check_37b92f9c4313_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第三十四条（节选）　成年重度残疾人单独立户的，县级以上人民政府应当按照规定将其纳入低保范围。
条件义务
-/
def check_37b92f9c4313_34 : Clause := .duty "成年重度残疾人单独立户的" "县级以上人民政府" "按照规定将其纳入低保范围"
theorem rule_37b92f9c4313_34 (f : Key → Fact) :
    evaluate check_37b92f9c4313_34 f = .opposed ↔ Opposed check_37b92f9c4313_34 f :=
  opposed_iff _ _
example : probes check_37b92f9c4313_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第三十条（节选）　少数民族公民参加本民族重大节日活动的，所在单位应当执行国家和省有关放假的规定。
条件义务
-/
def check_0c2e78fc951c_30 : Clause := .duty "少数民族公民参加本民族重大节日活动的" "所在单位" "执行国家和省有关放假的规定"
theorem rule_0c2e78fc951c_30 (f : Key → Fact) :
    evaluate check_0c2e78fc951c_30 f = .opposed ↔ Opposed check_0c2e78fc951c_30 f :=
  opposed_iff _ _
example : probes check_0c2e78fc951c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第九条（节选）　确需进行此类活动的，规划、建设、土地、无线电管理等有关部门和建设单位应当征得气象主管机构同意。
条件义务
-/
def check_76b96af48ee4_9 : Clause := .duty "确需进行此类活动的" "规划、建设、土地、无线电管理等有关部门和建设单位" "征得气象主管机构同意"
theorem rule_76b96af48ee4_9 (f : Key → Fact) :
    evaluate check_76b96af48ee4_9 f = .opposed ↔ Opposed check_76b96af48ee4_9 f :=
  opposed_iff _ _
example : probes check_76b96af48ee4_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第十三条（节选）　确需改装的，应当向海事管理机构认可的船舶检验机构重新申请建造检验。
条件义务
-/
def check_43af8a84b3e8_13 : Clause := .duty "确需改装的" "" "向海事管理机构认可的船舶检验机构重新申请建造检验"
theorem rule_43af8a84b3e8_13 (f : Key → Fact) :
    evaluate check_43af8a84b3e8_13 f = .opposed ↔ Opposed check_43af8a84b3e8_13 f :=
  opposed_iff _ _
example : probes check_43af8a84b3e8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第二十条（节选）　方案确需改变的，应当经原批准机关同意。
条件义务
-/
def check_8c4a1da34f05_20 : Clause := .duty "方案确需改变的" "" "经原批准机关同意"
theorem rule_8c4a1da34f05_20 (f : Key → Fact) :
    evaluate check_8c4a1da34f05_20 f = .opposed ↔ Opposed check_8c4a1da34f05_20 f :=
  opposed_iff _ _
example : probes check_8c4a1da34f05_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第二十三条（节选）　因建设需要扩建、改建、拆除或者损坏原有水工程设施的，建设单位应当承担扩建、改建的费用和损失补偿费用。
条件义务
-/
def check_8c4a1da34f05_23 : Clause := .duty "因建设需要扩建、改建、拆除或者损坏原有水工程设施的" "建设单位" "承担扩建、改建的费用和损失补偿费用"
theorem rule_8c4a1da34f05_23 (f : Key → Fact) :
    evaluate check_8c4a1da34f05_23 f = .opposed ↔ Opposed check_8c4a1da34f05_23 f :=
  opposed_iff _ _
example : probes check_8c4a1da34f05_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第四条（节选）　专用水文测站和其他单位从事水文活动的，应当接受省水文机构的行业管理。
条件义务
-/
def check_bca1ff00ceb9_4 : Clause := .duty "专用水文测站和其他单位从事水文活动的" "" "接受省水文机构的行业管理"
theorem rule_bca1ff00ceb9_4 (f : Key → Fact) :
    evaluate check_bca1ff00ceb9_4 f = .opposed ↔ Opposed check_bca1ff00ceb9_4 f :=
  opposed_iff _ _
example : probes check_bca1ff00ceb9_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第十条（节选）　新建、改建、扩建涉水工程需要配套建设或者更新改造水文测站的，应当将水文测站的建设或者更新改造经费纳入工程建设概算。
条件义务
-/
def check_bca1ff00ceb9_10 : Clause := .duty "新建、改建、扩建涉水工程需要配套建设或者更新改造水文测站的" "" "将水文测站的建设或者更新改造经费纳入工程建设概算"
theorem rule_bca1ff00ceb9_10 (f : Key → Fact) :
    evaluate check_bca1ff00ceb9_10 f = .opposed ↔ Opposed check_bca1ff00ceb9_10 f :=
  opposed_iff _ _
example : probes check_bca1ff00ceb9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十二条（节选）　货运经营者载运不可解体物品在公路上超限运输的，应当依法取得超限运输车辆通行证。
条件义务
-/
def check_63873c4e4175_12 : Clause := .duty "货运经营者载运不可解体物品在公路上超限运输的" "" "依法取得超限运输车辆通行证"
theorem rule_63873c4e4175_12 (f : Key → Fact) :
    evaluate check_63873c4e4175_12 f = .opposed ↔ Opposed check_63873c4e4175_12 f :=
  opposed_iff _ _
example : probes check_63873c4e4175_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十八条（节选）　经流动检查检测显示超限超载的，货运车辆驾驶人不得拒绝称重检测。
条件禁止
-/
def check_63873c4e4175_18 : Clause := .ban "经流动检查检测显示超限超载的" "货运车辆驾驶人" "拒绝称重检测"
theorem rule_63873c4e4175_18 (f : Key → Fact) :
    evaluate check_63873c4e4175_18 f = .opposed ↔ Opposed check_63873c4e4175_18 f :=
  opposed_iff _ _
example : probes check_63873c4e4175_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第二十二条（节选）　道路运输管理机构应当将货运车辆超限超载违法行为纳入货运企业质量信誉考核和驾驶人诚信考核范围，并将考核结果向社会公布。
并列义务
-/
def check_63873c4e4175_22 : Clause := .both "道路运输管理机构" "将货运车辆超限超载违法行为纳入货运企业质量信誉考核和驾驶人诚信考核范围" "将考核结果向社会公布"
theorem rule_63873c4e4175_22 (f : Key → Fact) :
    evaluate check_63873c4e4175_22 f = .opposed ↔ Opposed check_63873c4e4175_22 f :=
  opposed_iff _ _
example : probes check_63873c4e4175_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第二十条（节选）　因经济困难申请法律援助的，申请人应当如实说明经济困难状况。
条件义务
-/
def check_fedb2f4f837a_20 : Clause := .duty "因经济困难申请法律援助的" "申请人" "如实说明经济困难状况"
theorem rule_fedb2f4f837a_20 (f : Key → Fact) :
    evaluate check_fedb2f4f837a_20 f = .opposed ↔ Opposed check_fedb2f4f837a_20 f :=
  opposed_iff _ _
example : probes check_fedb2f4f837a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第三十条（节选）　使用无人驾驶航空器进行测绘航空摄影的，应当遵守国家和省航空飞行管制的有关规定。
条件义务
-/
def check_90df118e1e40_30 : Clause := .duty "使用无人驾驶航空器进行测绘航空摄影的" "" "遵守国家和省航空飞行管制的有关规定"
theorem rule_90df118e1e40_30 (f : Key → Fact) :
    evaluate check_90df118e1e40_30 f = .opposed ↔ Opposed check_90df118e1e40_30 f :=
  opposed_iff _ _
example : probes check_90df118e1e40_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第二十八条（节选）　经营者不能正常或者继续提供商品、服务的，应当提前三十日以电话、短信、电子邮件、公告等形式告知消费者。
条件义务
-/
def check_eb3019d1c5c5_28 : Clause := .duty "经营者不能正常或者继续提供商品、服务的" "" "提前三十日以电话、短信、电子邮件、公告等形式告知消费者"
theorem rule_eb3019d1c5c5_28 (f : Key → Fact) :
    evaluate check_eb3019d1c5c5_28 f = .opposed ↔ Opposed check_eb3019d1c5c5_28 f :=
  opposed_iff _ _
example : probes check_eb3019d1c5c5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第三十条（节选）　检查、维护设备影响消费者正常使用的，应当至少提前三日告知消费者。
条件义务
-/
def check_eb3019d1c5c5_30 : Clause := .duty "检查、维护设备影响消费者正常使用的" "" "至少提前三日告知消费者"
theorem rule_eb3019d1c5c5_30 (f : Key → Fact) :
    evaluate check_eb3019d1c5c5_30 f = .opposed ↔ Opposed check_eb3019d1c5c5_30 f :=
  opposed_iff _ _
example : probes check_eb3019d1c5c5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三十二条（节选）　公共消防设施、消防装备不足或者不适应实际需要的，应当及时增建、改建、配置或者进行技术改造。
条件义务
-/
def check_797aea3f5e44_32 : Clause := .duty "公共消防设施、消防装备不足或者不适应实际需要的" "" "及时增建、改建、配置或者进行技术改造"
theorem rule_797aea3f5e44_32 (f : Key → Fact) :
    evaluate check_797aea3f5e44_32 f = .opposed ↔ Opposed check_797aea3f5e44_32 f :=
  opposed_iff _ _
example : probes check_797aea3f5e44_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五十八条（节选）　在修建道路以及停电、停水、截断通信线路时有可能影响消防队灭火救援的，有关单位应当事先通知当地消防救援机构。
条件义务
-/
def check_797aea3f5e44_58 : Clause := .duty "在修建道路以及停电、停水、截断通信线路时有可能影响消防队灭火救援的" "有关单位" "事先通知当地消防救援机构"
theorem rule_797aea3f5e44_58 (f : Key → Fact) :
    evaluate check_797aea3f5e44_58 f = .opposed ↔ Opposed check_797aea3f5e44_58 f :=
  opposed_iff _ _
example : probes check_797aea3f5e44_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六十八条（节选）　不及时消除隐患可能严重威胁公共安全的，消防救援机构应当依照规定对危险部位或者场所采取临时查封措施。
条件义务
-/
def check_797aea3f5e44_68 : Clause := .duty "不及时消除隐患可能严重威胁公共安全的" "消防救援机构" "依照规定对危险部位或者场所采取临时查封措施"
theorem rule_797aea3f5e44_68 (f : Key → Fact) :
    evaluate check_797aea3f5e44_68 f = .opposed ↔ Opposed check_797aea3f5e44_68 f :=
  opposed_iff _ _
example : probes check_797aea3f5e44_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第五十条（节选）　查验不合格的，建设单位应当及时解决物业共用部位、共用设施设备存在的问题。
条件义务
-/
def check_4e5abe519af4_50 : Clause := .duty "查验不合格的" "建设单位" "及时解决物业共用部位、共用设施设备存在的问题"
theorem rule_4e5abe519af4_50 (f : Key → Fact) :
    evaluate check_4e5abe519af4_50 f = .opposed ↔ Opposed check_4e5abe519af4_50 f :=
  opposed_iff _ _
example : probes check_4e5abe519af4_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第六十一条（节选）　业主大会决定采用协议方式选聘物业服务企业的，业主委员会应当将两家以上备选的物业服务企业的基本情况、拟签订的物业服务合同的主要内容在物业管理区域内显著位置和智慧物业管理公共服务平台公示。
条件义务
-/
def check_4e5abe519af4_61 : Clause := .duty "业主大会决定采用协议方式选聘物业服务企业的" "业主委员会" "将两家以上备选的物业服务企业的基本情况、拟签订的物业服务合同的主要内容在物业管理区域内显著位置和智慧物业管理公共服务平台公示"
theorem rule_4e5abe519af4_61 (f : Key → Fact) :
    evaluate check_4e5abe519af4_61 f = .opposed ↔ Opposed check_4e5abe519af4_61 f :=
  opposed_iff _ _
example : probes check_4e5abe519af4_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第七十二条（节选）　物业转让或者灭失的，业主或者物业使用人应当结清物业费。
条件义务
-/
def check_4e5abe519af4_72 : Clause := .duty "物业转让或者灭失的" "业主或者物业使用人" "结清物业费"
theorem rule_4e5abe519af4_72 (f : Key → Fact) :
    evaluate check_4e5abe519af4_72 f = .opposed ↔ Opposed check_4e5abe519af4_72 f :=
  opposed_iff _ _
example : probes check_4e5abe519af4_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八十一条（节选）　业主或者物业使用人对房屋装饰装修的，应当事先告知物业服务企业。
条件义务
-/
def check_4e5abe519af4_81 : Clause := .duty "业主或者物业使用人对房屋装饰装修的" "" "事先告知物业服务企业"
theorem rule_4e5abe519af4_81 (f : Key → Fact) :
    evaluate check_4e5abe519af4_81 f = .opposed ↔ Opposed check_4e5abe519af4_81 f :=
  opposed_iff _ _
example : probes check_4e5abe519af4_81 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第九十四条（节选）　业主大会选择自行管理专项维修资金的，应当接受物业管理主管部门的监督。
条件义务
-/
def check_4e5abe519af4_94 : Clause := .duty "业主大会选择自行管理专项维修资金的" "" "接受物业管理主管部门的监督"
theorem rule_4e5abe519af4_94 (f : Key → Fact) :
    evaluate check_4e5abe519af4_94 f = .opposed ↔ Opposed check_4e5abe519af4_94 f :=
  opposed_iff _ _
example : probes check_4e5abe519af4_94 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第七条（节选）　单位和个人发现特种行业经营者及其从业人员有违法犯罪行为的，应当及时向有关部门报告。
条件义务
-/
def check_87282fd196db_7 : Clause := .duty "单位和个人发现特种行业经营者及其从业人员有违法犯罪行为的" "" "及时向有关部门报告"
theorem rule_87282fd196db_7 (f : Key → Fact) :
    evaluate check_87282fd196db_7 f = .opposed ↔ Opposed check_87282fd196db_7 f :=
  opposed_iff _ _
example : probes check_87282fd196db_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第十二条（节选）　已有的生活垃圾收集设施不符合生活垃圾分类标准的，应当予以改造。
条件义务
-/
def check_10eb88f5813f_12 : Clause := .duty "已有的生活垃圾收集设施不符合生活垃圾分类标准的" "" "予以改造"
theorem rule_10eb88f5813f_12 (f : Key → Fact) :
    evaluate check_10eb88f5813f_12 f = .opposed ↔ Opposed check_10eb88f5813f_12 f :=
  opposed_iff _ _
example : probes check_10eb88f5813f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第十四条（节选）　发现有赃物嫌疑的，应当及时报告公安机关。
条件义务
-/
def check_d623e5a040e0_14 : Clause := .duty "发现有赃物嫌疑的" "" "及时报告公安机关"
theorem rule_d623e5a040e0_14 (f : Key → Fact) :
    evaluate check_d623e5a040e0_14 f = .opposed ↔ Opposed check_d623e5a040e0_14 f :=
  opposed_iff _ _
example : probes check_d623e5a040e0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第十七条（节选）　铁路、公路、水利、电信、航运、城市道路、桥梁、涵洞、管线等设施后于电力设施建设（包括改建、扩建）的，不得危及电力设施安全。
条件禁止
-/
def check_d623e5a040e0_17 : Clause := .ban "铁路、公路、水利、电信、航运、城市道路、桥梁、涵洞、管线等设施后于电力设施建设（包括改建、扩建）的" "" "危及电力设施安全"
theorem rule_d623e5a040e0_17 (f : Key → Fact) :
    evaluate check_d623e5a040e0_17 f = .opposed ↔ Opposed check_d623e5a040e0_17 f :=
  opposed_iff _ _
example : probes check_d623e5a040e0_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第十九条（节选）　砍伐树木需要办理采伐手续的，应当依法办理。
条件义务
-/
def check_d623e5a040e0_19 : Clause := .duty "砍伐树木需要办理采伐手续的" "" "依法办理"
theorem rule_d623e5a040e0_19 (f : Key → Fact) :
    evaluate check_d623e5a040e0_19 f = .opposed ↔ Opposed check_d623e5a040e0_19 f :=
  opposed_iff _ _
example : probes check_d623e5a040e0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第二十九条（节选）　因特殊原因不能在规定时间内恢复供电的，供电企业应当及时向电力行政主管部门和用户说明原因。
条件义务
-/
def check_d623e5a040e0_29 : Clause := .duty "因特殊原因不能在规定时间内恢复供电的" "供电企业" "及时向电力行政主管部门和用户说明原因"
theorem rule_d623e5a040e0_29 (f : Key → Fact) :
    evaluate check_d623e5a040e0_29 f = .opposed ↔ Opposed check_d623e5a040e0_29 f :=
  opposed_iff _ _
example : probes check_d623e5a040e0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十八条（节选）　已建住宅小区和其他建筑的建设单位未建设非机动车集中停放场所的，应当划设相对集中的非机动车停放区域。
条件义务
-/
def check_8b0b2a698710_28 : Clause := .duty "已建住宅小区和其他建筑的建设单位未建设非机动车集中停放场所的" "" "划设相对集中的非机动车停放区域"
theorem rule_8b0b2a698710_28 (f : Key → Fact) :
    evaluate check_8b0b2a698710_28 f = .opposed ↔ Opposed check_8b0b2a698710_28 f :=
  opposed_iff _ _
example : probes check_8b0b2a698710_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三十一条（节选）　互联网租赁电动自行车挤占人行道、车行道、绿化道等道路、区域停放的，运营企业应当及时清理。
条件义务
-/
def check_8b0b2a698710_31 : Clause := .duty "互联网租赁电动自行车挤占人行道、车行道、绿化道等道路、区域停放的" "运营企业" "及时清理"
theorem rule_8b0b2a698710_31 (f : Key → Fact) :
    evaluate check_8b0b2a698710_31 f = .opposed ↔ Opposed check_8b0b2a698710_31 f :=
  opposed_iff _ _
example : probes check_8b0b2a698710_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第二十八条（节选）　县级以上人民政府应当组织有关行政管理部门制定畜产品质量安全监督检查计划，并监督实施。
并列义务
-/
def check_5bf7acbd44e9_28 : Clause := .both "县级以上人民政府" "组织有关行政管理部门制定畜产品质量安全监督检查计划" "监督实施"
theorem rule_5bf7acbd44e9_28 (f : Key → Fact) :
    evaluate check_5bf7acbd44e9_28 f = .opposed ↔ Opposed check_5bf7acbd44e9_28 f :=
  opposed_iff _ _
example : probes check_5bf7acbd44e9_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十九条（节选）　知识产权管理部门应当会同人民法院建立知识产权技术调查工作合作机制，并为技术调查官开展工作提供必要的保障。
并列义务
-/
def check_ba9d82092c0d_29 : Clause := .both "知识产权管理部门" "会同人民法院建立知识产权技术调查工作合作机制" "为技术调查官开展工作提供必要的保障"
theorem rule_ba9d82092c0d_29 (f : Key → Fact) :
    evaluate check_ba9d82092c0d_29 f = .opposed ↔ Opposed check_ba9d82092c0d_29 f :=
  opposed_iff _ _
example : probes check_ba9d82092c0d_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第十一条（节选）　勘查、开采矿产资源时发现重要地质遗迹、古生物化石和文物的，应当加以保护并及时报告有关部门。
条件义务
-/
def check_113bc7058f59_11 : Clause := .duty "勘查、开采矿产资源时发现重要地质遗迹、古生物化石和文物的" "" "加以保护并及时报告有关部门"
theorem rule_113bc7058f59_11 (f : Key → Fact) :
    evaluate check_113bc7058f59_11 f = .opposed ↔ Opposed check_113bc7058f59_11 f :=
  opposed_iff _ _
example : probes check_113bc7058f59_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第十八条（节选）　分区、分期完成生态修复的，应当分区、分期提出验收申请。
条件义务
-/
def check_113bc7058f59_18 : Clause := .duty "分区、分期完成生态修复的" "" "分区、分期提出验收申请"
theorem rule_113bc7058f59_18 (f : Key → Fact) :
    evaluate check_113bc7058f59_18 f = .opposed ↔ Opposed check_113bc7058f59_18 f :=
  opposed_iff _ _
example : probes check_113bc7058f59_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第二十六条（节选）　相关部门应当及时受理并依法调查处理，并对举报人的相关信息予以保密。
并列义务
-/
def check_113bc7058f59_26 : Clause := .both "相关部门" "及时受理并依法调查处理" "对举报人的相关信息予以保密"
theorem rule_113bc7058f59_26 (f : Key → Fact) :
    evaluate check_113bc7058f59_26 f = .opposed ↔ Opposed check_113bc7058f59_26 f :=
  opposed_iff _ _
example : probes check_113bc7058f59_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十一条（节选）　各级人民政府应当组织有关部门定期对义务教育阶段收费和使用情况进行检查、审计，并及时将检查、审计的情况向同级人民代表大会或其常务委员会报告。
并列义务
-/
def check_6a0d08999792_11 : Clause := .both "各级人民政府" "组织有关部门定期对义务教育阶段收费和使用情况进行检查、审计" "及时将检查、审计的情况向同级人民代表大会或其常务委员会报告"
theorem rule_6a0d08999792_11 (f : Key → Fact) :
    evaluate check_6a0d08999792_11 f = .opposed ↔ Opposed check_6a0d08999792_11 f :=
  opposed_iff _ _
example : probes check_6a0d08999792_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三条（节选）　县级以上人民政府应当编制突发事件应急体系建设规划，并将其纳入国民经济和社会发展规划。
并列义务
-/
def check_afac3910cb48_3 : Clause := .both "县级以上人民政府" "编制突发事件应急体系建设规划" "将其纳入国民经济和社会发展规划"
theorem rule_afac3910cb48_3 (f : Key → Fact) :
    evaluate check_afac3910cb48_3 f = .opposed ↔ Opposed check_afac3910cb48_3 f :=
  opposed_iff _ _
example : probes check_afac3910cb48_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二十三条（节选）　突发事件依法由上级人民政府统一领导和组织处置的，事发地人民政府应当做好先期处置和配合工作。
条件义务
-/
def check_afac3910cb48_23 : Clause := .duty "突发事件依法由上级人民政府统一领导和组织处置的" "事发地人民政府" "做好先期处置和配合工作"
theorem rule_afac3910cb48_23 (f : Key → Fact) :
    evaluate check_afac3910cb48_23 f = .opposed ↔ Opposed check_afac3910cb48_23 f :=
  opposed_iff _ _
example : probes check_afac3910cb48_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三十条（节选）　财产被征用或者征用后毁损、灭失的，应当参照征用时的价值给予补偿。
条件义务
-/
def check_afac3910cb48_30 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "参照征用时的价值给予补偿"
theorem rule_afac3910cb48_30 (f : Key → Fact) :
    evaluate check_afac3910cb48_30 f = .opposed ↔ Opposed check_afac3910cb48_30 f :=
  opposed_iff _ _
example : probes check_afac3910cb48_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文节选
第七条（节选）　确需青贮下一年春夏季大麦、燕麦、黑麦、密植小麦等其他春夏季作物的，应当在当年10月底前向所在地的县级人民政府农业农村主管部门备案。
条件义务
-/
def check_93a8f2147b5d_7 : Clause := .duty "确需青贮下一年春夏季大麦、燕麦、黑麦、密植小麦等其他春夏季作物的" "" "在当年10月底前向所在地的县级人民政府农业农村主管部门备案"
theorem rule_93a8f2147b5d_7 (f : Key → Fact) :
    evaluate check_93a8f2147b5d_7 f = .opposed ↔ Opposed check_93a8f2147b5d_7 f :=
  opposed_iff _ _
example : probes check_93a8f2147b5d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第八条（节选）　使用人、管理人应当按照房屋使用性质和用途合理使用房屋，并依法承担自建房屋安全使用责任。
并列义务
-/
def check_79468768a60d_8 : Clause := .both "使用人、管理人" "按照房屋使用性质和用途合理使用房屋" "依法承担自建房屋安全使用责任"
theorem rule_79468768a60d_8 (f : Key → Fact) :
    evaluate check_79468768a60d_8 f = .opposed ↔ Opposed check_79468768a60d_8 f :=
  opposed_iff _ _
example : probes check_79468768a60d_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十八条（节选）　以自建房屋作为生产经营或者公益事业场所申请办理相关证照或者登记、备案手续的，有关许可机关应当依法予以审查。
条件义务
-/
def check_79468768a60d_18 : Clause := .duty "以自建房屋作为生产经营或者公益事业场所申请办理相关证照或者登记、备案手续的" "有关许可机关" "依法予以审查"
theorem rule_79468768a60d_18 (f : Key → Fact) :
    evaluate check_79468768a60d_18 f = .opposed ↔ Opposed check_79468768a60d_18 f :=
  opposed_iff _ _
example : probes check_79468768a60d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十四条（节选）　自然保护区性质、范围、界线的调整或者改变以及撤销的，应当按照批准建立的程序报原批准建立的人民政府批准。
条件义务
-/
def check_49216ee8e179_14 : Clause := .duty "自然保护区性质、范围、界线的调整或者改变以及撤销的" "" "按照批准建立的程序报原批准建立的人民政府批准"
theorem rule_49216ee8e179_14 (f : Key → Fact) :
    evaluate check_49216ee8e179_14 f = .opposed ↔ Opposed check_49216ee8e179_14 f :=
  opposed_iff _ _
example : probes check_49216ee8e179_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第二十二条（节选）　权属不明的，应当进行确权并登记。
条件义务
-/
def check_49216ee8e179_22 : Clause := .duty "权属不明的" "" "进行确权并登记"
theorem rule_49216ee8e179_22 (f : Key → Fact) :
    evaluate check_49216ee8e179_22 f = .opposed ↔ Opposed check_49216ee8e179_22 f :=
  opposed_iff _ _
example : probes check_49216ee8e179_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第二十七条（节选）　在自然保护区组织参观、旅游、研学活动的，应当严格按照依法编制的方案进行。
条件义务
-/
def check_49216ee8e179_27 : Clause := .duty "在自然保护区组织参观、旅游、研学活动的" "" "严格按照依法编制的方案进行"
theorem rule_49216ee8e179_27 (f : Key → Fact) :
    evaluate check_49216ee8e179_27 f = .opposed ↔ Opposed check_49216ee8e179_27 f :=
  opposed_iff _ _
example : probes check_49216ee8e179_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第十七条（节选）　用水单位需要执行不同用水价格计价的，应当根据用水性质类别分别安装计量设施。
条件义务
-/
def check_bbd6fd231906_17 : Clause := .duty "用水单位需要执行不同用水价格计价的" "" "根据用水性质类别分别安装计量设施"
theorem rule_bbd6fd231906_17 (f : Key → Fact) :
    evaluate check_bbd6fd231906_17 f = .opposed ↔ Opposed check_bbd6fd231906_17 f :=
  opposed_iff _ _
example : probes check_bbd6fd231906_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第二十五条（节选）　工业生产企业用水不符合行业用水定额、用水重复利用率的，应当进行整改。
条件义务
-/
def check_bbd6fd231906_25 : Clause := .duty "工业生产企业用水不符合行业用水定额、用水重复利用率的" "" "进行整改"
theorem rule_bbd6fd231906_25 (f : Key → Fact) :
    evaluate check_bbd6fd231906_25 f = .opposed ↔ Opposed check_bbd6fd231906_25 f :=
  opposed_iff _ _
example : probes check_bbd6fd231906_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十三条（节选）　当地血防专业机构认定无法清除或者杀灭的，不得移植或者运输。
条件禁止
-/
def check_8719fa7cbd7e_23 : Clause := .ban "当地血防专业机构认定无法清除或者杀灭的" "" "移植或者运输"
theorem rule_8719fa7cbd7e_23 (f : Key → Fact) :
    evaluate check_8719fa7cbd7e_23 f = .opposed ↔ Opposed check_8719fa7cbd7e_23 f :=
  opposed_iff _ _
example : probes check_8719fa7cbd7e_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十五条（节选）　任何组织或者个人在已经消灭钉螺的地区发现钉螺或者疑似钉螺的，应当及时向当地血防专业机构或者其他卫生防疫机构报告。
条件义务
-/
def check_8719fa7cbd7e_25 : Clause := .duty "任何组织或者个人在已经消灭钉螺的地区发现钉螺或者疑似钉螺的" "" "及时向当地血防专业机构或者其他卫生防疫机构报告"
theorem rule_8719fa7cbd7e_25 (f : Key → Fact) :
    evaluate check_8719fa7cbd7e_25 f = .opposed ↔ Opposed check_8719fa7cbd7e_25 f :=
  opposed_iff _ _
example : probes check_8719fa7cbd7e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十六条（节选）　血防专业机构或者其他卫生防疫机构发现血吸虫病疫情或者接到血吸虫病疫情报告的，应当立即向同级卫生行政部门和省、市血防专业机构报告。
条件义务
-/
def check_8719fa7cbd7e_26 : Clause := .duty "血防专业机构或者其他卫生防疫机构发现血吸虫病疫情或者接到血吸虫病疫情报告的" "" "立即向同级卫生行政部门和省、市血防专业机构报告"
theorem rule_8719fa7cbd7e_26 (f : Key → Fact) :
    evaluate check_8719fa7cbd7e_26 f = .opposed ↔ Opposed check_8719fa7cbd7e_26 f :=
  opposed_iff _ _
example : probes check_8719fa7cbd7e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第十条（节选）　行政执法部门委托行政执法的，应当符合法律规定并报本级人民政府法制工作机构备案。
条件义务
-/
def check_8caffbd33df9_10 : Clause := .duty "行政执法部门委托行政执法的" "" "符合法律规定并报本级人民政府法制工作机构备案"
theorem rule_8caffbd33df9_10 (f : Key → Fact) :
    evaluate check_8caffbd33df9_10 f = .opposed ↔ Opposed check_8caffbd33df9_10 f :=
  opposed_iff _ _
example : probes check_8caffbd33df9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第十四条（节选）　行政执法部门和被授权组织实施违法或者不适当具体行政行为的，应当依照有关规定追究责任。
条件义务
-/
def check_8caffbd33df9_14 : Clause := .duty "行政执法部门和被授权组织实施违法或者不适当具体行政行为的" "" "依照有关规定追究责任"
theorem rule_8caffbd33df9_14 (f : Key → Fact) :
    evaluate check_8caffbd33df9_14 f = .opposed ↔ Opposed check_8caffbd33df9_14 f :=
  opposed_iff _ _
example : probes check_8caffbd33df9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第十五条（节选）　县级以上人民政府应当对本行政区域行政执法情况进行检查，并将检查中发现的重大问题报上一级人民政府。
并列义务
-/
def check_8caffbd33df9_15 : Clause := .both "县级以上人民政府" "对本行政区域行政执法情况进行检查" "将检查中发现的重大问题报上一级人民政府"
theorem rule_8caffbd33df9_15 (f : Key → Fact) :
    evaluate check_8caffbd33df9_15 f = .opposed ↔ Opposed check_8caffbd33df9_15 f :=
  opposed_iff _ _
example : probes check_8caffbd33df9_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第十八条（节选）　行政执法部门和被授权组织及其工作人员违法行使职权侵犯公民、法人和其他组织的合法权益造成损害的，应当依法赔偿。
条件义务
-/
def check_8caffbd33df9_18 : Clause := .duty "行政执法部门和被授权组织及其工作人员违法行使职权侵犯公民、法人和其他组织的合法权益造成损害的" "" "依法赔偿"
theorem rule_8caffbd33df9_18 (f : Key → Fact) :
    evaluate check_8caffbd33df9_18 f = .opposed ↔ Opposed check_8caffbd33df9_18 f :=
  opposed_iff _ _
example : probes check_8caffbd33df9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十四条（节选）　见义勇为人员及其亲属因其见义勇为遭受人身损害或者财产损失申请法律援助的，法律援助机构应当及时提供援助。
条件义务
-/
def check_24a5bc6495e9_34 : Clause := .duty "见义勇为人员及其亲属因其见义勇为遭受人身损害或者财产损失申请法律援助的" "法律援助机构" "及时提供援助"
theorem rule_24a5bc6495e9_34 (f : Key → Fact) :
    evaluate check_24a5bc6495e9_34 f = .opposed ↔ Opposed check_24a5bc6495e9_34 f :=
  opposed_iff _ _
example : probes check_24a5bc6495e9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第十四条（节选）　逾期未检定或者检定不合格的，不得继续使用。
条件禁止
-/
def check_e8ba5ef856ed_14 : Clause := .ban "逾期未检定或者检定不合格的" "" "继续使用"
theorem rule_e8ba5ef856ed_14 (f : Key → Fact) :
    evaluate check_e8ba5ef856ed_14 f = .opposed ↔ Opposed check_e8ba5ef856ed_14 f :=
  opposed_iff _ _
example : probes check_e8ba5ef856ed_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三十一条（节选）　发现标识不符合规定或者有质量问题的，应当向所在地县级以上计量行政部门报检。
条件义务
-/
def check_e8ba5ef856ed_31 : Clause := .duty "发现标识不符合规定或者有质量问题的" "" "向所在地县级以上计量行政部门报检"
theorem rule_e8ba5ef856ed_31 (f : Key → Fact) :
    evaluate check_e8ba5ef856ed_31 f = .opposed ↔ Opposed check_e8ba5ef856ed_31 f :=
  opposed_iff _ _
example : probes check_e8ba5ef856ed_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第七条（节选）　县级以上人民政府应当向本级人民代表大会常务委员会报告财政监督情况，并接受其监督。
并列义务
-/
def check_76ddd516d4d6_7 : Clause := .both "县级以上人民政府" "向本级人民代表大会常务委员会报告财政监督情况" "接受其监督"
theorem rule_76ddd516d4d6_7 (f : Key → Fact) :
    evaluate check_76ddd516d4d6_7 f = .opposed ↔ Opposed check_76ddd516d4d6_7 f :=
  opposed_iff _ _
example : probes check_76ddd516d4d6_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第十九条（节选）　因拒绝或者特殊原因未签字或者盖章的，监督检查人员应当在证明材料或者工作底稿上注明原因。
条件义务
-/
def check_76ddd516d4d6_19 : Clause := .duty "因拒绝或者特殊原因未签字或者盖章的" "监督检查人员" "在证明材料或者工作底稿上注明原因"
theorem rule_76ddd516d4d6_19 (f : Key → Fact) :
    evaluate check_76ddd516d4d6_19 f = .opposed ↔ Opposed check_76ddd516d4d6_19 f :=
  opposed_iff _ _
example : probes check_76ddd516d4d6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第四十四条（节选）　从事机动车综合性能检测的，应当依法经市场监督管理部门计量认证。
条件义务
-/
def check_36842c2a0965_44 : Clause := .duty "从事机动车综合性能检测的" "" "依法经市场监督管理部门计量认证"
theorem rule_36842c2a0965_44 (f : Key → Fact) :
    evaluate check_36842c2a0965_44 f = .opposed ↔ Opposed check_36842c2a0965_44 f :=
  opposed_iff _ _
example : probes check_36842c2a0965_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第四十六条（节选）　机动车维修经营者对机动车进行二级维护、总成修理或者整车修理的，应当进行维修质量检验。
条件义务
-/
def check_36842c2a0965_46 : Clause := .duty "机动车维修经营者对机动车进行二级维护、总成修理或者整车修理的" "" "进行维修质量检验"
theorem rule_36842c2a0965_46 (f : Key → Fact) :
    evaluate check_36842c2a0965_46 f = .opposed ↔ Opposed check_36842c2a0965_46 f :=
  opposed_iff _ _
example : probes check_36842c2a0965_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第五十一条（节选）　机动车驾驶员培训机构需要终止经营的，应当在终止前三十日内书面告知原备案机关。
条件义务
-/
def check_36842c2a0965_51 : Clause := .duty "机动车驾驶员培训机构需要终止经营的" "" "在终止前三十日内书面告知原备案机关"
theorem rule_36842c2a0965_51 (f : Key → Fact) :
    evaluate check_36842c2a0965_51 f = .opposed ↔ Opposed check_36842c2a0965_51 f :=
  opposed_iff _ _
example : probes check_36842c2a0965_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第五十八条（节选）　车辆在被暂扣期间因保管不善造成损坏或者灭失的，交通运输主管部门应当依法赔偿。
条件义务
-/
def check_36842c2a0965_58 : Clause := .duty "车辆在被暂扣期间因保管不善造成损坏或者灭失的" "交通运输主管部门" "依法赔偿"
theorem rule_36842c2a0965_58 (f : Key → Fact) :
    evaluate check_36842c2a0965_58 f = .opposed ↔ Opposed check_36842c2a0965_58 f :=
  opposed_iff _ _
example : probes check_36842c2a0965_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第十一条（节选）　信报箱工程验收未通过的，建设行政主管部门不得予以验收备案。
条件禁止
-/
def check_38ca8aab94c8_11 : Clause := .ban "信报箱工程验收未通过的" "建设行政主管部门" "予以验收备案"
theorem rule_38ca8aab94c8_11 (f : Key → Fact) :
    evaluate check_38ca8aab94c8_11 f = .opposed ↔ Opposed check_38ca8aab94c8_11 f :=
  opposed_iff _ _
example : probes check_38ca8aab94c8_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第十九条（节选）　物业服务合同有代收、代转邮件规定或者物业服务企业与业主有约定的，物业服务企业应当为业主代收、代转邮件。
条件义务
-/
def check_38ca8aab94c8_19 : Clause := .duty "物业服务合同有代收、代转邮件规定或者物业服务企业与业主有约定的" "物业服务企业" "为业主代收、代转邮件"
theorem rule_38ca8aab94c8_19 (f : Key → Fact) :
    evaluate check_38ca8aab94c8_19 f = .opposed ↔ Opposed check_38ca8aab94c8_19 f :=
  opposed_iff _ _
example : probes check_38ca8aab94c8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第四十五条（节选）　邮政企业、快递企业应当按照规定向邮政管理部门报送统计资料，并保证统计资料真实、准确、完整。
并列义务
-/
def check_38ca8aab94c8_45 : Clause := .both "邮政企业、快递企业" "按照规定向邮政管理部门报送统计资料" "保证统计资料真实、准确、完整"
theorem rule_38ca8aab94c8_45 (f : Key → Fact) :
    evaluate check_38ca8aab94c8_45 f = .opposed ↔ Opposed check_38ca8aab94c8_45 f :=
  opposed_iff _ _
example : probes check_38ca8aab94c8_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十一条（节选）　施工单位未与铁路运输企业签订安全协议擅自施工、未采取安全防护措施或施工过程中出现可能危及运营安全情况的，施工单位应当立即停止施工并采取相应的安全处置措施。
条件义务
-/
def check_312269b9ddcc_21 : Clause := .duty "施工单位未与铁路运输企业签订安全协议擅自施工、未采取安全防护措施或施工过程中出现可能危及运营安全情况的" "施工单位" "立即停止施工并采取相应的安全处置措施"
theorem rule_312269b9ddcc_21 (f : Key → Fact) :
    evaluate check_312269b9ddcc_21 f = .opposed ↔ Opposed check_312269b9ddcc_21 f :=
  opposed_iff _ _
example : probes check_312269b9ddcc_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十七条（节选）　未经协商擅自施工造成损坏的，后建单位应当依法承担责任。
条件义务
-/
def check_312269b9ddcc_27 : Clause := .duty "未经协商擅自施工造成损坏的" "后建单位" "依法承担责任"
theorem rule_312269b9ddcc_27 (f : Key → Fact) :
    evaluate check_312269b9ddcc_27 f = .opposed ↔ Opposed check_312269b9ddcc_27 f :=
  opposed_iff _ _
example : probes check_312269b9ddcc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第三十条（节选）　在铁路隧道、铁路桥梁外侧等地面沉降区域或者铁路线路坡脚、路堑坡顶实施取土、堆放弃土等可能影响铁路安全行为的，应当采取必要的安全防护措施保证铁路安全。
条件义务
-/
def check_312269b9ddcc_30 : Clause := .duty "在铁路隧道、铁路桥梁外侧等地面沉降区域或者铁路线路坡脚、路堑坡顶实施取土、堆放弃土等可能影响铁路安全行为的" "" "采取必要的安全防护措施保证铁路安全"
theorem rule_312269b9ddcc_30 (f : Key → Fact) :
    evaluate check_312269b9ddcc_30 f = .opposed ↔ Opposed check_312269b9ddcc_30 f :=
  opposed_iff _ _
example : probes check_312269b9ddcc_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第四十五条（节选）　铁路车站设置公共卫生检疫站点的，铁路运输企业应当予以配合。
条件义务
-/
def check_312269b9ddcc_45 : Clause := .duty "铁路车站设置公共卫生检疫站点的" "铁路运输企业" "予以配合"
theorem rule_312269b9ddcc_45 (f : Key → Fact) :
    evaluate check_312269b9ddcc_45 f = .opposed ↔ Opposed check_312269b9ddcc_45 f :=
  opposed_iff _ _
example : probes check_312269b9ddcc_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第四十七条（节选）　铁路沿线设区的市、县级人民政府获悉有危及铁路运输安全的重要情况的，应当及时通报有关的铁路运输企业和铁路监管部门。
条件义务
-/
def check_312269b9ddcc_47 : Clause := .duty "铁路沿线设区的市、县级人民政府获悉有危及铁路运输安全的重要情况的" "" "及时通报有关的铁路运输企业和铁路监管部门"
theorem rule_312269b9ddcc_47 (f : Key → Fact) :
    evaluate check_312269b9ddcc_47 f = .opposed ↔ Opposed check_312269b9ddcc_47 f :=
  opposed_iff _ _
example : probes check_312269b9ddcc_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第七条（节选）　海事管理机构和有关部门应当调查核实举报信息，并对举报人相关信息予以保密。
并列义务
-/
def check_a0207cd7bf41_7 : Clause := .both "海事管理机构和有关部门" "调查核实举报信息" "对举报人相关信息予以保密"
theorem rule_a0207cd7bf41_7 (f : Key → Fact) :
    evaluate check_a0207cd7bf41_7 f = .opposed ↔ Opposed check_a0207cd7bf41_7 f :=
  opposed_iff _ _
example : probes check_a0207cd7bf41_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十三条（节选）　船舶发现码头、装卸站等船舶污染物接收能力不足或者拒绝接收的，应当将有关情况报告当地交通运输部门或者海事管理机构。
条件义务
-/
def check_a0207cd7bf41_23 : Clause := .duty "船舶发现码头、装卸站等船舶污染物接收能力不足或者拒绝接收的" "" "将有关情况报告当地交通运输部门或者海事管理机构"
theorem rule_a0207cd7bf41_23 (f : Key → Fact) :
    evaluate check_a0207cd7bf41_23 f = .opposed ↔ Opposed check_a0207cd7bf41_23 f :=
  opposed_iff _ _
example : probes check_a0207cd7bf41_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三十条（节选）　岸电设施、船舶受电设施发生故障的，应当及时检修并记录。
条件义务
-/
def check_a0207cd7bf41_30 : Clause := .duty "岸电设施、船舶受电设施发生故障的" "" "及时检修并记录"
theorem rule_a0207cd7bf41_30 (f : Key → Fact) :
    evaluate check_a0207cd7bf41_30 f = .opposed ↔ Opposed check_a0207cd7bf41_30 f :=
  opposed_iff _ _
example : probes check_a0207cd7bf41_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三十八条（节选）　载运散装液体危险货物的内河船舶进行检修、拆解前需要洗舱的，应当在具备洗舱能力的洗舱站进行洗舱。
条件义务
-/
def check_a0207cd7bf41_38 : Clause := .duty "载运散装液体危险货物的内河船舶进行检修、拆解前需要洗舱的" "" "在具备洗舱能力的洗舱站进行洗舱"
theorem rule_a0207cd7bf41_38 (f : Key → Fact) :
    evaluate check_a0207cd7bf41_38 f = .opposed ↔ Opposed check_a0207cd7bf41_38 f :=
  opposed_iff _ _
example : probes check_a0207cd7bf41_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十三条（节选）　依法征用有关单位和个人的船舶、污染防治设施、设备、器材以及其他物资的，应当给予公平、合理的补偿。
条件义务
-/
def check_a0207cd7bf41_43 : Clause := .duty "依法征用有关单位和个人的船舶、污染防治设施、设备、器材以及其他物资的" "" "给予公平、合理的补偿"
theorem rule_a0207cd7bf41_43 (f : Key → Fact) :
    evaluate check_a0207cd7bf41_43 f = .opposed ↔ Opposed check_a0207cd7bf41_43 f :=
  opposed_iff _ _
example : probes check_a0207cd7bf41_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第八条（节选）　建设单位应当将强震动监测设施的建设情况报省人民政府地震工作主管部门备案，并接受其业务指导。
并列义务
-/
def check_ef08af2fbc0a_8 : Clause := .both "建设单位" "将强震动监测设施的建设情况报省人民政府地震工作主管部门备案" "接受其业务指导"
theorem rule_ef08af2fbc0a_8 (f : Key → Fact) :
    evaluate check_ef08af2fbc0a_8 f = .opposed ↔ Opposed check_ef08af2fbc0a_8 f :=
  opposed_iff _ _
example : probes check_ef08af2fbc0a_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第三十五条（节选）　审计机关应当加强对地震应急救援、地震灾后过渡性安置和恢复重建的资金、物资的筹集、分配、拨付、使用的审计，并及时公布审计结果。
并列义务
-/
def check_ef08af2fbc0a_35 : Clause := .both "审计机关" "加强对地震应急救援、地震灾后过渡性安置和恢复重建的资金、物资的筹集、分配、拨付、使用的审计" "及时公布审计结果"
theorem rule_ef08af2fbc0a_35 (f : Key → Fact) :
    evaluate check_ef08af2fbc0a_35 f = .opposed ↔ Opposed check_ef08af2fbc0a_35 f :=
  opposed_iff _ _
example : probes check_ef08af2fbc0a_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第三十九条（节选）　县级以上人民政府劳动行政部门应当依法对用人单位订立和履行集体合同情况进行监督检查，并向社会公布。
并列义务
-/
def check_cd8f31594cfb_39 : Clause := .both "县级以上人民政府劳动行政部门" "依法对用人单位订立和履行集体合同情况进行监督检查" "向社会公布"
theorem rule_cd8f31594cfb_39 (f : Key → Fact) :
    evaluate check_cd8f31594cfb_39 f = .opposed ↔ Opposed check_cd8f31594cfb_39 f :=
  opposed_iff _ _
example : probes check_cd8f31594cfb_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第三十二条（节选）　耕地、草原、山林因采矿受到损坏的，非煤矿山企业应当因地制宜采取复垦利用、植树种草或者其他修复利用措施。
条件义务
-/
def check_9a6a6185dab3_32 : Clause := .duty "耕地、草原、山林因采矿受到损坏的" "非煤矿山企业" "因地制宜采取复垦利用、植树种草或者其他修复利用措施"
theorem rule_9a6a6185dab3_32 (f : Key → Fact) :
    evaluate check_9a6a6185dab3_32 f = .opposed ↔ Opposed check_9a6a6185dab3_32 f :=
  opposed_iff _ _
example : probes check_9a6a6185dab3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第十七条（节选）　推荐传承人的，应当征得被推荐人的书面同意。
条件义务
-/
def check_68013b865e6c_17 : Clause := .duty "推荐传承人的" "" "征得被推荐人的书面同意"
theorem rule_68013b865e6c_17 (f : Key → Fact) :
    evaluate check_68013b865e6c_17 f = .opposed ↔ Opposed check_68013b865e6c_17 f :=
  opposed_iff _ _
example : probes check_68013b865e6c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十六条（节选）　分成比例未作规定的，应当按照财务隶属关系分别报国务院财政部门或者省人民政府财政部门批准。
条件义务
-/
def check_375558b297a5_26 : Clause := .duty "分成比例未作规定的" "" "按照财务隶属关系分别报国务院财政部门或者省人民政府财政部门批准"
theorem rule_375558b297a5_26 (f : Key → Fact) :
    evaluate check_375558b297a5_26 f = .opposed ↔ Opposed check_375558b297a5_26 f :=
  opposed_iff _ _
example : probes check_375558b297a5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第三十八条（节选）　县级以上人民政府应当根据常务委员会提出的审查意见对预算调整方案进行研究、修改，并向常务委员会报告。
并列义务
-/
def check_b59635758246_38 : Clause := .both "县级以上人民政府" "根据常务委员会提出的审查意见对预算调整方案进行研究、修改" "向常务委员会报告"
theorem rule_b59635758246_38 (f : Key → Fact) :
    evaluate check_b59635758246_38 f = .opposed ↔ Opposed check_b59635758246_38 f :=
  opposed_iff _ _
example : probes check_b59635758246_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第二十八条（节选）　接种单位、医疗机构等发现疑似预防接种异常反应的，应当按照规定向疾病预防控制机构报告。
条件义务
-/
def check_03ed492b3fcc_28 : Clause := .duty "接种单位、医疗机构等发现疑似预防接种异常反应的" "" "按照规定向疾病预防控制机构报告"
theorem rule_03ed492b3fcc_28 (f : Key → Fact) :
    evaluate check_03ed492b3fcc_28 f = .opposed ↔ Opposed check_03ed492b3fcc_28 f :=
  opposed_iff _ _
example : probes check_03ed492b3fcc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第十七条（节选）　食品生产者在食品生产许可有效期内连续停产超过六个月恢复生产的，应当在恢复生产五日前向所在地县级人民政府食品安全监督管理部门或者其派出机构报告。
条件义务
-/
def check_fc44524b33ec_17 : Clause := .duty "食品生产者在食品生产许可有效期内连续停产超过六个月恢复生产的" "" "在恢复生产五日前向所在地县级人民政府食品安全监督管理部门或者其派出机构报告"
theorem rule_fc44524b33ec_17 (f : Key → Fact) :
    evaluate check_fc44524b33ec_17 f = .opposed ↔ Opposed check_fc44524b33ec_17 f :=
  opposed_iff _ _
example : probes check_fc44524b33ec_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
