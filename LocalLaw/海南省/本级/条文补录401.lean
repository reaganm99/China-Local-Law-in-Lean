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

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第八条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复。
条件义务
-/
def check_f3291d371061_8 : Clause := .duty "质询案以口头答复的" "" "由受质询机关的负责人到会答复"
theorem rule_f3291d371061_8 (f : Key → Fact) :
    evaluate check_f3291d371061_8 f = .opposed ↔ Opposed check_f3291d371061_8 f :=
  opposed_iff _ _
example : probes check_f3291d371061_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第十条（节选）　受质询机关在主任会议或者有关专门委员会会议上作口头答复的，有关办事机构或者有关专门委员会应当将答复质询案的情况向省人大常委会全体会议报告。
条件义务
-/
def check_f3291d371061_10 : Clause := .duty "受质询机关在主任会议或者有关专门委员会会议上作口头答复的" "有关办事机构或者有关专门委员会" "将答复质询案的情况向省人大常委会全体会议报告"
theorem rule_f3291d371061_10 (f : Key → Fact) :
    evaluate check_f3291d371061_10 f = .opposed ↔ Opposed check_f3291d371061_10 f :=
  opposed_iff _ _
example : probes check_f3291d371061_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第十三条（节选）　受质询机关应当将处理结果书面答复提出质询案的常委会组成人员，并报送督办机构。
并列义务
-/
def check_f3291d371061_13 : Clause := .both "受质询机关" "将处理结果书面答复提出质询案的常委会组成人员" "报送督办机构"
theorem rule_f3291d371061_13 (f : Key → Fact) :
    evaluate check_f3291d371061_13 f = .opposed ↔ Opposed check_f3291d371061_13 f :=
  opposed_iff _ _
example : probes check_f3291d371061_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018272b156915c6d
原文节选
第六条（节选）　经审查发现规章设定罚款违法或者明显不合理的，规章备案审查机关应当依法予以纠正。
条件义务
-/
def check_22b3a6690805_6 : Clause := .duty "经审查发现规章设定罚款违法或者明显不合理的" "规章备案审查机关" "依法予以纠正"
theorem rule_22b3a6690805_6 (f : Key → Fact) :
    evaluate check_22b3a6690805_6 f = .opposed ↔ Opposed check_22b3a6690805_6 f :=
  opposed_iff _ _
example : probes check_22b3a6690805_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第七条（节选）　确需变更调整的，应当按照原批准程序报批。
条件义务
-/
def check_498efbd5e64d_7 : Clause := .duty "确需变更调整的" "" "按照原批准程序报批"
theorem rule_498efbd5e64d_7 (f : Key → Fact) :
    evaluate check_498efbd5e64d_7 f = .opposed ↔ Opposed check_498efbd5e64d_7 f :=
  opposed_iff _ _
example : probes check_498efbd5e64d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第六条（节选）　因国家和本省重点工程项目确需占用或者征收的，应当按照国家和本省有关规定办理审批手续。
条件义务
-/
def check_d858a1088755_6 : Clause := .duty "因国家和本省重点工程项目确需占用或者征收的" "" "按照国家和本省有关规定办理审批手续"
theorem rule_d858a1088755_6 (f : Key → Fact) :
    evaluate check_d858a1088755_6 f = .opposed ↔ Opposed check_d858a1088755_6 f :=
  opposed_iff _ _
example : probes check_d858a1088755_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第八条（节选）　因水利建设工程需要采石的，应当报经所在市、县、自治县水行政主管部门批准。
条件义务
-/
def check_d858a1088755_8 : Clause := .duty "因水利建设工程需要采石的" "" "报经所在市、县、自治县水行政主管部门批准"
theorem rule_d858a1088755_8 (f : Key → Fact) :
    evaluate check_d858a1088755_8 f = .opposed ↔ Opposed check_d858a1088755_8 f :=
  opposed_iff _ _
example : probes check_d858a1088755_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十四条（节选）　企业事业单位和其他生产经营者直接或者间接向万泉河排放废水、污水的，应当向其所在地的县级以上人民政府环境保护主管部门申请领取排污许可证。
条件义务
-/
def check_d858a1088755_14 : Clause := .duty "企业事业单位和其他生产经营者直接或者间接向万泉河排放废水、污水的" "" "向其所在地的县级以上人民政府环境保护主管部门申请领取排污许可证"
theorem rule_d858a1088755_14 (f : Key → Fact) :
    evaluate check_d858a1088755_14 f = .opposed ↔ Opposed check_d858a1088755_14 f :=
  opposed_iff _ _
example : probes check_d858a1088755_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第二十条（节选）　县级以上旅游和文化主管部门应当向社会公开投诉、举报的受理渠道，并在接到举报后及时依法处理。
并列义务
-/
def check_bdd693a2f082_20 : Clause := .both "县级以上旅游和文化主管部门" "向社会公开投诉、举报的受理渠道" "在接到举报后及时依法处理"
theorem rule_bdd693a2f082_20 (f : Key → Fact) :
    evaluate check_bdd693a2f082_20 f = .opposed ↔ Opposed check_bdd693a2f082_20 f :=
  opposed_iff _ _
example : probes check_bdd693a2f082_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十一条（节选）　确属监督检查需要的，应当由监督检查部门支付样品及检验费用。
条件义务
-/
def check_817c99c75cae_21 : Clause := .duty "确属监督检查需要的" "" "由监督检查部门支付样品及检验费用"
theorem rule_817c99c75cae_21 (f : Key → Fact) :
    evaluate check_817c99c75cae_21 f = .opposed ↔ Opposed check_817c99c75cae_21 f :=
  opposed_iff _ _
example : probes check_817c99c75cae_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第十三条（节选）　因病或者其他特殊原因不能列席的，应当参照常务委员会组成人员请假规定请假。
条件义务
-/
def check_03894ebd38e9_13 : Clause := .duty "因病或者其他特殊原因不能列席的" "" "参照常务委员会组成人员请假规定请假"
theorem rule_03894ebd38e9_13 (f : Key → Fact) :
    evaluate check_03894ebd38e9_13 f = .opposed ↔ Opposed check_03894ebd38e9_13 f :=
  opposed_iff _ _
example : probes check_03894ebd38e9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第十七条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会全体会议报告或者向提案人说明。
条件义务
-/
def check_03894ebd38e9_17 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会全体会议报告或者向提案人说明"
theorem rule_03894ebd38e9_17 (f : Key → Fact) :
    evaluate check_03894ebd38e9_17 f = .opposed ↔ Opposed check_03894ebd38e9_17 f :=
  opposed_iff _ _
example : probes check_03894ebd38e9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十二条（节选）　在限定时间内未能提出修改稿的，应当向主任会议说明理由。
条件义务
-/
def check_03894ebd38e9_22 : Clause := .duty "在限定时间内未能提出修改稿的" "" "向主任会议说明理由"
theorem rule_03894ebd38e9_22 (f : Key → Fact) :
    evaluate check_03894ebd38e9_22 f = .opposed ↔ Opposed check_03894ebd38e9_22 f :=
  opposed_iff _ _
example : probes check_03894ebd38e9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十五条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复。
条件义务
-/
def check_03894ebd38e9_35 : Clause := .duty "质询案以口头答复的" "" "由受质询机关的负责人到会答复"
theorem rule_03894ebd38e9_35 (f : Key → Fact) :
    evaluate check_03894ebd38e9_35 f = .opposed ↔ Opposed check_03894ebd38e9_35 f :=
  opposed_iff _ _
example : probes check_03894ebd38e9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第十九条（节选）　因病或者其他特殊原因不能列席的，应当参照代表请假规定请假。
条件义务
-/
def check_0b5ffb63b6d9_19 : Clause := .duty "因病或者其他特殊原因不能列席的" "" "参照代表请假规定请假"
theorem rule_0b5ffb63b6d9_19 (f : Key → Fact) :
    evaluate check_0b5ffb63b6d9_19 f = .opposed ↔ Opposed check_0b5ffb63b6d9_19 f :=
  opposed_iff _ _
example : probes check_0b5ffb63b6d9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十二条（节选）　常务委员会决定接受辞职的，应当报请省人民代表大会下次会议备案。
条件义务
-/
def check_0b5ffb63b6d9_42 : Clause := .duty "常务委员会决定接受辞职的" "" "报请省人民代表大会下次会议备案"
theorem rule_0b5ffb63b6d9_42 (f : Key → Fact) :
    evaluate check_0b5ffb63b6d9_42 f = .opposed ↔ Opposed check_0b5ffb63b6d9_42 f :=
  opposed_iff _ _
example : probes check_0b5ffb63b6d9_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十八条（节选）　对质询案作口头答复的，受质询机关的负责人应当到会答复。
条件义务
-/
def check_0b5ffb63b6d9_48 : Clause := .duty "对质询案作口头答复的" "受质询机关的负责人" "到会答复"
theorem rule_0b5ffb63b6d9_48 (f : Key → Fact) :
    evaluate check_0b5ffb63b6d9_48 f = .opposed ↔ Opposed check_0b5ffb63b6d9_48 f :=
  opposed_iff _ _
example : probes check_0b5ffb63b6d9_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十九条（节选）　在代表团会议、有关专门委员会会议上答复的，代表团、有关专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_0b5ffb63b6d9_49 : Clause := .duty "在代表团会议、有关专门委员会会议上答复的" "代表团、有关专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_0b5ffb63b6d9_49 (f : Key → Fact) :
    evaluate check_0b5ffb63b6d9_49 f = .opposed ↔ Opposed check_0b5ffb63b6d9_49 f :=
  opposed_iff _ _
example : probes check_0b5ffb63b6d9_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十三条（节选）　提供材料者要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_0b5ffb63b6d9_53 : Clause := .duty "提供材料者要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_0b5ffb63b6d9_53 (f : Key → Fact) :
    evaluate check_0b5ffb63b6d9_53 f = .opposed ↔ Opposed check_0b5ffb63b6d9_53 f :=
  opposed_iff _ _
example : probes check_0b5ffb63b6d9_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三十六条（节选）　载运不可解体物品的车辆确需超限行驶的，应当向公路管理机构申请办理超限运输许可。
条件义务
-/
def check_d41770e9370c_36 : Clause := .duty "载运不可解体物品的车辆确需超限行驶的" "" "向公路管理机构申请办理超限运输许可"
theorem rule_d41770e9370c_36 (f : Key → Fact) :
    evaluate check_d41770e9370c_36 f = .opposed ↔ Opposed check_d41770e9370c_36 f :=
  opposed_iff _ _
example : probes check_d41770e9370c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第四十三条（节选）　发生公路突发事件影响通行的，公路管理机构应当及时修复公路、恢复通行。
条件义务
-/
def check_d41770e9370c_43 : Clause := .duty "发生公路突发事件影响通行的" "公路管理机构" "及时修复公路、恢复通行"
theorem rule_d41770e9370c_43 (f : Key → Fact) :
    evaluate check_d41770e9370c_43 f = .opposed ↔ Opposed check_d41770e9370c_43 f :=
  opposed_iff _ _
example : probes check_d41770e9370c_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第二十七条（节选）　服务协议未对安置服务事项进行约定或者约定不明确的，养老机构应当与入住老年人或者其代理人协商一致后方可实施。
条件义务
-/
def check_0d894aa28dd8_27 : Clause := .duty "服务协议未对安置服务事项进行约定或者约定不明确的" "养老机构" "与入住老年人或者其代理人协商一致后方可实施"
theorem rule_0d894aa28dd8_27 (f : Key → Fact) :
    evaluate check_0d894aa28dd8_27 f = .opposed ↔ Opposed check_0d894aa28dd8_27 f :=
  opposed_iff _ _
example : probes check_0d894aa28dd8_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第十二条（节选）　农业机械维修质量不合格的，应当无偿返修。
条件义务
-/
def check_3f7d5215997a_12 : Clause := .duty "农业机械维修质量不合格的" "" "无偿返修"
theorem rule_3f7d5215997a_12 (f : Key → Fact) :
    evaluate check_3f7d5215997a_12 f = .opposed ↔ Opposed check_3f7d5215997a_12 f :=
  opposed_iff _ _
example : probes check_3f7d5215997a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第十三条（节选）　法律法规对畜禽产品的质量安全合格证明有特别规定的，应当遵守其规定。
条件义务
-/
def check_bd1d39290ad4_13 : Clause := .duty "法律法规对畜禽产品的质量安全合格证明有特别规定的" "" "遵守其规定"
theorem rule_bd1d39290ad4_13 (f : Key → Fact) :
    evaluate check_bd1d39290ad4_13 f = .opposed ↔ Opposed check_bd1d39290ad4_13 f :=
  opposed_iff _ _
example : probes check_bd1d39290ad4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第十二条（节选）　单位和个人因建立农作物种质资源保护区或者农作物种质资源保护地而影响生产生活的，县级以上人民政府农业农村主管部门应当按照有关规定给予适当补偿。
条件义务
-/
def check_d9e6a14006ed_12 : Clause := .duty "单位和个人因建立农作物种质资源保护区或者农作物种质资源保护地而影响生产生活的" "县级以上人民政府农业农村主管部门" "按照有关规定给予适当补偿"
theorem rule_d9e6a14006ed_12 (f : Key → Fact) :
    evaluate check_d9e6a14006ed_12 f = .opposed ↔ Opposed check_d9e6a14006ed_12 f :=
  opposed_iff _ _
example : probes check_d9e6a14006ed_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第十四条（节选）　省人民政府农业农村主管部门应当对引进的农作物种质资源实施跟踪评价，并公布评价结果。
并列义务
-/
def check_d9e6a14006ed_14 : Clause := .both "省人民政府农业农村主管部门" "对引进的农作物种质资源实施跟踪评价" "公布评价结果"
theorem rule_d9e6a14006ed_14 (f : Key → Fact) :
    evaluate check_d9e6a14006ed_14 f = .opposed ↔ Opposed check_d9e6a14006ed_14 f :=
  opposed_iff _ _
example : probes check_d9e6a14006ed_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二十四条（节选）　无相关证件的，不得承印。
条件禁止
-/
def check_d9e6a14006ed_24 : Clause := .ban "无相关证件的" "" "承印"
theorem rule_d9e6a14006ed_24 (f : Key → Fact) :
    evaluate check_d9e6a14006ed_24 f = .opposed ↔ Opposed check_d9e6a14006ed_24 f :=
  opposed_iff _ _
example : probes check_d9e6a14006ed_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第三十条（节选）　需要新建科研育种基地的，应当在南繁科研育种核心区内集中连片建设。
条件义务
-/
def check_d9e6a14006ed_30 : Clause := .duty "需要新建科研育种基地的" "" "在南繁科研育种核心区内集中连片建设"
theorem rule_d9e6a14006ed_30 (f : Key → Fact) :
    evaluate check_d9e6a14006ed_30 f = .opposed ↔ Opposed check_d9e6a14006ed_30 f :=
  opposed_iff _ _
example : probes check_d9e6a14006ed_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第五十条（节选）　调运或者邮寄种子的，物流企业、邮政企业、快递企业应当凭有效的植物检疫证书正本收寄或者承运。
条件义务
-/
def check_d9e6a14006ed_50 : Clause := .duty "调运或者邮寄种子的" "物流企业、邮政企业、快递企业" "凭有效的植物检疫证书正本收寄或者承运"
theorem rule_d9e6a14006ed_50 (f : Key → Fact) :
    evaluate check_d9e6a14006ed_50 f = .opposed ↔ Opposed check_d9e6a14006ed_50 f :=
  opposed_iff _ _
example : probes check_d9e6a14006ed_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十条（节选）　不列入议程的，应当向提案人作说明。
条件义务
-/
def check_f96c7ddec92d_20 : Clause := .duty "不列入议程的" "" "向提案人作说明"
theorem rule_f96c7ddec92d_20 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_20 f = .opposed ↔ Opposed check_f96c7ddec92d_20 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十四条（节选）　不列入省人大常委会会议议程的，应当向省人大常委会会议报告或者向提案人说明。
条件义务
-/
def check_f96c7ddec92d_34 : Clause := .duty "不列入省人大常委会会议议程的" "" "向省人大常委会会议报告或者向提案人说明"
theorem rule_f96c7ddec92d_34 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_34 f = .opposed ↔ Opposed check_f96c7ddec92d_34 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第四十一条（节选）　对有关专门委员会或者常委会有关工作机构的重要审议、审查意见没有采纳的，应当向有关专门委员会或者常委会有关工作机构反馈。
条件义务
-/
def check_f96c7ddec92d_41 : Clause := .duty "对有关专门委员会或者常委会有关工作机构的重要审议、审查意见没有采纳的" "" "向有关专门委员会或者常委会有关工作机构反馈"
theorem rule_f96c7ddec92d_41 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_41 f = .opposed ↔ Opposed check_f96c7ddec92d_41 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五十二条（节选）　本省各级人民法院、人民检察院应当依法适用海南经济特区法规、海南自由贸易港法规，并结合司法实践及时提出制定海南经济特区法规、海南自由贸易港法规的建议。
并列义务
-/
def check_f96c7ddec92d_52 : Clause := .both "本省各级人民法院、人民检察院" "依法适用海南经济特区法规、海南自由贸易港法规" "结合司法实践及时提出制定海南经济特区法规、海南自由贸易港法规的建议"
theorem rule_f96c7ddec92d_52 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_52 f = .opposed ↔ Opposed check_f96c7ddec92d_52 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_52 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五十九条（节选）　省人大常委会审查认为报请批准的地方性法规同省人民政府的规章相抵触的，应当作出处理决定。
条件义务
-/
def check_f96c7ddec92d_59 : Clause := .duty "省人大常委会审查认为报请批准的地方性法规同省人民政府的规章相抵触的" "" "作出处理决定"
theorem rule_f96c7ddec92d_59 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_59 f = .opposed ↔ Opposed check_f96c7ddec92d_59 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六十八条（节选）　地方性法规和自治条例、单行条例被修改的，应当公布新的法规文本。
条件义务
-/
def check_f96c7ddec92d_68 : Clause := .duty "地方性法规和自治条例、单行条例被修改的" "" "公布新的法规文本"
theorem rule_f96c7ddec92d_68 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_68 f = .opposed ↔ Opposed check_f96c7ddec92d_68 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十三条（节选）　省级地方性法规实施满两年的，主管法规实施的部门或者单位应当向省人大常委会书面报告法规的实施情况。
条件义务
-/
def check_f96c7ddec92d_73 : Clause := .duty "省级地方性法规实施满两年的" "主管法规实施的部门或者单位" "向省人大常委会书面报告法规的实施情况"
theorem rule_f96c7ddec92d_73 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_73 f = .opposed ↔ Opposed check_f96c7ddec92d_73 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十六条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向省人大常委会说明情况。
条件义务
-/
def check_f96c7ddec92d_76 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向省人大常委会说明情况"
theorem rule_f96c7ddec92d_76 (f : Key → Fact) :
    evaluate check_f96c7ddec92d_76 f = .opposed ↔ Opposed check_f96c7ddec92d_76 f :=
  opposed_iff _ _
example : probes check_f96c7ddec92d_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第二十条（节选）　受送达人提出需要纸质文书的，劳动保障行政部门应当提供。
条件义务
-/
def check_5222498be841_20 : Clause := .duty "受送达人提出需要纸质文书的" "劳动保障行政部门" "提供"
theorem rule_5222498be841_20 (f : Key → Fact) :
    evaluate check_5222498be841_20 f = .opposed ↔ Opposed check_5222498be841_20 f :=
  opposed_iff _ _
example : probes check_5222498be841_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第六条（节选）　需要公开报道和表彰的，应当事先征得捐赠人的同意。
条件义务
-/
def check_cd9f468901c0_6 : Clause := .duty "需要公开报道和表彰的" "" "事先征得捐赠人的同意"
theorem rule_cd9f468901c0_6 (f : Key → Fact) :
    evaluate check_cd9f468901c0_6 f = .opposed ↔ Opposed check_cd9f468901c0_6 f :=
  opposed_iff _ _
example : probes check_cd9f468901c0_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十条（节选）　因城乡建设或教育、卫生等资源布局调整等原因需要撤销、终止、合并华侨捐赠项目的，有关部门应当在作出决定前向捐赠人和原备案的侨务行政主管部门说明情况。
条件义务
-/
def check_cd9f468901c0_10 : Clause := .duty "因城乡建设或教育、卫生等资源布局调整等原因需要撤销、终止、合并华侨捐赠项目的" "有关部门" "在作出决定前向捐赠人和原备案的侨务行政主管部门说明情况"
theorem rule_cd9f468901c0_10 (f : Key → Fact) :
    evaluate check_cd9f468901c0_10 f = .opposed ↔ Opposed check_cd9f468901c0_10 f :=
  opposed_iff _ _
example : probes check_cd9f468901c0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第二十二条（节选）　确需改变用途的，应当事先征得捐赠人的同意。
条件义务
-/
def check_ce186ae79d0c_22 : Clause := .duty "确需改变用途的" "" "事先征得捐赠人的同意"
theorem rule_ce186ae79d0c_22 (f : Key → Fact) :
    evaluate check_ce186ae79d0c_22 f = .opposed ↔ Opposed check_ce186ae79d0c_22 f :=
  opposed_iff _ _
example : probes check_ce186ae79d0c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第六条（节选）　逾期仍未达到总量控制指标要求的，不得新建、扩建向流域内排放同类污染物的建设项目。
条件禁止
-/
def check_85a1932dad39_6 : Clause := .ban "逾期仍未达到总量控制指标要求的" "" "新建、扩建向流域内排放同类污染物的建设项目"
theorem rule_85a1932dad39_6 (f : Key → Fact) :
    evaluate check_85a1932dad39_6 f = .opposed ↔ Opposed check_85a1932dad39_6 f :=
  opposed_iff _ _
example : probes check_85a1932dad39_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第七条（节选）　实行排污许可管理的企业事业单位和其他生产经营者直接或者间接向南渡江排放污染物的，应当向其所在地的县级以上人民政府生态环境主管部门申请领取排污许可证。
条件义务
-/
def check_85a1932dad39_7 : Clause := .duty "实行排污许可管理的企业事业单位和其他生产经营者直接或者间接向南渡江排放污染物的" "" "向其所在地的县级以上人民政府生态环境主管部门申请领取排污许可证"
theorem rule_85a1932dad39_7 (f : Key → Fact) :
    evaluate check_85a1932dad39_7 f = .opposed ↔ Opposed check_85a1932dad39_7 f :=
  opposed_iff _ _
example : probes check_85a1932dad39_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二十条（节选）　在南渡江流域内生产、经营、储存、运输、使用有毒危险化学品的，应当依照国家有关规定做好污染防治工作。
条件义务
-/
def check_85a1932dad39_20 : Clause := .duty "在南渡江流域内生产、经营、储存、运输、使用有毒危险化学品的" "" "依照国家有关规定做好污染防治工作"
theorem rule_85a1932dad39_20 (f : Key → Fact) :
    evaluate check_85a1932dad39_20 f = .opposed ↔ Opposed check_85a1932dad39_20 f :=
  opposed_iff _ _
example : probes check_85a1932dad39_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二十六条（节选）　因国家和本省重点工程项目确需占用或者征用的，应当按照国家和本省有关规定办理审批手续。
条件义务
-/
def check_85a1932dad39_26 : Clause := .duty "因国家和本省重点工程项目确需占用或者征用的" "" "按照国家和本省有关规定办理审批手续"
theorem rule_85a1932dad39_26 (f : Key → Fact) :
    evaluate check_85a1932dad39_26 f = .opposed ↔ Opposed check_85a1932dad39_26 f :=
  opposed_iff _ _
example : probes check_85a1932dad39_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第七条（节选）　选举委员会组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_0c99e12c1a6d_7 : Clause := .duty "选举委员会组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_0c99e12c1a6d_7 (f : Key → Fact) :
    evaluate check_0c99e12c1a6d_7 f = .opposed ↔ Opposed check_0c99e12c1a6d_7 f :=
  opposed_iff _ _
example : probes check_0c99e12c1a6d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三十三条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_0c99e12c1a6d_33 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_0c99e12c1a6d_33 (f : Key → Fact) :
    evaluate check_0c99e12c1a6d_33 f = .opposed ↔ Opposed check_0c99e12c1a6d_33 f :=
  opposed_iff _ _
example : probes check_0c99e12c1a6d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第十八条（节选）　确需飞行的，应当按照法律、法规规定经有关部门批准。
条件义务
-/
def check_6023e6f6b01e_18 : Clause := .duty "确需飞行的" "" "按照法律、法规规定经有关部门批准"
theorem rule_6023e6f6b01e_18 (f : Key → Fact) :
    evaluate check_6023e6f6b01e_18 f = .opposed ↔ Opposed check_6023e6f6b01e_18 f :=
  opposed_iff _ _
example : probes check_6023e6f6b01e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二十条（节选）　教育主管部门应当指导和督促学校开展反间谍法律、法规和相关知识宣传教育，并检查其落实情况。
并列义务
-/
def check_6023e6f6b01e_20 : Clause := .both "教育主管部门" "指导和督促学校开展反间谍法律、法规和相关知识宣传教育" "检查其落实情况"
theorem rule_6023e6f6b01e_20 (f : Key → Fact) :
    evaluate check_6023e6f6b01e_20 f = .opposed ↔ Opposed check_6023e6f6b01e_20 f :=
  opposed_iff _ _
example : probes check_6023e6f6b01e_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二十一条（节选）　人民法院、人民检察院、监察机关、公安机关、海警、海关、监狱等部门在办理案件中发现涉嫌间谍行为线索的，应当及时通报国家安全机关。
条件义务
-/
def check_6023e6f6b01e_21 : Clause := .duty "人民法院、人民检察院、监察机关、公安机关、海警、海关、监狱等部门在办理案件中发现涉嫌间谍行为线索的" "" "及时通报国家安全机关"
theorem rule_6023e6f6b01e_21 (f : Key → Fact) :
    evaluate check_6023e6f6b01e_21 f = .opposed ↔ Opposed check_6023e6f6b01e_21 f :=
  opposed_iff _ _
example : probes check_6023e6f6b01e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第十二条（节选）　单位和个人向市、县、自治县古树名木主管部门报告未登记的古树名木的，古树名木主管部门应当及时调查和建档。
条件义务
-/
def check_615757c8efba_12 : Clause := .duty "单位和个人向市、县、自治县古树名木主管部门报告未登记的古树名木的" "古树名木主管部门" "及时调查和建档"
theorem rule_615757c8efba_12 (f : Key → Fact) :
    evaluate check_615757c8efba_12 f = .opposed ↔ Opposed check_615757c8efba_12 f :=
  opposed_iff _ _
example : probes check_615757c8efba_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第十三条（节选）　市、县、自治县古树名木主管部门应当在古树名木周围醒目位置设立保护牌，并根据实际需要设置保护栏、避雷装置等相应的保护设施。
并列义务
-/
def check_615757c8efba_13 : Clause := .both "市、县、自治县古树名木主管部门" "在古树名木周围醒目位置设立保护牌" "根据实际需要设置保护栏、避雷装置等相应的保护设施"
theorem rule_615757c8efba_13 (f : Key → Fact) :
    evaluate check_615757c8efba_13 f = .opposed ↔ Opposed check_615757c8efba_13 f :=
  opposed_iff _ _
example : probes check_615757c8efba_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第十六条（节选）　古树名木日常养护责任人变更的，应当重新签订养护责任书。
条件义务
-/
def check_615757c8efba_16 : Clause := .duty "古树名木日常养护责任人变更的" "" "重新签订养护责任书"
theorem rule_615757c8efba_16 (f : Key → Fact) :
    evaluate check_615757c8efba_16 f = .opposed ↔ Opposed check_615757c8efba_16 f :=
  opposed_iff _ _
example : probes check_615757c8efba_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第十二条（节选）　规范性文件报送备案的，制定机关应当按照规定的格式标准和要求报送一式两份的纸质备案材料及其电子文本。
条件义务
-/
def check_df5c3177541b_12 : Clause := .duty "规范性文件报送备案的" "制定机关" "按照规定的格式标准和要求报送一式两份的纸质备案材料及其电子文本"
theorem rule_df5c3177541b_12 (f : Key → Fact) :
    evaluate check_df5c3177541b_12 f = .opposed ↔ Opposed check_df5c3177541b_12 f :=
  opposed_iff _ _
example : probes check_df5c3177541b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第十六条（节选）　法制工作机构应当对备案登记的规范性文件进行审查，并根据职责分工分送相关专工委进行主动审查。
并列义务
-/
def check_df5c3177541b_16 : Clause := .both "法制工作机构" "对备案登记的规范性文件进行审查" "根据职责分工分送相关专工委进行主动审查"
theorem rule_df5c3177541b_16 (f : Key → Fact) :
    evaluate check_df5c3177541b_16 f = .opposed ↔ Opposed check_df5c3177541b_16 f :=
  opposed_iff _ _
example : probes check_df5c3177541b_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四十二条（节选）　调解或者自行协商达成调解协议的，应当制作调解书。
条件义务
-/
def check_21ef2179a007_42 : Clause := .duty "调解或者自行协商达成调解协议的" "" "制作调解书"
theorem rule_21ef2179a007_42 (f : Key → Fact) :
    evaluate check_21ef2179a007_42 f = .opposed ↔ Opposed check_21ef2179a007_42 f :=
  opposed_iff _ _
example : probes check_21ef2179a007_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第八条（节选）　地方志编纂工作涉及少数民族内容的，应当吸收相关的少数民族人士及从事少数民族工作的人员参加。
条件义务
-/
def check_2cb58eb95cb1_8 : Clause := .duty "地方志编纂工作涉及少数民族内容的" "" "吸收相关的少数民族人士及从事少数民族工作的人员参加"
theorem rule_2cb58eb95cb1_8 (f : Key → Fact) :
    evaluate check_2cb58eb95cb1_8 f = .opposed ↔ Opposed check_2cb58eb95cb1_8 f :=
  opposed_iff _ _
example : probes check_2cb58eb95cb1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第十二条（节选）　承编单位撤销、合并或者消亡的，应当依法将所存地方志资料及时移送有关部门或者本级国家档案馆、方志馆（室）保存。
条件义务
-/
def check_2cb58eb95cb1_12 : Clause := .duty "承编单位撤销、合并或者消亡的" "" "依法将所存地方志资料及时移送有关部门或者本级国家档案馆、方志馆（室）保存"
theorem rule_2cb58eb95cb1_12 (f : Key → Fact) :
    evaluate check_2cb58eb95cb1_12 f = .opposed ↔ Opposed check_2cb58eb95cb1_12 f :=
  opposed_iff _ _
example : probes check_2cb58eb95cb1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第十三条（节选）　经省人民政府地方志工作机构审查不符合本规定第九条规定的，应当退回重修。
条件义务
-/
def check_2cb58eb95cb1_13 : Clause := .duty "经省人民政府地方志工作机构审查不符合本规定第九条规定的" "" "退回重修"
theorem rule_2cb58eb95cb1_13 (f : Key → Fact) :
    evaluate check_2cb58eb95cb1_13 f = .opposed ↔ Opposed check_2cb58eb95cb1_13 f :=
  opposed_iff _ _
example : probes check_2cb58eb95cb1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第十条（节选）　新建、改建、扩建的建筑物对水压要求超过城乡公共供水管网正常服务压力的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_f50b929bac03_10 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城乡公共供水管网正常服务压力的" "建设单位" "配套建设二次供水设施"
theorem rule_f50b929bac03_10 (f : Key → Fact) :
    evaluate check_f50b929bac03_10 f = .opposed ↔ Opposed check_f50b929bac03_10 f :=
  opposed_iff _ _
example : probes check_f50b929bac03_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第十三条（节选）　市、县、自治县人民政府水行政主管部门应当会同有关部门划定供水取水泵站、净水厂、公共供水管网等城乡供水设施的安全保护范围，并设置统一的安全警示标志。
并列义务
-/
def check_f50b929bac03_13 : Clause := .both "市、县、自治县人民政府水行政主管部门" "会同有关部门划定供水取水泵站、净水厂、公共供水管网等城乡供水设施的安全保护范围" "设置统一的安全警示标志"
theorem rule_f50b929bac03_13 (f : Key → Fact) :
    evaluate check_f50b929bac03_13 f = .opposed ↔ Opposed check_f50b929bac03_13 f :=
  opposed_iff _ _
example : probes check_f50b929bac03_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第二十一条（节选）　考核不合格的，供水单位应当进行整改。
条件义务
-/
def check_f50b929bac03_21 : Clause := .duty "考核不合格的" "供水单位" "进行整改"
theorem rule_f50b929bac03_21 (f : Key → Fact) :
    evaluate check_f50b929bac03_21 f = .opposed ↔ Opposed check_f50b929bac03_21 f :=
  opposed_iff _ _
example : probes check_f50b929bac03_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第十五条（节选）　凡需利用城市道路架设（埋设）管线的，必须经过市政设施行政主管部门批准。
条件义务
-/
def check_814bb514de71_15 : Clause := .duty "凡需利用城市道路架设（埋设）管线的" "" "经过市政设施行政主管部门批准"
theorem rule_814bb514de71_15 (f : Key → Fact) :
    evaluate check_814bb514de71_15 f = .opposed ↔ Opposed check_814bb514de71_15 f :=
  opposed_iff _ _
example : probes check_814bb514de71_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第二十五条（节选）　凡因管线器材质量原因在道路建成后经常发生渗、漏、泡、冒等情况的，应当追究产权单位的责任。
条件义务
-/
def check_814bb514de71_25 : Clause := .duty "凡因管线器材质量原因在道路建成后经常发生渗、漏、泡、冒等情况的" "" "追究产权单位的责任"
theorem rule_814bb514de71_25 (f : Key → Fact) :
    evaluate check_814bb514de71_25 f = .opposed ↔ Opposed check_814bb514de71_25 f :=
  opposed_iff _ _
example : probes check_814bb514de71_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第十条（节选）　重复参加的，不得重复享受基本医疗保险待遇。
条件禁止
-/
def check_42f4603e0bfc_10 : Clause := .ban "重复参加的" "" "重复享受基本医疗保险待遇"
theorem rule_42f4603e0bfc_10 (f : Key → Fact) :
    evaluate check_42f4603e0bfc_10 f = .opposed ↔ Opposed check_42f4603e0bfc_10 f :=
  opposed_iff _ _
example : probes check_42f4603e0bfc_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第十条（节选）　因调整绿线减少规划绿地的，应当落实新的规划绿地。
条件义务
-/
def check_aeadc4615c3a_10 : Clause := .duty "因调整绿线减少规划绿地的" "" "落实新的规划绿地"
theorem rule_aeadc4615c3a_10 (f : Key → Fact) :
    evaluate check_aeadc4615c3a_10 f = .opposed ↔ Opposed check_aeadc4615c3a_10 f :=
  opposed_iff _ _
example : probes check_aeadc4615c3a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第三十六条（节选）　新建机关、事业单位及文化、体育等公共服务设施建筑适宜屋顶绿化的，应当实施屋顶绿化。
条件义务
-/
def check_aeadc4615c3a_36 : Clause := .duty "新建机关、事业单位及文化、体育等公共服务设施建筑适宜屋顶绿化的" "" "实施屋顶绿化"
theorem rule_aeadc4615c3a_36 (f : Key → Fact) :
    evaluate check_aeadc4615c3a_36 f = .opposed ↔ Opposed check_aeadc4615c3a_36 f :=
  opposed_iff _ _
example : probes check_aeadc4615c3a_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十一条（节选）　调解未达成协议或者调解书送达前一方反悔的，人民法院应当及时审理并作出裁判。
条件义务
-/
def check_efdd6ec6e3bf_31 : Clause := .duty "调解未达成协议或者调解书送达前一方反悔的" "人民法院" "及时审理并作出裁判"
theorem rule_efdd6ec6e3bf_31 (f : Key → Fact) :
    evaluate check_efdd6ec6e3bf_31 f = .opposed ↔ Opposed check_efdd6ec6e3bf_31 f :=
  opposed_iff _ _
example : probes check_efdd6ec6e3bf_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十六条（节选）　志愿服务组织应当对有关信息进行核实，并及时予以答复。
并列义务
-/
def check_efdd6ec6e3bf_36 : Clause := .both "志愿服务组织" "对有关信息进行核实" "及时予以答复"
theorem rule_efdd6ec6e3bf_36 (f : Key → Fact) :
    evaluate check_efdd6ec6e3bf_36 f = .opposed ↔ Opposed check_efdd6ec6e3bf_36 f :=
  opposed_iff _ _
example : probes check_efdd6ec6e3bf_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十七条（节选）　当事人经行政机关、劳动争议调解组织、医疗纠纷调解组织、商事调解组织等调解达成调解协议的，行政机关或者调解组织应当制作调解协议书。
条件义务
-/
def check_efdd6ec6e3bf_37 : Clause := .duty "当事人经行政机关、劳动争议调解组织、医疗纠纷调解组织、商事调解组织等调解达成调解协议的" "行政机关或者调解组织" "制作调解协议书"
theorem rule_efdd6ec6e3bf_37 (f : Key → Fact) :
    evaluate check_efdd6ec6e3bf_37 f = .opposed ↔ Opposed check_efdd6ec6e3bf_37 f :=
  opposed_iff _ _
example : probes check_efdd6ec6e3bf_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第二十六条（节选）　受家庭暴力侵害的妇女请求相关部门和组织提供证据材料的，有关部门和组织应当提供。
条件义务
-/
def check_ca28d14acef3_26 : Clause := .duty "受家庭暴力侵害的妇女请求相关部门和组织提供证据材料的" "有关部门和组织" "提供"
theorem rule_ca28d14acef3_26 (f : Key → Fact) :
    evaluate check_ca28d14acef3_26 f = .opposed ↔ Opposed check_ca28d14acef3_26 f :=
  opposed_iff _ _
example : probes check_ca28d14acef3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第十三条（节选）　未将学校的设置纳入相关规划的，规划主管部门不得许可其开发建设。
条件禁止
-/
def check_ad1ec645f7f7_13 : Clause := .ban "未将学校的设置纳入相关规划的" "规划主管部门" "许可其开发建设"
theorem rule_ad1ec645f7f7_13 (f : Key → Fact) :
    evaluate check_ad1ec645f7f7_13 f = .opposed ↔ Opposed check_ad1ec645f7f7_13 f :=
  opposed_iff _ _
example : probes check_ad1ec645f7f7_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第二十一条（节选）　学校发现校舍安全存在隐患的，应当及时向县级人民政府教育行政部门报告。
条件义务
-/
def check_ad1ec645f7f7_21 : Clause := .duty "学校发现校舍安全存在隐患的" "" "及时向县级人民政府教育行政部门报告"
theorem rule_ad1ec645f7f7_21 (f : Key → Fact) :
    evaluate check_ad1ec645f7f7_21 f = .opposed ↔ Opposed check_ad1ec645f7f7_21 f :=
  opposed_iff _ _
example : probes check_ad1ec645f7f7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第四十一条（节选）　县级人民政府委托民办学校承担义务教育任务的，应当按照委托协议拨付相应的教育经费。
条件义务
-/
def check_ad1ec645f7f7_41 : Clause := .duty "县级人民政府委托民办学校承担义务教育任务的" "" "按照委托协议拨付相应的教育经费"
theorem rule_ad1ec645f7f7_41 (f : Key → Fact) :
    evaluate check_ad1ec645f7f7_41 f = .opposed ↔ Opposed check_ad1ec645f7f7_41 f :=
  opposed_iff _ _
example : probes check_ad1ec645f7f7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第十四条（节选）　当事人选择其他人民调解委员会调解的，应当征得被申请的人民调解委员会同意。
条件义务
-/
def check_78e0ec4873ab_14 : Clause := .duty "当事人选择其他人民调解委员会调解的" "" "征得被申请的人民调解委员会同意"
theorem rule_78e0ec4873ab_14 (f : Key → Fact) :
    evaluate check_78e0ec4873ab_14 f = .opposed ↔ Opposed check_78e0ec4873ab_14 f :=
  opposed_iff _ _
example : probes check_78e0ec4873ab_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第十六条（节选）　基层人民法院、公安机关或者其他国家机关移送或者委托人民调解委员会调解纠纷的，应当给予被移送或者委托的人民调解委员会必要的指导和支持。
条件义务
-/
def check_78e0ec4873ab_16 : Clause := .duty "基层人民法院、公安机关或者其他国家机关移送或者委托人民调解委员会调解纠纷的" "" "给予被移送或者委托的人民调解委员会必要的指导和支持"
theorem rule_78e0ec4873ab_16 (f : Key → Fact) :
    evaluate check_78e0ec4873ab_16 f = .opposed ↔ Opposed check_78e0ec4873ab_16 f :=
  opposed_iff _ _
example : probes check_78e0ec4873ab_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第二十三条（节选）　涉及当事人的个人隐私、商业秘密或者当事人明确表示不同意公开的，不得公开调解。
条件禁止
-/
def check_78e0ec4873ab_23 : Clause := .ban "涉及当事人的个人隐私、商业秘密或者当事人明确表示不同意公开的" "" "公开调解"
theorem rule_78e0ec4873ab_23 (f : Key → Fact) :
    evaluate check_78e0ec4873ab_23 f = .opposed ↔ Opposed check_78e0ec4873ab_23 f :=
  opposed_iff _ _
example : probes check_78e0ec4873ab_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第六条（节选）　有关部门和单位应当按照规定建设、完善重要经济目标的防护设施，并负责维护管理。
并列义务
-/
def check_a51a2802384c_6 : Clause := .both "有关部门和单位" "按照规定建设、完善重要经济目标的防护设施" "负责维护管理"
theorem rule_a51a2802384c_6 (f : Key → Fact) :
    evaluate check_a51a2802384c_6 f = .opposed ↔ Opposed check_a51a2802384c_6 f :=
  opposed_iff _ _
example : probes check_a51a2802384c_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第二十一条（节选）　以其他方式承包取得的土地承包经营权采取转让、合作、转包、出租、入股、抵押或者其他方式流转的，应当征得发包方同意。
条件义务
-/
def check_12f4262db827_21 : Clause := .duty "以其他方式承包取得的土地承包经营权采取转让、合作、转包、出租、入股、抵押或者其他方式流转的" "" "征得发包方同意"
theorem rule_12f4262db827_21 (f : Key → Fact) :
    evaluate check_12f4262db827_21 f = .opposed ↔ Opposed check_12f4262db827_21 f :=
  opposed_iff _ _
example : probes check_12f4262db827_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十九条（节选）　经中期评估需要调整的，人民政府应当将调整方案提请人大常委会审查和批准。
条件义务
-/
def check_2bb9efee1002_19 : Clause := .duty "经中期评估需要调整的" "人民政府" "将调整方案提请人大常委会审查和批准"
theorem rule_2bb9efee1002_19 (f : Key → Fact) :
    evaluate check_2bb9efee1002_19 f = .opposed ↔ Opposed check_2bb9efee1002_19 f :=
  opposed_iff _ _
example : probes check_2bb9efee1002_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十条（节选）　预算调整方案未获得批准的，不得调整。
条件禁止
-/
def check_2bb9efee1002_20 : Clause := .ban "预算调整方案未获得批准的" "" "调整"
theorem rule_2bb9efee1002_20 (f : Key → Fact) :
    evaluate check_2bb9efee1002_20 f = .opposed ↔ Opposed check_2bb9efee1002_20 f :=
  opposed_iff _ _
example : probes check_2bb9efee1002_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第四十二条（节选）　主任会议决定不提请人大常委会审议的，应当向提出撤职案的人大常委会组成人员解释说明。
条件义务
-/
def check_2bb9efee1002_42 : Clause := .duty "主任会议决定不提请人大常委会审议的" "" "向提出撤职案的人大常委会组成人员解释说明"
theorem rule_2bb9efee1002_42 (f : Key → Fact) :
    evaluate check_2bb9efee1002_42 f = .opposed ↔ Opposed check_2bb9efee1002_42 f :=
  opposed_iff _ _
example : probes check_2bb9efee1002_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第五十三条（节选）　经审查确属不当的，应当予以变更或者撤销。
条件义务
-/
def check_2bb9efee1002_53 : Clause := .duty "经审查确属不当的" "" "予以变更或者撤销"
theorem rule_2bb9efee1002_53 (f : Key → Fact) :
    evaluate check_2bb9efee1002_53 f = .opposed ↔ Opposed check_2bb9efee1002_53 f :=
  opposed_iff _ _
example : probes check_2bb9efee1002_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十四条（节选）　外商投资企业依法使用外国文字名称的，应当与规范汉字同时使用。
条件义务
-/
def check_93a2bf78f879_14 : Clause := .duty "外商投资企业依法使用外国文字名称的" "" "与规范汉字同时使用"
theorem rule_93a2bf78f879_14 (f : Key → Fact) :
    evaluate check_93a2bf78f879_14 f = .opposed ↔ Opposed check_93a2bf78f879_14 f :=
  opposed_iff _ _
example : probes check_93a2bf78f879_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十九条（节选）　受理部门应当进行调查处理，并及时予以答复。
并列义务
-/
def check_93a2bf78f879_19 : Clause := .both "受理部门" "进行调查处理" "及时予以答复"
theorem rule_93a2bf78f879_19 (f : Key → Fact) :
    evaluate check_93a2bf78f879_19 f = .opposed ↔ Opposed check_93a2bf78f879_19 f :=
  opposed_iff _ _
example : probes check_93a2bf78f879_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第十一条（节选）　未成年人的父母或者其他监护人发现未成年人有文身、吸烟、饮酒、赌博、逃学、离家出走、欺凌他人、参加封建迷信活动等不利于身心健康成长的倾向和行为的，应当及时预防和制止并加强管教。
条件义务
-/
def check_99cf8c9b3150_11 : Clause := .duty "未成年人的父母或者其他监护人发现未成年人有文身、吸烟、饮酒、赌博、逃学、离家出走、欺凌他人、参加封建迷信活动等不利于身心健康成长的倾向和行为的" "" "及时预防和制止并加强管教"
theorem rule_99cf8c9b3150_11 (f : Key → Fact) :
    evaluate check_99cf8c9b3150_11 f = .opposed ↔ Opposed check_99cf8c9b3150_11 f :=
  opposed_iff _ _
example : probes check_99cf8c9b3150_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第六条（节选）　自主创业或者从事个体经营的人员申报参加职业资格考试或评审的，有关部门应当提供必要服务。
条件义务
-/
def check_b63f335a2243_6 : Clause := .duty "自主创业或者从事个体经营的人员申报参加职业资格考试或评审的" "有关部门" "提供必要服务"
theorem rule_b63f335a2243_6 (f : Key → Fact) :
    evaluate check_b63f335a2243_6 f = .opposed ↔ Opposed check_b63f335a2243_6 f :=
  opposed_iff _ _
example : probes check_b63f335a2243_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十六条（节选）　逾期不拨缴或者拖延、不足额拨缴经费的，应当及时补缴。
条件义务
-/
def check_b30070b3e33a_26 : Clause := .duty "逾期不拨缴或者拖延、不足额拨缴经费的" "" "及时补缴"
theorem rule_b30070b3e33a_26 (f : Key → Fact) :
    evaluate check_b30070b3e33a_26 f = .opposed ↔ Opposed check_b30070b3e33a_26 f :=
  opposed_iff _ _
example : probes check_b30070b3e33a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第三十条（节选）　因城镇建设确需征迁易地重建的，政府或者有关单位应当确保迁建所需土地和补偿资金的落实。
条件义务
-/
def check_b30070b3e33a_30 : Clause := .duty "因城镇建设确需征迁易地重建的" "政府或者有关单位" "确保迁建所需土地和补偿资金的落实"
theorem rule_b30070b3e33a_30 (f : Key → Fact) :
    evaluate check_b30070b3e33a_30 f = .opposed ↔ Opposed check_b30070b3e33a_30 f :=
  opposed_iff _ _
example : probes check_b30070b3e33a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第十六条（节选）　各级人民政府应当依法保障教师的平均工资水平不低于当地国家公务员的平均工资水平，并逐步提高。
并列义务
-/
def check_bc78baa2e6bb_16 : Clause := .both "各级人民政府" "依法保障教师的平均工资水平不低于当地国家公务员的平均工资水平" "逐步提高"
theorem rule_bc78baa2e6bb_16 (f : Key → Fact) :
    evaluate check_bc78baa2e6bb_16 f = .opposed ↔ Opposed check_bc78baa2e6bb_16 f :=
  opposed_iff _ _
example : probes check_bc78baa2e6bb_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第二十九条（节选）　村务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的，应当向乡镇人民政府或者县级人民政府和监察机关反映。
条件义务
-/
def check_c0a2890281fb_29 : Clause := .duty "村务监督委员会在履行职责过程中发现有侵害群众利益等违纪违法行为的" "" "向乡镇人民政府或者县级人民政府和监察机关反映"
theorem rule_c0a2890281fb_29 (f : Key → Fact) :
    evaluate check_c0a2890281fb_29 f = .opposed ↔ Opposed check_c0a2890281fb_29 f :=
  opposed_iff _ _
example : probes check_c0a2890281fb_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十四条（节选）　车站、码头、停车场、大中型商场、宾馆、旅游景区（点）、影剧院、图书馆、博物馆等公共场所未设置无障碍设施的，应当逐步进行无障碍改造。
条件义务
-/
def check_557cbf929148_24 : Clause := .duty "车站、码头、停车场、大中型商场、宾馆、旅游景区（点）、影剧院、图书馆、博物馆等公共场所未设置无障碍设施的" "" "逐步进行无障碍改造"
theorem rule_557cbf929148_24 (f : Key → Fact) :
    evaluate check_557cbf929148_24 f = .opposed ↔ Opposed check_557cbf929148_24 f :=
  opposed_iff _ _
example : probes check_557cbf929148_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第五条（节选）　卫生健康主管部门应当定期向社会公布具有母婴保健技术服务执业许可证的医疗保健机构名单，并将开展婚前医学检查单位的名单告知民政部门。
并列义务
-/
def check_f3c812443516_5 : Clause := .both "卫生健康主管部门" "定期向社会公布具有母婴保健技术服务执业许可证的医疗保健机构名单" "将开展婚前医学检查单位的名单告知民政部门"
theorem rule_f3c812443516_5 (f : Key → Fact) :
    evaluate check_f3c812443516_5 f = .opposed ↔ Opposed check_f3c812443516_5 f :=
  opposed_iff _ _
example : probes check_f3c812443516_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第十一条（节选）　对婚前医学检查不能确诊的，婚前医学检查单位应当告知受检查者到省卫生健康主管部门指定的医疗保健机构进行确诊。
条件义务
-/
def check_f3c812443516_11 : Clause := .duty "对婚前医学检查不能确诊的" "婚前医学检查单位" "告知受检查者到省卫生健康主管部门指定的医疗保健机构进行确诊"
theorem rule_f3c812443516_11 (f : Key → Fact) :
    evaluate check_f3c812443516_11 f = .opposed ↔ Opposed check_f3c812443516_11 f :=
  opposed_iff _ _
example : probes check_f3c812443516_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第十五条（节选）　因医学上需要终止妊娠的，应当由县级以上医疗保健机构出具终止妊娠医学意见。
条件义务
-/
def check_f3c812443516_15 : Clause := .duty "因医学上需要终止妊娠的" "" "由县级以上医疗保健机构出具终止妊娠医学意见"
theorem rule_f3c812443516_15 (f : Key → Fact) :
    evaluate check_f3c812443516_15 f = .opposed ↔ Opposed check_f3c812443516_15 f :=
  opposed_iff _ _
example : probes check_f3c812443516_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第十六条（节选）　不能住院分娩的，应当由经过培训、具备相应接生能力的接生人员实行消毒接生。
条件义务
-/
def check_f3c812443516_16 : Clause := .duty "不能住院分娩的" "" "由经过培训、具备相应接生能力的接生人员实行消毒接生"
theorem rule_f3c812443516_16 (f : Key → Fact) :
    evaluate check_f3c812443516_16 f = .opposed ↔ Opposed check_f3c812443516_16 f :=
  opposed_iff _ _
example : probes check_f3c812443516_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第十七条（节选）　孕产妇死亡、婴儿死亡和新生儿出生有缺陷的，医疗保健机构和家庭接生人员应当及时向当地县级卫生健康主管部门报告。
条件义务
-/
def check_f3c812443516_17 : Clause := .duty "孕产妇死亡、婴儿死亡和新生儿出生有缺陷的" "医疗保健机构和家庭接生人员" "及时向当地县级卫生健康主管部门报告"
theorem rule_f3c812443516_17 (f : Key → Fact) :
    evaluate check_f3c812443516_17 f = .opposed ↔ Opposed check_f3c812443516_17 f :=
  opposed_iff _ _
example : probes check_f3c812443516_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第二十五条（节选）　对违反《中华人民共和国民族区域自治法》和本规定的，有关部门应当依法处理。
条件义务
-/
def check_682abff5c0bc_25 : Clause := .duty "对违反《中华人民共和国民族区域自治法》和本规定的" "有关部门" "依法处理"
theorem rule_682abff5c0bc_25 (f : Key → Fact) :
    evaluate check_682abff5c0bc_25 f = .opposed ↔ Opposed check_682abff5c0bc_25 f :=
  opposed_iff _ _
example : probes check_682abff5c0bc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第二十条（节选）　生产建设项目因停建、缓建致使相关的水土保持设施不能按期竣工、使用的，应当采取临时性水土保持措施。
条件义务
-/
def check_1a0fea2e80a9_20 : Clause := .duty "生产建设项目因停建、缓建致使相关的水土保持设施不能按期竣工、使用的" "" "采取临时性水土保持措施"
theorem rule_1a0fea2e80a9_20 (f : Key → Fact) :
    evaluate check_1a0fea2e80a9_20 f = .opposed ↔ Opposed check_1a0fea2e80a9_20 f :=
  opposed_iff _ _
example : probes check_1a0fea2e80a9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第二十三条（节选）　生产建设活动造成水土流失的，生产建设单位和个人应当进行治理。
条件义务
-/
def check_1a0fea2e80a9_23 : Clause := .duty "生产建设活动造成水土流失的" "生产建设单位和个人" "进行治理"
theorem rule_1a0fea2e80a9_23 (f : Key → Fact) :
    evaluate check_1a0fea2e80a9_23 f = .opposed ↔ Opposed check_1a0fea2e80a9_23 f :=
  opposed_iff _ _
example : probes check_1a0fea2e80a9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第十一条（节选）　通过申请审批方式取得海域使用权的，单位和个人应当自行或者委托有关技术单位进行海域使用论证。
条件义务
-/
def check_8cd26a304bbc_11 : Clause := .duty "通过申请审批方式取得海域使用权的" "单位和个人" "自行或者委托有关技术单位进行海域使用论证"
theorem rule_8cd26a304bbc_11 (f : Key → Fact) :
    evaluate check_8cd26a304bbc_11 f = .opposed ↔ Opposed check_8cd26a304bbc_11 f :=
  opposed_iff _ _
example : probes check_8cd26a304bbc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三十条（节选）　临时海域使用对国防安全、海上交通安全、海洋环境和其他合法用海可能构成重大影响的，应当进行海域使用论证。
条件义务
-/
def check_8cd26a304bbc_30 : Clause := .duty "临时海域使用对国防安全、海上交通安全、海洋环境和其他合法用海可能构成重大影响的" "" "进行海域使用论证"
theorem rule_8cd26a304bbc_30 (f : Key → Fact) :
    evaluate check_8cd26a304bbc_30 f = .opposed ↔ Opposed check_8cd26a304bbc_30 f :=
  opposed_iff _ _
example : probes check_8cd26a304bbc_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十一条（节选）　凡误捕的，应当立即回放。
条件义务
-/
def check_0e1f08581592_31 : Clause := .duty "凡误捕的" "" "立即回放"
theorem rule_0e1f08581592_31 (f : Key → Fact) :
    evaluate check_0e1f08581592_31 f = .opposed ↔ Opposed check_0e1f08581592_31 f :=
  opposed_iff _ _
example : probes check_0e1f08581592_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二十三条（节选）　个体工商经营者从事国家规定实行就业准入控制职业（工种）的，必须取得职业资格证书后方可办理开业手续。
条件义务
-/
def check_467d15cffff0_23 : Clause := .duty "个体工商经营者从事国家规定实行就业准入控制职业（工种）的" "" "取得职业资格证书后方可办理开业手续"
theorem rule_467d15cffff0_23 (f : Key → Fact) :
    evaluate check_467d15cffff0_23 f = .opposed ↔ Opposed check_467d15cffff0_23 f :=
  opposed_iff _ _
example : probes check_467d15cffff0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第十八条（节选）　交通安全设施未经验收或者验收不合格的，不得通车运行。
条件禁止
-/
def check_e83476478a4d_18 : Clause := .ban "交通安全设施未经验收或者验收不合格的" "" "通车运行"
theorem rule_e83476478a4d_18 (f : Key → Fact) :
    evaluate check_e83476478a4d_18 f = .opposed ↔ Opposed check_e83476478a4d_18 f :=
  opposed_iff _ _
example : probes check_e83476478a4d_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第十五条（节选）　获准集会、游行、示威的负责人必须负责维持集会、游行、示威的秩序，并指定专人协助人民警察维持秩序。
并列义务
-/
def check_b0ec215c7918_15 : Clause := .both "获准集会、游行、示威的负责人" "负责维持集会、游行、示威的秩序" "指定专人协助人民警察维持秩序"
theorem rule_b0ec215c7918_15 (f : Key → Fact) :
    evaluate check_b0ec215c7918_15 f = .opposed ↔ Opposed check_b0ec215c7918_15 f :=
  opposed_iff _ _
example : probes check_b0ec215c7918_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第二十八条（节选）　本省区域内的各级国家税务部门应当配合审计机关审计监督工作，并按审计机关的要求向同级审计机关提供共享税的征收管理情况和有关说明材料。
并列义务
-/
def check_c1ad6430e66b_28 : Clause := .both "本省区域内的各级国家税务部门" "配合审计机关审计监督工作" "按审计机关的要求向同级审计机关提供共享税的征收管理情况和有关说明材料"
theorem rule_c1ad6430e66b_28 (f : Key → Fact) :
    evaluate check_c1ad6430e66b_28 f = .opposed ↔ Opposed check_c1ad6430e66b_28 f :=
  opposed_iff _ _
example : probes check_c1ad6430e66b_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第五十二条（节选）　审计决定需要有关部门、单位协助执行的，审计机关应当制发协助执行审计决定通知书。
条件义务
-/
def check_c1ad6430e66b_52 : Clause := .duty "审计决定需要有关部门、单位协助执行的" "审计机关" "制发协助执行审计决定通知书"
theorem rule_c1ad6430e66b_52 (f : Key → Fact) :
    evaluate check_c1ad6430e66b_52 f = .opposed ↔ Opposed check_c1ad6430e66b_52 f :=
  opposed_iff _ _
example : probes check_c1ad6430e66b_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第五十四条（节选）　审计机关依法作出的审计结论能够满足其他监督检查部门履行职责需要的，其他监督检查部门应当加以利用。
条件义务
-/
def check_c1ad6430e66b_54 : Clause := .duty "审计机关依法作出的审计结论能够满足其他监督检查部门履行职责需要的" "其他监督检查部门" "加以利用"
theorem rule_c1ad6430e66b_54 (f : Key → Fact) :
    evaluate check_c1ad6430e66b_54 f = .opposed ↔ Opposed check_c1ad6430e66b_54 f :=
  opposed_iff _ _
example : probes check_c1ad6430e66b_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第五十五条（节选）　审计机关向司法、监察机关或者有关部门、单位建议追究有关责任人责任的，司法、监察机关或者有关部门、单位应当将处理结果及时告知建议的审计机关。
条件义务
-/
def check_c1ad6430e66b_55 : Clause := .duty "审计机关向司法、监察机关或者有关部门、单位建议追究有关责任人责任的" "司法、监察机关或者有关部门、单位" "将处理结果及时告知建议的审计机关"
theorem rule_c1ad6430e66b_55 (f : Key → Fact) :
    evaluate check_c1ad6430e66b_55 f = .opposed ↔ Opposed check_c1ad6430e66b_55 f :=
  opposed_iff _ _
example : probes check_c1ad6430e66b_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十九条（节选）　被退回的新兵入伍前属国家机关、社会团体、企业事业单位在职工作人员、从业人员的，原所在单位应当予以复工、复职。
条件义务
-/
def check_01ae8465a5f7_39 : Clause := .duty "被退回的新兵入伍前属国家机关、社会团体、企业事业单位在职工作人员、从业人员的" "原所在单位" "予以复工、复职"
theorem rule_01ae8465a5f7_39 (f : Key → Fact) :
    evaluate check_01ae8465a5f7_39 f = .opposed ↔ Opposed check_01ae8465a5f7_39 f :=
  opposed_iff _ _
example : probes check_01ae8465a5f7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十二条（节选）　捐赠者对财产的使用有特别要求且符合公益目的的，应当尊重捐赠者的意愿。
条件义务
-/
def check_6f1dcee04ca7_22 : Clause := .duty "捐赠者对财产的使用有特别要求且符合公益目的的" "" "尊重捐赠者的意愿"
theorem rule_6f1dcee04ca7_22 (f : Key → Fact) :
    evaluate check_6f1dcee04ca7_22 f = .opposed ↔ Opposed check_6f1dcee04ca7_22 f :=
  opposed_iff _ _
example : probes check_6f1dcee04ca7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第二十一条（节选）　政府非税收入有法定专项用途的，应当专款专用。
条件义务
-/
def check_0c926f0b3f59_21 : Clause := .duty "政府非税收入有法定专项用途的" "" "专款专用"
theorem rule_0c926f0b3f59_21 (f : Key → Fact) :
    evaluate check_0c926f0b3f59_21 f = .opposed ↔ Opposed check_0c926f0b3f59_21 f :=
  opposed_iff _ _
example : probes check_0c926f0b3f59_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第二十六条（节选）　政府非税收入由税务机关执收的，应当按照国家规定使用税务发票。
条件义务
-/
def check_0c926f0b3f59_26 : Clause := .duty "政府非税收入由税务机关执收的" "" "按照国家规定使用税务发票"
theorem rule_0c926f0b3f59_26 (f : Key → Fact) :
    evaluate check_0c926f0b3f59_26 f = .opposed ↔ Opposed check_0c926f0b3f59_26 f :=
  opposed_iff _ _
example : probes check_0c926f0b3f59_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十八条（节选）　县级以上人民政府应当对见义勇为公民予以表彰、奖励，并给予相关保障待遇。
并列义务
-/
def check_d75aef215379_18 : Clause := .both "县级以上人民政府" "对见义勇为公民予以表彰、奖励" "给予相关保障待遇"
theorem rule_d75aef215379_18 (f : Key → Fact) :
    evaluate check_d75aef215379_18 f = .opposed ↔ Opposed check_d75aef215379_18 f :=
  opposed_iff _ _
example : probes check_d75aef215379_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第二十二条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持。
条件义务
-/
def check_d75aef215379_22 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予支持"
theorem rule_d75aef215379_22 (f : Key → Fact) :
    evaluate check_d75aef215379_22 f = .opposed ↔ Opposed check_d75aef215379_22 f :=
  opposed_iff _ _
example : probes check_d75aef215379_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第三十一条（节选）　省精神文明建设指导委员会应当制定不文明行为信息采集和分类管理标准，并按照有关规定实施信用联合惩戒。
并列义务
-/
def check_d75aef215379_31 : Clause := .both "省精神文明建设指导委员会" "制定不文明行为信息采集和分类管理标准" "按照有关规定实施信用联合惩戒"
theorem rule_d75aef215379_31 (f : Key → Fact) :
    evaluate check_d75aef215379_31 f = .opposed ↔ Opposed check_d75aef215379_31 f :=
  opposed_iff _ _
example : probes check_d75aef215379_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第十八条（节选）　县级以上人民政府文物行政部门应当在陈列展览、学术研究、藏品管理、社会教育、安全防护等方面为非国有博物馆提供支持和指导，并依法在土地供应、财政资金、场馆建设等方面提供必要支持。
并列义务
-/
def check_de2f62edfbfe_18 : Clause := .both "县级以上人民政府文物行政部门" "在陈列展览、学术研究、藏品管理、社会教育、安全防护等方面为非国有博物馆提供支持和指导" "依法在土地供应、财政资金、场馆建设等方面提供必要支持"
theorem rule_de2f62edfbfe_18 (f : Key → Fact) :
    evaluate check_de2f62edfbfe_18 f = .opposed ↔ Opposed check_de2f62edfbfe_18 f :=
  opposed_iff _ _
example : probes check_de2f62edfbfe_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第二十四条（节选）　古玩旧货市场主办单位从事文物购销经营活动的，应当依法取得文物销售许可。
条件义务
-/
def check_de2f62edfbfe_24 : Clause := .duty "古玩旧货市场主办单位从事文物购销经营活动的" "" "依法取得文物销售许可"
theorem rule_de2f62edfbfe_24 (f : Key → Fact) :
    evaluate check_de2f62edfbfe_24 f = .opposed ↔ Opposed check_de2f62edfbfe_24 f :=
  opposed_iff _ _
example : probes check_de2f62edfbfe_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二十条（节选）　不予许可的，应当书面说明理由。
条件义务
-/
def check_f42452526143_20 : Clause := .duty "不予许可的" "" "书面说明理由"
theorem rule_f42452526143_20 (f : Key → Fact) :
    evaluate check_f42452526143_20 f = .opposed ↔ Opposed check_f42452526143_20 f :=
  opposed_iff _ _
example : probes check_f42452526143_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二十三条（节选）　境外游艇使用无线电台（站）的，应当遵守我国的法律、法规和我国缔结或者参加的国际条约。
条件义务
-/
def check_f42452526143_23 : Clause := .duty "境外游艇使用无线电台（站）的" "" "遵守我国的法律、法规和我国缔结或者参加的国际条约"
theorem rule_f42452526143_23 (f : Key → Fact) :
    evaluate check_f42452526143_23 f = .opposed ↔ Opposed check_f42452526143_23 f :=
  opposed_iff _ _
example : probes check_f42452526143_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二十四条（节选）　渔业主管部门应当加强渔业船舶无线电台（站）的监督检查，并协助省人民政府无线电主管部门做好对渔业无线电岸台（站）的监督检查。
并列义务
-/
def check_f42452526143_24 : Clause := .both "渔业主管部门" "加强渔业船舶无线电台（站）的监督检查" "协助省人民政府无线电主管部门做好对渔业无线电岸台（站）的监督检查"
theorem rule_f42452526143_24 (f : Key → Fact) :
    evaluate check_f42452526143_24 f = .opposed ↔ Opposed check_f42452526143_24 f :=
  opposed_iff _ _
example : probes check_f42452526143_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第四十三条（节选）　无法消除的，省人民政府无线电主管部门应当责令其暂停使用。
条件义务
-/
def check_f42452526143_43 : Clause := .duty "无法消除的" "省人民政府无线电主管部门" "责令其暂停使用"
theorem rule_f42452526143_43 (f : Key → Fact) :
    evaluate check_f42452526143_43 f = .opposed ↔ Opposed check_f42452526143_43 f :=
  opposed_iff _ _
example : probes check_f42452526143_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第十二条（节选）　施工单位应当按照审查合格的施工图设计文件和施工技术标准进行无障碍设施施工，并对施工质量负责。
并列义务
-/
def check_a5a87b670d7f_12 : Clause := .both "施工单位" "按照审查合格的施工图设计文件和施工技术标准进行无障碍设施施工" "对施工质量负责"
theorem rule_a5a87b670d7f_12 (f : Key → Fact) :
    evaluate check_a5a87b670d7f_12 f = .opposed ↔ Opposed check_a5a87b670d7f_12 f :=
  opposed_iff _ _
example : probes check_a5a87b670d7f_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十五条（节选）　因城市建设、重大社会公益活动等原因需要临时占用城市道路的，应当避免占用盲道等无障碍设施。
条件义务
-/
def check_a5a87b670d7f_25 : Clause := .duty "因城市建设、重大社会公益活动等原因需要临时占用城市道路的" "" "避免占用盲道等无障碍设施"
theorem rule_a5a87b670d7f_25 (f : Key → Fact) :
    evaluate check_a5a87b670d7f_25 f = .opposed ↔ Opposed check_a5a87b670d7f_25 f :=
  opposed_iff _ _
example : probes check_a5a87b670d7f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第十一条（节选）　推选产生的村民选举委员会应当向村民公告，并报乡镇人民政府备案。
并列义务
-/
def check_95be9d924bec_11 : Clause := .both "推选产生的村民选举委员会" "向村民公告" "报乡镇人民政府备案"
theorem rule_95be9d924bec_11 (f : Key → Fact) :
    evaluate check_95be9d924bec_11 f = .opposed ↔ Opposed check_95be9d924bec_11 f :=
  opposed_iff _ _
example : probes check_95be9d924bec_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第二十九条（节选）　村民选举委员会确认选举无效的，应当作出记录并当众封存选票。
条件义务
-/
def check_95be9d924bec_29 : Clause := .duty "村民选举委员会确认选举无效的" "" "作出记录并当众封存选票"
theorem rule_95be9d924bec_29 (f : Key → Fact) :
    evaluate check_95be9d924bec_29 f = .opposed ↔ Opposed check_95be9d924bec_29 f :=
  opposed_iff _ _
example : probes check_95be9d924bec_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第十二条（节选）　省人民政府林业主管部门应当对引进的林木种质资源实施跟踪评价，并公布评价结果。
并列义务
-/
def check_b74b4ce88ee8_12 : Clause := .both "省人民政府林业主管部门" "对引进的林木种质资源实施跟踪评价" "公布评价结果"
theorem rule_b74b4ce88ee8_12 (f : Key → Fact) :
    evaluate check_b74b4ce88ee8_12 f = .opposed ↔ Opposed check_b74b4ce88ee8_12 f :=
  opposed_iff _ _
example : probes check_b74b4ce88ee8_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第十五条（节选）　未经审定的，不得作为林木良种发布广告、推广、销售。
条件禁止
-/
def check_b74b4ce88ee8_15 : Clause := .ban "未经审定的" "" "作为林木良种发布广告、推广、销售"
theorem rule_b74b4ce88ee8_15 (f : Key → Fact) :
    evaluate check_b74b4ce88ee8_15 f = .opposed ↔ Opposed check_b74b4ce88ee8_15 f :=
  opposed_iff _ _
example : probes check_b74b4ce88ee8_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第三十五条（节选）　调运或者邮寄林木种子的，物流企业、快递企业或者邮政企业应当凭有效的植物检疫证书正本承运或者收寄。
条件义务
-/
def check_b74b4ce88ee8_35 : Clause := .duty "调运或者邮寄林木种子的" "物流企业、快递企业或者邮政企业" "凭有效的植物检疫证书正本承运或者收寄"
theorem rule_b74b4ce88ee8_35 (f : Key → Fact) :
    evaluate check_b74b4ce88ee8_35 f = .opposed ↔ Opposed check_b74b4ce88ee8_35 f :=
  opposed_iff _ _
example : probes check_b74b4ce88ee8_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第十六条（节选）　乡镇人民政府、街道办事处在日常安全监督中发现校外托管机构存在安全隐患的，应当及时报告所在地县级人民政府相关职能部门。
条件义务
-/
def check_07ca87ca45ce_16 : Clause := .duty "乡镇人民政府、街道办事处在日常安全监督中发现校外托管机构存在安全隐患的" "" "及时报告所在地县级人民政府相关职能部门"
theorem rule_07ca87ca45ce_16 (f : Key → Fact) :
    evaluate check_07ca87ca45ce_16 f = .opposed ↔ Opposed check_07ca87ca45ce_16 f :=
  opposed_iff _ _
example : probes check_07ca87ca45ce_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第二十六条（节选）　自然资源和规划、交通运输、水务、农业农村、林业、生态环境、电力、通信等有关部门和单位根据防灾减灾需要设置气象监测设施的，应当符合气象灾害监测总体规划布局要求。
条件义务
-/
def check_8dff7c4621df_26 : Clause := .duty "自然资源和规划、交通运输、水务、农业农村、林业、生态环境、电力、通信等有关部门和单位根据防灾减灾需要设置气象监测设施的" "" "符合气象灾害监测总体规划布局要求"
theorem rule_8dff7c4621df_26 (f : Key → Fact) :
    evaluate check_8dff7c4621df_26 f = .opposed ↔ Opposed check_8dff7c4621df_26 f :=
  opposed_iff _ _
example : probes check_8dff7c4621df_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十五条（节选）　自行转移有困难的，当地人民政府应当安排必要的交通工具组织集中转移并予以妥善安置。
条件义务
-/
def check_8dff7c4621df_45 : Clause := .duty "自行转移有困难的" "当地人民政府" "安排必要的交通工具组织集中转移并予以妥善安置"
theorem rule_8dff7c4621df_45 (f : Key → Fact) :
    evaluate check_8dff7c4621df_45 f = .opposed ↔ Opposed check_8dff7c4621df_45 f :=
  opposed_iff _ _
example : probes check_8dff7c4621df_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第十二条（节选）　有关市、县（区）、自治县人民政府应当将限期达标规划报上一级人民政府备案，并向社会公开。
并列义务
-/
def check_92329498e39f_12 : Clause := .both "有关市、县（区）、自治县人民政府" "将限期达标规划报上一级人民政府备案" "向社会公开"
theorem rule_92329498e39f_12 (f : Key → Fact) :
    evaluate check_92329498e39f_12 f = .opposed ↔ Opposed check_92329498e39f_12 f :=
  opposed_iff _ _
example : probes check_92329498e39f_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十二条（节选）　向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖废水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准。
条件义务
-/
def check_92329498e39f_32 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖废水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准"
theorem rule_92329498e39f_32 (f : Key → Fact) :
    evaluate check_92329498e39f_32 f = .opposed ↔ Opposed check_92329498e39f_32 f :=
  opposed_iff _ _
example : probes check_92329498e39f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第五十三条（节选）　对下游水体可能产生影响的，事故发生地市、县（区）、自治县人民政府环境保护主管部门应当及时通报相邻市、县（区）、自治县人民政府环境保护主管部门。
条件义务
-/
def check_92329498e39f_53 : Clause := .duty "对下游水体可能产生影响的" "事故发生地市、县（区）、自治县人民政府环境保护主管部门" "及时通报相邻市、县（区）、自治县人民政府环境保护主管部门"
theorem rule_92329498e39f_53 (f : Key → Fact) :
    evaluate check_92329498e39f_53 f = .opposed ↔ Opposed check_92329498e39f_53 f :=
  opposed_iff _ _
example : probes check_92329498e39f_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第十四条（节选）　依据本规定第十三条经依法批准占用永久基本农田的，当地市、县、自治县人民政府应当按照经批准的国土空间规划调整方案补充划入数量和质量相当的永久基本农田。
条件义务
-/
def check_64607af8c7d6_14 : Clause := .duty "依据本规定第十三条经依法批准占用永久基本农田的" "当地市、县、自治县人民政府" "按照经批准的国土空间规划调整方案补充划入数量和质量相当的永久基本农田"
theorem rule_64607af8c7d6_14 (f : Key → Fact) :
    evaluate check_64607af8c7d6_14 f = .opposed ↔ Opposed check_64607af8c7d6_14 f :=
  opposed_iff _ _
example : probes check_64607af8c7d6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第二十七条（节选）　省、市、县、自治县人民政府应当组织对永久基本农田保护情况进行检查，并将检查结果书面报告同级人大常委会和上一级人民政府。
并列义务
-/
def check_64607af8c7d6_27 : Clause := .both "省、市、县、自治县人民政府" "组织对永久基本农田保护情况进行检查" "将检查结果书面报告同级人大常委会和上一级人民政府"
theorem rule_64607af8c7d6_27 (f : Key → Fact) :
    evaluate check_64607af8c7d6_27 f = .opposed ↔ Opposed check_64607af8c7d6_27 f :=
  opposed_iff _ _
example : probes check_64607af8c7d6_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第五条（节选）　因河势、砂石资源分布发生变化需要修改的，应当按照原批准程序报批。
条件义务
-/
def check_b021d08ccdaf_5 : Clause := .duty "因河势、砂石资源分布发生变化需要修改的" "" "按照原批准程序报批"
theorem rule_b021d08ccdaf_5 (f : Key → Fact) :
    evaluate check_b021d08ccdaf_5 f = .opposed ↔ Opposed check_b021d08ccdaf_5 f :=
  opposed_iff _ _
example : probes check_b021d08ccdaf_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第二十三条（节选）　县级以上人民政府水行政主管部门应当建立河道采砂、运砂违法行为信用记录，并予以公布。
并列义务
-/
def check_b021d08ccdaf_23 : Clause := .both "县级以上人民政府水行政主管部门" "建立河道采砂、运砂违法行为信用记录" "予以公布"
theorem rule_b021d08ccdaf_23 (f : Key → Fact) :
    evaluate check_b021d08ccdaf_23 f = .opposed ↔ Opposed check_b021d08ccdaf_23 f :=
  opposed_iff _ _
example : probes check_b021d08ccdaf_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
