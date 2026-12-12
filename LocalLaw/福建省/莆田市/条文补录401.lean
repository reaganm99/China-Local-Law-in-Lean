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

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第二十八条（节选）　市、县（区）人民政府应当将目标完成情况予以公告，并作为对下级人民政府及其主要负责人年度考核和任期考核的内容。
并列义务
-/
def check_e06f906e2bcf_28 : Clause := .both "市、县（区）人民政府" "将目标完成情况予以公告" "作为对下级人民政府及其主要负责人年度考核和任期考核的内容"
theorem rule_e06f906e2bcf_28 (f : Key → Fact) :
    evaluate check_e06f906e2bcf_28 f = .opposed ↔ Opposed check_e06f906e2bcf_28 f :=
  opposed_iff _ _
example : probes check_e06f906e2bcf_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三十一条（节选）　库长、河长相关信息发生变更的，应当及时更新。
条件义务
-/
def check_e06f906e2bcf_31 : Clause := .duty "库长、河长相关信息发生变更的" "" "及时更新"
theorem rule_e06f906e2bcf_31 (f : Key → Fact) :
    evaluate check_e06f906e2bcf_31 f = .opposed ↔ Opposed check_e06f906e2bcf_31 f :=
  opposed_iff _ _
example : probes check_e06f906e2bcf_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三十五条（节选）　市水行政主管部门应当会同市生态环境主管部门确定和调整一级保护区的合理水位，并通知东圳水库管理机构执行。
并列义务
-/
def check_e06f906e2bcf_35 : Clause := .both "市水行政主管部门" "会同市生态环境主管部门确定和调整一级保护区的合理水位" "通知东圳水库管理机构执行"
theorem rule_e06f906e2bcf_35 (f : Key → Fact) :
    evaluate check_e06f906e2bcf_35 f = .opposed ↔ Opposed check_e06f906e2bcf_35 f :=
  opposed_iff _ _
example : probes check_e06f906e2bcf_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第四条（节选）　市、县（区）人民政府应当将本行政区域内中小学校、幼儿园的规划、建设纳入国民经济和社会发展规划，并与城乡规划、土地利用总体规划相衔接。
并列义务
-/
def check_cd641ea89486_4 : Clause := .both "市、县（区）人民政府" "将本行政区域内中小学校、幼儿园的规划、建设纳入国民经济和社会发展规划" "与城乡规划、土地利用总体规划相衔接"
theorem rule_cd641ea89486_4 (f : Key → Fact) :
    evaluate check_cd641ea89486_4 f = .opposed ↔ Opposed check_cd641ea89486_4 f :=
  opposed_iff _ _
example : probes check_cd641ea89486_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十四条（节选）　未经规划条件核实和竣工验收合格的，不得移交和投入使用。
条件禁止
-/
def check_cd641ea89486_24 : Clause := .ban "未经规划条件核实和竣工验收合格的" "" "移交和投入使用"
theorem rule_cd641ea89486_24 (f : Key → Fact) :
    evaluate check_cd641ea89486_24 f = .opposed ↔ Opposed check_cd641ea89486_24 f :=
  opposed_iff _ _
example : probes check_cd641ea89486_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第十三条（节选）　设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的，应当通过论证会、听证会等方式公开听取意见。
条件义务
-/
def check_2653133ec44d_13 : Clause := .duty "设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的" "" "通过论证会、听证会等方式公开听取意见"
theorem rule_2653133ec44d_13 (f : Key → Fact) :
    evaluate check_2653133ec44d_13 f = .opposed ↔ Opposed check_2653133ec44d_13 f :=
  opposed_iff _ _
example : probes check_2653133ec44d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_2653133ec44d_18 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_2653133ec44d_18 (f : Key → Fact) :
    evaluate check_2653133ec44d_18 f = .opposed ↔ Opposed check_2653133ec44d_18 f :=
  opposed_iff _ _
example : probes check_2653133ec44d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第三十二条（节选）　对有关专门委员会、常务委员会有关工作机构的意见没有采纳的，应当向有关专门委员会、常务委员会有关工作机构反馈。
条件义务
-/
def check_2653133ec44d_32 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的意见没有采纳的" "" "向有关专门委员会、常务委员会有关工作机构反馈"
theorem rule_2653133ec44d_32 (f : Key → Fact) :
    evaluate check_2653133ec44d_32 f = .opposed ↔ Opposed check_2653133ec44d_32 f :=
  opposed_iff _ _
example : probes check_2653133ec44d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第六十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_2653133ec44d_61 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_2653133ec44d_61 (f : Key → Fact) :
    evaluate check_2653133ec44d_61 f = .opposed ↔ Opposed check_2653133ec44d_61 f :=
  opposed_iff _ _
example : probes check_2653133ec44d_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第八条（节选）　相关主管部门接到举报或者投诉的，应当依法及时查处。
条件义务
-/
def check_13d559671429_8 : Clause := .duty "相关主管部门接到举报或者投诉的" "" "依法及时查处"
theorem rule_13d559671429_8 (f : Key → Fact) :
    evaluate check_13d559671429_8 f = .opposed ↔ Opposed check_13d559671429_8 f :=
  opposed_iff _ _
example : probes check_13d559671429_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第九条（节选）　确需修改的，应当按照法定程序审批。
条件义务
-/
def check_13d559671429_9 : Clause := .duty "确需修改的" "" "按照法定程序审批"
theorem rule_13d559671429_9 (f : Key → Fact) :
    evaluate check_13d559671429_9 f = .opposed ↔ Opposed check_13d559671429_9 f :=
  opposed_iff _ _
example : probes check_13d559671429_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十三条（节选）　城乡建设中涉及成片更新改造的，应当开展历史文化资源专项普查。
条件义务
-/
def check_13d559671429_13 : Clause := .duty "城乡建设中涉及成片更新改造的" "" "开展历史文化资源专项普查"
theorem rule_13d559671429_13 (f : Key → Fact) :
    evaluate check_13d559671429_13 f = .opposed ↔ Opposed check_13d559671429_13 f :=
  opposed_iff _ _
example : probes check_13d559671429_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十七条（节选）　市、县（区）人民政府应当在历史文化街区、名镇、名村、传统村落核心保护范围的主要出入口设置保护标志，并对历史建筑、传统风貌建筑以及其他保护对象设置保护标志。
并列义务
-/
def check_13d559671429_17 : Clause := .both "市、县（区）人民政府" "在历史文化街区、名镇、名村、传统村落核心保护范围的主要出入口设置保护标志" "对历史建筑、传统风貌建筑以及其他保护对象设置保护标志"
theorem rule_13d559671429_17 (f : Key → Fact) :
    evaluate check_13d559671429_17 f = .opposed ↔ Opposed check_13d559671429_17 f :=
  opposed_iff _ _
example : probes check_13d559671429_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十条（节选）　保护责任人不具备维护和修缮能力的，市、县（区）人民政府应当根据需要给予统筹解决。
条件义务
-/
def check_13d559671429_20 : Clause := .duty "保护责任人不具备维护和修缮能力的" "市、县（区）人民政府" "根据需要给予统筹解决"
theorem rule_13d559671429_20 (f : Key → Fact) :
    evaluate check_13d559671429_20 f = .opposed ↔ Opposed check_13d559671429_20 f :=
  opposed_iff _ _
example : probes check_13d559671429_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十二条（节选）　确因客观条件无法按照标准和规范设置的，市、县（区）住房和城乡建设主管部门应当会同消防救援机构制定与保护要求相匹配的防火安全保障方案。
条件义务
-/
def check_13d559671429_22 : Clause := .duty "确因客观条件无法按照标准和规范设置的" "市、县（区）住房和城乡建设主管部门" "会同消防救援机构制定与保护要求相匹配的防火安全保障方案"
theorem rule_13d559671429_22 (f : Key → Fact) :
    evaluate check_13d559671429_22 f = .opposed ↔ Opposed check_13d559671429_22 f :=
  opposed_iff _ _
example : probes check_13d559671429_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第十条（节选）　市、县（区）人民政府应当对城乡环境卫生工作情况进行评比考核，并将结果向社会公布。
并列义务
-/
def check_eed03bb2e2ef_10 : Clause := .both "市、县（区）人民政府" "对城乡环境卫生工作情况进行评比考核" "将结果向社会公布"
theorem rule_eed03bb2e2ef_10 (f : Key → Fact) :
    evaluate check_eed03bb2e2ef_10 f = .opposed ↔ Opposed check_eed03bb2e2ef_10 f :=
  opposed_iff _ _
example : probes check_eed03bb2e2ef_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第二十八条（节选）　原有的环境卫生设施不符合国家规定要求的，应当进行改造。
条件义务
-/
def check_eed03bb2e2ef_28 : Clause := .duty "原有的环境卫生设施不符合国家规定要求的" "" "进行改造"
theorem rule_eed03bb2e2ef_28 (f : Key → Fact) :
    evaluate check_eed03bb2e2ef_28 f = .opposed ↔ Opposed check_eed03bb2e2ef_28 f :=
  opposed_iff _ _
example : probes check_eed03bb2e2ef_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第三十四条（节选）　环境卫生作业人员因政策性原因未能缴纳工伤、养老等社会保险的，用人单位应当为其购买相应的商业保险。
条件义务
-/
def check_eed03bb2e2ef_34 : Clause := .duty "环境卫生作业人员因政策性原因未能缴纳工伤、养老等社会保险的" "用人单位" "为其购买相应的商业保险"
theorem rule_eed03bb2e2ef_34 (f : Key → Fact) :
    evaluate check_eed03bb2e2ef_34 f = .opposed ↔ Opposed check_eed03bb2e2ef_34 f :=
  opposed_iff _ _
example : probes check_eed03bb2e2ef_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第七条（节选）　城市绿地系统规划在实施中确需调整的，应当按照原审批程序重新报批。
条件义务
-/
def check_11ff289ebeb2_7 : Clause := .duty "城市绿地系统规划在实施中确需调整的" "" "按照原审批程序重新报批"
theorem rule_11ff289ebeb2_7 (f : Key → Fact) :
    evaluate check_11ff289ebeb2_7 f = .opposed ↔ Opposed check_11ff289ebeb2_7 f :=
  opposed_iff _ _
example : probes check_11ff289ebeb2_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第十三条（节选）　工程建设可能影响树木正常生长的，应当采取保护措施。
条件义务
-/
def check_11ff289ebeb2_13 : Clause := .duty "工程建设可能影响树木正常生长的" "" "采取保护措施"
theorem rule_11ff289ebeb2_13 (f : Key → Fact) :
    evaluate check_11ff289ebeb2_13 f = .opposed ↔ Opposed check_11ff289ebeb2_13 f :=
  opposed_iff _ _
example : probes check_11ff289ebeb2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第十四条（节选）　在园林绿地区域内进行地下空间开发利用的，应当符合国家和省有关规定。
条件义务
-/
def check_11ff289ebeb2_14 : Clause := .duty "在园林绿地区域内进行地下空间开发利用的" "" "符合国家和省有关规定"
theorem rule_11ff289ebeb2_14 (f : Key → Fact) :
    evaluate check_11ff289ebeb2_14 f = .opposed ↔ Opposed check_11ff289ebeb2_14 f :=
  opposed_iff _ _
example : probes check_11ff289ebeb2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第二十条（节选）　山体修复治理工程未经自然资源主管部门组织有关部门联合验收或者验收不合格的，不得办理建设项目竣工验收备案手续。
条件禁止
-/
def check_d4e72af1d765_20 : Clause := .ban "山体修复治理工程未经自然资源主管部门组织有关部门联合验收或者验收不合格的" "" "办理建设项目竣工验收备案手续"
theorem rule_d4e72af1d765_20 (f : Key → Fact) :
    evaluate check_d4e72af1d765_20 f = .opposed ↔ Opposed check_d4e72af1d765_20 f :=
  opposed_iff _ _
example : probes check_d4e72af1d765_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第二十一条（节选）　市、县（区）人民政府应当对重点保护山体所在的区域采取财政转移支付、区域协作等方式予以生态补偿，并引导社会资金用于山体保护。
并列义务
-/
def check_d4e72af1d765_21 : Clause := .both "市、县（区）人民政府" "对重点保护山体所在的区域采取财政转移支付、区域协作等方式予以生态补偿" "引导社会资金用于山体保护"
theorem rule_d4e72af1d765_21 (f : Key → Fact) :
    evaluate check_d4e72af1d765_21 f = .opposed ↔ Opposed check_d4e72af1d765_21 f :=
  opposed_iff _ _
example : probes check_d4e72af1d765_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十一条（节选）　市、县（区）人民政府及有关部门、精神文明建设工作指导机构应当组织开展道德模范、最美人物、优秀志愿者、新时代好少年等道德先进人物推选活动，并按照有关规定予以褒奖。
并列义务
-/
def check_cbbd90c03a4a_31 : Clause := .both "市、县（区）人民政府及有关部门、精神文明建设工作指导机构" "组织开展道德模范、最美人物、优秀志愿者、新时代好少年等道德先进人物推选活动" "按照有关规定予以褒奖"
theorem rule_cbbd90c03a4a_31 (f : Key → Fact) :
    evaluate check_cbbd90c03a4a_31 f = .opposed ↔ Opposed check_cbbd90c03a4a_31 f :=
  opposed_iff _ _
example : probes check_cbbd90c03a4a_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第十五条（节选）　林业主管部门应当指导林权所有者对重点生态区位内现有的速生桉逐步实施林分改造，并在改造后优先划为生态公益林。
并列义务
-/
def check_e0ba4add2a02_15 : Clause := .both "林业主管部门" "指导林权所有者对重点生态区位内现有的速生桉逐步实施林分改造" "在改造后优先划为生态公益林"
theorem rule_e0ba4add2a02_15 (f : Key → Fact) :
    evaluate check_e0ba4add2a02_15 f = .opposed ↔ Opposed check_e0ba4add2a02_15 f :=
  opposed_iff _ _
example : probes check_e0ba4add2a02_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第十八条（节选）　现有污水集中处理设施排放的污水未达到排放标准的，应当限期改造。
条件义务
-/
def check_e0ba4add2a02_18 : Clause := .duty "现有污水集中处理设施排放的污水未达到排放标准的" "" "限期改造"
theorem rule_e0ba4add2a02_18 (f : Key → Fact) :
    evaluate check_e0ba4add2a02_18 f = .opposed ↔ Opposed check_e0ba4add2a02_18 f :=
  opposed_iff _ _
example : probes check_e0ba4add2a02_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二十一条（节选）　工业集聚区污水集中处理设施未配套建设、超负荷运行或者不能稳定达标排放的，生态环境主管部门应当暂停审批该工业集聚区新增水污染物排放总量的建设项目环境影响评价文件。
条件义务
-/
def check_e0ba4add2a02_21 : Clause := .duty "工业集聚区污水集中处理设施未配套建设、超负荷运行或者不能稳定达标排放的" "生态环境主管部门" "暂停审批该工业集聚区新增水污染物排放总量的建设项目环境影响评价文件"
theorem rule_e0ba4add2a02_21 (f : Key → Fact) :
    evaluate check_e0ba4add2a02_21 f = .opposed ↔ Opposed check_e0ba4add2a02_21 f :=
  opposed_iff _ _
example : probes check_e0ba4add2a02_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第十四条（节选）　有关部门应当及时核实处理，并将处理结果反馈给投诉人、举报人。
并列义务
-/
def check_684c6c0030a3_14 : Clause := .both "有关部门" "及时核实处理" "将处理结果反馈给投诉人、举报人"
theorem rule_684c6c0030a3_14 (f : Key → Fact) :
    evaluate check_684c6c0030a3_14 f = .opposed ↔ Opposed check_684c6c0030a3_14 f :=
  opposed_iff _ _
example : probes check_684c6c0030a3_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第十二条（节选）　因抚育更新需要砍伐、移植的，应当依法办理审批手续。
条件义务
-/
def check_684a47b083b5_12 : Clause := .duty "因抚育更新需要砍伐、移植的" "" "依法办理审批手续"
theorem rule_684a47b083b5_12 (f : Key → Fact) :
    evaluate check_684a47b083b5_12 f = .opposed ↔ Opposed check_684a47b083b5_12 f :=
  opposed_iff _ _
example : probes check_684a47b083b5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第十四条（节选）　任何单位和个人发现疑似外来物种的，应当及时向湄洲岛管委会报告。
条件义务
-/
def check_684a47b083b5_14 : Clause := .duty "任何单位和个人发现疑似外来物种的" "" "及时向湄洲岛管委会报告"
theorem rule_684a47b083b5_14 (f : Key → Fact) :
    evaluate check_684a47b083b5_14 f = .opposed ↔ Opposed check_684a47b083b5_14 f :=
  opposed_iff _ _
example : probes check_684a47b083b5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
