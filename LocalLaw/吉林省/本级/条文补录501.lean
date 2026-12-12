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

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第二条（节选）　人参用于食品、保健食品、药品和日化产品加工时，应当同时符合国家和省有关规定。
阶段义务
-/
def check_2e4d9cf7473b_2 : Clause := .duty "人参用于食品、保健食品、药品和日化产品加工时" "" "同时符合国家和省有关规定"
theorem rule_2e4d9cf7473b_2 (f : Key → Fact) :
    evaluate check_2e4d9cf7473b_2 f = .opposed ↔ Opposed check_2e4d9cf7473b_2 f :=
  opposed_iff _ _
example : probes check_2e4d9cf7473b_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十九条（节选）　省人民代表大会常务委员会会议听取和审议专项工作报告、执法检查报告后，有关的专门委员会应当及时汇总整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_3f7a809d3a08_19 : Clause := .duty "省人民代表大会常务委员会会议听取和审议专项工作报告、执法检查报告后" "有关的专门委员会" "及时汇总整理常务委员会组成人员的审议意见"
theorem rule_3f7a809d3a08_19 (f : Key → Fact) :
    evaluate check_3f7a809d3a08_19 f = .opposed ↔ Opposed check_3f7a809d3a08_19 f :=
  opposed_iff _ _
example : probes check_3f7a809d3a08_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第十二条（节选）　代表提交建议、批评和意见时，应当同时提交与纸质件内容一致的电子文本。
阶段义务
-/
def check_94d34cf9a1e6_12 : Clause := .duty "代表提交建议、批评和意见时" "" "同时提交与纸质件内容一致的电子文本"
theorem rule_94d34cf9a1e6_12 (f : Key → Fact) :
    evaluate check_94d34cf9a1e6_12 f = .opposed ↔ Opposed check_94d34cf9a1e6_12 f :=
  opposed_iff _ _
example : probes check_94d34cf9a1e6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第十九条（节选）　承办单位收到交办的代表建议、批评和意见后，应当及时研究办理。
阶段义务
-/
def check_94d34cf9a1e6_19 : Clause := .duty "承办单位收到交办的代表建议、批评和意见后" "" "及时研究办理"
theorem rule_94d34cf9a1e6_19 (f : Key → Fact) :
    evaluate check_94d34cf9a1e6_19 f = .opposed ↔ Opposed check_94d34cf9a1e6_19 f :=
  opposed_iff _ _
example : probes check_94d34cf9a1e6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第三十二条（节选）　重点督办建议、批评和意见办理答复后，承办单位应当及时向负责督办的省人大有关专门委员会和省人大常委会代表工作委员会专报重点督办建议、批评和意见的办理情况。
阶段义务
-/
def check_94d34cf9a1e6_32 : Clause := .duty "重点督办建议、批评和意见办理答复后" "承办单位" "及时向负责督办的省人大有关专门委员会和省人大常委会代表工作委员会专报重点督办建议、批评和意见的办理情况"
theorem rule_94d34cf9a1e6_32 (f : Key → Fact) :
    evaluate check_94d34cf9a1e6_32 f = .opposed ↔ Opposed check_94d34cf9a1e6_32 f :=
  opposed_iff _ _
example : probes check_94d34cf9a1e6_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十二条（节选）　参加全体会议时，不得中途擅自退席。
阶段禁止
-/
def check_f38deb8c9401_12 : Clause := .ban "参加全体会议时" "" "中途擅自退席"
theorem rule_f38deb8c9401_12 (f : Key → Fact) :
    evaluate check_f38deb8c9401_12 f = .opposed ↔ Opposed check_f38deb8c9401_12 f :=
  opposed_iff _ _
example : probes check_f38deb8c9401_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三十九条（节选）　经济委员会、预算委员会进行初步审查时，应当邀请省人民代表大会代表参加。
阶段义务
-/
def check_d63fdf5fb53d_39 : Clause := .duty "经济委员会、预算委员会进行初步审查时" "" "邀请省人民代表大会代表参加"
theorem rule_d63fdf5fb53d_39 (f : Key → Fact) :
    evaluate check_d63fdf5fb53d_39 f = .opposed ↔ Opposed check_d63fdf5fb53d_39 f :=
  opposed_iff _ _
example : probes check_d63fdf5fb53d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十一条（节选）　省人民代表大会常务委员会决定接受辞职后，应当报省人民代表大会下次会议备案。
阶段义务
-/
def check_d63fdf5fb53d_51 : Clause := .duty "省人民代表大会常务委员会决定接受辞职后" "" "报省人民代表大会下次会议备案"
theorem rule_d63fdf5fb53d_51 (f : Key → Fact) :
    evaluate check_d63fdf5fb53d_51 f = .opposed ↔ Opposed check_d63fdf5fb53d_51 f :=
  opposed_iff _ _
example : probes check_d63fdf5fb53d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第七十条（节选）　采取上述措施时，应当出具省人民政府交通运输主管部门统一制发的行政执法文书。
阶段义务
-/
def check_7a7bb120f123_70 : Clause := .duty "采取上述措施时" "" "出具省人民政府交通运输主管部门统一制发的行政执法文书"
theorem rule_7a7bb120f123_70 (f : Key → Fact) :
    evaluate check_7a7bb120f123_70 f = .opposed ↔ Opposed check_7a7bb120f123_70 f :=
  opposed_iff _ _
example : probes check_7a7bb120f123_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第十六条（节选）　公路水运工程正式投入使用前，建设单位应当按照有关法律、法规和国家有关规定及时组织验收。
阶段义务
-/
def check_67bb7440d11e_16 : Clause := .duty "公路水运工程正式投入使用前" "建设单位" "按照有关法律、法规和国家有关规定及时组织验收"
theorem rule_67bb7440d11e_16 (f : Key → Fact) :
    evaluate check_67bb7440d11e_16 f = .opposed ↔ Opposed check_67bb7440d11e_16 f :=
  opposed_iff _ _
example : probes check_67bb7440d11e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第二十四条（节选）　公路水运工程验收时，设计单位应当对工程质量、内容是否符合设计要求提出评价意见。
阶段义务
-/
def check_67bb7440d11e_24 : Clause := .duty "公路水运工程验收时" "设计单位" "对工程质量、内容是否符合设计要求提出评价意见"
theorem rule_67bb7440d11e_24 (f : Key → Fact) :
    evaluate check_67bb7440d11e_24 f = .opposed ↔ Opposed check_67bb7440d11e_24 f :=
  opposed_iff _ _
example : probes check_67bb7440d11e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第二十七条（节选）　未经建设单位同意，监理单位不得变更监理合同约定的监理人员。
批准或同意等前提
-/
def check_67bb7440d11e_27 : Clause := .ban "未经建设单位同意" "监理单位" "变更监理合同约定的监理人员"
theorem rule_67bb7440d11e_27 (f : Key → Fact) :
    evaluate check_67bb7440d11e_27 f = .opposed ↔ Opposed check_67bb7440d11e_27 f :=
  opposed_iff _ _
example : probes check_67bb7440d11e_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第十四条（节选）　有关部门在编制国土空间详细规划和验收养老服务设施时，应当征求同级民政部门意见。
阶段义务
-/
def check_7b8e5a0b6768_14 : Clause := .duty "有关部门在编制国土空间详细规划和验收养老服务设施时" "" "征求同级民政部门意见"
theorem rule_7b8e5a0b6768_14 (f : Key → Fact) :
    evaluate check_7b8e5a0b6768_14 f = .opposed ↔ Opposed check_7b8e5a0b6768_14 f :=
  opposed_iff _ _
example : probes check_7b8e5a0b6768_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第十六条（节选）　农业机械新产品在正式投入生产前，应当经过具有检测资格的农业机械试验鉴定机构鉴定。
阶段义务
-/
def check_5659c0141131_16 : Clause := .duty "农业机械新产品在正式投入生产前" "" "经过具有检测资格的农业机械试验鉴定机构鉴定"
theorem rule_5659c0141131_16 (f : Key → Fact) :
    evaluate check_5659c0141131_16 f = .opposed ↔ Opposed check_5659c0141131_16 f :=
  opposed_iff _ _
example : probes check_5659c0141131_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第十九条（节选）　主要农作物品种在推广前，应当通过省级以上审定。
阶段义务
-/
def check_77ac511e913e_19 : Clause := .duty "主要农作物品种在推广前" "" "通过省级以上审定"
theorem rule_77ac511e913e_19 (f : Key → Fact) :
    evaluate check_77ac511e913e_19 f = .opposed ↔ Opposed check_77ac511e913e_19 f :=
  opposed_iff _ _
example : probes check_77ac511e913e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第四十五条（节选）　县级以上人民政府农业农村主管部门种子执法人员执行公务时，应当出示执法证件。
阶段义务
-/
def check_77ac511e913e_45 : Clause := .duty "县级以上人民政府农业农村主管部门种子执法人员执行公务时" "" "出示执法证件"
theorem rule_77ac511e913e_45 (f : Key → Fact) :
    evaluate check_77ac511e913e_45 f = .opposed ↔ Opposed check_77ac511e913e_45 f :=
  opposed_iff _ _
example : probes check_77ac511e913e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第三十三条（节选）　被中止供水的用水户支付水费后，供水单位应当及时恢复供水。
阶段义务
-/
def check_14a4fb4679e8_33 : Clause := .duty "被中止供水的用水户支付水费后" "供水单位" "及时恢复供水"
theorem rule_14a4fb4679e8_33 (f : Key → Fact) :
    evaluate check_14a4fb4679e8_33 f = .opposed ↔ Opposed check_14a4fb4679e8_33 f :=
  opposed_iff _ _
example : probes check_14a4fb4679e8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第二十条（节选）　因严重自然灾害致使农村公路中断或者严重损坏时，县级人民政府、乡（镇）人民政府和村民委员会应当及时组织修复。
阶段义务
-/
def check_2bc483dbde76_20 : Clause := .duty "因严重自然灾害致使农村公路中断或者严重损坏时" "县级人民政府、乡（镇）人民政府和村民委员会" "及时组织修复"
theorem rule_2bc483dbde76_20 (f : Key → Fact) :
    evaluate check_2bc483dbde76_20 f = .opposed ↔ Opposed check_2bc483dbde76_20 f :=
  opposed_iff _ _
example : probes check_2bc483dbde76_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二十一条（节选）　农村审计机构进行审计调查时，有关机关、部门、单位和个人应当给予协助和支持。
阶段义务
-/
def check_533c0384460f_21 : Clause := .duty "农村审计机构进行审计调查时" "有关机关、部门、单位和个人" "给予协助和支持"
theorem rule_533c0384460f_21 (f : Key → Fact) :
    evaluate check_533c0384460f_21 f = .opposed ↔ Opposed check_533c0384460f_21 f :=
  opposed_iff _ _
example : probes check_533c0384460f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第十一条（节选）　确定或者调整农村扶贫开发范围时，应当对少数民族地区、边境地区、革命老区、生态脆弱地区给予优先考虑。
阶段义务
-/
def check_60469e0e59da_11 : Clause := .duty "确定或者调整农村扶贫开发范围时" "" "对少数民族地区、边境地区、革命老区、生态脆弱地区给予优先考虑"
theorem rule_60469e0e59da_11 (f : Key → Fact) :
    evaluate check_60469e0e59da_11 f = .opposed ↔ Opposed check_60469e0e59da_11 f :=
  opposed_iff _ _
example : probes check_60469e0e59da_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第四十二条（节选）　扶贫开发项目确定实施后，不得擅自变更。
阶段禁止
-/
def check_60469e0e59da_42 : Clause := .ban "扶贫开发项目确定实施后" "" "擅自变更"
theorem rule_60469e0e59da_42 (f : Key → Fact) :
    evaluate check_60469e0e59da_42 f = .opposed ↔ Opposed check_60469e0e59da_42 f :=
  opposed_iff _ _
example : probes check_60469e0e59da_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二十八条（节选）　承包合同订立后，不得因当事人的变动而变更或者解除。
阶段禁止
-/
def check_4d9ebb1a4ac5_28 : Clause := .ban "承包合同订立后" "" "因当事人的变动而变更或者解除"
theorem rule_4d9ebb1a4ac5_28 (f : Key → Fact) :
    evaluate check_4d9ebb1a4ac5_28 f = .opposed ↔ Opposed check_4d9ebb1a4ac5_28 f :=
  opposed_iff _ _
example : probes check_4d9ebb1a4ac5_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二十条（节选）　农民专业合作社成员退社时，应当获得接受财政直接补助和他人捐赠量化份额产生的盈余。
阶段义务
-/
def check_9b3e29d2d188_20 : Clause := .duty "农民专业合作社成员退社时" "" "获得接受财政直接补助和他人捐赠量化份额产生的盈余"
theorem rule_9b3e29d2d188_20 (f : Key → Fact) :
    evaluate check_9b3e29d2d188_20 f = .opposed ↔ Opposed check_9b3e29d2d188_20 f :=
  opposed_iff _ _
example : probes check_9b3e29d2d188_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十五条（节选）　历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑所在地人民政府在开展城市更新、乡村建设前，应当组织开展历史文化资源调查评价。
阶段义务
-/
def check_cb72b751a051_35 : Clause := .duty "历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑所在地人民政府在开展城市更新、乡村建设前" "" "组织开展历史文化资源调查评价"
theorem rule_cb72b751a051_35 (f : Key → Fact) :
    evaluate check_cb72b751a051_35 f = .opposed ↔ Opposed check_cb72b751a051_35 f :=
  opposed_iff _ _
example : probes check_cb72b751a051_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第二十八条（节选）　家庭暴力受害人及其代理人在依法收集家庭暴力证明材料时，知悉情况的有关单位、组织和个人应当如实提供。
阶段义务
-/
def check_11c9488d5318_28 : Clause := .duty "家庭暴力受害人及其代理人在依法收集家庭暴力证明材料时" "知悉情况的有关单位、组织和个人" "如实提供"
theorem rule_11c9488d5318_28 (f : Key → Fact) :
    evaluate check_11c9488d5318_28 f = .opposed ↔ Opposed check_11c9488d5318_28 f :=
  opposed_iff _ _
example : probes check_11c9488d5318_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第九条（节选）　电力监督执法人员进行监督检查时，应当出示行政执法证件。
阶段义务
-/
def check_43d2f3050348_9 : Clause := .duty "电力监督执法人员进行监督检查时" "" "出示行政执法证件"
theorem rule_43d2f3050348_9 (f : Key → Fact) :
    evaluate check_43d2f3050348_9 f = .opposed ↔ Opposed check_43d2f3050348_9 f :=
  opposed_iff _ _
example : probes check_43d2f3050348_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第十条（节选）　用电检查人员进行检查时，应当出示用电检查证件。
阶段义务
-/
def check_43d2f3050348_10 : Clause := .duty "用电检查人员进行检查时" "" "出示用电检查证件"
theorem rule_43d2f3050348_10 (f : Key → Fact) :
    evaluate check_43d2f3050348_10 f = .opposed ↔ Opposed check_43d2f3050348_10 f :=
  opposed_iff _ _
example : probes check_43d2f3050348_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第三十九条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结果反馈审查要求、审查建议提起人。
阶段义务
-/
def check_cb0b626188a9_39 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "将审查结果反馈审查要求、审查建议提起人"
theorem rule_cb0b626188a9_39 (f : Key → Fact) :
    evaluate check_cb0b626188a9_39 f = .opposed ↔ Opposed check_cb0b626188a9_39 f :=
  opposed_iff _ _
example : probes check_cb0b626188a9_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第十四条（节选）　未经终审机构批准，任何单位和个人不得擅自修改终审机构验收通过的地方志书和综合年鉴。
批准或同意等前提
-/
def check_c89f8631037f_14 : Clause := .ban "未经终审机构批准" "任何单位和个人" "擅自修改终审机构验收通过的地方志书和综合年鉴"
theorem rule_c89f8631037f_14 (f : Key → Fact) :
    evaluate check_c89f8631037f_14 f = .opposed ↔ Opposed check_c89f8631037f_14 f :=
  opposed_iff _ _
example : probes check_c89f8631037f_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十七条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_cd18224d19e5_37 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_cd18224d19e5_37 (f : Key → Fact) :
    evaluate check_cd18224d19e5_37 f = .opposed ↔ Opposed check_cd18224d19e5_37 f :=
  opposed_iff _ _
example : probes check_cd18224d19e5_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第六十八条（节选）　设区的市、自治州地方性法规立法规划和立法计划确定前，应当征求常务委员会法制工作机构的意见。
阶段义务
-/
def check_cd18224d19e5_68 : Clause := .duty "设区的市、自治州地方性法规立法规划和立法计划确定前" "" "征求常务委员会法制工作机构的意见"
theorem rule_cd18224d19e5_68 (f : Key → Fact) :
    evaluate check_cd18224d19e5_68 f = .opposed ↔ Opposed check_cd18224d19e5_68 f :=
  opposed_iff _ _
example : probes check_cd18224d19e5_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第十七条（节选）　地方金融组织在提供金融产品或者服务时，应当使用通俗易懂的语言、文字或者图表向金融消费者披露可能影响其决策的信息。
阶段义务
-/
def check_3654ed5b08b4_17 : Clause := .duty "地方金融组织在提供金融产品或者服务时" "" "使用通俗易懂的语言、文字或者图表向金融消费者披露可能影响其决策的信息"
theorem rule_3654ed5b08b4_17 (f : Key → Fact) :
    evaluate check_3654ed5b08b4_17 f = .opposed ↔ Opposed check_3654ed5b08b4_17 f :=
  opposed_iff _ _
example : probes check_3654ed5b08b4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第三十四条（节选）　地方金融监督管理部门收到地方金融组织的报告后，应当立即开展风险研判、评估并及时向本级人民政府和上一级地方金融监督管理部门报告。
阶段义务
-/
def check_3654ed5b08b4_34 : Clause := .duty "地方金融监督管理部门收到地方金融组织的报告后" "" "立即开展风险研判、评估并及时向本级人民政府和上一级地方金融监督管理部门报告"
theorem rule_3654ed5b08b4_34 (f : Key → Fact) :
    evaluate check_3654ed5b08b4_34 f = .opposed ↔ Opposed check_3654ed5b08b4_34 f :=
  opposed_iff _ _
example : probes check_3654ed5b08b4_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第三十四条（节选）　发生地质灾害或者严重地质灾害险情时，当地人民政府应当及时将有关信息通知受地质灾害威胁区域的防灾责任人、监测人和群众。
阶段义务
-/
def check_2d8205710ad5_34 : Clause := .duty "发生地质灾害或者严重地质灾害险情时" "当地人民政府" "及时将有关信息通知受地质灾害威胁区域的防灾责任人、监测人和群众"
theorem rule_2d8205710ad5_34 (f : Key → Fact) :
    evaluate check_2d8205710ad5_34 f = .opposed ↔ Opposed check_2d8205710ad5_34 f :=
  opposed_iff _ _
example : probes check_2d8205710ad5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第三十五条（节选）　发生地质灾害或者严重地质灾害险情时，县级人民政府应当立即启动并组织实施突发性地质灾害应急预案。
阶段义务
-/
def check_2d8205710ad5_35 : Clause := .duty "发生地质灾害或者严重地质灾害险情时" "县级人民政府" "立即启动并组织实施突发性地质灾害应急预案"
theorem rule_2d8205710ad5_35 (f : Key → Fact) :
    evaluate check_2d8205710ad5_35 f = .opposed ↔ Opposed check_2d8205710ad5_35 f :=
  opposed_iff _ _
example : probes check_2d8205710ad5_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十条（节选）　城乡规划组织编制机关报送审批城市总体规划或者镇总体规划时，应当将本级人民代表大会常务委员会组成人员或者镇人民代表大会代表的审议意见和根据审议意见的修改情况一并报送。
阶段义务
-/
def check_65f2c8c814b3_20 : Clause := .duty "城乡规划组织编制机关报送审批城市总体规划或者镇总体规划时" "" "将本级人民代表大会常务委员会组成人员或者镇人民代表大会代表的审议意见和根据审议意见的修改情况一并报送"
theorem rule_65f2c8c814b3_20 (f : Key → Fact) :
    evaluate check_65f2c8c814b3_20 f = .opposed ↔ Opposed check_65f2c8c814b3_20 f :=
  opposed_iff _ _
example : probes check_65f2c8c814b3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十六条（节选）　乡规划在报送审批前，应当经乡人民代表大会审议。
阶段义务
-/
def check_65f2c8c814b3_26 : Clause := .duty "乡规划在报送审批前" "" "经乡人民代表大会审议"
theorem rule_65f2c8c814b3_26 (f : Key → Fact) :
    evaluate check_65f2c8c814b3_26 f = .opposed ↔ Opposed check_65f2c8c814b3_26 f :=
  opposed_iff _ _
example : probes check_65f2c8c814b3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三十五条（节选）　国有土地使用权转让时，不得改变原有规划条件及附图。
阶段禁止
-/
def check_65f2c8c814b3_35 : Clause := .ban "国有土地使用权转让时" "" "改变原有规划条件及附图"
theorem rule_65f2c8c814b3_35 (f : Key → Fact) :
    evaluate check_65f2c8c814b3_35 f = .opposed ↔ Opposed check_65f2c8c814b3_35 f :=
  opposed_iff _ _
example : probes check_65f2c8c814b3_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六十六条（节选）　城乡规划主管部门的工作人员监督检查时，应当出示执法证件。
阶段义务
-/
def check_65f2c8c814b3_66 : Clause := .duty "城乡规划主管部门的工作人员监督检查时" "" "出示执法证件"
theorem rule_65f2c8c814b3_66 (f : Key → Fact) :
    evaluate check_65f2c8c814b3_66 f = .opposed ↔ Opposed check_65f2c8c814b3_66 f :=
  opposed_iff _ _
example : probes check_65f2c8c814b3_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二十九条（节选）　涉及城市供热设施安全的建设工程开工前，建设单位应当向有管理权的单位查明供热管网情况。
阶段义务
-/
def check_1e8b5130c80e_29 : Clause := .duty "涉及城市供热设施安全的建设工程开工前" "建设单位" "向有管理权的单位查明供热管网情况"
theorem rule_1e8b5130c80e_29 (f : Key → Fact) :
    evaluate check_1e8b5130c80e_29 f = .opposed ↔ Opposed check_1e8b5130c80e_29 f :=
  opposed_iff _ _
example : probes check_1e8b5130c80e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第三十二条（节选）　城市人民政府制定特殊群体乘坐城市公共汽电车的优惠政策时，应当明确优惠乘车的条件、范围、优惠标准以及优惠凭证办理程序。
阶段义务
-/
def check_4f7b9d5e80c3_32 : Clause := .duty "城市人民政府制定特殊群体乘坐城市公共汽电车的优惠政策时" "" "明确优惠乘车的条件、范围、优惠标准以及优惠凭证办理程序"
theorem rule_4f7b9d5e80c3_32 (f : Key → Fact) :
    evaluate check_4f7b9d5e80c3_32 f = .opposed ↔ Opposed check_4f7b9d5e80c3_32 f :=
  opposed_iff _ _
example : probes check_4f7b9d5e80c3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第十四条（节选）　责任区划定后，市（州）、县（市）人民政府城市市容和环境卫生主管部门应当将责任区具体范围和责任要求书面告知责任人。
阶段义务
-/
def check_fc175734a1ee_14 : Clause := .duty "责任区划定后" "市（州）、县（市）人民政府城市市容和环境卫生主管部门" "将责任区具体范围和责任要求书面告知责任人"
theorem rule_fc175734a1ee_14 (f : Key → Fact) :
    evaluate check_fc175734a1ee_14 f = .opposed ↔ Opposed check_fc175734a1ee_14 f :=
  opposed_iff _ _
example : probes check_fc175734a1ee_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第十八条（节选）　主要街道两侧的建筑物、构筑物前，应当选用透景、半透景的围墙、栅栏或者绿篱、花池、草坪作为分界。
阶段义务
-/
def check_fc175734a1ee_18 : Clause := .duty "主要街道两侧的建筑物、构筑物前" "" "选用透景、半透景的围墙、栅栏或者绿篱、花池、草坪作为分界"
theorem rule_fc175734a1ee_18 (f : Key → Fact) :
    evaluate check_fc175734a1ee_18 f = .opposed ↔ Opposed check_fc175734a1ee_18 f :=
  opposed_iff _ _
example : probes check_fc175734a1ee_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十条（节选）　运输建筑垃圾时，应当随车携带城市建筑垃圾处置核准文件。
阶段义务
-/
def check_fc175734a1ee_50 : Clause := .duty "运输建筑垃圾时" "" "随车携带城市建筑垃圾处置核准文件"
theorem rule_fc175734a1ee_50 (f : Key → Fact) :
    evaluate check_fc175734a1ee_50 f = .opposed ↔ Opposed check_fc175734a1ee_50 f :=
  opposed_iff _ _
example : probes check_fc175734a1ee_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十四条（节选）　举办大型户外活动时，举办单位应当设置足够的临时公共厕所。
阶段义务
-/
def check_fc175734a1ee_54 : Clause := .duty "举办大型户外活动时" "举办单位" "设置足够的临时公共厕所"
theorem rule_fc175734a1ee_54 (f : Key → Fact) :
    evaluate check_fc175734a1ee_54 f = .opposed ↔ Opposed check_fc175734a1ee_54 f :=
  opposed_iff _ _
example : probes check_fc175734a1ee_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十八条（节选）　当事人办理房屋转让变更登记后，应当依法办理土地使用权变更登记手续。
阶段义务
-/
def check_3c433f1e91c9_28 : Clause := .duty "当事人办理房屋转让变更登记后" "" "依法办理土地使用权变更登记手续"
theorem rule_3c433f1e91c9_28 (f : Key → Fact) :
    evaluate check_3c433f1e91c9_28 f = .opposed ↔ Opposed check_3c433f1e91c9_28 f :=
  opposed_iff _ _
example : probes check_3c433f1e91c9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第四十三条（节选）　已经处理过的个人数据重新处理时，应当重新取得本人同意。
阶段义务
-/
def check_d64efb7df639_43 : Clause := .duty "已经处理过的个人数据重新处理时" "" "重新取得本人同意"
theorem rule_d64efb7df639_43 (f : Key → Fact) :
    evaluate check_d64efb7df639_43 f = .opposed ↔ Opposed check_d64efb7df639_43 f :=
  opposed_iff _ _
example : probes check_d64efb7df639_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第八条（节选）　省人民政府有关部门制定产业结构调整指导目录时，应当将严重污染大气的工艺、设备、产品列入淘汰类目录。
阶段义务
-/
def check_0ca52f429a69_8 : Clause := .duty "省人民政府有关部门制定产业结构调整指导目录时" "" "将严重污染大气的工艺、设备、产品列入淘汰类目录"
theorem rule_0ca52f429a69_8 (f : Key → Fact) :
    evaluate check_0ca52f429a69_8 f = .opposed ↔ Opposed check_0ca52f429a69_8 f :=
  opposed_iff _ _
example : probes check_0ca52f429a69_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十九条（节选）　常务委员会举行会议前，人民政府审计机关应当向财政经济委员会或者财政经济工作机构通报本级预算执行情况和其他财政收支的审计情况。
阶段义务
-/
def check_8c311be551e7_29 : Clause := .duty "常务委员会举行会议前" "人民政府审计机关" "向财政经济委员会或者财政经济工作机构通报本级预算执行情况和其他财政收支的审计情况"
theorem rule_8c311be551e7_29 (f : Key → Fact) :
    evaluate check_8c311be551e7_29 f = .opposed ↔ Opposed check_8c311be551e7_29 f :=
  opposed_iff _ _
example : probes check_8c311be551e7_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四十四条（节选）　每年一月底前，各报送机关应当将上一年度制定的规范性文件目录报送常务委员会有关工作机构。
阶段义务
-/
def check_8c311be551e7_44 : Clause := .duty "每年一月底前" "各报送机关" "将上一年度制定的规范性文件目录报送常务委员会有关工作机构"
theorem rule_8c311be551e7_44 (f : Key → Fact) :
    evaluate check_8c311be551e7_44 f = .opposed ↔ Opposed check_8c311be551e7_44 f :=
  opposed_iff _ _
example : probes check_8c311be551e7_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十八条（节选）　发生因工伤亡事故和其他严重危害职工健康问题时，用人单位应当依法报告有关部门并及时向同级工会通报。
阶段义务
-/
def check_bef7a32f49c4_18 : Clause := .duty "发生因工伤亡事故和其他严重危害职工健康问题时" "用人单位" "依法报告有关部门并及时向同级工会通报"
theorem rule_bef7a32f49c4_18 (f : Key → Fact) :
    evaluate check_bef7a32f49c4_18 f = .opposed ↔ Opposed check_bef7a32f49c4_18 f :=
  opposed_iff _ _
example : probes check_bef7a32f49c4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十八条（节选）　归侨、侨眷在继承或者接受境外亲友的遗产、遗赠或者赠与以及处分境外财产时，有关部门应当及时办理有关手续。
阶段义务
-/
def check_76896c41a232_18 : Clause := .duty "归侨、侨眷在继承或者接受境外亲友的遗产、遗赠或者赠与以及处分境外财产时" "有关部门" "及时办理有关手续"
theorem rule_76896c41a232_18 (f : Key → Fact) :
    evaluate check_76896c41a232_18 f = .opposed ↔ Opposed check_76896c41a232_18 f :=
  opposed_iff _ _
example : probes check_76896c41a232_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第十六条（节选）　县级以上人民政府投资的重点建设项目、科学技术研究、技术改造以及其他技术项目在竣工验收或者进行成果鉴定前，应当通过同级档案主管部门对项目档案进行的验收。
阶段义务
-/
def check_beb67fa0e75a_16 : Clause := .duty "县级以上人民政府投资的重点建设项目、科学技术研究、技术改造以及其他技术项目在竣工验收或者进行成果鉴定前" "" "通过同级档案主管部门对项目档案进行的验收"
theorem rule_beb67fa0e75a_16 (f : Key → Fact) :
    evaluate check_beb67fa0e75a_16 f = .opposed ↔ Opposed check_beb67fa0e75a_16 f :=
  opposed_iff _ _
example : probes check_beb67fa0e75a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第十七条（节选）　省、辖有自治县的市人民政府在制定和修改土地利用总体规划时，应当对分配给民族自治地方的建设用地指标给予照顾。
阶段义务
-/
def check_a412bed22c86_17 : Clause := .duty "省、辖有自治县的市人民政府在制定和修改土地利用总体规划时" "" "对分配给民族自治地方的建设用地指标给予照顾"
theorem rule_a412bed22c86_17 (f : Key → Fact) :
    evaluate check_a412bed22c86_17 f = .opposed ↔ Opposed check_a412bed22c86_17 f :=
  opposed_iff _ _
example : probes check_a412bed22c86_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第七条（节选）　建设单位向设计审查部门报送矿山建设工程设计文件时，应当同时报送同级劳动行政部门以及国家规定的其他部门和组织。
阶段义务
-/
def check_6661b50fcd3a_7 : Clause := .duty "建设单位向设计审查部门报送矿山建设工程设计文件时" "" "同时报送同级劳动行政部门以及国家规定的其他部门和组织"
theorem rule_6661b50fcd3a_7 (f : Key → Fact) :
    evaluate check_6661b50fcd3a_7 f = .opposed ↔ Opposed check_6661b50fcd3a_7 f :=
  opposed_iff _ _
example : probes check_6661b50fcd3a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第三十五条（节选）　劳动行政部门接到一次死亡三人以上或重伤十人以上的事故报告后，必须立即报告当地人民政府和上级主管部门。
阶段义务
-/
def check_6661b50fcd3a_35 : Clause := .duty "劳动行政部门接到一次死亡三人以上或重伤十人以上的事故报告后" "" "立即报告当地人民政府和上级主管部门"
theorem rule_6661b50fcd3a_35 (f : Key → Fact) :
    evaluate check_6661b50fcd3a_35 f = .opposed ↔ Opposed check_6661b50fcd3a_35 f :=
  opposed_iff _ _
example : probes check_6661b50fcd3a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十条（节选）　机动车借道通行时，应当让所借车道内行驶的车辆、行人先行。
阶段义务
-/
def check_cf489207f45e_50 : Clause := .duty "机动车借道通行时" "" "让所借车道内行驶的车辆、行人先行"
theorem rule_cf489207f45e_50 (f : Key → Fact) :
    evaluate check_cf489207f45e_50 f = .opposed ↔ Opposed check_cf489207f45e_50 f :=
  opposed_iff _ _
example : probes check_cf489207f45e_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第二十六条（节选）　用人单位与高校毕业生签定就业协议时，不得收取任何形式的抵押金。
阶段禁止
-/
def check_e90f7417c287_26 : Clause := .ban "用人单位与高校毕业生签定就业协议时" "" "收取任何形式的抵押金"
theorem rule_e90f7417c287_26 (f : Key → Fact) :
    evaluate check_e90f7417c287_26 f = .opposed ↔ Opposed check_e90f7417c287_26 f :=
  opposed_iff _ _
example : probes check_e90f7417c287_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十八条（节选）　房屋市政工程开工前，建设单位应当按照规定办理质量、安全监督手续和施工许可证。
阶段义务
-/
def check_251b2e9bf458_18 : Clause := .duty "房屋市政工程开工前" "建设单位" "按照规定办理质量、安全监督手续和施工许可证"
theorem rule_251b2e9bf458_18 (f : Key → Fact) :
    evaluate check_251b2e9bf458_18 f = .opposed ↔ Opposed check_251b2e9bf458_18 f :=
  opposed_iff _ _
example : probes check_251b2e9bf458_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十八条（节选）　未经原勘察设计单位同意，任何单位和个人不得使用。
批准或同意等前提
-/
def check_35b941641280_28 : Clause := .ban "未经原勘察设计单位同意" "任何单位和个人" "使用"
theorem rule_35b941641280_28 (f : Key → Fact) :
    evaluate check_35b941641280_28 f = .opposed ↔ Opposed check_35b941641280_28 f :=
  opposed_iff _ _
example : probes check_35b941641280_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二十二条（节选）　志愿者和志愿服务组织在参加应急救援志愿服务时，应当接受当地人民政府及其指定的志愿服务组织的统一指挥和管理。
阶段义务
-/
def check_00447b73b3b8_22 : Clause := .duty "志愿者和志愿服务组织在参加应急救援志愿服务时" "" "接受当地人民政府及其指定的志愿服务组织的统一指挥和管理"
theorem rule_00447b73b3b8_22 (f : Key → Fact) :
    evaluate check_00447b73b3b8_22 f = .opposed ↔ Opposed check_00447b73b3b8_22 f :=
  opposed_iff _ _
example : probes check_00447b73b3b8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第三十九条（节选）　慈善组织安排志愿者参与可能发生人身危险的慈善服务前，应当为志愿者购买相应的人身意外伤害保险。
阶段义务
-/
def check_5fa4f7e55716_39 : Clause := .duty "慈善组织安排志愿者参与可能发生人身危险的慈善服务前" "" "为志愿者购买相应的人身意外伤害保险"
theorem rule_5fa4f7e55716_39 (f : Key → Fact) :
    evaluate check_5fa4f7e55716_39 f = .opposed ↔ Opposed check_5fa4f7e55716_39 f :=
  opposed_iff _ _
example : probes check_5fa4f7e55716_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第二十一条（节选）　经认定登记的技术合同发生变更或者终止时，当事人应当向原技术合同登记机构申请办理变更登记或者注销登记手续。
阶段义务
-/
def check_aa89eb196cb2_21 : Clause := .duty "经认定登记的技术合同发生变更或者终止时" "当事人" "向原技术合同登记机构申请办理变更登记或者注销登记手续"
theorem rule_aa89eb196cb2_21 (f : Key → Fact) :
    evaluate check_aa89eb196cb2_21 f = .opposed ↔ Opposed check_aa89eb196cb2_21 f :=
  opposed_iff _ _
example : probes check_aa89eb196cb2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第二十三条（节选）　国有文物收藏单位的法定代表人离任前，应当通过其主管部门或者文物行政部门的文物移交核查。
阶段义务
-/
def check_79b0a8d5c013_23 : Clause := .duty "国有文物收藏单位的法定代表人离任前" "" "通过其主管部门或者文物行政部门的文物移交核查"
theorem rule_79b0a8d5c013_23 (f : Key → Fact) :
    evaluate check_79b0a8d5c013_23 f = .opposed ↔ Opposed check_79b0a8d5c013_23 f :=
  opposed_iff _ _
example : probes check_79b0a8d5c013_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十二条（节选）　紧急情况解除后，应当立即停止使用并撤销该临时电台（站）。
阶段义务
-/
def check_f7d5f7ad694b_32 : Clause := .duty "紧急情况解除后" "" "立即停止使用并撤销该临时电台（站）"
theorem rule_f7d5f7ad694b_32 (f : Key → Fact) :
    evaluate check_f7d5f7ad694b_32 f = .opposed ↔ Opposed check_f7d5f7ad694b_32 f :=
  opposed_iff _ _
example : probes check_f7d5f7ad694b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第十三条（节选）　未成年人的父母或者其他监护人接到被委托人、居民委员会、村民委员会、学校、幼儿园等关于未成年人心理、行为异常的通知后，应当及时采取干预措施。
阶段义务
-/
def check_b606c4ec4455_13 : Clause := .duty "未成年人的父母或者其他监护人接到被委托人、居民委员会、村民委员会、学校、幼儿园等关于未成年人心理、行为异常的通知后" "" "及时采取干预措施"
theorem rule_b606c4ec4455_13 (f : Key → Fact) :
    evaluate check_b606c4ec4455_13 f = .opposed ↔ Opposed check_b606c4ec4455_13 f :=
  opposed_iff _ _
example : probes check_b606c4ec4455_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十八条（节选）　各级人民政府在制定本地区水土保持规划时，应当优先安排对保护区水土流失的防护和治理。
阶段义务
-/
def check_bed2be018281_28 : Clause := .duty "各级人民政府在制定本地区水土保持规划时" "" "优先安排对保护区水土流失的防护和治理"
theorem rule_bed2be018281_28 (f : Key → Fact) :
    evaluate check_bed2be018281_28 f = .opposed ↔ Opposed check_bed2be018281_28 f :=
  opposed_iff _ _
example : probes check_bed2be018281_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十九条（节选）　审查建设项目时，应当有保护局参加。
阶段义务
-/
def check_bed2be018281_29 : Clause := .duty "审查建设项目时" "" "有保护局参加"
theorem rule_bed2be018281_29 (f : Key → Fact) :
    evaluate check_bed2be018281_29 f = .opposed ↔ Opposed check_bed2be018281_29 f :=
  opposed_iff _ _
example : probes check_bed2be018281_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第十五条（节选）　有关单位、林业生产经营者发现林业有害生物危害时，应当按照有关规定及时报告所在地人民政府林业主管部门。
阶段义务
-/
def check_49e360636412_15 : Clause := .duty "有关单位、林业生产经营者发现林业有害生物危害时" "" "按照有关规定及时报告所在地人民政府林业主管部门"
theorem rule_49e360636412_15 (f : Key → Fact) :
    evaluate check_49e360636412_15 f = .opposed ↔ Opposed check_49e360636412_15 f :=
  opposed_iff _ _
example : probes check_49e360636412_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第十八条（节选）　应施检疫的林业植物及其产品的生产经营者在生产期间或者调运前，应当向所在地森防检疫机构申请产地检疫。
阶段义务
-/
def check_49e360636412_18 : Clause := .duty "应施检疫的林业植物及其产品的生产经营者在生产期间或者调运前" "" "向所在地森防检疫机构申请产地检疫"
theorem rule_49e360636412_18 (f : Key → Fact) :
    evaluate check_49e360636412_18 f = .opposed ↔ Opposed check_49e360636412_18 f :=
  opposed_iff _ _
example : probes check_49e360636412_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第十九条（节选）　应施检疫的林业植物及其产品运出发生疫情的县级行政区域之前，应当办理《植物检疫证书》。
阶段义务
-/
def check_49e360636412_19 : Clause := .duty "应施检疫的林业植物及其产品运出发生疫情的县级行政区域之前" "" "办理《植物检疫证书》"
theorem rule_49e360636412_19 (f : Key → Fact) :
    evaluate check_49e360636412_19 f = .opposed ↔ Opposed check_49e360636412_19 f :=
  opposed_iff _ _
example : probes check_49e360636412_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第十七条（节选）　在农业综合开发、耕地占补平衡、土地整理过程中，不得挤占林地。
阶段禁止
-/
def check_ab302f4a14e9_17 : Clause := .ban "在农业综合开发、耕地占补平衡、土地整理过程中" "" "挤占林地"
theorem rule_ab302f4a14e9_17 (f : Key → Fact) :
    evaluate check_ab302f4a14e9_17 f = .opposed ↔ Opposed check_ab302f4a14e9_17 f :=
  opposed_iff _ _
example : probes check_ab302f4a14e9_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第二十二条（节选）　未经批准，任何单位和个人不得在林地上进行采石、采砂、取土、挖塘、建窑等非法占用林地的活动。
批准或同意等前提
-/
def check_ab302f4a14e9_22 : Clause := .ban "未经批准" "任何单位和个人" "在林地上进行采石、采砂、取土、挖塘、建窑等非法占用林地的活动"
theorem rule_ab302f4a14e9_22 (f : Key → Fact) :
    evaluate check_ab302f4a14e9_22 f = .opposed ↔ Opposed check_ab302f4a14e9_22 f :=
  opposed_iff _ _
example : probes check_ab302f4a14e9_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十八条（节选）　铁路、交通、邮政、民航等部门承运或收寄上述森林植物和林产品时，必须缴验《植物检疫证书》（正本）。
阶段义务
-/
def check_686679d1da66_28 : Clause := .duty "铁路、交通、邮政、民航等部门承运或收寄上述森林植物和林产品时" "" "缴验《植物检疫证书》（正本）"
theorem rule_686679d1da66_28 (f : Key → Fact) :
    evaluate check_686679d1da66_28 f = .opposed ↔ Opposed check_686679d1da66_28 f :=
  opposed_iff _ _
example : probes check_686679d1da66_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第六条（节选）　医务人员在进行婚前医学检查时，应当保护接受检查人员的个人隐私。
阶段义务
-/
def check_ef929c25537b_6 : Clause := .duty "医务人员在进行婚前医学检查时" "" "保护接受检查人员的个人隐私"
theorem rule_ef929c25537b_6 (f : Key → Fact) :
    evaluate check_ef929c25537b_6 f = .opposed ↔ Opposed check_ef929c25537b_6 f :=
  opposed_iff _ _
example : probes check_ef929c25537b_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十九条（节选）　建设单位在实施建筑工程保温体系隐蔽工程前，应当组织设计、施工、监理等单位按照民用建筑节能工程施工质量验收规范分部验收。
阶段义务
-/
def check_c31abd5f85ef_19 : Clause := .duty "建设单位在实施建筑工程保温体系隐蔽工程前" "" "组织设计、施工、监理等单位按照民用建筑节能工程施工质量验收规范分部验收"
theorem rule_c31abd5f85ef_19 (f : Key → Fact) :
    evaluate check_c31abd5f85ef_19 f = .opposed ↔ Opposed check_c31abd5f85ef_19 f :=
  opposed_iff _ _
example : probes check_c31abd5f85ef_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第四十七条（节选）　机场管理机构在作出行政处罚决定前，应当告知当事人作出行政处罚决定的事实、理由、依据以及当事人依法享有的权利。
阶段义务
-/
def check_91b31d7a41ce_47 : Clause := .duty "机场管理机构在作出行政处罚决定前" "" "告知当事人作出行政处罚决定的事实、理由、依据以及当事人依法享有的权利"
theorem rule_91b31d7a41ce_47 (f : Key → Fact) :
    evaluate check_91b31d7a41ce_47 f = .opposed ↔ Opposed check_91b31d7a41ce_47 f :=
  opposed_iff _ _
example : probes check_91b31d7a41ce_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十四条（节选）　各类媒体编发天气评述或者气候评价等与气象信息相关的新闻报道时，应当客观、真实。
阶段义务
-/
def check_948b9a0cbd3d_14 : Clause := .duty "各类媒体编发天气评述或者气候评价等与气象信息相关的新闻报道时" "" "客观、真实"
theorem rule_948b9a0cbd3d_14 (f : Key → Fact) :
    evaluate check_948b9a0cbd3d_14 f = .opposed ↔ Opposed check_948b9a0cbd3d_14 f :=
  opposed_iff _ _
example : probes check_948b9a0cbd3d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第五十条（节选）　水行政监督检查人员依法履行监督检查职责时，应当出示执法证件。
阶段义务
-/
def check_090c60e210c8_50 : Clause := .duty "水行政监督检查人员依法履行监督检查职责时" "" "出示执法证件"
theorem rule_090c60e210c8_50 (f : Key → Fact) :
    evaluate check_090c60e210c8_50 f = .opposed ↔ Opposed check_090c60e210c8_50 f :=
  opposed_iff _ _
example : probes check_090c60e210c8_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第十五条（节选）　水文机构为编制水文情报预报方案需要使用其他部门和单位设立的水文信息采集测站的资料时，有关部门和单位应当及时准确、无偿提供。
阶段义务
-/
def check_fdf66984b7a3_15 : Clause := .duty "水文机构为编制水文情报预报方案需要使用其他部门和单位设立的水文信息采集测站的资料时" "有关部门和单位" "及时准确、无偿提供"
theorem rule_fdf66984b7a3_15 (f : Key → Fact) :
    evaluate check_fdf66984b7a3_15 f = .opposed ↔ Opposed check_fdf66984b7a3_15 f :=
  opposed_iff _ _
example : probes check_fdf66984b7a3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第六条（节选）　水网建设规划需要调整时，应当按照规划编制程序经原批准机关批准。
阶段义务
-/
def check_c24229e3dc52_6 : Clause := .duty "水网建设规划需要调整时" "" "按照规划编制程序经原批准机关批准"
theorem rule_c24229e3dc52_6 (f : Key → Fact) :
    evaluate check_c24229e3dc52_6 f = .opposed ↔ Opposed check_c24229e3dc52_6 f :=
  opposed_iff _ _
example : probes check_c24229e3dc52_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十九条（节选）　单位和个人取得水能资源开发利用权后，应当按照有关基本建设程序办理水能资源开发利用建设项目审批手续。
阶段义务
-/
def check_a85a2dc4d327_19 : Clause := .duty "单位和个人取得水能资源开发利用权后" "" "按照有关基本建设程序办理水能资源开发利用建设项目审批手续"
theorem rule_a85a2dc4d327_19 (f : Key → Fact) :
    evaluate check_a85a2dc4d327_19 f = .opposed ↔ Opposed check_a85a2dc4d327_19 f :=
  opposed_iff _ _
example : probes check_a85a2dc4d327_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第三十五条（节选）　车辆上下渡船时，司机以外的人员必须离开车辆。
阶段义务
-/
def check_b768892dad70_35 : Clause := .duty "车辆上下渡船时" "司机以外的人员" "离开车辆"
theorem rule_b768892dad70_35 (f : Key → Fact) :
    evaluate check_b768892dad70_35 f = .opposed ↔ Opposed check_b768892dad70_35 f :=
  opposed_iff _ _
example : probes check_b768892dad70_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第十八条（节选）　更新或者间伐时，林业和草原主管部门应当及时核发林木采伐许可证。
阶段义务
-/
def check_01dab53e3469_18 : Clause := .duty "更新或者间伐时" "林业和草原主管部门" "及时核发林木采伐许可证"
theorem rule_01dab53e3469_18 (f : Key → Fact) :
    evaluate check_01dab53e3469_18 f = .opposed ↔ Opposed check_01dab53e3469_18 f :=
  opposed_iff _ _
example : probes check_01dab53e3469_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第四十条（节选）　河道采砂许可证发放后，县级以上人民政府水行政主管部门应当予以公开。
阶段义务
-/
def check_01dab53e3469_40 : Clause := .duty "河道采砂许可证发放后" "县级以上人民政府水行政主管部门" "予以公开"
theorem rule_01dab53e3469_40 (f : Key → Fact) :
    evaluate check_01dab53e3469_40 f = .opposed ↔ Opposed check_01dab53e3469_40 f :=
  opposed_iff _ _
example : probes check_01dab53e3469_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第八条（节选）　公安、工商行政管理、劳动和社会保障、卫生等部门在为育龄流动人口办理暂住证、营业执照、外来人员就业证、卫生许可证时，应当核查其婚育证明。
阶段义务
-/
def check_8531d98ee642_8 : Clause := .duty "公安、工商行政管理、劳动和社会保障、卫生等部门在为育龄流动人口办理暂住证、营业执照、外来人员就业证、卫生许可证时" "" "核查其婚育证明"
theorem rule_8531d98ee642_8 (f : Key → Fact) :
    evaluate check_8531d98ee642_8 f = .opposed ↔ Opposed check_8531d98ee642_8 f :=
  opposed_iff _ _
example : probes check_8531d98ee642_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第二十四条（节选）　测绘人员进行测绘地理信息活动时，应当持有县级以上人民政府测绘地理信息主管部门颁发的测绘作业证件。
阶段义务
-/
def check_6d08c8f9923f_24 : Clause := .duty "测绘人员进行测绘地理信息活动时" "" "持有县级以上人民政府测绘地理信息主管部门颁发的测绘作业证件"
theorem rule_6d08c8f9923f_24 (f : Key → Fact) :
    evaluate check_6d08c8f9923f_24 f = .opposed ↔ Opposed check_6d08c8f9923f_24 f :=
  opposed_iff _ _
example : probes check_6d08c8f9923f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第四十九条（节选）　行政部门在制定、调整涉及消费者合法权益的政策、措施、标准、价格时，应当听取消费者和消费者协会的意见。
阶段义务
-/
def check_e9cd50e8c94a_49 : Clause := .duty "行政部门在制定、调整涉及消费者合法权益的政策、措施、标准、价格时" "" "听取消费者和消费者协会的意见"
theorem rule_e9cd50e8c94a_49 (f : Key → Fact) :
    evaluate check_e9cd50e8c94a_49 f = .opposed ↔ Opposed check_e9cd50e8c94a_49 f :=
  opposed_iff _ _
example : probes check_e9cd50e8c94a_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第十八条（节选）　城市总体规划、镇总体规划批准前，审批机关应当通知公安机关消防机构参加审查。
阶段义务
-/
def check_25a3e998ed82_18 : Clause := .duty "城市总体规划、镇总体规划批准前" "审批机关" "通知公安机关消防机构参加审查"
theorem rule_25a3e998ed82_18 (f : Key → Fact) :
    evaluate check_25a3e998ed82_18 f = .opposed ↔ Opposed check_25a3e998ed82_18 f :=
  opposed_iff _ _
example : probes check_25a3e998ed82_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第四十一条（节选）　渔政检查人员在执行公务时，应当统一着装、佩戴标志、出示执法证件。
阶段义务
-/
def check_cd30c5ab4628_41 : Clause := .duty "渔政检查人员在执行公务时" "" "统一着装、佩戴标志、出示执法证件"
theorem rule_cd30c5ab4628_41 (f : Key → Fact) :
    evaluate check_cd30c5ab4628_41 f = .opposed ↔ Opposed check_cd30c5ab4628_41 f :=
  opposed_iff _ _
example : probes check_cd30c5ab4628_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八十五条（节选）　物业管理区域处于失管状态时，物业所在地的街道办事处、乡镇人民政府应当进行应急管理。
阶段义务
-/
def check_98bb4f2a7df6_85 : Clause := .duty "物业管理区域处于失管状态时" "物业所在地的街道办事处、乡镇人民政府" "进行应急管理"
theorem rule_98bb4f2a7df6_85 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_85 f = .opposed ↔ Opposed check_98bb4f2a7df6_85 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_85 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第三十三条（节选）　医疗单位发现因饮用水污染出现的介水传染病或者化学中毒病例时，应当及时向当地县级以上人民政府卫生计生主管部门报告。
阶段义务
-/
def check_b95ea75c776f_33 : Clause := .duty "医疗单位发现因饮用水污染出现的介水传染病或者化学中毒病例时" "" "及时向当地县级以上人民政府卫生计生主管部门报告"
theorem rule_b95ea75c776f_33 (f : Key → Fact) :
    evaluate check_b95ea75c776f_33 f = .opposed ↔ Opposed check_b95ea75c776f_33 f :=
  opposed_iff _ _
example : probes check_b95ea75c776f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第三十四条（节选）　卫生计生主管部门会同住房和城乡建设部门责令集中式供水单位停止供水前，应当报同级人民政府批准。
阶段义务
-/
def check_b95ea75c776f_34 : Clause := .duty "卫生计生主管部门会同住房和城乡建设部门责令集中式供水单位停止供水前" "" "报同级人民政府批准"
theorem rule_b95ea75c776f_34 (f : Key → Fact) :
    evaluate check_b95ea75c776f_34 f = .opposed ↔ Opposed check_b95ea75c776f_34 f :=
  opposed_iff _ _
example : probes check_b95ea75c776f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第十四条（节选）　矿产资源储量评审机构在完成评审后，应当及时将评审意见书和相关材料报省地质矿产主管部门备案。
阶段义务
-/
def check_958672ca2485_14 : Clause := .duty "矿产资源储量评审机构在完成评审后" "" "及时将评审意见书和相关材料报省地质矿产主管部门备案"
theorem rule_958672ca2485_14 (f : Key → Fact) :
    evaluate check_958672ca2485_14 f = .opposed ↔ Opposed check_958672ca2485_14 f :=
  opposed_iff _ _
example : probes check_958672ca2485_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第十七条（节选）　县级以上人民政府及其有关部门在组织编制国土空间规划和本级环境保护、乡村振兴、文化和旅游发展、文物保护、历史文化名城名镇名村等专项规划时，应当体现红色资源保护传承的要求。
阶段义务
-/
def check_72d025b3457e_17 : Clause := .duty "县级以上人民政府及其有关部门在组织编制国土空间规划和本级环境保护、乡村振兴、文化和旅游发展、文物保护、历史文化名城名镇名村等专项规划时" "" "体现红色资源保护传承的要求"
theorem rule_72d025b3457e_17 (f : Key → Fact) :
    evaluate check_72d025b3457e_17 f = .opposed ↔ Opposed check_72d025b3457e_17 f :=
  opposed_iff _ _
example : probes check_72d025b3457e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十四条（节选）　统计执法监督检查人员调离检查岗位时，应当交回统计执法证。
阶段义务
-/
def check_b0296096f321_34 : Clause := .duty "统计执法监督检查人员调离检查岗位时" "" "交回统计执法证"
theorem rule_b0296096f321_34 (f : Key → Fact) :
    evaluate check_b0296096f321_34 f = .opposed ↔ Opposed check_b0296096f321_34 f :=
  opposed_iff _ _
example : probes check_b0296096f321_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第二十四条（节选）　对建筑进行装饰装修时，不得损坏与建筑的绿色性能相关的设施设备。
阶段禁止
-/
def check_f4c0d6af6ef0_24 : Clause := .ban "对建筑进行装饰装修时" "" "损坏与建筑的绿色性能相关的设施设备"
theorem rule_f4c0d6af6ef0_24 (f : Key → Fact) :
    evaluate check_f4c0d6af6ef0_24 f = .opposed ↔ Opposed check_f4c0d6af6ef0_24 f :=
  opposed_iff _ _
example : probes check_f4c0d6af6ef0_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第八条（节选）　执法机关上缴没收物品时，应当与财政部门共同对物品进行查验和登记造册。
阶段义务
-/
def check_f01f6b2c7517_8 : Clause := .duty "执法机关上缴没收物品时" "" "与财政部门共同对物品进行查验和登记造册"
theorem rule_f01f6b2c7517_8 (f : Key → Fact) :
    evaluate check_f01f6b2c7517_8 f = .opposed ↔ Opposed check_f01f6b2c7517_8 f :=
  opposed_iff _ _
example : probes check_f01f6b2c7517_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第十七条（节选）　执法机关以及罚没款代收机构在收缴罚没和扣押财物、变价处理没收物品和代收罚没款时，必须向当事人出具罚没、扣押财物收据。
阶段义务
-/
def check_f01f6b2c7517_17 : Clause := .duty "执法机关以及罚没款代收机构在收缴罚没和扣押财物、变价处理没收物品和代收罚没款时" "" "向当事人出具罚没、扣押财物收据"
theorem rule_f01f6b2c7517_17 (f : Key → Fact) :
    evaluate check_f01f6b2c7517_17 f = .opposed ↔ Opposed check_f01f6b2c7517_17 f :=
  opposed_iff _ _
example : probes check_f01f6b2c7517_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第三十条（节选）　当产品结构或者生产、用水工艺发生变化时，应当在半年内进行复测。
阶段义务
-/
def check_79cf5b887d7a_30 : Clause := .duty "当产品结构或者生产、用水工艺发生变化时" "" "在半年内进行复测"
theorem rule_79cf5b887d7a_30 (f : Key → Fact) :
    evaluate check_79cf5b887d7a_30 f = .opposed ↔ Opposed check_79cf5b887d7a_30 f :=
  opposed_iff _ _
example : probes check_79cf5b887d7a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第十三条（节选）　各级人民政府接到预警信息后，应当及时采取相应的防控措施。
阶段义务
-/
def check_85509be71e2d_13 : Clause := .duty "各级人民政府接到预警信息后" "" "及时采取相应的防控措施"
theorem rule_85509be71e2d_13 (f : Key → Fact) :
    evaluate check_85509be71e2d_13 f = .opposed ↔ Opposed check_85509be71e2d_13 f :=
  opposed_iff _ _
example : probes check_85509be71e2d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第十九条（节选）　经营者在接受计量行政部门检查和处理期间，不得隐匿、转移、变卖、损毁被计量行政部门依法责令停止使用或者登记保存的有关物品。
阶段禁止
-/
def check_b7724ec948d2_19 : Clause := .ban "经营者在接受计量行政部门检查和处理期间" "" "隐匿、转移、变卖、损毁被计量行政部门依法责令停止使用或者登记保存的有关物品"
theorem rule_b7724ec948d2_19 (f : Key → Fact) :
    evaluate check_b7724ec948d2_19 f = .opposed ↔ Opposed check_b7724ec948d2_19 f :=
  opposed_iff _ _
example : probes check_b7724ec948d2_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第二十一条（节选）　在争议处理期间，当事人不得改变与争议有关的计量器具和其他物品的状态。
阶段禁止
-/
def check_b7724ec948d2_21 : Clause := .ban "在争议处理期间" "当事人" "改变与争议有关的计量器具和其他物品的状态"
theorem rule_b7724ec948d2_21 (f : Key → Fact) :
    evaluate check_b7724ec948d2_21 f = .opposed ↔ Opposed check_b7724ec948d2_21 f :=
  opposed_iff _ _
example : probes check_b7724ec948d2_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第十九条（节选）　边境管理有关部门的人员、车辆、船舶进入边境地区的生产作业、自然保护、旅游开发等区域执行任务时，相关部门应当予以配合。
阶段义务
-/
def check_002ece5ef011_19 : Clause := .duty "边境管理有关部门的人员、车辆、船舶进入边境地区的生产作业、自然保护、旅游开发等区域执行任务时" "相关部门" "予以配合"
theorem rule_002ece5ef011_19 (f : Key → Fact) :
    evaluate check_002ece5ef011_19 f = .opposed ↔ Opposed check_002ece5ef011_19 f :=
  opposed_iff _ _
example : probes check_002ece5ef011_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第十一条（节选）　县级以上人民政府有关部门在规划建设项目时，应当征求通信主管部门的意见。
阶段义务
-/
def check_f9868d94c22d_11 : Clause := .duty "县级以上人民政府有关部门在规划建设项目时" "" "征求通信主管部门的意见"
theorem rule_f9868d94c22d_11 (f : Key → Fact) :
    evaluate check_f9868d94c22d_11 f = .opposed ↔ Opposed check_f9868d94c22d_11 f :=
  opposed_iff _ _
example : probes check_f9868d94c22d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第十八条（节选）　县级以上人民政府规划建设城市地下综合管廊工程时，应当为通信线路进入管廊提供条件。
阶段义务
-/
def check_f9868d94c22d_18 : Clause := .duty "县级以上人民政府规划建设城市地下综合管廊工程时" "" "为通信线路进入管廊提供条件"
theorem rule_f9868d94c22d_18 (f : Key → Fact) :
    evaluate check_f9868d94c22d_18 f = .opposed ↔ Opposed check_f9868d94c22d_18 f :=
  opposed_iff _ _
example : probes check_f9868d94c22d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第三十条（节选）　设置架空或者地下石油、供气、供水、供电等管线需要与通信管线交叉穿越、平行建设时，应当符合国家规定的间隔距离。
阶段义务
-/
def check_f9868d94c22d_30 : Clause := .duty "设置架空或者地下石油、供气、供水、供电等管线需要与通信管线交叉穿越、平行建设时" "" "符合国家规定的间隔距离"
theorem rule_f9868d94c22d_30 (f : Key → Fact) :
    evaluate check_f9868d94c22d_30 f = .opposed ↔ Opposed check_f9868d94c22d_30 f :=
  opposed_iff _ _
example : probes check_f9868d94c22d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第三十五条（节选）　从事废旧物资收购经营的单位和个人在收购废旧通信电缆等通信设施时，应当遵守国家有关废旧金属收购、再生资源回收的规定。
阶段义务
-/
def check_f9868d94c22d_35 : Clause := .duty "从事废旧物资收购经营的单位和个人在收购废旧通信电缆等通信设施时" "" "遵守国家有关废旧金属收购、再生资源回收的规定"
theorem rule_f9868d94c22d_35 (f : Key → Fact) :
    evaluate check_f9868d94c22d_35 f = .opposed ↔ Opposed check_f9868d94c22d_35 f :=
  opposed_iff _ _
example : probes check_f9868d94c22d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十六条（节选）　交通运输主管部门接到报告后，应当在国家规定时间内报告上级交通运输主管部门。
阶段义务
-/
def check_116a26f32e0c_26 : Clause := .duty "交通运输主管部门接到报告后" "" "在国家规定时间内报告上级交通运输主管部门"
theorem rule_116a26f32e0c_26 (f : Key → Fact) :
    evaluate check_116a26f32e0c_26 f = .opposed ↔ Opposed check_116a26f32e0c_26 f :=
  opposed_iff _ _
example : probes check_116a26f32e0c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第十六条（节选）　铁路与道路立体交叉设施及其附属安全设施竣工验收合格后，应当按照国家有关规定移交有关单位管理、维护。
阶段义务
-/
def check_72b5d14dd88c_16 : Clause := .duty "铁路与道路立体交叉设施及其附属安全设施竣工验收合格后" "" "按照国家有关规定移交有关单位管理、维护"
theorem rule_72b5d14dd88c_16 (f : Key → Fact) :
    evaluate check_72b5d14dd88c_16 f = .opposed ↔ Opposed check_72b5d14dd88c_16 f :=
  opposed_iff _ _
example : probes check_72b5d14dd88c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第四十六条（节选）　特别重大灾害发生后，省人民政府应当配合国务院有关部门共同编制灾后恢复重建规划。
阶段义务
-/
def check_2d817a16367d_46 : Clause := .duty "特别重大灾害发生后" "省人民政府" "配合国务院有关部门共同编制灾后恢复重建规划"
theorem rule_2d817a16367d_46 (f : Key → Fact) :
    evaluate check_2d817a16367d_46 f = .opposed ↔ Opposed check_2d817a16367d_46 f :=
  opposed_iff _ _
example : probes check_2d817a16367d_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十一条（节选）　护林员执行任务时，应当持有省人民政府统一颁发的《吉林省护林员证》。
阶段义务
-/
def check_97747815740f_21 : Clause := .duty "护林员执行任务时" "" "持有省人民政府统一颁发的《吉林省护林员证》"
theorem rule_97747815740f_21 (f : Key → Fact) :
    evaluate check_97747815740f_21 f = .opposed ↔ Opposed check_97747815740f_21 f :=
  opposed_iff _ _
example : probes check_97747815740f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第十四条（节选）　县级以上人民代表大会审查和批准本级预算时，应当保障必要的时间对预算报告和预算草案进行审议和审查。
阶段义务
-/
def check_18f635aab24a_14 : Clause := .duty "县级以上人民代表大会审查和批准本级预算时" "" "保障必要的时间对预算报告和预算草案进行审议和审查"
theorem rule_18f635aab24a_14 (f : Key → Fact) :
    evaluate check_18f635aab24a_14 f = .opposed ↔ Opposed check_18f635aab24a_14 f :=
  opposed_iff _ _
example : probes check_18f635aab24a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十七条（节选）　对国家工作人员进行培训时，应当将预防职务犯罪教育列入培训内容。
阶段义务
-/
def check_8459f33416d3_17 : Clause := .duty "对国家工作人员进行培训时" "" "将预防职务犯罪教育列入培训内容"
theorem rule_8459f33416d3_17 (f : Key → Fact) :
    evaluate check_8459f33416d3_17 f = .opposed ↔ Opposed check_8459f33416d3_17 f :=
  opposed_iff _ _
example : probes check_8459f33416d3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三十条（节选）　因恶劣气象条件、自然灾害、交通事故、突发事件以及其他原因致使高速公路不能正常通行时，高速公路经营管理单位应当采取有效措施及时处理并报告高速公路管理机构、公安机关交通管理部门。
阶段义务
-/
def check_b7611b55c640_30 : Clause := .duty "因恶劣气象条件、自然灾害、交通事故、突发事件以及其他原因致使高速公路不能正常通行时" "高速公路经营管理单位" "采取有效措施及时处理并报告高速公路管理机构、公安机关交通管理部门"
theorem rule_b7611b55c640_30 (f : Key → Fact) :
    evaluate check_b7611b55c640_30 f = .opposed ↔ Opposed check_b7611b55c640_30 f :=
  opposed_iff _ _
example : probes check_b7611b55c640_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第二十三条（节选）　任何单位和个人在保护区内发现需要救治的野生动物时，应当及时报告保护区管理机构。
阶段义务
-/
def check_9c86af92abd7_23 : Clause := .duty "任何单位和个人在保护区内发现需要救治的野生动物时" "" "及时报告保护区管理机构"
theorem rule_9c86af92abd7_23 (f : Key → Fact) :
    evaluate check_9c86af92abd7_23 f = .opposed ↔ Opposed check_9c86af92abd7_23 f :=
  opposed_iff _ _
example : probes check_9c86af92abd7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
