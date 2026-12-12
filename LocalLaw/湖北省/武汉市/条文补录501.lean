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

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十八条（节选）　风景区管委会受理建设项目申请后，应当组织相关部门依据风景区总体规划、详细规划和相关法律法规对建设项目进行审核。
阶段义务
-/
def check_423e666bec29_18 : Clause := .duty "风景区管委会受理建设项目申请后" "" "组织相关部门依据风景区总体规划、详细规划和相关法律法规对建设项目进行审核"
theorem rule_423e666bec29_18 (f : Key → Fact) :
    evaluate check_423e666bec29_18 f = .opposed ↔ Opposed check_423e666bec29_18 f :=
  opposed_iff _ _
example : probes check_423e666bec29_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第三十二条（节选）　公积金管委会在拟订住房公积金的缴存比例、确定住房公积金的最高贷款额度等重大事项前，应当采取座谈会、听证会等形式或者通过媒体广泛听取单位和职工的意见。
阶段义务
-/
def check_e181b4e11718_32 : Clause := .duty "公积金管委会在拟订住房公积金的缴存比例、确定住房公积金的最高贷款额度等重大事项前" "" "采取座谈会、听证会等形式或者通过媒体广泛听取单位和职工的意见"
theorem rule_e181b4e11718_32 (f : Key → Fact) :
    evaluate check_e181b4e11718_32 f = .opposed ↔ Opposed check_e181b4e11718_32 f :=
  opposed_iff _ _
example : probes check_e181b4e11718_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第十一条（节选）　承担职务发明创造的员工退休或者与原单位解除劳动关系前，应当将有关专利申请的全部技术资料归还单位。
阶段义务
-/
def check_fdfd0380d46d_11 : Clause := .duty "承担职务发明创造的员工退休或者与原单位解除劳动关系前" "" "将有关专利申请的全部技术资料归还单位"
theorem rule_fdfd0380d46d_11 (f : Key → Fact) :
    evaluate check_fdfd0380d46d_11 f = .opposed ↔ Opposed check_fdfd0380d46d_11 f :=
  opposed_iff _ _
example : probes check_fdfd0380d46d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十四条（节选）　常务委员会在审议议案时，应当邀请有关方面的代表列席会议。
阶段义务
-/
def check_17f5b6d06518_14 : Clause := .duty "常务委员会在审议议案时" "" "邀请有关方面的代表列席会议"
theorem rule_17f5b6d06518_14 (f : Key → Fact) :
    evaluate check_17f5b6d06518_14 f = .opposed ↔ Opposed check_17f5b6d06518_14 f :=
  opposed_iff _ _
example : probes check_17f5b6d06518_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关市人民代表大会代表列席会议。
阶段义务
-/
def check_e5f148387d01_32 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关市人民代表大会代表列席会议"
theorem rule_e5f148387d01_32 (f : Key → Fact) :
    evaluate check_e5f148387d01_32 f = .opposed ↔ Opposed check_e5f148387d01_32 f :=
  opposed_iff _ _
example : probes check_e5f148387d01_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第十六条（节选）　人民防空资产发生转移、变更时，应当办理变更登记。
阶段义务
-/
def check_5ddc593e2fa8_16 : Clause := .duty "人民防空资产发生转移、变更时" "" "办理变更登记"
theorem rule_5ddc593e2fa8_16 (f : Key → Fact) :
    evaluate check_5ddc593e2fa8_16 f = .opposed ↔ Opposed check_5ddc593e2fa8_16 f :=
  opposed_iff _ _
example : probes check_5ddc593e2fa8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第二十八条（节选）　企业和企业经营者受到上述侵害时，有关部门应当依法及时予以制止和处理。
阶段义务
-/
def check_eea03cf3f952_28 : Clause := .duty "企业和企业经营者受到上述侵害时" "有关部门" "依法及时予以制止和处理"
theorem rule_eea03cf3f952_28 (f : Key → Fact) :
    evaluate check_eea03cf3f952_28 f = .opposed ↔ Opposed check_eea03cf3f952_28 f :=
  opposed_iff _ _
example : probes check_eea03cf3f952_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第二十九条（节选）　建设工程开工前，建设单位应当向供水单位查明公共供水设施情况。
阶段义务
-/
def check_91bbf04d9f30_29 : Clause := .duty "建设工程开工前" "建设单位" "向供水单位查明公共供水设施情况"
theorem rule_91bbf04d9f30_29 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_29 f = .opposed ↔ Opposed check_91bbf04d9f30_29 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第三十五条（节选）　采取供水管制措施时，应当优先保障居民生活用水。
阶段义务
-/
def check_91bbf04d9f30_35 : Clause := .duty "采取供水管制措施时" "" "优先保障居民生活用水"
theorem rule_91bbf04d9f30_35 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_35 f = .opposed ↔ Opposed check_91bbf04d9f30_35 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第四十八条（节选）　用户足额补交水费和违约金后，供水单位应当恢复供水。
阶段义务
-/
def check_91bbf04d9f30_48 : Clause := .duty "用户足额补交水费和违约金后" "供水单位" "恢复供水"
theorem rule_91bbf04d9f30_48 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_48 f = .opposed ↔ Opposed check_91bbf04d9f30_48 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十二条（节选）　建设期间，应当安排养老服务过渡用房。
阶段义务
-/
def check_44df46b30abd_12 : Clause := .duty "建设期间" "" "安排养老服务过渡用房"
theorem rule_44df46b30abd_12 (f : Key → Fact) :
    evaluate check_44df46b30abd_12 f = .opposed ↔ Opposed check_44df46b30abd_12 f :=
  opposed_iff _ _
example : probes check_44df46b30abd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第四十二条（节选）　养老机构终止服务后，应当依法清算并办理注销登记。
阶段义务
-/
def check_44df46b30abd_42 : Clause := .duty "养老机构终止服务后" "" "依法清算并办理注销登记"
theorem rule_44df46b30abd_42 (f : Key → Fact) :
    evaluate check_44df46b30abd_42 f = .opposed ↔ Opposed check_44df46b30abd_42 f :=
  opposed_iff _ _
example : probes check_44df46b30abd_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二十四条（节选）　市规划主管部门对历史文化风貌街区保护范围内的建设项目实施规划许可时，应当征求市房屋、文物和建设主管部门的意见。
阶段义务
-/
def check_a8199ea501d2_24 : Clause := .duty "市规划主管部门对历史文化风貌街区保护范围内的建设项目实施规划许可时" "" "征求市房屋、文物和建设主管部门的意见"
theorem rule_a8199ea501d2_24 (f : Key → Fact) :
    evaluate check_a8199ea501d2_24 f = .opposed ↔ Opposed check_a8199ea501d2_24 f :=
  opposed_iff _ _
example : probes check_a8199ea501d2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第四十一条（节选）　市规划主管部门对在优秀历史建筑保护范围内新、扩、改建建（构）筑物实施规划许可时，应当征求市房屋、文物、建设主管部门的意见。
阶段义务
-/
def check_a8199ea501d2_41 : Clause := .duty "市规划主管部门对在优秀历史建筑保护范围内新、扩、改建建（构）筑物实施规划许可时" "" "征求市房屋、文物、建设主管部门的意见"
theorem rule_a8199ea501d2_41 (f : Key → Fact) :
    evaluate check_a8199ea501d2_41 f = .opposed ↔ Opposed check_a8199ea501d2_41 f :=
  opposed_iff _ _
example : probes check_a8199ea501d2_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十六条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_052e8e0f0cf3_26 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_052e8e0f0cf3_26 (f : Key → Fact) :
    evaluate check_052e8e0f0cf3_26 f = .opposed ↔ Opposed check_052e8e0f0cf3_26 f :=
  opposed_iff _ _
example : probes check_052e8e0f0cf3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第三十条（节选）　未经市城市公共客运交通管理机构同意，不得擅自设置和变动公共汽车、电车站点和轮渡码头。
批准或同意等前提
-/
def check_1af9c50b099a_30 : Clause := .ban "未经市城市公共客运交通管理机构同意" "" "擅自设置和变动公共汽车、电车站点和轮渡码头"
theorem rule_1af9c50b099a_30 (f : Key → Fact) :
    evaluate check_1af9c50b099a_30 f = .opposed ↔ Opposed check_1af9c50b099a_30 f :=
  opposed_iff _ _
example : probes check_1af9c50b099a_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第三十二条（节选）　未经公园管理机构批准，不得在公园内营火、垂钓、宿营。
批准或同意等前提
-/
def check_2312fd1bb6b7_32 : Clause := .ban "未经公园管理机构批准" "" "在公园内营火、垂钓、宿营"
theorem rule_2312fd1bb6b7_32 (f : Key → Fact) :
    evaluate check_2312fd1bb6b7_32 f = .opposed ↔ Opposed check_2312fd1bb6b7_32 f :=
  opposed_iff _ _
example : probes check_2312fd1bb6b7_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第十六条（节选）　车辆通行城市桥梁、隧道时，应当遵守限高、限重、限行等相关规定。
阶段义务
-/
def check_3bfa5491c2b0_16 : Clause := .duty "车辆通行城市桥梁、隧道时" "" "遵守限高、限重、限行等相关规定"
theorem rule_3bfa5491c2b0_16 (f : Key → Fact) :
    evaluate check_3bfa5491c2b0_16 f = .opposed ↔ Opposed check_3bfa5491c2b0_16 f :=
  opposed_iff _ _
example : probes check_3bfa5491c2b0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第十二条（节选）　城市绿线划定后，任何单位和个人不得擅自变更和调整。
阶段禁止
-/
def check_141d63126827_12 : Clause := .ban "城市绿线划定后" "任何单位和个人" "擅自变更和调整"
theorem rule_141d63126827_12 (f : Key → Fact) :
    evaluate check_141d63126827_12 f = .opposed ↔ Opposed check_141d63126827_12 f :=
  opposed_iff _ _
example : probes check_141d63126827_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第二十条（节选）　建设工程项目审批部门在对公园绿地、防护绿地和道路绿地等城市绿化工程项目进行前期审批时，应当会同绿化主管部门依据相关技术标准和规范对设计方案进行审核。
阶段义务
-/
def check_141d63126827_20 : Clause := .duty "建设工程项目审批部门在对公园绿地、防护绿地和道路绿地等城市绿化工程项目进行前期审批时" "" "会同绿化主管部门依据相关技术标准和规范对设计方案进行审核"
theorem rule_141d63126827_20 (f : Key → Fact) :
    evaluate check_141d63126827_20 f = .opposed ↔ Opposed check_141d63126827_20 f :=
  opposed_iff _ _
example : probes check_141d63126827_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第二十一条（节选）　绿化工程开工前，建设单位应当到绿化主管部门办理质量监督手续。
阶段义务
-/
def check_141d63126827_21 : Clause := .duty "绿化工程开工前" "建设单位" "到绿化主管部门办理质量监督手续"
theorem rule_141d63126827_21 (f : Key → Fact) :
    evaluate check_141d63126827_21 f = .opposed ↔ Opposed check_141d63126827_21 f :=
  opposed_iff _ _
example : probes check_141d63126827_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二十四条（节选）　有关部门和单位在向中小企业收取行政事业性费用时，必须出示物价部门发放的《收费许可证》。
阶段义务
-/
def check_c73a0e131120_24 : Clause := .duty "有关部门和单位在向中小企业收取行政事业性费用时" "" "出示物价部门发放的《收费许可证》"
theorem rule_c73a0e131120_24 (f : Key → Fact) :
    evaluate check_c73a0e131120_24 f = .opposed ↔ Opposed check_c73a0e131120_24 f :=
  opposed_iff _ _
example : probes check_c73a0e131120_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四条（节选）　市、区人民政府向本级人民代表大会及其常务委员会报告国民经济和社会发展计划执行情况时，应当报告发展循环经济的内容。
阶段义务
-/
def check_f13be06f7fe1_4 : Clause := .duty "市、区人民政府向本级人民代表大会及其常务委员会报告国民经济和社会发展计划执行情况时" "" "报告发展循环经济的内容"
theorem rule_f13be06f7fe1_4 (f : Key → Fact) :
    evaluate check_f13be06f7fe1_4 f = .opposed ↔ Opposed check_f13be06f7fe1_4 f :=
  opposed_iff _ _
example : probes check_f13be06f7fe1_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十三条（节选）　市人民政府有关主管部门在安排基本建设投资资金、科学技术研究开发资金、企业挖潜改造资金、环境保护资金、城建和墙改资金、农业发展资金以及再生资源补贴等资金时，应当优先安排用于循环经济发展项目的资金。
阶段义务
-/
def check_f13be06f7fe1_43 : Clause := .duty "市人民政府有关主管部门在安排基本建设投资资金、科学技术研究开发资金、企业挖潜改造资金、环境保护资金、城建和墙改资金、农业发展资金以及再生资源补贴等资金时" "" "优先安排用于循环经济发展项目的资金"
theorem rule_f13be06f7fe1_43 (f : Key → Fact) :
    evaluate check_f13be06f7fe1_43 f = .opposed ↔ Opposed check_f13be06f7fe1_43 f :=
  opposed_iff _ _
example : probes check_f13be06f7fe1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十条（节选）　机动车经公安交管部门注册登记后，应当依法定期进行安全技术检验和环保检验。
阶段义务
-/
def check_d0d85bf6baa2_10 : Clause := .duty "机动车经公安交管部门注册登记后" "" "依法定期进行安全技术检验和环保检验"
theorem rule_d0d85bf6baa2_10 (f : Key → Fact) :
    evaluate check_d0d85bf6baa2_10 f = .opposed ↔ Opposed check_d0d85bf6baa2_10 f :=
  opposed_iff _ _
example : probes check_d0d85bf6baa2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第二十二条（节选）　当规划部门与公安交管部门意见不一致时，应当提交市规划委员会讨论决定。
阶段义务
-/
def check_d0d85bf6baa2_22 : Clause := .duty "当规划部门与公安交管部门意见不一致时" "" "提交市规划委员会讨论决定"
theorem rule_d0d85bf6baa2_22 (f : Key → Fact) :
    evaluate check_d0d85bf6baa2_22 f = .opposed ↔ Opposed check_d0d85bf6baa2_22 f :=
  opposed_iff _ _
example : probes check_d0d85bf6baa2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第二十七条（节选）　道路主管部门和公安交管部门在进行相关审批时，应当遵循最大限度减少对道路交通通行影响的原则。
阶段义务
-/
def check_d0d85bf6baa2_27 : Clause := .duty "道路主管部门和公安交管部门在进行相关审批时" "" "遵循最大限度减少对道路交通通行影响的原则"
theorem rule_d0d85bf6baa2_27 (f : Key → Fact) :
    evaluate check_d0d85bf6baa2_27 f = .opposed ↔ Opposed check_d0d85bf6baa2_27 f :=
  opposed_iff _ _
example : probes check_d0d85bf6baa2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三十二条（节选）　市人民政府根据道路交通发展状况决定实施重大交通拥堵治理措施前，应当经过公众参与、专家论证、风险评估、合法性审查、集体讨论决定等程序后方可进行。
阶段义务
-/
def check_d0d85bf6baa2_32 : Clause := .duty "市人民政府根据道路交通发展状况决定实施重大交通拥堵治理措施前" "" "经过公众参与、专家论证、风险评估、合法性审查、集体讨论决定等程序后方可进行"
theorem rule_d0d85bf6baa2_32 (f : Key → Fact) :
    evaluate check_d0d85bf6baa2_32 f = .opposed ↔ Opposed check_d0d85bf6baa2_32 f :=
  opposed_iff _ _
example : probes check_d0d85bf6baa2_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第八条（节选）　市、区人民政府及其有关行政管理部门在对客运出租汽车行业的发展和管理作出重大决策前，应当听取客运出租汽车行业协会的意见。
阶段义务
-/
def check_4def67cc9945_8 : Clause := .duty "市、区人民政府及其有关行政管理部门在对客运出租汽车行业的发展和管理作出重大决策前" "" "听取客运出租汽车行业协会的意见"
theorem rule_4def67cc9945_8 (f : Key → Fact) :
    evaluate check_4def67cc9945_8 f = .opposed ↔ Opposed check_4def67cc9945_8 f :=
  opposed_iff _ _
example : probes check_4def67cc9945_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第四十四条（节选）　工会经审会在审计事项结束后，应当按照有关规定建立和管理审计档案。
阶段义务
-/
def check_c6bac84f89d1_44 : Clause := .duty "工会经审会在审计事项结束后" "" "按照有关规定建立和管理审计档案"
theorem rule_c6bac84f89d1_44 (f : Key → Fact) :
    evaluate check_c6bac84f89d1_44 f = .opposed ↔ Opposed check_c6bac84f89d1_44 f :=
  opposed_iff _ _
example : probes check_c6bac84f89d1_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十八条（节选）　单位在起草劳动合同文本或者制订劳动人事管理办法时，应当听取工会意见。
阶段义务
-/
def check_045fd4103b9f_18 : Clause := .duty "单位在起草劳动合同文本或者制订劳动人事管理办法时" "" "听取工会意见"
theorem rule_045fd4103b9f_18 (f : Key → Fact) :
    evaluate check_045fd4103b9f_18 f = .opposed ↔ Opposed check_045fd4103b9f_18 f :=
  opposed_iff _ _
example : probes check_045fd4103b9f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十二条（节选）　有关部门在评选区级以上优秀企业、优秀企业家、文明单位等荣誉称号时，应当征求候选单位工会和上级工会的意见。
阶段义务
-/
def check_045fd4103b9f_32 : Clause := .duty "有关部门在评选区级以上优秀企业、优秀企业家、文明单位等荣誉称号时" "" "征求候选单位工会和上级工会的意见"
theorem rule_045fd4103b9f_32 (f : Key → Fact) :
    evaluate check_045fd4103b9f_32 f = .opposed ↔ Opposed check_045fd4103b9f_32 f :=
  opposed_iff _ _
example : probes check_045fd4103b9f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十三条（节选）　规划主管部门在审批城镇建设修建性详细规划和建筑设计方案时，应当在建筑的布局、体形、朝向、通风和绿化等方面综合审查能源利用和建筑节能的效率。
阶段义务
-/
def check_72b048b017f6_13 : Clause := .duty "规划主管部门在审批城镇建设修建性详细规划和建筑设计方案时" "" "在建筑的布局、体形、朝向、通风和绿化等方面综合审查能源利用和建筑节能的效率"
theorem rule_72b048b017f6_13 (f : Key → Fact) :
    evaluate check_72b048b017f6_13 f = .opposed ↔ Opposed check_72b048b017f6_13 f :=
  opposed_iff _ _
example : probes check_72b048b017f6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十七条（节选）　建设主管部门在办理项目施工许可时，应当查验项目的施工图审查合格书。
阶段义务
-/
def check_72b048b017f6_17 : Clause := .duty "建设主管部门在办理项目施工许可时" "" "查验项目的施工图审查合格书"
theorem rule_72b048b017f6_17 (f : Key → Fact) :
    evaluate check_72b048b017f6_17 f = .opposed ↔ Opposed check_72b048b017f6_17 f :=
  opposed_iff _ _
example : probes check_72b048b017f6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第二十四条（节选）　房地产开发经营项目在销售和交付使用时，应当在售房合同和房屋使用说明书中注明建筑物的节能措施、围护结构保温隔热性能、用能系统和可再生能源利用系统的状况以及相应保护、使用要求。
阶段义务
-/
def check_72b048b017f6_24 : Clause := .duty "房地产开发经营项目在销售和交付使用时" "" "在售房合同和房屋使用说明书中注明建筑物的节能措施、围护结构保温隔热性能、用能系统和可再生能源利用系统的状况以及相应保护、使用要求"
theorem rule_72b048b017f6_24 (f : Key → Fact) :
    evaluate check_72b048b017f6_24 f = .opposed ↔ Opposed check_72b048b017f6_24 f :=
  opposed_iff _ _
example : probes check_72b048b017f6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第十二条（节选）　志愿者注册时，应当提供真实身份信息、服务技能、服务时间、联系方式等个人基本信息。
阶段义务
-/
def check_365b5dc7a592_12 : Clause := .duty "志愿者注册时" "" "提供真实身份信息、服务技能、服务时间、联系方式等个人基本信息"
theorem rule_365b5dc7a592_12 (f : Key → Fact) :
    evaluate check_365b5dc7a592_12 f = .opposed ↔ Opposed check_365b5dc7a592_12 f :=
  opposed_iff _ _
example : probes check_365b5dc7a592_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第二十六条（节选）　志愿服务组织开展专业性志愿服务活动时，应当对志愿者进行专业知识与技能培训。
阶段义务
-/
def check_365b5dc7a592_26 : Clause := .duty "志愿服务组织开展专业性志愿服务活动时" "" "对志愿者进行专业知识与技能培训"
theorem rule_365b5dc7a592_26 (f : Key → Fact) :
    evaluate check_365b5dc7a592_26 f = .opposed ↔ Opposed check_365b5dc7a592_26 f :=
  opposed_iff _ _
example : probes check_365b5dc7a592_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第二十七条（节选）　组织抢险救灾、大型社会活动等可能发生人身伤害危险的志愿服务活动时，志愿服务组织和志愿服务使用单位应当为参加志愿服务活动的志愿者办理必要的保险。
阶段义务
-/
def check_365b5dc7a592_27 : Clause := .duty "组织抢险救灾、大型社会活动等可能发生人身伤害危险的志愿服务活动时" "志愿服务组织和志愿服务使用单位" "为参加志愿服务活动的志愿者办理必要的保险"
theorem rule_365b5dc7a592_27 (f : Key → Fact) :
    evaluate check_365b5dc7a592_27 f = .opposed ↔ Opposed check_365b5dc7a592_27 f :=
  opposed_iff _ _
example : probes check_365b5dc7a592_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三十九条（节选）　进行隧道、基坑等建设工程施工作业时，建设主管部门应当督促建设单位、施工企业采取有效措施保障周边区域房屋安全。
阶段义务
-/
def check_de65460be91e_39 : Clause := .duty "进行隧道、基坑等建设工程施工作业时" "建设主管部门" "督促建设单位、施工企业采取有效措施保障周边区域房屋安全"
theorem rule_de65460be91e_39 (f : Key → Fact) :
    evaluate check_de65460be91e_39 f = .opposed ↔ Opposed check_de65460be91e_39 f :=
  opposed_iff _ _
example : probes check_de65460be91e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十一条（节选）　文物行政主管部门在审查重要工程设计方案时，应当听取有关专家的意见。
阶段义务
-/
def check_11341d9b6433_11 : Clause := .duty "文物行政主管部门在审查重要工程设计方案时" "" "听取有关专家的意见"
theorem rule_11341d9b6433_11 (f : Key → Fact) :
    evaluate check_11341d9b6433_11 f = .opposed ↔ Opposed check_11341d9b6433_11 f :=
  opposed_iff _ _
example : probes check_11341d9b6433_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十三条（节选）　考古调查、勘探工作结束后，文物行政主管部门应当出具证明文书。
阶段义务
-/
def check_11341d9b6433_13 : Clause := .duty "考古调查、勘探工作结束后" "文物行政主管部门" "出具证明文书"
theorem rule_11341d9b6433_13 (f : Key → Fact) :
    evaluate check_11341d9b6433_13 f = .opposed ↔ Opposed check_11341d9b6433_13 f :=
  opposed_iff _ _
example : probes check_11341d9b6433_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第十三条（节选）　生产建设单位在编制水土保持方案时，应当按照国家和省规定的征占地面积、挖填土石方总量等标准相应编制水土保持方案报告书、报告表。
阶段义务
-/
def check_e86d94a9dbed_13 : Clause := .duty "生产建设单位在编制水土保持方案时" "" "按照国家和省规定的征占地面积、挖填土石方总量等标准相应编制水土保持方案报告书、报告表"
theorem rule_e86d94a9dbed_13 (f : Key → Fact) :
    evaluate check_e86d94a9dbed_13 f = .opposed ↔ Opposed check_e86d94a9dbed_13 f :=
  opposed_iff _ _
example : probes check_e86d94a9dbed_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第十一条（节选）　水行政主管部门在审批涉水工程建设项目时，应当依法审查其是否符合水资源保护规划的要求。
阶段义务
-/
def check_41e768e84e07_11 : Clause := .duty "水行政主管部门在审批涉水工程建设项目时" "" "依法审查其是否符合水资源保护规划的要求"
theorem rule_41e768e84e07_11 (f : Key → Fact) :
    evaluate check_41e768e84e07_11 f = .opposed ↔ Opposed check_41e768e84e07_11 f :=
  opposed_iff _ _
example : probes check_41e768e84e07_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三十六条（节选）　当饮用水水源水质达不到规定标准或者供水水量严重不足时，应当及时启动饮用水水源安全保障应急预案。
阶段义务
-/
def check_41e768e84e07_36 : Clause := .duty "当饮用水水源水质达不到规定标准或者供水水量严重不足时" "" "及时启动饮用水水源安全保障应急预案"
theorem rule_41e768e84e07_36 (f : Key → Fact) :
    evaluate check_41e768e84e07_36 f = .opposed ↔ Opposed check_41e768e84e07_36 f :=
  opposed_iff _ _
example : probes check_41e768e84e07_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第二十七条（节选）　测绘人员进行测绘活动时，应当持有国家统一制作的测绘作业证件。
阶段义务
-/
def check_b34aa2023799_27 : Clause := .duty "测绘人员进行测绘活动时" "" "持有国家统一制作的测绘作业证件"
theorem rule_b34aa2023799_27 (f : Key → Fact) :
    evaluate check_b34aa2023799_27 f = .opposed ↔ Opposed check_b34aa2023799_27 f :=
  opposed_iff _ _
example : probes check_b34aa2023799_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第十二条（节选）　在报市人民政府批准前，应当将有关事项向社会公示。
阶段义务
-/
def check_5f86a9b1f830_12 : Clause := .duty "在报市人民政府批准前" "" "将有关事项向社会公示"
theorem rule_5f86a9b1f830_12 (f : Key → Fact) :
    evaluate check_5f86a9b1f830_12 f = .opposed ↔ Opposed check_5f86a9b1f830_12 f :=
  opposed_iff _ _
example : probes check_5f86a9b1f830_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第十八条（节选）　建设单位在出售物业前，应当制定临时管理规约。
阶段义务
-/
def check_e20e554c4e88_18 : Clause := .duty "建设单位在出售物业前" "" "制定临时管理规约"
theorem rule_e20e554c4e88_18 (f : Key → Fact) :
    evaluate check_e20e554c4e88_18 f = .opposed ↔ Opposed check_e20e554c4e88_18 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五十二条（节选）　老旧住宅区完成整治改造后，街道办事处、乡镇人民政府应当组织业主共同决定选聘物业服务企业管理或者由业主自行管理物业。
阶段义务
-/
def check_e20e554c4e88_52 : Clause := .duty "老旧住宅区完成整治改造后" "街道办事处、乡镇人民政府" "组织业主共同决定选聘物业服务企业管理或者由业主自行管理物业"
theorem rule_e20e554c4e88_52 (f : Key → Fact) :
    evaluate check_e20e554c4e88_52 f = .opposed ↔ Opposed check_e20e554c4e88_52 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五十五条（节选）　物业交付使用后，业主、物业使用人应当按照权属登记用途使用物业。
阶段义务
-/
def check_e20e554c4e88_55 : Clause := .duty "物业交付使用后" "业主、物业使用人" "按照权属登记用途使用物业"
theorem rule_e20e554c4e88_55 (f : Key → Fact) :
    evaluate check_e20e554c4e88_55 f = .opposed ↔ Opposed check_e20e554c4e88_55 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第六十五条（节选）　专业经营单位对专业经营设施设备进行维修、养护、更新时，业主、物业使用人、物业服务企业应当予以配合。
阶段义务
-/
def check_e20e554c4e88_65 : Clause := .duty "专业经营单位对专业经营设施设备进行维修、养护、更新时" "业主、物业使用人、物业服务企业" "予以配合"
theorem rule_e20e554c4e88_65 (f : Key → Fact) :
    evaluate check_e20e554c4e88_65 f = .opposed ↔ Opposed check_e20e554c4e88_65 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第七十一条（节选）　有关部门和街道办事处、乡镇人民政府依法对物业管理区域或者物业服务企业履行监督检查职责时，相关单位和个人应当予以配合。
阶段义务
-/
def check_e20e554c4e88_71 : Clause := .duty "有关部门和街道办事处、乡镇人民政府依法对物业管理区域或者物业服务企业履行监督检查职责时" "相关单位和个人" "予以配合"
theorem rule_e20e554c4e88_71 (f : Key → Fact) :
    evaluate check_e20e554c4e88_71 f = .opposed ↔ Opposed check_e20e554c4e88_71 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第二十三条（节选）　轨道交通建设期间，市公安机关交通管理部门应当会同市建设、交通运输等部门和轨道交通建设单位制订交通疏解方案、交通堵塞应急处理预案。
阶段义务
-/
def check_172e9ad8f38b_23 : Clause := .duty "轨道交通建设期间" "市公安机关交通管理部门" "会同市建设、交通运输等部门和轨道交通建设单位制订交通疏解方案、交通堵塞应急处理预案"
theorem rule_172e9ad8f38b_23 (f : Key → Fact) :
    evaluate check_172e9ad8f38b_23 f = .opposed ↔ Opposed check_172e9ad8f38b_23 f :=
  opposed_iff _ _
example : probes check_172e9ad8f38b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第十六条（节选）　捐献遗体交接协议书签订后，利用单位应当在遗体捐献登记表载明的时间内将捐献的遗体运回本单位利用。
阶段义务
-/
def check_40e4c52f193b_16 : Clause := .duty "捐献遗体交接协议书签订后" "利用单位" "在遗体捐献登记表载明的时间内将捐献的遗体运回本单位利用"
theorem rule_40e4c52f193b_16 (f : Key → Fact) :
    evaluate check_40e4c52f193b_16 f = .opposed ↔ Opposed check_40e4c52f193b_16 f :=
  opposed_iff _ _
example : probes check_40e4c52f193b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第十七条（节选）　捐献的遗体在利用前，利用单位应当以适当的方式举行尊重遗体的仪式。
阶段义务
-/
def check_40e4c52f193b_17 : Clause := .duty "捐献的遗体在利用前" "利用单位" "以适当的方式举行尊重遗体的仪式"
theorem rule_40e4c52f193b_17 (f : Key → Fact) :
    evaluate check_40e4c52f193b_17 f = .opposed ↔ Opposed check_40e4c52f193b_17 f :=
  opposed_iff _ _
example : probes check_40e4c52f193b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第十八条（节选）　在受理急救医疗呼救时，应当对伤病员或者现场其他人员给予必要的急救指导。
阶段义务
-/
def check_be3d90d59304_18 : Clause := .duty "在受理急救医疗呼救时" "" "对伤病员或者现场其他人员给予必要的急救指导"
theorem rule_be3d90d59304_18 (f : Key → Fact) :
    evaluate check_be3d90d59304_18 f = .opposed ↔ Opposed check_be3d90d59304_18 f :=
  opposed_iff _ _
example : probes check_be3d90d59304_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第二十七条（节选）　向伤病员或者家属收费时，应当主动告知收费标准。
阶段义务
-/
def check_be3d90d59304_27 : Clause := .duty "向伤病员或者家属收费时" "" "主动告知收费标准"
theorem rule_be3d90d59304_27 (f : Key → Fact) :
    evaluate check_be3d90d59304_27 f = .opposed ↔ Opposed check_be3d90d59304_27 f :=
  opposed_iff _ _
example : probes check_be3d90d59304_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第二十九条（节选）　发生自然灾害、事故灾难、公共卫生事件和社会安全事件时，应当设立临时专用通道。
阶段义务
-/
def check_be3d90d59304_29 : Clause := .duty "发生自然灾害、事故灾难、公共卫生事件和社会安全事件时" "" "设立临时专用通道"
theorem rule_be3d90d59304_29 (f : Key → Fact) :
    evaluate check_be3d90d59304_29 f = .opposed ↔ Opposed check_be3d90d59304_29 f :=
  opposed_iff _ _
example : probes check_be3d90d59304_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第五条（节选）　市人民政府在颁布实施事关本市经济社会发展全局和群众切身利益的重大财政政策前，应当向市人大常委会报告。
阶段义务
-/
def check_335eeeeaddca_5 : Clause := .duty "市人民政府在颁布实施事关本市经济社会发展全局和群众切身利益的重大财政政策前" "" "向市人大常委会报告"
theorem rule_335eeeeaddca_5 (f : Key → Fact) :
    evaluate check_335eeeeaddca_5 f = .opposed ↔ Opposed check_335eeeeaddca_5 f :=
  opposed_iff _ _
example : probes check_335eeeeaddca_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
