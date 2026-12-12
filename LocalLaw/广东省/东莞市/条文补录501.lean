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

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第十五条（节选）　立法建议项目列入市人民代表大会常务委员会立法规划和年度立法计划前，应当进行论证。
阶段义务
-/
def check_77da23ff9927_15 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会立法规划和年度立法计划前" "" "进行论证"
theorem rule_77da23ff9927_15 (f : Key → Fact) :
    evaluate check_77da23ff9927_15 f = .opposed ↔ Opposed check_77da23ff9927_15 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四十条（节选）　市人民代表大会常务委员会收到提请审议的地方性法规案后，应当由有关的专门委员会提出审议意见或者由常务委员会有关的工作机构提出初步审查意见。
阶段义务
-/
def check_77da23ff9927_40 : Clause := .duty "市人民代表大会常务委员会收到提请审议的地方性法规案后" "" "由有关的专门委员会提出审议意见或者由常务委员会有关的工作机构提出初步审查意见"
theorem rule_77da23ff9927_40 (f : Key → Fact) :
    evaluate check_77da23ff9927_40 f = .opposed ↔ Opposed check_77da23ff9927_40 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四十三条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_77da23ff9927_43 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_77da23ff9927_43 (f : Key → Fact) :
    evaluate check_77da23ff9927_43 f = .opposed ↔ Opposed check_77da23ff9927_43 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第五十二条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_77da23ff9927_52 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_77da23ff9927_52 (f : Key → Fact) :
    evaluate check_77da23ff9927_52 f = .opposed ↔ Opposed check_77da23ff9927_52 f :=
  opposed_iff _ _
example : probes check_77da23ff9927_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第二十二条（节选）　对不易保管的物品依法实施查封、扣押时，城市管理综合执法部门应当告知当事人在三日内到指定地点接受调查和处理。
阶段义务
-/
def check_ddb2befdfc25_22 : Clause := .duty "对不易保管的物品依法实施查封、扣押时" "城市管理综合执法部门" "告知当事人在三日内到指定地点接受调查和处理"
theorem rule_ddb2befdfc25_22 (f : Key → Fact) :
    evaluate check_ddb2befdfc25_22 f = .opposed ↔ Opposed check_ddb2befdfc25_22 f :=
  opposed_iff _ _
example : probes check_ddb2befdfc25_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第二十一条（节选）　在有效处置之前，应当采取设置安全警示标志、护栏等临时防护措施。
阶段义务
-/
def check_fa0e74f8f417_21 : Clause := .duty "在有效处置之前" "" "采取设置安全警示标志、护栏等临时防护措施"
theorem rule_fa0e74f8f417_21 (f : Key → Fact) :
    evaluate check_fa0e74f8f417_21 f = .opposed ↔ Opposed check_fa0e74f8f417_21 f :=
  opposed_iff _ _
example : probes check_fa0e74f8f417_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十条（节选）　厨余垃圾移交时，厨余垃圾收集、运输单位和处置单位应当对厨余垃圾的种类、数量进行核对确认。
阶段义务
-/
def check_fa0e74f8f417_30 : Clause := .duty "厨余垃圾移交时" "厨余垃圾收集、运输单位和处置单位" "对厨余垃圾的种类、数量进行核对确认"
theorem rule_fa0e74f8f417_30 (f : Key → Fact) :
    evaluate check_fa0e74f8f417_30 f = .opposed ↔ Opposed check_fa0e74f8f417_30 f :=
  opposed_iff _ _
example : probes check_fa0e74f8f417_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第十三条（节选）　未经许可，任何单位和个人不得设置。
批准或同意等前提
-/
def check_4e484efeb2e1_13 : Clause := .ban "未经许可" "任何单位和个人" "设置"
theorem rule_4e484efeb2e1_13 (f : Key → Fact) :
    evaluate check_4e484efeb2e1_13 f = .opposed ↔ Opposed check_4e484efeb2e1_13 f :=
  opposed_iff _ _
example : probes check_4e484efeb2e1_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第三十三条（节选）　有关部门制定教育培训、就业创业、享受社会服务等方面有关政策时，应当将文明示范行为记录作为优惠、奖励的参考。
阶段义务
-/
def check_c6ed0a405891_33 : Clause := .duty "有关部门制定教育培训、就业创业、享受社会服务等方面有关政策时" "" "将文明示范行为记录作为优惠、奖励的参考"
theorem rule_c6ed0a405891_33 (f : Key → Fact) :
    evaluate check_c6ed0a405891_33 f = .opposed ↔ Opposed check_c6ed0a405891_33 f :=
  opposed_iff _ _
example : probes check_c6ed0a405891_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第二十条（节选）　镇人民政府（街道办事处）在收到市气象部门发布的灾害性天气警报和气象灾害预警信号后，应当及时向辖区公众传播。
阶段义务
-/
def check_5b537ffb3585_20 : Clause := .duty "镇人民政府（街道办事处）在收到市气象部门发布的灾害性天气警报和气象灾害预警信号后" "" "及时向辖区公众传播"
theorem rule_5b537ffb3585_20 (f : Key → Fact) :
    evaluate check_5b537ffb3585_20 f = .opposed ↔ Opposed check_5b537ffb3585_20 f :=
  opposed_iff _ _
example : probes check_5b537ffb3585_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十五条（节选）　生产建设项目主管部门对生产建设项目进行监督检查时，应当同时检查水土保持方案的落实情况。
阶段义务
-/
def check_de37a1221e66_25 : Clause := .duty "生产建设项目主管部门对生产建设项目进行监督检查时" "" "同时检查水土保持方案的落实情况"
theorem rule_de37a1221e66_25 (f : Key → Fact) :
    evaluate check_de37a1221e66_25 f = .opposed ↔ Opposed check_de37a1221e66_25 f :=
  opposed_iff _ _
example : probes check_de37a1221e66_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第五十条（节选）　物业出现安全隐患危及公共利益时，物业维修养护责任人应当立即采取措施消除安全隐患。
阶段义务
-/
def check_0c0536d35958_50 : Clause := .duty "物业出现安全隐患危及公共利益时" "物业维修养护责任人" "立即采取措施消除安全隐患"
theorem rule_0c0536d35958_50 (f : Key → Fact) :
    evaluate check_0c0536d35958_50 f = .opposed ↔ Opposed check_0c0536d35958_50 f :=
  opposed_iff _ _
example : probes check_0c0536d35958_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第二十条（节选）　零散工业废水处理单位与零散工业废水产生单位签订零散工业废水转移处理协议时，应当检测零散工业废水是否符合双方约定的转移处理水质要求。
阶段义务
-/
def check_5075cc15ef91_20 : Clause := .duty "零散工业废水处理单位与零散工业废水产生单位签订零散工业废水转移处理协议时" "" "检测零散工业废水是否符合双方约定的转移处理水质要求"
theorem rule_5075cc15ef91_20 (f : Key → Fact) :
    evaluate check_5075cc15ef91_20 f = .opposed ↔ Opposed check_5075cc15ef91_20 f :=
  opposed_iff _ _
example : probes check_5075cc15ef91_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第十八条（节选）　饮用水源保护区报经批准后，市人民政府应当公布饮用水源保护区的具体范围、地理界线和保护措施。
阶段义务
-/
def check_9e981f3d65a4_18 : Clause := .duty "饮用水源保护区报经批准后" "市人民政府" "公布饮用水源保护区的具体范围、地理界线和保护措施"
theorem rule_9e981f3d65a4_18 (f : Key → Fact) :
    evaluate check_9e981f3d65a4_18 f = .opposed ↔ Opposed check_9e981f3d65a4_18 f :=
  opposed_iff _ _
example : probes check_9e981f3d65a4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
