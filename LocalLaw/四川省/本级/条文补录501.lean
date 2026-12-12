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

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十六条（节选）　代表在居住地或者工作单位发生变化时，应当及时书面报告原选区或者原选举单位、本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团。
阶段义务
-/
def check_2b47bed82cb9_26 : Clause := .duty "代表在居住地或者工作单位发生变化时" "" "及时书面报告原选区或者原选举单位、本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团"
theorem rule_2b47bed82cb9_26 (f : Key → Fact) :
    evaluate check_2b47bed82cb9_26 f = .opposed ↔ Opposed check_2b47bed82cb9_26 f :=
  opposed_iff _ _
example : probes check_2b47bed82cb9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十八条（节选）　有关单位认为代表提出的问题不宜答复代表本人时，应当向当地人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团作出说明。
阶段义务
-/
def check_2b47bed82cb9_28 : Clause := .duty "有关单位认为代表提出的问题不宜答复代表本人时" "" "向当地人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团作出说明"
theorem rule_2b47bed82cb9_28 (f : Key → Fact) :
    evaluate check_2b47bed82cb9_28 f = .opposed ↔ Opposed check_2b47bed82cb9_28 f :=
  opposed_iff _ _
example : probes check_2b47bed82cb9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第五十条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_2b47bed82cb9_50 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_2b47bed82cb9_50 (f : Key → Fact) :
    evaluate check_2b47bed82cb9_50 f = .opposed ↔ Opposed check_2b47bed82cb9_50 f :=
  opposed_iff _ _
example : probes check_2b47bed82cb9_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十二条（节选）　选举各级人民代表大会代表时，应当根据选举法及本实施办法制定本次选举大会的选举办法。
阶段义务
-/
def check_9dd5f7b353fc_42 : Clause := .duty "选举各级人民代表大会代表时" "" "根据选举法及本实施办法制定本次选举大会的选举办法"
theorem rule_9dd5f7b353fc_42 (f : Key → Fact) :
    evaluate check_9dd5f7b353fc_42 f = .opposed ↔ Opposed check_9dd5f7b353fc_42 f :=
  opposed_iff _ _
example : probes check_9dd5f7b353fc_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十八条（节选）　公路改建时，施工单位应当按照规定在施工路段设置明显施工标志、安全标志。
阶段义务
-/
def check_2767d51d3de0_18 : Clause := .duty "公路改建时" "施工单位" "按照规定在施工路段设置明显施工标志、安全标志"
theorem rule_2767d51d3de0_18 (f : Key → Fact) :
    evaluate check_2767d51d3de0_18 f = .opposed ↔ Opposed check_2767d51d3de0_18 f :=
  opposed_iff _ _
example : probes check_2767d51d3de0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第二十九条（节选）　新建、改建公路线路经批准后，交通行政主管部门及其公路管理机构应当书面通知沿线人民政府规划、建设、国土部门和乡（镇）人民政府。
阶段义务
-/
def check_2767d51d3de0_29 : Clause := .duty "新建、改建公路线路经批准后" "交通行政主管部门及其公路管理机构" "书面通知沿线人民政府规划、建设、国土部门和乡（镇）人民政府"
theorem rule_2767d51d3de0_29 (f : Key → Fact) :
    evaluate check_2767d51d3de0_29 f = .opposed ↔ Opposed check_2767d51d3de0_29 f :=
  opposed_iff _ _
example : probes check_2767d51d3de0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十二条（节选）　开展专题调查研究后，应当提出报告并印发常务委员会会议。
阶段义务
-/
def check_c8f68368cb0a_42 : Clause := .duty "开展专题调查研究后" "" "提出报告并印发常务委员会会议"
theorem rule_c8f68368cb0a_42 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_42 f = .opposed ↔ Opposed check_c8f68368cb0a_42 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十一条（节选）　省人民代表大会常务委员会委托下一级人民代表大会常务委员会进行执法检查时，受委托的常务委员会应当邀请当地的全国人民代表大会代表或者省人民代表大会代表参加检查。
阶段义务
-/
def check_c8f68368cb0a_61 : Clause := .duty "省人民代表大会常务委员会委托下一级人民代表大会常务委员会进行执法检查时" "受委托的常务委员会" "邀请当地的全国人民代表大会代表或者省人民代表大会代表参加检查"
theorem rule_c8f68368cb0a_61 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_61 f = .opposed ↔ Opposed check_c8f68368cb0a_61 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十一条（节选）　省、市（州）、县（市、区）、乡镇在报送审批时，应当将本级人民代表大会常务委员会组成人员或者人民代表大会代表的审议意见以及根据审议意见修改规划的情况一并报送。
阶段义务
-/
def check_151546df6503_11 : Clause := .duty "省、市（州）、县（市、区）、乡镇在报送审批时" "" "将本级人民代表大会常务委员会组成人员或者人民代表大会代表的审议意见以及根据审议意见修改规划的情况一并报送"
theorem rule_151546df6503_11 (f : Key → Fact) :
    evaluate check_151546df6503_11 f = .opposed ↔ Opposed check_151546df6503_11 f :=
  opposed_iff _ _
example : probes check_151546df6503_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十八条（节选）　居民委员会讨论的问题涉及有关单位时，有关单位应当派代表参加。
阶段义务
-/
def check_28a1b24ab163_18 : Clause := .duty "居民委员会讨论的问题涉及有关单位时" "有关单位" "派代表参加"
theorem rule_28a1b24ab163_18 (f : Key → Fact) :
    evaluate check_28a1b24ab163_18 f = .opposed ↔ Opposed check_28a1b24ab163_18 f :=
  opposed_iff _ _
example : probes check_28a1b24ab163_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第十条（节选）　在选拔任用干部时，应当坚持男女平等的原则。
阶段义务
-/
def check_b7a8eaecd83d_10 : Clause := .duty "在选拔任用干部时" "" "坚持男女平等的原则"
theorem rule_b7a8eaecd83d_10 (f : Key → Fact) :
    evaluate check_b7a8eaecd83d_10 f = .opposed ↔ Opposed check_b7a8eaecd83d_10 f :=
  opposed_iff _ _
example : probes check_b7a8eaecd83d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第十八条（节选）　县级以上地方人民政府在成立涉及职工利益的社会性管理机构时，应当有工会代表参加。
阶段义务
-/
def check_77dc3832dd4d_18 : Clause := .duty "县级以上地方人民政府在成立涉及职工利益的社会性管理机构时" "" "有工会代表参加"
theorem rule_77dc3832dd4d_18 (f : Key → Fact) :
    evaluate check_77dc3832dd4d_18 f = .opposed ↔ Opposed check_77dc3832dd4d_18 f :=
  opposed_iff _ _
example : probes check_77dc3832dd4d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十二条（节选）　历史文化名城、街区、村镇命名后，所在地的县级以上地方人民政府应当在2年内组织编制保护规划。
阶段义务
-/
def check_3c5f79f45f1b_12 : Clause := .duty "历史文化名城、街区、村镇命名后" "所在地的县级以上地方人民政府" "在2年内组织编制保护规划"
theorem rule_3c5f79f45f1b_12 (f : Key → Fact) :
    evaluate check_3c5f79f45f1b_12 f = .opposed ↔ Opposed check_3c5f79f45f1b_12 f :=
  opposed_iff _ _
example : probes check_3c5f79f45f1b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十四条（节选）　卫生监督人员在执行职务时，应当出示证件。
阶段义务
-/
def check_9d360930a176_34 : Clause := .duty "卫生监督人员在执行职务时" "" "出示证件"
theorem rule_9d360930a176_34 (f : Key → Fact) :
    evaluate check_9d360930a176_34 f = .opposed ↔ Opposed check_9d360930a176_34 f :=
  opposed_iff _ _
example : probes check_9d360930a176_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第九条（节选）　未经同意，有关部门不得办理审批手续。
批准或同意等前提
-/
def check_d23a15aa40df_9 : Clause := .ban "未经同意" "有关部门" "办理审批手续"
theorem rule_d23a15aa40df_9 (f : Key → Fact) :
    evaluate check_d23a15aa40df_9 f = .opposed ↔ Opposed check_d23a15aa40df_9 f :=
  opposed_iff _ _
example : probes check_d23a15aa40df_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第十七条（节选）　重大气象灾害和突发性气象灾害发生后，各级气象主管机构应当对灾害作出评估。
阶段义务
-/
def check_d23a15aa40df_17 : Clause := .duty "重大气象灾害和突发性气象灾害发生后" "各级气象主管机构" "对灾害作出评估"
theorem rule_d23a15aa40df_17 (f : Key → Fact) :
    evaluate check_d23a15aa40df_17 f = .opposed ↔ Opposed check_d23a15aa40df_17 f :=
  opposed_iff _ _
example : probes check_d23a15aa40df_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第十八条（节选）　林业行政主管部门批准采伐方案后，应当将采伐方案抄送水行政主管部门。
阶段义务
-/
def check_6442fbee8fb4_18 : Clause := .duty "林业行政主管部门批准采伐方案后" "" "将采伐方案抄送水行政主管部门"
theorem rule_6442fbee8fb4_18 (f : Key → Fact) :
    evaluate check_6442fbee8fb4_18 f = .opposed ↔ Opposed check_6442fbee8fb4_18 f :=
  opposed_iff _ _
example : probes check_6442fbee8fb4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十五条（节选）　在水事纠纷解决前，当事人不得单方面改变水的现状。
阶段禁止
-/
def check_86573cdf3649_35 : Clause := .ban "在水事纠纷解决前" "当事人" "单方面改变水的现状"
theorem rule_86573cdf3649_35 (f : Key → Fact) :
    evaluate check_86573cdf3649_35 f = .opposed ↔ Opposed check_86573cdf3649_35 f :=
  opposed_iff _ _
example : probes check_86573cdf3649_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十七条（节选）　未经劳动行政部门就安全事项审查同意，矿山企业主管部门不得批准矿山建设工程初步设计。
批准或同意等前提
-/
def check_c96271d04ce1_17 : Clause := .ban "未经劳动行政部门就安全事项审查同意" "矿山企业主管部门" "批准矿山建设工程初步设计"
theorem rule_c96271d04ce1_17 (f : Key → Fact) :
    evaluate check_c96271d04ce1_17 f = .opposed ↔ Opposed check_c96271d04ce1_17 f :=
  opposed_iff _ _
example : probes check_c96271d04ce1_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二十四条（节选）　使用人上道路行驶时，应当随车携带行驶证与残疾证。
阶段义务
-/
def check_89eb25c392be_24 : Clause := .duty "使用人上道路行驶时" "" "随车携带行驶证与残疾证"
theorem rule_89eb25c392be_24 (f : Key → Fact) :
    evaluate check_89eb25c392be_24 f = .opposed ↔ Opposed check_89eb25c392be_24 f :=
  opposed_iff _ _
example : probes check_89eb25c392be_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二十八条（节选）　在安全隐患排除前，应当采取必要的道路交通安全防范措施。
阶段义务
-/
def check_89eb25c392be_28 : Clause := .duty "在安全隐患排除前" "" "采取必要的道路交通安全防范措施"
theorem rule_89eb25c392be_28 (f : Key → Fact) :
    evaluate check_89eb25c392be_28 f = .opposed ↔ Opposed check_89eb25c392be_28 f :=
  opposed_iff _ _
example : probes check_89eb25c392be_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二十九条（节选）　进行道路日常维修、养护、保洁、绿化等作业时，应当避开道路交通流量高峰期。
阶段义务
-/
def check_89eb25c392be_29 : Clause := .duty "进行道路日常维修、养护、保洁、绿化等作业时" "" "避开道路交通流量高峰期"
theorem rule_89eb25c392be_29 (f : Key → Fact) :
    evaluate check_89eb25c392be_29 f = .opposed ↔ Opposed check_89eb25c392be_29 f :=
  opposed_iff _ _
example : probes check_89eb25c392be_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第三十条（节选）　公安机关交通管理部门接到相关反映后，应当向交通运输、住房和城乡建设主管部门及时提出整改意见与建议。
阶段义务
-/
def check_89eb25c392be_30 : Clause := .duty "公安机关交通管理部门接到相关反映后" "" "向交通运输、住房和城乡建设主管部门及时提出整改意见与建议"
theorem rule_89eb25c392be_30 (f : Key → Fact) :
    evaluate check_89eb25c392be_30 f = .opposed ↔ Opposed check_89eb25c392be_30 f :=
  opposed_iff _ _
example : probes check_89eb25c392be_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第三十四条（节选）　机动车所有人、管理人或者驾驶人办理机动车登记、申请安全技术检验、申领检验合格标志、投保道路交通事故责任强制保险和申领、审验驾驶证时，任何单位与个人不得要求先行交纳任何不相关的费用。
阶段禁止
-/
def check_89eb25c392be_34 : Clause := .ban "机动车所有人、管理人或者驾驶人办理机动车登记、申请安全技术检验、申领检验合格标志、投保道路交通事故责任强制保险和申领、审验驾驶证时" "任何单位与个人" "要求先行交纳任何不相关的费用"
theorem rule_89eb25c392be_34 (f : Key → Fact) :
    evaluate check_89eb25c392be_34 f = .opposed ↔ Opposed check_89eb25c392be_34 f :=
  opposed_iff _ _
example : probes check_89eb25c392be_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第四十五条（节选）　公安机关交通管理部门对道路交通事故现场勘查完毕后，当事人应当及时将车辆移至不妨碍交通的地方。
阶段义务
-/
def check_89eb25c392be_45 : Clause := .duty "公安机关交通管理部门对道路交通事故现场勘查完毕后" "当事人" "及时将车辆移至不妨碍交通的地方"
theorem rule_89eb25c392be_45 (f : Key → Fact) :
    evaluate check_89eb25c392be_45 f = .opposed ↔ Opposed check_89eb25c392be_45 f :=
  opposed_iff _ _
example : probes check_89eb25c392be_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十一条（节选）　当地人民政府及有关部门或者机构接到野生动物危及人身安全的紧急求助后，应当依法及时处置。
阶段义务
-/
def check_03e2e02345c9_21 : Clause := .duty "当地人民政府及有关部门或者机构接到野生动物危及人身安全的紧急求助后" "" "依法及时处置"
theorem rule_03e2e02345c9_21 (f : Key → Fact) :
    evaluate check_03e2e02345c9_21 f = .opposed ↔ Opposed check_03e2e02345c9_21 f :=
  opposed_iff _ _
example : probes check_03e2e02345c9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第十九条（节选）　有关部门在批准前，应当征求三星堆遗址保护管理机构的意见。
阶段义务
-/
def check_510d09dfe268_19 : Clause := .duty "有关部门在批准前" "" "征求三星堆遗址保护管理机构的意见"
theorem rule_510d09dfe268_19 (f : Key → Fact) :
    evaluate check_510d09dfe268_19 f = .opposed ↔ Opposed check_510d09dfe268_19 f :=
  opposed_iff _ _
example : probes check_510d09dfe268_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第二十八条（节选）　考古机构在编制三星堆遗址考古工作规划时，应当征求三星堆遗址保护管理机构的意见。
阶段义务
-/
def check_510d09dfe268_28 : Clause := .duty "考古机构在编制三星堆遗址考古工作规划时" "" "征求三星堆遗址保护管理机构的意见"
theorem rule_510d09dfe268_28 (f : Key → Fact) :
    evaluate check_510d09dfe268_28 f = .opposed ↔ Opposed check_510d09dfe268_28 f :=
  opposed_iff _ _
example : probes check_510d09dfe268_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第五条（节选）　有关机关、组织及其工作人员在研究办理代表建议、批评和意见过程中，不得以单位或者个人的名义向代表请托或者代人请托办理私事。
阶段禁止
-/
def check_fd90b509d8b8_5 : Clause := .ban "有关机关、组织及其工作人员在研究办理代表建议、批评和意见过程中" "" "以单位或者个人的名义向代表请托或者代人请托办理私事"
theorem rule_fd90b509d8b8_5 (f : Key → Fact) :
    evaluate check_fd90b509d8b8_5 f = .opposed ↔ Opposed check_fd90b509d8b8_5 f :=
  opposed_iff _ _
example : probes check_fd90b509d8b8_5 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第二十六条（节选）　主办单位答复代表时，应当向代表说明相关协办单位的办理意见。
阶段义务
-/
def check_fd90b509d8b8_26 : Clause := .duty "主办单位答复代表时" "" "向代表说明相关协办单位的办理意见"
theorem rule_fd90b509d8b8_26 (f : Key → Fact) :
    evaluate check_fd90b509d8b8_26 f = .opposed ↔ Opposed check_fd90b509d8b8_26 f :=
  opposed_iff _ _
example : probes check_fd90b509d8b8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三十二条（节选）　承办单位在本单位代表建议、批评和意见全部办结后，应当向省人民代表大会常务委员会代表工作机构和相关工作统筹协调机构（部门）报送办理情况报告。
阶段义务
-/
def check_fd90b509d8b8_32 : Clause := .duty "承办单位在本单位代表建议、批评和意见全部办结后" "" "向省人民代表大会常务委员会代表工作机构和相关工作统筹协调机构（部门）报送办理情况报告"
theorem rule_fd90b509d8b8_32 (f : Key → Fact) :
    evaluate check_fd90b509d8b8_32 f = .opposed ↔ Opposed check_fd90b509d8b8_32 f :=
  opposed_iff _ _
example : probes check_fd90b509d8b8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三十八条（节选）　省人民代表大会常务委员会重点督办的代表建议、批评和意见办理完毕后，承办单位应当分别向省人民代表大会有关专门委员会和相关工作统筹协调机构（部门）报送办理情况报告。
阶段义务
-/
def check_fd90b509d8b8_38 : Clause := .duty "省人民代表大会常务委员会重点督办的代表建议、批评和意见办理完毕后" "承办单位" "分别向省人民代表大会有关专门委员会和相关工作统筹协调机构（部门）报送办理情况报告"
theorem rule_fd90b509d8b8_38 (f : Key → Fact) :
    evaluate check_fd90b509d8b8_38 f = .opposed ↔ Opposed check_fd90b509d8b8_38 f :=
  opposed_iff _ _
example : probes check_fd90b509d8b8_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四十七条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_1760ab9b4aa8_47 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_1760ab9b4aa8_47 (f : Key → Fact) :
    evaluate check_1760ab9b4aa8_47 f = .opposed ↔ Opposed check_1760ab9b4aa8_47 f :=
  opposed_iff _ _
example : probes check_1760ab9b4aa8_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十一条（节选）　法制委员会在审查报请批准的地方性法规时，应当征求有关的专门委员会、省人民政府有关部门、专家学者及其他有关单位的意见。
阶段义务
-/
def check_1760ab9b4aa8_61 : Clause := .duty "法制委员会在审查报请批准的地方性法规时" "" "征求有关的专门委员会、省人民政府有关部门、专家学者及其他有关单位的意见"
theorem rule_1760ab9b4aa8_61 (f : Key → Fact) :
    evaluate check_1760ab9b4aa8_61 f = .opposed ↔ Opposed check_1760ab9b4aa8_61 f :=
  opposed_iff _ _
example : probes check_1760ab9b4aa8_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十六条（节选）　省人民代表大会常务委员会会议在审议任免案时，提请人或者提请人委托的有关负责人应当到会介绍情况、听取意见、回答询问。
阶段义务
-/
def check_18882679a19f_16 : Clause := .duty "省人民代表大会常务委员会会议在审议任免案时" "提请人或者提请人委托的有关负责人" "到会介绍情况、听取意见、回答询问"
theorem rule_18882679a19f_16 (f : Key → Fact) :
    evaluate check_18882679a19f_16 f = .opposed ↔ Opposed check_18882679a19f_16 f :=
  opposed_iff _ _
example : probes check_18882679a19f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十条（节选）　经济委员会、预算委员会进行初步审查时，应当邀请省人民代表大会代表参加。
阶段义务
-/
def check_9e9f764b8b56_40 : Clause := .duty "经济委员会、预算委员会进行初步审查时" "" "邀请省人民代表大会代表参加"
theorem rule_9e9f764b8b56_40 (f : Key → Fact) :
    evaluate check_9e9f764b8b56_40 f = .opposed ↔ Opposed check_9e9f764b8b56_40 f :=
  opposed_iff _ _
example : probes check_9e9f764b8b56_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第二十一条（节选）　乡（镇）人民政府、县（市、区）人民政府自然资源主管部门在作出规划许可审批决定前，应当征求县级人民政府住房城乡建设主管部门对建筑环境、风貌影响的意见。
阶段义务
-/
def check_2faf9ab3acd2_21 : Clause := .duty "乡（镇）人民政府、县（市、区）人民政府自然资源主管部门在作出规划许可审批决定前" "" "征求县级人民政府住房城乡建设主管部门对建筑环境、风貌影响的意见"
theorem rule_2faf9ab3acd2_21 (f : Key → Fact) :
    evaluate check_2faf9ab3acd2_21 f = .opposed ↔ Opposed check_2faf9ab3acd2_21 f :=
  opposed_iff _ _
example : probes check_2faf9ab3acd2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第八条（节选）　负责社会治安综合治理工作的职能部门接到有关反映后，应当会同有关部门及时了解、核实情况。
阶段义务
-/
def check_4596a561c399_8 : Clause := .duty "负责社会治安综合治理工作的职能部门接到有关反映后" "" "会同有关部门及时了解、核实情况"
theorem rule_4596a561c399_8 (f : Key → Fact) :
    evaluate check_4596a561c399_8 f = .opposed ↔ Opposed check_4596a561c399_8 f :=
  opposed_iff _ _
example : probes check_4596a561c399_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第十七条（节选）　急诊抢救病人需要医疗用血时，医疗机构应当及时给予输血。
阶段义务
-/
def check_ca6aba71fa52_17 : Clause := .duty "急诊抢救病人需要医疗用血时" "医疗机构" "及时给予输血"
theorem rule_ca6aba71fa52_17 (f : Key → Fact) :
    evaluate check_ca6aba71fa52_17 f = .opposed ↔ Opposed check_ca6aba71fa52_17 f :=
  opposed_iff _ _
example : probes check_ca6aba71fa52_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第二十二条（节选）　实施审计前，内部审计机构应当向被审计对象送达审计通知书。
阶段义务
-/
def check_d6cd9254226c_22 : Clause := .duty "实施审计前" "内部审计机构" "向被审计对象送达审计通知书"
theorem rule_d6cd9254226c_22 (f : Key → Fact) :
    evaluate check_d6cd9254226c_22 f = .opposed ↔ Opposed check_d6cd9254226c_22 f :=
  opposed_iff _ _
example : probes check_d6cd9254226c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第四十四条（节选）　农村集体经济组织负责人离任时，应当依照国家和省有关规定接受离任审计。
阶段义务
-/
def check_54a20cbc41e7_44 : Clause := .duty "农村集体经济组织负责人离任时" "" "依照国家和省有关规定接受离任审计"
theorem rule_54a20cbc41e7_44 (f : Key → Fact) :
    evaluate check_54a20cbc41e7_44 f = .opposed ↔ Opposed check_54a20cbc41e7_44 f :=
  opposed_iff _ _
example : probes check_54a20cbc41e7_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第二十八条（节选）　司法鉴定机构受理鉴定委托后，应当指定本机构符合条件的司法鉴定人进行鉴定。
阶段义务
-/
def check_7268988f6dfc_28 : Clause := .duty "司法鉴定机构受理鉴定委托后" "" "指定本机构符合条件的司法鉴定人进行鉴定"
theorem rule_7268988f6dfc_28 (f : Key → Fact) :
    evaluate check_7268988f6dfc_28 f = .opposed ↔ Opposed check_7268988f6dfc_28 f :=
  opposed_iff _ _
example : probes check_7268988f6dfc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十五条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当及时将审查结果书面反馈审查要求、审查建议提起人。
阶段义务
-/
def check_7247cfc6f78e_45 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "及时将审查结果书面反馈审查要求、审查建议提起人"
theorem rule_7247cfc6f78e_45 (f : Key → Fact) :
    evaluate check_7247cfc6f78e_45 f = .opposed ↔ Opposed check_7247cfc6f78e_45 f :=
  opposed_iff _ _
example : probes check_7247cfc6f78e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第六十条（节选）　排水主管部门、生态环境主管部门接到报告后，应当及时调查、处置。
阶段义务
-/
def check_2776517efd7d_60 : Clause := .duty "排水主管部门、生态环境主管部门接到报告后" "" "及时调查、处置"
theorem rule_2776517efd7d_60 (f : Key → Fact) :
    evaluate check_2776517efd7d_60 f = .opposed ↔ Opposed check_2776517efd7d_60 f :=
  opposed_iff _ _
example : probes check_2776517efd7d_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第三十条（节选）　评标委员会完成评标后，应当向招标人提出书面评标报告。
阶段义务
-/
def check_14484e8f536d_30 : Clause := .duty "评标委员会完成评标后" "" "向招标人提出书面评标报告"
theorem rule_14484e8f536d_30 (f : Key → Fact) :
    evaluate check_14484e8f536d_30 f = .opposed ↔ Opposed check_14484e8f536d_30 f :=
  opposed_iff _ _
example : probes check_14484e8f536d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第十五条（节选）　房屋征收部门在调查登记后，应当对征收补偿费用进行测算。
阶段义务
-/
def check_22082081f069_15 : Clause := .duty "房屋征收部门在调查登记后" "" "对征收补偿费用进行测算"
theorem rule_22082081f069_15 (f : Key → Fact) :
    evaluate check_22082081f069_15 f = .opposed ↔ Opposed check_22082081f069_15 f :=
  opposed_iff _ _
example : probes check_22082081f069_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第十八条（节选）　市、县级人民政府作出房屋征收决定前，房屋征收部门应当进行社会稳定风险评估。
阶段义务
-/
def check_22082081f069_18 : Clause := .duty "市、县级人民政府作出房屋征收决定前" "房屋征收部门" "进行社会稳定风险评估"
theorem rule_22082081f069_18 (f : Key → Fact) :
    evaluate check_22082081f069_18 f = .opposed ↔ Opposed check_22082081f069_18 f :=
  opposed_iff _ _
example : probes check_22082081f069_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第十九条（节选）　在土地违法案件查处结案前，应当停止受理或者办理被查处的该宗土地的报批、登记手续。
阶段义务
-/
def check_adafe324f6f5_19 : Clause := .duty "在土地违法案件查处结案前" "" "停止受理或者办理被查处的该宗土地的报批、登记手续"
theorem rule_adafe324f6f5_19 (f : Key → Fact) :
    evaluate check_adafe324f6f5_19 f = .opposed ↔ Opposed check_adafe324f6f5_19 f :=
  opposed_iff _ _
example : probes check_adafe324f6f5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第十五条（节选）　规划出现重大调整或者地质环境条件发生重大变化时，应当重新评估。
阶段义务
-/
def check_8e7ec063d542_15 : Clause := .duty "规划出现重大调整或者地质环境条件发生重大变化时" "" "重新评估"
theorem rule_8e7ec063d542_15 (f : Key → Fact) :
    evaluate check_8e7ec063d542_15 f = .opposed ↔ Opposed check_8e7ec063d542_15 f :=
  opposed_iff _ _
example : probes check_8e7ec063d542_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第五十五条（节选）　地质灾害危害未得到控制或消除前，被转移人员不得擅自返回。
阶段禁止
-/
def check_8e7ec063d542_55 : Clause := .ban "地质灾害危害未得到控制或消除前" "被转移人员" "擅自返回"
theorem rule_8e7ec063d542_55 (f : Key → Fact) :
    evaluate check_8e7ec063d542_55 f = .opposed ↔ Opposed check_8e7ec063d542_55 f :=
  opposed_iff _ _
example : probes check_8e7ec063d542_55 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十三条（节选）　村规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_8797dac80494_13 : Clause := .duty "村规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_8797dac80494_13 (f : Key → Fact) :
    evaluate check_8797dac80494_13 f = .opposed ↔ Opposed check_8797dac80494_13 f :=
  opposed_iff _ _
example : probes check_8797dac80494_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十四条（节选）　上述规划在报送审批时，应当将本级人民代表大会常务委员会组成人员或者人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送。
阶段义务
-/
def check_8797dac80494_14 : Clause := .duty "上述规划在报送审批时" "" "将本级人民代表大会常务委员会组成人员或者人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送"
theorem rule_8797dac80494_14 (f : Key → Fact) :
    evaluate check_8797dac80494_14 f = .opposed ↔ Opposed check_8797dac80494_14 f :=
  opposed_iff _ _
example : probes check_8797dac80494_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十二条（节选）　项目法人或者项目主管部门在实物调查工作开始前，应当向水利水电工程占地和淹没区的县（市、区）人民政府申请发布停建通告。
阶段义务
-/
def check_eec87d4dc73c_12 : Clause := .duty "项目法人或者项目主管部门在实物调查工作开始前" "" "向水利水电工程占地和淹没区的县（市、区）人民政府申请发布停建通告"
theorem rule_eec87d4dc73c_12 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_12 f = .opposed ↔ Opposed check_eec87d4dc73c_12 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十四条（节选）　大型水电工程和跨市（州）的大型水利工程开工前，项目法人应当与省人民政府或者其委托的移民管理机构签订移民安置协议。
阶段义务
-/
def check_eec87d4dc73c_24 : Clause := .duty "大型水电工程和跨市（州）的大型水利工程开工前" "项目法人" "与省人民政府或者其委托的移民管理机构签订移民安置协议"
theorem rule_eec87d4dc73c_24 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_24 f = .opposed ↔ Opposed check_eec87d4dc73c_24 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十条（节选）　迁建或者复建项目建设完成后，有关行业主管部门应当会同移民管理机构及时组织验收并移交使用。
阶段义务
-/
def check_eec87d4dc73c_30 : Clause := .duty "迁建或者复建项目建设完成后" "有关行业主管部门" "会同移民管理机构及时组织验收并移交使用"
theorem rule_eec87d4dc73c_30 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_30 f = .opposed ↔ Opposed check_eec87d4dc73c_30 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五十六条（节选）　涉及土地使用权变更或者转移时，不动产登记机构应当征求同级宗教事务部门的意见。
阶段义务
-/
def check_41b71eea06fb_56 : Clause := .duty "涉及土地使用权变更或者转移时" "不动产登记机构" "征求同级宗教事务部门的意见"
theorem rule_41b71eea06fb_56 (f : Key → Fact) :
    evaluate check_41b71eea06fb_56 f = .opposed ↔ Opposed check_41b71eea06fb_56 f :=
  opposed_iff _ _
example : probes check_41b71eea06fb_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第三十九条（节选）　统计部门、人力资源社会保障行政部门和公共就业创业服务管理机构依法进行相关调查统计、登记时，有关部门、用人单位和个人应当如实提供情况。
阶段义务
-/
def check_d6911ad3f3a7_39 : Clause := .duty "统计部门、人力资源社会保障行政部门和公共就业创业服务管理机构依法进行相关调查统计、登记时" "有关部门、用人单位和个人" "如实提供情况"
theorem rule_d6911ad3f3a7_39 (f : Key → Fact) :
    evaluate check_d6911ad3f3a7_39 f = .opposed ↔ Opposed check_d6911ad3f3a7_39 f :=
  opposed_iff _ _
example : probes check_d6911ad3f3a7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第十四条（节选）　申请人按照补正要求补正材料后，社会保险行政部门应当在十五日内作出受理或者不予受理的决定。
阶段义务
-/
def check_0b3ea3538ae3_14 : Clause := .duty "申请人按照补正要求补正材料后" "社会保险行政部门" "在十五日内作出受理或者不予受理的决定"
theorem rule_0b3ea3538ae3_14 (f : Key → Fact) :
    evaluate check_0b3ea3538ae3_14 f = .opposed ↔ Opposed check_0b3ea3538ae3_14 f :=
  opposed_iff _ _
example : probes check_0b3ea3538ae3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十一条（节选）　未经批准，任何单位和个人不得擅自利用有线广播电视传输网络播放节目。
批准或同意等前提
-/
def check_e334d9eded5e_21 : Clause := .ban "未经批准" "任何单位和个人" "擅自利用有线广播电视传输网络播放节目"
theorem rule_e334d9eded5e_21 (f : Key → Fact) :
    evaluate check_e334d9eded5e_21 f = .opposed ↔ Opposed check_e334d9eded5e_21 f :=
  opposed_iff _ _
example : probes check_e334d9eded5e_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第七条（节选）　未经国务院或者省人民政府批准，市（州）人民政府和县（市、区）人民政府不得设立开发区。
批准或同意等前提
-/
def check_5a1f24bec953_7 : Clause := .ban "未经国务院或者省人民政府批准" "市（州）人民政府和县（市、区）人民政府" "设立开发区"
theorem rule_5a1f24bec953_7 (f : Key → Fact) :
    evaluate check_5a1f24bec953_7 f = .opposed ↔ Opposed check_5a1f24bec953_7 f :=
  opposed_iff _ _
example : probes check_5a1f24bec953_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第三十一条（节选）　新兵起运时，有关地方人民政府应当组织欢送。
阶段义务
-/
def check_426e0aff018a_31 : Clause := .duty "新兵起运时" "有关地方人民政府" "组织欢送"
theorem rule_426e0aff018a_31 (f : Key → Fact) :
    evaluate check_426e0aff018a_31 f = .opposed ↔ Opposed check_426e0aff018a_31 f :=
  opposed_iff _ _
example : probes check_426e0aff018a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十二条（节选）　志愿服务活动的组织者安排志愿者从事有相应风险的志愿服务活动时，应当为志愿者办理必要的人身保险。
阶段义务
-/
def check_1daca8618902_32 : Clause := .duty "志愿服务活动的组织者安排志愿者从事有相应风险的志愿服务活动时" "" "为志愿者办理必要的人身保险"
theorem rule_1daca8618902_32 (f : Key → Fact) :
    evaluate check_1daca8618902_32 f = .opposed ↔ Opposed check_1daca8618902_32 f :=
  opposed_iff _ _
example : probes check_1daca8618902_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第十七条（节选）　建设工程项目竣工验收时，应当将项目使用散装水泥、预拌混凝土和预拌砂浆的情况作为竣工验收的内容。
阶段义务
-/
def check_94f90ffcbcdb_17 : Clause := .duty "建设工程项目竣工验收时" "" "将项目使用散装水泥、预拌混凝土和预拌砂浆的情况作为竣工验收的内容"
theorem rule_94f90ffcbcdb_17 (f : Key → Fact) :
    evaluate check_94f90ffcbcdb_17 f = .opposed ↔ Opposed check_94f90ffcbcdb_17 f :=
  opposed_iff _ _
example : probes check_94f90ffcbcdb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第六十五条（节选）　旅游者接受救助后，应当支付依法应由个人承担的费用。
阶段义务
-/
def check_c49cfdfca5ba_65 : Clause := .duty "旅游者接受救助后" "" "支付依法应由个人承担的费用"
theorem rule_c49cfdfca5ba_65 (f : Key → Fact) :
    evaluate check_c49cfdfca5ba_65 f = .opposed ↔ Opposed check_c49cfdfca5ba_65 f :=
  opposed_iff _ _
example : probes check_c49cfdfca5ba_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第七十九条（节选）　旅游购物场所提供商品或者服务时，应当按照国家有关规定向旅游者出具购物凭证或者服务单据。
阶段义务
-/
def check_c49cfdfca5ba_79 : Clause := .duty "旅游购物场所提供商品或者服务时" "" "按照国家有关规定向旅游者出具购物凭证或者服务单据"
theorem rule_c49cfdfca5ba_79 (f : Key → Fact) :
    evaluate check_c49cfdfca5ba_79 f = .opposed ↔ Opposed check_c49cfdfca5ba_79 f :=
  opposed_iff _ _
example : probes check_c49cfdfca5ba_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第十七条（节选）　村民委员会每次换届选举前，应当对上届登记参加选举的村民情况进行确认。
阶段义务
-/
def check_68b2532774be_17 : Clause := .duty "村民委员会每次换届选举前" "" "对上届登记参加选举的村民情况进行确认"
theorem rule_68b2532774be_17 (f : Key → Fact) :
    evaluate check_68b2532774be_17 f = .opposed ↔ Opposed check_68b2532774be_17 f :=
  opposed_iff _ _
example : probes check_68b2532774be_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第十五条（节选）　企业组织生产、检验时，应当按企业产品执行标准进行。
阶段义务
-/
def check_69bcf05b0150_15 : Clause := .duty "企业组织生产、检验时" "" "按企业产品执行标准进行"
theorem rule_69bcf05b0150_15 (f : Key → Fact) :
    evaluate check_69bcf05b0150_15 f = .opposed ↔ Opposed check_69bcf05b0150_15 f :=
  opposed_iff _ _
example : probes check_69bcf05b0150_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十一条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当按照规定向有关单位或者档案馆移交档案。
阶段义务
-/
def check_0228fd29d47e_11 : Clause := .duty "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" "" "按照规定向有关单位或者档案馆移交档案"
theorem rule_0228fd29d47e_11 (f : Key → Fact) :
    evaluate check_0228fd29d47e_11 f = .opposed ↔ Opposed check_0228fd29d47e_11 f :=
  opposed_iff _ _
example : probes check_0228fd29d47e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第十条（节选）　森林公园经批准设立或者调整范围后，森林公园管理机构应当依照有关规定编制或者调整森林公园规划。
阶段义务
-/
def check_ff6dbec764d2_10 : Clause := .duty "森林公园经批准设立或者调整范围后" "森林公园管理机构" "依照有关规定编制或者调整森林公园规划"
theorem rule_ff6dbec764d2_10 (f : Key → Fact) :
    evaluate check_ff6dbec764d2_10 f = .opposed ↔ Opposed check_ff6dbec764d2_10 f :=
  opposed_iff _ _
example : probes check_ff6dbec764d2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十七条（节选）　护林员在执行森林巡护任务时，应当佩戴标识。
阶段义务
-/
def check_b96fa3783d71_27 : Clause := .duty "护林员在执行森林巡护任务时" "" "佩戴标识"
theorem rule_b96fa3783d71_27 (f : Key → Fact) :
    evaluate check_b96fa3783d71_27 f = .opposed ↔ Opposed check_b96fa3783d71_27 f :=
  opposed_iff _ _
example : probes check_b96fa3783d71_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第三十六条（节选）　林草交错区、林草结合部发生火灾时，森林防火指挥机构和草原防火主管部门应当及时互通火灾信息。
阶段义务
-/
def check_b96fa3783d71_36 : Clause := .duty "林草交错区、林草结合部发生火灾时" "森林防火指挥机构和草原防火主管部门" "及时互通火灾信息"
theorem rule_b96fa3783d71_36 (f : Key → Fact) :
    evaluate check_b96fa3783d71_36 f = .opposed ↔ Opposed check_b96fa3783d71_36 f :=
  opposed_iff _ _
example : probes check_b96fa3783d71_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十五条（节选）　火葬区的公民在异地死亡后，应当就近火化。
阶段义务
-/
def check_9ebfc8ee6000_15 : Clause := .duty "火葬区的公民在异地死亡后" "" "就近火化"
theorem rule_9ebfc8ee6000_15 (f : Key → Fact) :
    evaluate check_9ebfc8ee6000_15 f = .opposed ↔ Opposed check_9ebfc8ee6000_15 f :=
  opposed_iff _ _
example : probes check_9ebfc8ee6000_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二十二条（节选）　民用航空无线电台（站）受到非民用航空无线电台（站）或不明干扰源的有害干扰时，空中交通管制部门应当及时报告当地无线电管理机构。
阶段义务
-/
def check_1547c0c6a78f_22 : Clause := .duty "民用航空无线电台（站）受到非民用航空无线电台（站）或不明干扰源的有害干扰时" "空中交通管制部门" "及时报告当地无线电管理机构"
theorem rule_1547c0c6a78f_22 (f : Key → Fact) :
    evaluate check_1547c0c6a78f_22 f = .opposed ↔ Opposed check_1547c0c6a78f_22 f :=
  opposed_iff _ _
example : probes check_1547c0c6a78f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十四条（节选）　有关部门在制定基础设施工程建设标准时，应当充分考虑气象灾害的影响。
阶段义务
-/
def check_4be96bf117c6_14 : Clause := .duty "有关部门在制定基础设施工程建设标准时" "" "充分考虑气象灾害的影响"
theorem rule_4be96bf117c6_14 (f : Key → Fact) :
    evaluate check_4be96bf117c6_14 f = .opposed ↔ Opposed check_4be96bf117c6_14 f :=
  opposed_iff _ _
example : probes check_4be96bf117c6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十六条（节选）　乡镇人民政府（街道办事处）、村（居）民委员会在收到气象台站发布的气象灾害预报预警信息后，应当采用多种方式及时向本辖区公众广泛传播。
阶段义务
-/
def check_4be96bf117c6_36 : Clause := .duty "乡镇人民政府（街道办事处）、村（居）民委员会在收到气象台站发布的气象灾害预报预警信息后" "" "采用多种方式及时向本辖区公众广泛传播"
theorem rule_4be96bf117c6_36 (f : Key → Fact) :
    evaluate check_4be96bf117c6_36 f = .opposed ↔ Opposed check_4be96bf117c6_36 f :=
  opposed_iff _ _
example : probes check_4be96bf117c6_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十九条（节选）　县级人民政府及其有关部门、乡（镇）人民政府（街道办事处）、村（居）民委员会在传播气象灾害预报预警信息和组织应急处置时，应当为个人防御能力较弱的独居老人、残疾人、留守儿童等特殊群体提供及时有效帮助。
阶段义务
-/
def check_4be96bf117c6_39 : Clause := .duty "县级人民政府及其有关部门、乡（镇）人民政府（街道办事处）、村（居）民委员会在传播气象灾害预报预警信息和组织应急处置时" "" "为个人防御能力较弱的独居老人、残疾人、留守儿童等特殊群体提供及时有效帮助"
theorem rule_4be96bf117c6_39 (f : Key → Fact) :
    evaluate check_4be96bf117c6_39 f = .opposed ↔ Opposed check_4be96bf117c6_39 f :=
  opposed_iff _ _
example : probes check_4be96bf117c6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第三十三条（节选）　水利工程因防汛抗旱、除险加固需要进行蓄水、放水时，水利工程的所有者、管理者、经营者应当服从水行政主管部门、防汛抗旱指挥机构的水量调度指挥。
阶段义务
-/
def check_1ef748246169_33 : Clause := .duty "水利工程因防汛抗旱、除险加固需要进行蓄水、放水时" "水利工程的所有者、管理者、经营者" "服从水行政主管部门、防汛抗旱指挥机构的水量调度指挥"
theorem rule_1ef748246169_33 (f : Key → Fact) :
    evaluate check_1ef748246169_33 f = .opposed ↔ Opposed check_1ef748246169_33 f :=
  opposed_iff _ _
example : probes check_1ef748246169_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十八条（节选）　突发事件发生后，应当立即组织有关部门和单位实施应急调度。
阶段义务
-/
def check_f870708159c4_38 : Clause := .duty "突发事件发生后" "" "立即组织有关部门和单位实施应急调度"
theorem rule_f870708159c4_38 (f : Key → Fact) :
    evaluate check_f870708159c4_38 f = .opposed ↔ Opposed check_f870708159c4_38 f :=
  opposed_iff _ _
example : probes check_f870708159c4_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三十一条（节选）　河湖发生水资源、水域岸线、水污染、水环境、水生态等方面的突发事件时，相关部门应当及时向责任河湖长报告。
阶段义务
-/
def check_f73a5d331b4b_31 : Clause := .duty "河湖发生水资源、水域岸线、水污染、水环境、水生态等方面的突发事件时" "相关部门" "及时向责任河湖长报告"
theorem rule_f73a5d331b4b_31 (f : Key → Fact) :
    evaluate check_f73a5d331b4b_31 f = .opposed ↔ Opposed check_f73a5d331b4b_31 f :=
  opposed_iff _ _
example : probes check_f73a5d331b4b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第十三条（节选）　确需修改时，编制机关应当按照原规划批准程序重新报批。
阶段义务
-/
def check_eed328498255_13 : Clause := .duty "确需修改时" "编制机关" "按照原规划批准程序重新报批"
theorem rule_eed328498255_13 (f : Key → Fact) :
    evaluate check_eed328498255_13 f = .opposed ↔ Opposed check_eed328498255_13 f :=
  opposed_iff _ _
example : probes check_eed328498255_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第九条（节选）　工会、共青团、妇联、残联等群团组织依法提供法律援助时，法律援助机构应当及时给予支持和提供便利。
阶段义务
-/
def check_7debec27dd99_9 : Clause := .duty "工会、共青团、妇联、残联等群团组织依法提供法律援助时" "法律援助机构" "及时给予支持和提供便利"
theorem rule_7debec27dd99_9 (f : Key → Fact) :
    evaluate check_7debec27dd99_9 f = .opposed ↔ Opposed check_7debec27dd99_9 f :=
  opposed_iff _ _
example : probes check_7debec27dd99_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四十条（节选）　未经患者或者其亲属同意，不得公开患者病情。
批准或同意等前提
-/
def check_4ba3cd5029e6_40 : Clause := .ban "未经患者或者其亲属同意" "" "公开患者病情"
theorem rule_4ba3cd5029e6_40 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_40 f = .opposed ↔ Opposed check_4ba3cd5029e6_40 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第八条（节选）　编制港口规划时，应当征求港口所在地人民政府的意见。
阶段义务
-/
def check_23adc7135764_8 : Clause := .duty "编制港口规划时" "" "征求港口所在地人民政府的意见"
theorem rule_23adc7135764_8 (f : Key → Fact) :
    evaluate check_23adc7135764_8 f = .opposed ↔ Opposed check_23adc7135764_8 f :=
  opposed_iff _ _
example : probes check_23adc7135764_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第三十二条（节选）　省人民政府林业草原主管部门批准修复方案前，应当征求自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门的意见。
阶段义务
-/
def check_885e8e373a45_32 : Clause := .duty "省人民政府林业草原主管部门批准修复方案前" "" "征求自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门的意见"
theorem rule_885e8e373a45_32 (f : Key → Fact) :
    evaluate check_885e8e373a45_32 f = .opposed ↔ Opposed check_885e8e373a45_32 f :=
  opposed_iff _ _
example : probes check_885e8e373a45_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第二十条（节选）　燃气设施隐蔽工程在隐蔽前，施工单位应当通知建设单位、建设工程质量监督机构和相关燃气经营企业进行查验。
阶段义务
-/
def check_ce5c5d4d2554_20 : Clause := .duty "燃气设施隐蔽工程在隐蔽前" "施工单位" "通知建设单位、建设工程质量监督机构和相关燃气经营企业进行查验"
theorem rule_ce5c5d4d2554_20 (f : Key → Fact) :
    evaluate check_ce5c5d4d2554_20 f = .opposed ↔ Opposed check_ce5c5d4d2554_20 f :=
  opposed_iff _ _
example : probes check_ce5c5d4d2554_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十四条（节选）　自然资源主管部门在核发建设工程规划许可证时，应当在许可证附件（图）中载明物业服务用房、业主委员会用房面积。
阶段义务
-/
def check_c3961b007c34_14 : Clause := .duty "自然资源主管部门在核发建设工程规划许可证时" "" "在许可证附件（图）中载明物业服务用房、业主委员会用房面积"
theorem rule_c3961b007c34_14 (f : Key → Fact) :
    evaluate check_c3961b007c34_14 f = .opposed ↔ Opposed check_c3961b007c34_14 f :=
  opposed_iff _ _
example : probes check_c3961b007c34_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十七条（节选）　价格主管部门在制定专业经营单位收费价格时，应当计入上述成本。
阶段义务
-/
def check_c3961b007c34_87 : Clause := .duty "价格主管部门在制定专业经营单位收费价格时" "" "计入上述成本"
theorem rule_c3961b007c34_87 (f : Key → Fact) :
    evaluate check_c3961b007c34_87 f = .opposed ↔ Opposed check_c3961b007c34_87 f :=
  opposed_iff _ _
example : probes check_c3961b007c34_87 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第三十九条（节选）　在处置安全生产、火灾、交通等事故或者其他突发事件时，应当采取措施并监督事故责任单位防止、减轻和消除环境污染危害。
阶段义务
-/
def check_e344322d1fe5_39 : Clause := .duty "在处置安全生产、火灾、交通等事故或者其他突发事件时" "" "采取措施并监督事故责任单位防止、减轻和消除环境污染危害"
theorem rule_e344322d1fe5_39 (f : Key → Fact) :
    evaluate check_e344322d1fe5_39 f = .opposed ↔ Opposed check_e344322d1fe5_39 f :=
  opposed_iff _ _
example : probes check_e344322d1fe5_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第十七条（节选）　省、市（州）人民政府规划审批机关在审批专项规划草案时，应当将生态环境影响报告书的结论以及审查意见作为审批决定的重要依据。
阶段义务
-/
def check_138321ee86d2_17 : Clause := .duty "省、市（州）人民政府规划审批机关在审批专项规划草案时" "" "将生态环境影响报告书的结论以及审查意见作为审批决定的重要依据"
theorem rule_138321ee86d2_17 (f : Key → Fact) :
    evaluate check_138321ee86d2_17 f = .opposed ↔ Opposed check_138321ee86d2_17 f :=
  opposed_iff _ _
example : probes check_138321ee86d2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二十八条（节选）　电信设施出现故障、险情等突发事件时，电信业务经营者应当及时进行抢修、抢险。
阶段义务
-/
def check_6a83c535926b_28 : Clause := .duty "电信设施出现故障、险情等突发事件时" "电信业务经营者" "及时进行抢修、抢险"
theorem rule_6a83c535926b_28 (f : Key → Fact) :
    evaluate check_6a83c535926b_28 f = .opposed ↔ Opposed check_6a83c535926b_28 f :=
  opposed_iff _ _
example : probes check_6a83c535926b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第四十三条（节选）　市场监管部门接到96933求助电话后，应当立即通知故障电梯管理、维护保养单位开展应急救援。
阶段义务
-/
def check_435a94e3f23a_43 : Clause := .duty "市场监管部门接到96933求助电话后" "" "立即通知故障电梯管理、维护保养单位开展应急救援"
theorem rule_435a94e3f23a_43 (f : Key → Fact) :
    evaluate check_435a94e3f23a_43 f = .opposed ↔ Opposed check_435a94e3f23a_43 f :=
  opposed_iff _ _
example : probes check_435a94e3f23a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第四十四条（节选）　电梯维护保养单位收到乘用人求助信号、电梯管理单位通知或者电梯安全应急处置服务平台调度指令后，应当立即赶赴现场实施救援。
阶段义务
-/
def check_435a94e3f23a_44 : Clause := .duty "电梯维护保养单位收到乘用人求助信号、电梯管理单位通知或者电梯安全应急处置服务平台调度指令后" "" "立即赶赴现场实施救援"
theorem rule_435a94e3f23a_44 (f : Key → Fact) :
    evaluate check_435a94e3f23a_44 f = .opposed ↔ Opposed check_435a94e3f23a_44 f :=
  opposed_iff _ _
example : probes check_435a94e3f23a_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第十八条（节选）　县级以上地质矿产行政主管部门在审批发证后，应当在规定时间内逐级向上一级地质矿产行政主管部门备案。
阶段义务
-/
def check_0f49f4e0d995_18 : Clause := .duty "县级以上地质矿产行政主管部门在审批发证后" "" "在规定时间内逐级向上一级地质矿产行政主管部门备案"
theorem rule_0f49f4e0d995_18 (f : Key → Fact) :
    evaluate check_0f49f4e0d995_18 f = .opposed ↔ Opposed check_0f49f4e0d995_18 f :=
  opposed_iff _ _
example : probes check_0f49f4e0d995_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第三十三条（节选）　在建设铁路、工厂、水库、城市水源地、输油管道、输电线路、高速公路和各种大型建筑或建筑群之前，建设单位必须向地质矿产行政主管部门了解拟建工程所在地区的矿产资源分布和开采情况。
阶段义务
-/
def check_0f49f4e0d995_33 : Clause := .duty "在建设铁路、工厂、水库、城市水源地、输油管道、输电线路、高速公路和各种大型建筑或建筑群之前" "建设单位" "向地质矿产行政主管部门了解拟建工程所在地区的矿产资源分布和开采情况"
theorem rule_0f49f4e0d995_33 (f : Key → Fact) :
    evaluate check_0f49f4e0d995_33 f = .opposed ↔ Opposed check_0f49f4e0d995_33 f :=
  opposed_iff _ _
example : probes check_0f49f4e0d995_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十条（节选）　县级以上地方红十字会安排志愿者参与应急救援以及其他可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险。
阶段义务
-/
def check_1228c84fcc44_20 : Clause := .duty "县级以上地方红十字会安排志愿者参与应急救援以及其他可能发生人身危险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害保险"
theorem rule_1228c84fcc44_20 (f : Key → Fact) :
    evaluate check_1228c84fcc44_20 f = .opposed ↔ Opposed check_1228c84fcc44_20 f :=
  opposed_iff _ _
example : probes check_1228c84fcc44_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第十六条（节选）　县级以上地方人民政府在编制历史文化名城名镇名村、风景名胜区、传统村落以及文化和旅游等专项规划时，应当体现红色资源保护传承的要求。
阶段义务
-/
def check_0896c3aaf8a9_16 : Clause := .duty "县级以上地方人民政府在编制历史文化名城名镇名村、风景名胜区、传统村落以及文化和旅游等专项规划时" "" "体现红色资源保护传承的要求"
theorem rule_0896c3aaf8a9_16 (f : Key → Fact) :
    evaluate check_0896c3aaf8a9_16 f = .opposed ↔ Opposed check_0896c3aaf8a9_16 f :=
  opposed_iff _ _
example : probes check_0896c3aaf8a9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第三十二条（节选）　处理结案后，应当向上一级人民政府统计机构报送处理结果。
阶段义务
-/
def check_931a7814ace7_32 : Clause := .duty "处理结案后" "" "向上一级人民政府统计机构报送处理结果"
theorem rule_931a7814ace7_32 (f : Key → Fact) :
    evaluate check_931a7814ace7_32 f = .opposed ↔ Opposed check_931a7814ace7_32 f :=
  opposed_iff _ _
example : probes check_931a7814ace7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第五十三条（节选）　公安机关为老年人办理居民身份证等服务时，应当为行动不便的老年人提供上门采集指纹、拍照、送证等便利服务。
阶段义务
-/
def check_8a406e4094cf_53 : Clause := .duty "公安机关为老年人办理居民身份证等服务时" "" "为行动不便的老年人提供上门采集指纹、拍照、送证等便利服务"
theorem rule_8a406e4094cf_53 (f : Key → Fact) :
    evaluate check_8a406e4094cf_53 f = .opposed ↔ Opposed check_8a406e4094cf_53 f :=
  opposed_iff _ _
example : probes check_8a406e4094cf_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第十三条（节选）　政府投资的航道建设工程竣工验收合格后，应当及时办理竣工财务决算。
阶段义务
-/
def check_ffaa3a4b6ce0_13 : Clause := .duty "政府投资的航道建设工程竣工验收合格后" "" "及时办理竣工财务决算"
theorem rule_ffaa3a4b6ce0_13 (f : Key → Fact) :
    evaluate check_ffaa3a4b6ce0_13 f = .opposed ↔ Opposed check_ffaa3a4b6ce0_13 f :=
  opposed_iff _ _
example : probes check_ffaa3a4b6ce0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第八条（节选）　育种单位提供新蚕品种时，应当提供品种性状及饲养技术等资料。
阶段义务
-/
def check_d25c6b33b03c_8 : Clause := .duty "育种单位提供新蚕品种时" "" "提供品种性状及饲养技术等资料"
theorem rule_d25c6b33b03c_8 (f : Key → Fact) :
    evaluate check_d25c6b33b03c_8 f = .opposed ↔ Opposed check_d25c6b33b03c_8 f :=
  opposed_iff _ _
example : probes check_d25c6b33b03c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十二条（节选）　现场计量交易时，应当明示计量操作过程和计量器具显示的量值。
阶段义务
-/
def check_1cb93e0d50bb_22 : Clause := .duty "现场计量交易时" "" "明示计量操作过程和计量器具显示的量值"
theorem rule_1cb93e0d50bb_22 (f : Key → Fact) :
    evaluate check_1cb93e0d50bb_22 f = .opposed ↔ Opposed check_1cb93e0d50bb_22 f :=
  opposed_iff _ _
example : probes check_1cb93e0d50bb_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十八条（节选）　审计机关实施审计或者专项审计调查后，应当依法向被审计单位出具审计报告或者专项审计调查报告。
阶段义务
-/
def check_1efee7485f97_28 : Clause := .duty "审计机关实施审计或者专项审计调查后" "" "依法向被审计单位出具审计报告或者专项审计调查报告"
theorem rule_1efee7485f97_28 (f : Key → Fact) :
    evaluate check_1efee7485f97_28 f = .opposed ↔ Opposed check_1efee7485f97_28 f :=
  opposed_iff _ _
example : probes check_1efee7485f97_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第五十八条（节选）　省、泸州市制定涉及赤水河流域的地方性法规、政府规章时，应当加强与邻省有关方面在立项、起草、调研、论证和实施等各个环节的沟通与协作。
阶段义务
-/
def check_f328f43bb027_58 : Clause := .duty "省、泸州市制定涉及赤水河流域的地方性法规、政府规章时" "" "加强与邻省有关方面在立项、起草、调研、论证和实施等各个环节的沟通与协作"
theorem rule_f328f43bb027_58 (f : Key → Fact) :
    evaluate check_f328f43bb027_58 f = .opposed ↔ Opposed check_f328f43bb027_58 f :=
  opposed_iff _ _
example : probes check_f328f43bb027_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十二条（节选）　县级以上地方人民政府及有关部门接到辐射事故报告后，应当及时启动应急预案。
阶段义务
-/
def check_a693e8884dc3_32 : Clause := .duty "县级以上地方人民政府及有关部门接到辐射事故报告后" "" "及时启动应急预案"
theorem rule_a693e8884dc3_32 (f : Key → Fact) :
    evaluate check_a693e8884dc3_32 f = .opposed ↔ Opposed check_a693e8884dc3_32 f :=
  opposed_iff _ _
example : probes check_a693e8884dc3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第十九条（节选）　未经许可，不得擅自从事危险货物运输。
批准或同意等前提
-/
def check_64d4165d6897_19 : Clause := .ban "未经许可" "" "擅自从事危险货物运输"
theorem rule_64d4165d6897_19 (f : Key → Fact) :
    evaluate check_64d4165d6897_19 f = .opposed ↔ Opposed check_64d4165d6897_19 f :=
  opposed_iff _ _
example : probes check_64d4165d6897_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第四十一条（节选）　对危险货物运输车辆进行维修作业时，机动车维修经营者应当做好安全防护工作。
阶段义务
-/
def check_64d4165d6897_41 : Clause := .duty "对危险货物运输车辆进行维修作业时" "机动车维修经营者" "做好安全防护工作"
theorem rule_64d4165d6897_41 (f : Key → Fact) :
    evaluate check_64d4165d6897_41 f = .opposed ↔ Opposed check_64d4165d6897_41 f :=
  opposed_iff _ _
example : probes check_64d4165d6897_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第二十三条（节选）　已获批准的上述建设项目因性质、规模、地点等重大事项变动时，应当及时办理变更手续。
阶段义务
-/
def check_5cd03b01ac95_23 : Clause := .duty "已获批准的上述建设项目因性质、规模、地点等重大事项变动时" "" "及时办理变更手续"
theorem rule_5cd03b01ac95_23 (f : Key → Fact) :
    evaluate check_5cd03b01ac95_23 f = .opposed ↔ Opposed check_5cd03b01ac95_23 f :=
  opposed_iff _ _
example : probes check_5cd03b01ac95_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第十条（节选）　重点保护野生植物的生长受到危害时，野生植物保护主管部门应当会同其他有关部门调查并依法处理。
阶段义务
-/
def check_8672e15a2269_10 : Clause := .duty "重点保护野生植物的生长受到危害时" "野生植物保护主管部门" "会同其他有关部门调查并依法处理"
theorem rule_8672e15a2269_10 (f : Key → Fact) :
    evaluate check_8672e15a2269_10 f = .opposed ↔ Opposed check_8672e15a2269_10 f :=
  opposed_iff _ _
example : probes check_8672e15a2269_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第十三条（节选）　野生植物保护主管部门发放采集证后，应当抄送生态环境主管部门备案。
阶段义务
-/
def check_8672e15a2269_13 : Clause := .duty "野生植物保护主管部门发放采集证后" "" "抄送生态环境主管部门备案"
theorem rule_8672e15a2269_13 (f : Key → Fact) :
    evaluate check_8672e15a2269_13 f = .opposed ↔ Opposed check_8672e15a2269_13 f :=
  opposed_iff _ _
example : probes check_8672e15a2269_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第十六条（节选）　铁路建设工程竣工前，铁路建设单位或者施工单位应当清除危害铁路安全的弃土、便道、临时建（构）筑物和其他有关设施。
阶段义务
-/
def check_48c372b2187b_16 : Clause := .duty "铁路建设工程竣工前" "铁路建设单位或者施工单位" "清除危害铁路安全的弃土、便道、临时建（构）筑物和其他有关设施"
theorem rule_48c372b2187b_16 (f : Key → Fact) :
    evaluate check_48c372b2187b_16 f = .opposed ↔ Opposed check_48c372b2187b_16 f :=
  opposed_iff _ _
example : probes check_48c372b2187b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第十一条（节选）　在避险转移过程中，组织、参加避险转移的工作人员应当做好自身安全防护。
阶段义务
-/
def check_56826fc4c561_11 : Clause := .duty "在避险转移过程中" "组织、参加避险转移的工作人员" "做好自身安全防护"
theorem rule_56826fc4c561_11 (f : Key → Fact) :
    evaluate check_56826fc4c561_11 f = .opposed ↔ Opposed check_56826fc4c561_11 f :=
  opposed_iff _ _
example : probes check_56826fc4c561_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第十二条（节选）　灾害威胁解除前，已避险转移人员不得擅自返回受威胁区域。
阶段禁止
-/
def check_56826fc4c561_12 : Clause := .ban "灾害威胁解除前" "已避险转移人员" "擅自返回受威胁区域"
theorem rule_56826fc4c561_12 (f : Key → Fact) :
    evaluate check_56826fc4c561_12 f = .opposed ↔ Opposed check_56826fc4c561_12 f :=
  opposed_iff _ _
example : probes check_56826fc4c561_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第二十八条（节选）　县级以上劳动保障部门在劳动年检时，应当督促未签订集体合同的企业与职工平等协商签订集体合同。
阶段义务
-/
def check_88b13df21348_28 : Clause := .duty "县级以上劳动保障部门在劳动年检时" "" "督促未签订集体合同的企业与职工平等协商签订集体合同"
theorem rule_88b13df21348_28 (f : Key → Fact) :
    evaluate check_88b13df21348_28 f = .opposed ↔ Opposed check_88b13df21348_28 f :=
  opposed_iff _ _
example : probes check_88b13df21348_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第十九条（节选）　县级以上地方人民政府及其有关部门在本级人民代表大会举行会议时，应当向本级人民代表大会代表解读预算草案和上一年预算执行情况报告的相关内容。
阶段义务
-/
def check_d224da2c6165_19 : Clause := .duty "县级以上地方人民政府及其有关部门在本级人民代表大会举行会议时" "" "向本级人民代表大会代表解读预算草案和上一年预算执行情况报告的相关内容"
theorem rule_d224da2c6165_19 (f : Key → Fact) :
    evaluate check_d224da2c6165_19 f = .opposed ↔ Opposed check_d224da2c6165_19 f :=
  opposed_iff _ _
example : probes check_d224da2c6165_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二十条（节选）　审查结果报告经本级人民代表大会主席团通过后，应当印发本级人民代表大会代表。
阶段义务
-/
def check_d224da2c6165_20 : Clause := .duty "审查结果报告经本级人民代表大会主席团通过后" "" "印发本级人民代表大会代表"
theorem rule_d224da2c6165_20 (f : Key → Fact) :
    evaluate check_d224da2c6165_20 f = .opposed ↔ Opposed check_d224da2c6165_20 f :=
  opposed_iff _ _
example : probes check_d224da2c6165_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二十二条（节选）　每年六月至九月期间，县级以上地方人民政府应当向本级人民代表大会常务委员会报告本年度上一阶段预算执行情况。
阶段义务
-/
def check_d224da2c6165_22 : Clause := .duty "每年六月至九月期间" "县级以上地方人民政府" "向本级人民代表大会常务委员会报告本年度上一阶段预算执行情况"
theorem rule_d224da2c6165_22 (f : Key → Fact) :
    evaluate check_d224da2c6165_22 f = .opposed ↔ Opposed check_d224da2c6165_22 f :=
  opposed_iff _ _
example : probes check_d224da2c6165_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四十四条（节选）　县级以上地方人民代表大会常务委员会审查和批准本级人民政府上一年度决算草案时，应当听取和审议本级人民政府关于上一年度预算执行和其他财政收支的审计工作报告。
阶段义务
-/
def check_d224da2c6165_44 : Clause := .duty "县级以上地方人民代表大会常务委员会审查和批准本级人民政府上一年度决算草案时" "" "听取和审议本级人民政府关于上一年度预算执行和其他财政收支的审计工作报告"
theorem rule_d224da2c6165_44 (f : Key → Fact) :
    evaluate check_d224da2c6165_44 f = .opposed ↔ Opposed check_d224da2c6165_44 f :=
  opposed_iff _ _
example : probes check_d224da2c6165_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第五十三条（节选）　规范性文件出台后，应当依法报送本级人民代表大会常务委员会备案。
阶段义务
-/
def check_d224da2c6165_53 : Clause := .duty "规范性文件出台后" "" "依法报送本级人民代表大会常务委员会备案"
theorem rule_d224da2c6165_53 (f : Key → Fact) :
    evaluate check_d224da2c6165_53 f = .opposed ↔ Opposed check_d224da2c6165_53 f :=
  opposed_iff _ _
example : probes check_d224da2c6165_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第五十五条（节选）　报送备案时，应当附本级人民代表大会及其常务委员会有关预算审查机构提出的相关审查结果报告或者审查意见。
阶段义务
-/
def check_d224da2c6165_55 : Clause := .duty "报送备案时" "" "附本级人民代表大会及其常务委员会有关预算审查机构提出的相关审查结果报告或者审查意见"
theorem rule_d224da2c6165_55 (f : Key → Fact) :
    evaluate check_d224da2c6165_55 f = .opposed ↔ Opposed check_d224da2c6165_55 f :=
  opposed_iff _ _
example : probes check_d224da2c6165_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第四十六条（节选）　县级人民政府市场监督管理部门收到备案材料后，应当向食品小经营店发放备案证并书面告知从事食品经营的风险控制要点及注意事项。
阶段义务
-/
def check_d040942681ff_46 : Clause := .duty "县级人民政府市场监督管理部门收到备案材料后" "" "向食品小经营店发放备案证并书面告知从事食品经营的风险控制要点及注意事项"
theorem rule_d040942681ff_46 (f : Key → Fact) :
    evaluate check_d040942681ff_46 f = .opposed ↔ Opposed check_d040942681ff_46 f :=
  opposed_iff _ _
example : probes check_d040942681ff_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第三十一条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等部门。
阶段义务
-/
def check_9a7ad601dfb4_31 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等部门"
theorem rule_9a7ad601dfb4_31 (f : Key → Fact) :
    evaluate check_9a7ad601dfb4_31 f = .opposed ↔ Opposed check_9a7ad601dfb4_31 f :=
  opposed_iff _ _
example : probes check_9a7ad601dfb4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
