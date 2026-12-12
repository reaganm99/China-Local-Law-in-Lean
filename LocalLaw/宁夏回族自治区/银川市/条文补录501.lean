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

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第五条（节选）　规划主管部门在确定新设置中小学校、幼儿园的建设用地位置前，应当征得教育主管部门的同意。
阶段义务
-/
def check_913ff38b5243_5 : Clause := .duty "规划主管部门在确定新设置中小学校、幼儿园的建设用地位置前" "" "征得教育主管部门的同意"
theorem rule_913ff38b5243_5 (f : Key → Fact) :
    evaluate check_913ff38b5243_5 f = .opposed ↔ Opposed check_913ff38b5243_5 f :=
  opposed_iff _ _
example : probes check_913ff38b5243_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第六条（节选）　规划主管部门在编制新区、开发区、城市旧区改造规划和审批新建住宅小区规划时，应当按照中小学校、幼儿园建设布局专项规划安排中小学校、幼儿园建设用地以及项目。
阶段义务
-/
def check_913ff38b5243_6 : Clause := .duty "规划主管部门在编制新区、开发区、城市旧区改造规划和审批新建住宅小区规划时" "" "按照中小学校、幼儿园建设布局专项规划安排中小学校、幼儿园建设用地以及项目"
theorem rule_913ff38b5243_6 (f : Key → Fact) :
    evaluate check_913ff38b5243_6 f = .opposed ↔ Opposed check_913ff38b5243_6 f :=
  opposed_iff _ _
example : probes check_913ff38b5243_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第二十条（节选）　受伤害学生的父母或其他监护人、参加事故处理的其他人在事故处理过程中，不得借故扰乱学校正常的教育教学秩序。
阶段禁止
-/
def check_77ce52110c66_20 : Clause := .ban "受伤害学生的父母或其他监护人、参加事故处理的其他人在事故处理过程中" "" "借故扰乱学校正常的教育教学秩序"
theorem rule_77ce52110c66_20 (f : Key → Fact) :
    evaluate check_77ce52110c66_20 f = .opposed ↔ Opposed check_77ce52110c66_20 f :=
  opposed_iff _ _
example : probes check_77ce52110c66_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第十四条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_008ac7551bd8_14 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_008ac7551bd8_14 (f : Key → Fact) :
    evaluate check_008ac7551bd8_14 f = .opposed ↔ Opposed check_008ac7551bd8_14 f :=
  opposed_iff _ _
example : probes check_008ac7551bd8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十条（节选）　公共建设项目及政府采购项目进行招投标时，不得对符合资质的非公有制经济组织设置限制条件。
阶段禁止
-/
def check_00995239f6f3_20 : Clause := .ban "公共建设项目及政府采购项目进行招投标时" "" "对符合资质的非公有制经济组织设置限制条件"
theorem rule_00995239f6f3_20 (f : Key → Fact) :
    evaluate check_00995239f6f3_20 f = .opposed ↔ Opposed check_00995239f6f3_20 f :=
  opposed_iff _ _
example : probes check_00995239f6f3_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十三条（节选）　非公有制经济组织要求对公示内容加以说明、解释时，各级人民政府及有关行政管理部门不得拒绝。
阶段禁止
-/
def check_00995239f6f3_33 : Clause := .ban "非公有制经济组织要求对公示内容加以说明、解释时" "各级人民政府及有关行政管理部门" "拒绝"
theorem rule_00995239f6f3_33 (f : Key → Fact) :
    evaluate check_00995239f6f3_33 f = .opposed ↔ Opposed check_00995239f6f3_33 f :=
  opposed_iff _ _
example : probes check_00995239f6f3_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十一条（节选）　建设单位或者个人在申请办理建设工程规划许可证前，应当按照建设工程设计要求的规定拆除建设用地范围内原有的建(构)筑物和其他设施。
阶段义务
-/
def check_1b8f1ea5abd0_31 : Clause := .duty "建设单位或者个人在申请办理建设工程规划许可证前" "" "按照建设工程设计要求的规定拆除建设用地范围内原有的建(构)筑物和其他设施"
theorem rule_1b8f1ea5abd0_31 (f : Key → Fact) :
    evaluate check_1b8f1ea5abd0_31 f = .opposed ↔ Opposed check_1b8f1ea5abd0_31 f :=
  opposed_iff _ _
example : probes check_1b8f1ea5abd0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十六条（节选）　建设单位或者个人在建设工程施工前，应当在项目建设现场醒目位置设置建设工程规划公示牌。
阶段义务
-/
def check_1b8f1ea5abd0_36 : Clause := .duty "建设单位或者个人在建设工程施工前" "" "在项目建设现场醒目位置设置建设工程规划公示牌"
theorem rule_1b8f1ea5abd0_36 (f : Key → Fact) :
    evaluate check_1b8f1ea5abd0_36 f = .opposed ↔ Opposed check_1b8f1ea5abd0_36 f :=
  opposed_iff _ _
example : probes check_1b8f1ea5abd0_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第四十条（节选）　自然资源主管部门工作人员在监督检查时，应当出示证件。
阶段义务
-/
def check_1b8f1ea5abd0_40 : Clause := .duty "自然资源主管部门工作人员在监督检查时" "" "出示证件"
theorem rule_1b8f1ea5abd0_40 (f : Key → Fact) :
    evaluate check_1b8f1ea5abd0_40 f = .opposed ↔ Opposed check_1b8f1ea5abd0_40 f :=
  opposed_iff _ _
example : probes check_1b8f1ea5abd0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十九条（节选）　涉及城市公共供水设施的建设工程开工前，建设单位或者施工单位应当向城市供水企业查明地下供水管网情况。
阶段义务
-/
def check_148f56f02fb0_19 : Clause := .duty "涉及城市公共供水设施的建设工程开工前" "建设单位或者施工单位" "向城市供水企业查明地下供水管网情况"
theorem rule_148f56f02fb0_19 (f : Key → Fact) :
    evaluate check_148f56f02fb0_19 f = .opposed ↔ Opposed check_148f56f02fb0_19 f :=
  opposed_iff _ _
example : probes check_148f56f02fb0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三十条（节选）　用户安装使用锅炉、热水器时，应当在给水管路上安装止回阀门。
阶段义务
-/
def check_148f56f02fb0_30 : Clause := .duty "用户安装使用锅炉、热水器时" "" "在给水管路上安装止回阀门"
theorem rule_148f56f02fb0_30 (f : Key → Fact) :
    evaluate check_148f56f02fb0_30 f = .opposed ↔ Opposed check_148f56f02fb0_30 f :=
  opposed_iff _ _
example : probes check_148f56f02fb0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第十八条（节选）　未经供热行政主管部门同意，其他单位和个人不得擅自处置热源和供热共用管网的产权和经营权。
批准或同意等前提
-/
def check_7643bc850a98_18 : Clause := .ban "未经供热行政主管部门同意" "其他单位和个人" "擅自处置热源和供热共用管网的产权和经营权"
theorem rule_7643bc850a98_18 (f : Key → Fact) :
    evaluate check_7643bc850a98_18 f = .opposed ↔ Opposed check_7643bc850a98_18 f :=
  opposed_iff _ _
example : probes check_7643bc850a98_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第八条（节选）　建设单位组织工程建设项目附属绿化工程竣工验收时，应当通知项目所在地市、县（市）城市绿化行政主管部门。
阶段义务
-/
def check_9a474c6cf8a8_8 : Clause := .duty "建设单位组织工程建设项目附属绿化工程竣工验收时" "" "通知项目所在地市、县（市）城市绿化行政主管部门"
theorem rule_9a474c6cf8a8_8 (f : Key → Fact) :
    evaluate check_9a474c6cf8a8_8 f = .opposed ↔ Opposed check_9a474c6cf8a8_8 f :=
  opposed_iff _ _
example : probes check_9a474c6cf8a8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十条（节选）　建筑节能分部工程竣工后，建设单位应当组织建筑节能专项验收。
阶段义务
-/
def check_7a9044e63150_20 : Clause := .duty "建筑节能分部工程竣工后" "建设单位" "组织建筑节能专项验收"
theorem rule_7a9044e63150_20 (f : Key → Fact) :
    evaluate check_7a9044e63150_20 f = .opposed ↔ Opposed check_7a9044e63150_20 f :=
  opposed_iff _ _
example : probes check_7a9044e63150_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第八条（节选）　未成年人或者其他不具备完全民事行为能力的自然人参加志愿服务活动前，应当征得监护人同意。
阶段义务
-/
def check_ce6b0e3ee5d8_8 : Clause := .duty "未成年人或者其他不具备完全民事行为能力的自然人参加志愿服务活动前" "" "征得监护人同意"
theorem rule_ce6b0e3ee5d8_8 (f : Key → Fact) :
    evaluate check_ce6b0e3ee5d8_8 f = .opposed ↔ Opposed check_ce6b0e3ee5d8_8 f :=
  opposed_iff _ _
example : probes check_ce6b0e3ee5d8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十八条（节选）　志愿服务组织或者大型活动组织者在安排志愿者参与应急救援、大型公益活动等可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害等保险。
阶段义务
-/
def check_ce6b0e3ee5d8_18 : Clause := .duty "志愿服务组织或者大型活动组织者在安排志愿者参与应急救援、大型公益活动等可能发生人身危险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害等保险"
theorem rule_ce6b0e3ee5d8_18 (f : Key → Fact) :
    evaluate check_ce6b0e3ee5d8_18 f = .opposed ↔ Opposed check_ce6b0e3ee5d8_18 f :=
  opposed_iff _ _
example : probes check_ce6b0e3ee5d8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第八条（节选）　未经批准，任何单位和个人不得擅自变更。
批准或同意等前提
-/
def check_eb1a1ed4a351_8 : Clause := .ban "未经批准" "任何单位和个人" "擅自变更"
theorem rule_eb1a1ed4a351_8 (f : Key → Fact) :
    evaluate check_eb1a1ed4a351_8 f = .opposed ↔ Opposed check_eb1a1ed4a351_8 f :=
  opposed_iff _ _
example : probes check_eb1a1ed4a351_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二十二条（节选）　在发生或者可能发生信息丢失、毁损、泄露的情况时，应当立即采取补救措施。
阶段义务
-/
def check_92b08fe211a7_22 : Clause := .duty "在发生或者可能发生信息丢失、毁损、泄露的情况时" "" "立即采取补救措施"
theorem rule_92b08fe211a7_22 (f : Key → Fact) :
    evaluate check_92b08fe211a7_22 f = .opposed ↔ Opposed check_92b08fe211a7_22 f :=
  opposed_iff _ _
example : probes check_92b08fe211a7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第十三条（节选）　对在道路上行驶的机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测时，应当在现场设置明显标志。
阶段义务
-/
def check_ea280a278b33_13 : Clause := .duty "对在道路上行驶的机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测时" "" "在现场设置明显标志"
theorem rule_ea280a278b33_13 (f : Key → Fact) :
    evaluate check_ea280a278b33_13 f = .opposed ↔ Opposed check_ea280a278b33_13 f :=
  opposed_iff _ _
example : probes check_ea280a278b33_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第九条（节选）　经批准的水资源规划需要修改时，应当按照规划编制程序报批、备案。
阶段义务
-/
def check_7a952116babf_9 : Clause := .duty "经批准的水资源规划需要修改时" "" "按照规划编制程序报批、备案"
theorem rule_7a952116babf_9 (f : Key → Fact) :
    evaluate check_7a952116babf_9 f = .opposed ↔ Opposed check_7a952116babf_9 f :=
  opposed_iff _ _
example : probes check_7a952116babf_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第四十四条（节选）　应急备用地下水水源结束应急使用后，应当立即停止取水。
阶段义务
-/
def check_7a952116babf_44 : Clause := .duty "应急备用地下水水源结束应急使用后" "" "立即停止取水"
theorem rule_7a952116babf_44 (f : Key → Fact) :
    evaluate check_7a952116babf_44 f = .opposed ↔ Opposed check_7a952116babf_44 f :=
  opposed_iff _ _
example : probes check_7a952116babf_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第八条（节选）　编制和修改道路、绿地、水系、防洪、排水、气象灾害防御、生态环境保护等专项规划时，应当与海绵城市专项规划相衔接。
阶段义务
-/
def check_3d73bede9706_8 : Clause := .duty "编制和修改道路、绿地、水系、防洪、排水、气象灾害防御、生态环境保护等专项规划时" "" "与海绵城市专项规划相衔接"
theorem rule_3d73bede9706_8 (f : Key → Fact) :
    evaluate check_3d73bede9706_8 f = .opposed ↔ Opposed check_3d73bede9706_8 f :=
  opposed_iff _ _
example : probes check_3d73bede9706_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二十九条（节选）　燃气用户需要更名、过户、销户时，应当到燃气经营企业办理变更或者销户手续。
阶段义务
-/
def check_874ad26f884a_29 : Clause := .duty "燃气用户需要更名、过户、销户时" "" "到燃气经营企业办理变更或者销户手续"
theorem rule_874ad26f884a_29 (f : Key → Fact) :
    evaluate check_874ad26f884a_29 f = .opposed ↔ Opposed check_874ad26f884a_29 f :=
  opposed_iff _ _
example : probes check_874ad26f884a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第十五条（节选）　办理前期物业承接查验手续时，建设单位应当将物业服务用房和有关档案资料移交给前期物业服务企业。
阶段义务
-/
def check_c722dd296872_15 : Clause := .duty "办理前期物业承接查验手续时" "建设单位" "将物业服务用房和有关档案资料移交给前期物业服务企业"
theorem rule_c722dd296872_15 (f : Key → Fact) :
    evaluate check_c722dd296872_15 f = .opposed ↔ Opposed check_c722dd296872_15 f :=
  opposed_iff _ _
example : probes check_c722dd296872_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第二十三条（节选）　管理规约经业主大会通过后，业主委员会应当及时在物业管理区域内公示。
阶段义务
-/
def check_c722dd296872_23 : Clause := .duty "管理规约经业主大会通过后" "业主委员会" "及时在物业管理区域内公示"
theorem rule_c722dd296872_23 (f : Key → Fact) :
    evaluate check_c722dd296872_23 f = .opposed ↔ Opposed check_c722dd296872_23 f :=
  opposed_iff _ _
example : probes check_c722dd296872_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第十条（节选）　市卫生健康主管部门接到报告后，应当采取必要措施确保该区域的院前医疗急救服务不受影响。
阶段义务
-/
def check_ce036b029e1f_10 : Clause := .duty "市卫生健康主管部门接到报告后" "" "采取必要措施确保该区域的院前医疗急救服务不受影响"
theorem rule_ce036b029e1f_10 (f : Key → Fact) :
    evaluate check_ce036b029e1f_10 f = .opposed ↔ Opposed check_ce036b029e1f_10 f :=
  opposed_iff _ _
example : probes check_ce036b029e1f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第十二条（节选）　公安机关调查取证或受害人及其亲属等提出要求时，医疗机构应当据实出具诊断、治疗证明。
阶段义务
-/
def check_ca49136fdf95_12 : Clause := .duty "公安机关调查取证或受害人及其亲属等提出要求时" "医疗机构" "据实出具诊断、治疗证明"
theorem rule_ca49136fdf95_12 (f : Key → Fact) :
    evaluate check_ca49136fdf95_12 f = .opposed ↔ Opposed check_ca49136fdf95_12 f :=
  opposed_iff _ _
example : probes check_ca49136fdf95_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
