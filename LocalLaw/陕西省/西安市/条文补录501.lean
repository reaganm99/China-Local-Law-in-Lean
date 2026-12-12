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

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第十三条（节选）　急救中心受理呼救信息后，应当在5分钟内派出救护人员和救护车。
阶段义务
-/
def check_c93f040a9dc9_13 : Clause := .duty "急救中心受理呼救信息后" "" "在5分钟内派出救护人员和救护车"
theorem rule_c93f040a9dc9_13 (f : Key → Fact) :
    evaluate check_c93f040a9dc9_13 f = .opposed ↔ Opposed check_c93f040a9dc9_13 f :=
  opposed_iff _ _
example : probes check_c93f040a9dc9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第十七条（节选）　其他单位和个人在接到急救求援信息后，应当全力给予配合、援助。
阶段义务
-/
def check_c93f040a9dc9_17 : Clause := .duty "其他单位和个人在接到急救求援信息后" "" "全力给予配合、援助"
theorem rule_c93f040a9dc9_17 (f : Key → Fact) :
    evaluate check_c93f040a9dc9_17 f = .opposed ↔ Opposed check_c93f040a9dc9_17 f :=
  opposed_iff _ _
example : probes check_c93f040a9dc9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第二十八条（节选）　对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_277ff1d04d15_28 : Clause := .duty "对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_277ff1d04d15_28 (f : Key → Fact) :
    evaluate check_277ff1d04d15_28 f = .opposed ↔ Opposed check_277ff1d04d15_28 f :=
  opposed_iff _ _
example : probes check_277ff1d04d15_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第三十条（节选）　房屋征收主管部门、土地储备机构在实施房屋征收或者土地储备时，应当就征收或者储备范围内的一般不可移动文物保护征求同级文物行政部门或者开发区管理委员会的意见。
阶段义务
-/
def check_01dfc3440344_30 : Clause := .duty "房屋征收主管部门、土地储备机构在实施房屋征收或者土地储备时" "" "就征收或者储备范围内的一般不可移动文物保护征求同级文物行政部门或者开发区管理委员会的意见"
theorem rule_01dfc3440344_30 (f : Key → Fact) :
    evaluate check_01dfc3440344_30 f = .opposed ↔ Opposed check_01dfc3440344_30 f :=
  opposed_iff _ _
example : probes check_01dfc3440344_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第二十六条（节选）　受伤害学生的父母或者其他监护人、参加伤害事故处理的其他人在伤害事故处理过程中，不得扰乱学校正常的教育教学秩序。
阶段禁止
-/
def check_143a44566586_26 : Clause := .ban "受伤害学生的父母或者其他监护人、参加伤害事故处理的其他人在伤害事故处理过程中" "" "扰乱学校正常的教育教学秩序"
theorem rule_143a44566586_26 (f : Key → Fact) :
    evaluate check_143a44566586_26 f = .opposed ↔ Opposed check_143a44566586_26 f :=
  opposed_iff _ _
example : probes check_143a44566586_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第五十一条（节选）　对企业作出2万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_fbb1087d55a0_51 : Clause := .duty "对企业作出2万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_fbb1087d55a0_51 (f : Key → Fact) :
    evaluate check_fbb1087d55a0_51 f = .opposed ↔ Opposed check_fbb1087d55a0_51 f :=
  opposed_iff _ _
example : probes check_fbb1087d55a0_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第十六条（节选）　竣工验收时，应当通知交通运输主管部门参加。
阶段义务
-/
def check_deb1de553f84_16 : Clause := .duty "竣工验收时" "" "通知交通运输主管部门参加"
theorem rule_deb1de553f84_16 (f : Key → Fact) :
    evaluate check_deb1de553f84_16 f = .opposed ↔ Opposed check_deb1de553f84_16 f :=
  opposed_iff _ _
example : probes check_deb1de553f84_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第五十九条（节选）　交通运输主管部门对个人作出五千元以上罚款、对单位作出二万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_64a2967834fa_59 : Clause := .duty "交通运输主管部门对个人作出五千元以上罚款、对单位作出二万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_64a2967834fa_59 (f : Key → Fact) :
    evaluate check_64a2967834fa_59 f = .opposed ↔ Opposed check_64a2967834fa_59 f :=
  opposed_iff _ _
example : probes check_64a2967834fa_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第二十一条（节选）　作出十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_24c136789d16_21 : Clause := .duty "作出十万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_24c136789d16_21 (f : Key → Fact) :
    evaluate check_24c136789d16_21 f = .opposed ↔ Opposed check_24c136789d16_21 f :=
  opposed_iff _ _
example : probes check_24c136789d16_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第四十条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_3c64ec771c33_40 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_3c64ec771c33_40 (f : Key → Fact) :
    evaluate check_3c64ec771c33_40 f = .opposed ↔ Opposed check_3c64ec771c33_40 f :=
  opposed_iff _ _
example : probes check_3c64ec771c33_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十一条（节选）　建设单位申请办理建设工程施工许可手续时，应当与城建档案馆签订建设工程档案报送责任书。
阶段义务
-/
def check_9c186aef0df5_21 : Clause := .duty "建设单位申请办理建设工程施工许可手续时" "" "与城建档案馆签订建设工程档案报送责任书"
theorem rule_9c186aef0df5_21 (f : Key → Fact) :
    evaluate check_9c186aef0df5_21 f = .opposed ↔ Opposed check_9c186aef0df5_21 f :=
  opposed_iff _ _
example : probes check_9c186aef0df5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十三条（节选）　建设工程竣工前，建设单位应当提请城建档案馆对建设工程档案材料进行预验收。
阶段义务
-/
def check_9c186aef0df5_23 : Clause := .duty "建设工程竣工前" "建设单位" "提请城建档案馆对建设工程档案材料进行预验收"
theorem rule_9c186aef0df5_23 (f : Key → Fact) :
    evaluate check_9c186aef0df5_23 f = .opposed ↔ Opposed check_9c186aef0df5_23 f :=
  opposed_iff _ _
example : probes check_9c186aef0df5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十五条（节选）　负责建设工程竣工验收备案的部门办理备案手续时，应当查验建设工程档案接收证明书。
阶段义务
-/
def check_9c186aef0df5_25 : Clause := .duty "负责建设工程竣工验收备案的部门办理备案手续时" "" "查验建设工程档案接收证明书"
theorem rule_9c186aef0df5_25 (f : Key → Fact) :
    evaluate check_9c186aef0df5_25 f = .opposed ↔ Opposed check_9c186aef0df5_25 f :=
  opposed_iff _ _
example : probes check_9c186aef0df5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第十二条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_c9ea1e6622f2_12 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_c9ea1e6622f2_12 (f : Key → Fact) :
    evaluate check_c9ea1e6622f2_12 f = .opposed ↔ Opposed check_c9ea1e6622f2_12 f :=
  opposed_iff _ _
example : probes check_c9ea1e6622f2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第六十条（节选）　城市管理部门对在建违法建设的单位或者个人下发停工通知时，应当同时向供电、供水、供气等有关部门发出协助通知。
阶段义务
-/
def check_c9ea1e6622f2_60 : Clause := .duty "城市管理部门对在建违法建设的单位或者个人下发停工通知时" "" "同时向供电、供水、供气等有关部门发出协助通知"
theorem rule_c9ea1e6622f2_60 (f : Key → Fact) :
    evaluate check_c9ea1e6622f2_60 f = .opposed ↔ Opposed check_c9ea1e6622f2_60 f :=
  opposed_iff _ _
example : probes check_c9ea1e6622f2_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第三十二条（节选）　城市供水企业的供水设施在运行中发生故障时，应当在接报后立即组织抢修。
阶段义务
-/
def check_ae05c865e4a8_32 : Clause := .duty "城市供水企业的供水设施在运行中发生故障时" "" "在接报后立即组织抢修"
theorem rule_ae05c865e4a8_32 (f : Key → Fact) :
    evaluate check_ae05c865e4a8_32 f = .opposed ↔ Opposed check_ae05c865e4a8_32 f :=
  opposed_iff _ _
example : probes check_ae05c865e4a8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第五十四条（节选）　对公民作出五千元以上罚款、对法人或其他组织作出五万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_ae05c865e4a8_54 : Clause := .duty "对公民作出五千元以上罚款、对法人或其他组织作出五万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_ae05c865e4a8_54 (f : Key → Fact) :
    evaluate check_ae05c865e4a8_54 f = .opposed ↔ Opposed check_ae05c865e4a8_54 f :=
  opposed_iff _ _
example : probes check_ae05c865e4a8_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十九条（节选）　房屋装饰装修或者维修时，房屋使用安全责任人、使用人、施工人员应当接受利害关系人、物业服务企业或者其他管理人、居民委员会的现场察看。
阶段义务
-/
def check_6308d9e71cf0_19 : Clause := .duty "房屋装饰装修或者维修时" "房屋使用安全责任人、使用人、施工人员" "接受利害关系人、物业服务企业或者其他管理人、居民委员会的现场察看"
theorem rule_6308d9e71cf0_19 (f : Key → Fact) :
    evaluate check_6308d9e71cf0_19 f = .opposed ↔ Opposed check_6308d9e71cf0_19 f :=
  opposed_iff _ _
example : probes check_6308d9e71cf0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第三十六条（节选）　危险房屋在治理期间或者恢复正常使用前，房屋使用安全责任人不得将其出租、出借。
阶段禁止
-/
def check_6308d9e71cf0_36 : Clause := .ban "危险房屋在治理期间或者恢复正常使用前" "房屋使用安全责任人" "将其出租、出借"
theorem rule_6308d9e71cf0_36 (f : Key → Fact) :
    evaluate check_6308d9e71cf0_36 f = .opposed ↔ Opposed check_6308d9e71cf0_36 f :=
  opposed_iff _ _
example : probes check_6308d9e71cf0_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第五十六条（节选）　对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_6308d9e71cf0_56 : Clause := .duty "对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_6308d9e71cf0_56 (f : Key → Fact) :
    evaluate check_6308d9e71cf0_56 f = .opposed ↔ Opposed check_6308d9e71cf0_56 f :=
  opposed_iff _ _
example : probes check_6308d9e71cf0_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第四十七条（节选）　对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_c71cad8116bb_47 : Clause := .duty "对个人作出五千元以上罚款、对单位作出五万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_c71cad8116bb_47 (f : Key → Fact) :
    evaluate check_c71cad8116bb_47 f = .opposed ↔ Opposed check_c71cad8116bb_47 f :=
  opposed_iff _ _
example : probes check_c71cad8116bb_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第十九条（节选）　资源规划主管部门在核定建设工程项目用地位置和界线时，应当兼顾管线安全和树木生长需要。
阶段义务
-/
def check_b6800c02fabb_19 : Clause := .duty "资源规划主管部门在核定建设工程项目用地位置和界线时" "" "兼顾管线安全和树木生长需要"
theorem rule_b6800c02fabb_19 (f : Key → Fact) :
    evaluate check_b6800c02fabb_19 f = .opposed ↔ Opposed check_b6800c02fabb_19 f :=
  opposed_iff _ _
example : probes check_b6800c02fabb_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第四十七条（节选）　对个人作出三千元以上罚款、对单位作出三万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_b6800c02fabb_47 : Clause := .duty "对个人作出三千元以上罚款、对单位作出三万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_b6800c02fabb_47 (f : Key → Fact) :
    evaluate check_b6800c02fabb_47 f = .opposed ↔ Opposed check_b6800c02fabb_47 f :=
  opposed_iff _ _
example : probes check_b6800c02fabb_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第六条（节选）　执法人员实施行政处罚时，应当持有效执法证件。
阶段义务
-/
def check_8b2372de0ece_6 : Clause := .duty "执法人员实施行政处罚时" "" "持有效执法证件"
theorem rule_8b2372de0ece_6 (f : Key → Fact) :
    evaluate check_8b2372de0ece_6 f = .opposed ↔ Opposed check_8b2372de0ece_6 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第二十九条（节选）　规划行政管理部门在建设控制区进行建设工程规划许可时，应当书面征求城市轨道交通管理机构的意见。
阶段义务
-/
def check_8b2372de0ece_29 : Clause := .duty "规划行政管理部门在建设控制区进行建设工程规划许可时" "" "书面征求城市轨道交通管理机构的意见"
theorem rule_8b2372de0ece_29 (f : Key → Fact) :
    evaluate check_8b2372de0ece_29 f = .opposed ↔ Opposed check_8b2372de0ece_29 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第四十二条（节选）　乘车过程中，不得阻碍屏蔽门（安全门）、车门的开启与关闭。
阶段禁止
-/
def check_8b2372de0ece_42 : Clause := .ban "乘车过程中" "" "阻碍屏蔽门（安全门）、车门的开启与关闭"
theorem rule_8b2372de0ece_42 (f : Key → Fact) :
    evaluate check_8b2372de0ece_42 f = .opposed ↔ Opposed check_8b2372de0ece_42 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第十九条（节选）　编制可能对大气环境造成严重污染的开发利用规划或者建设对大气环境有影响的项目时，应当依法进行环境影响评价。
阶段义务
-/
def check_cb6296618fdc_19 : Clause := .duty "编制可能对大气环境造成严重污染的开发利用规划或者建设对大气环境有影响的项目时" "" "依法进行环境影响评价"
theorem rule_cb6296618fdc_19 (f : Key → Fact) :
    evaluate check_cb6296618fdc_19 f = .opposed ↔ Opposed check_cb6296618fdc_19 f :=
  opposed_iff _ _
example : probes check_cb6296618fdc_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第五十四条（节选）　在设计用于商业经营的建筑物时，应当根据需要预留餐饮服务业专用烟道和废气等污染防治设施的安装位置。
阶段义务
-/
def check_cb6296618fdc_54 : Clause := .duty "在设计用于商业经营的建筑物时" "" "根据需要预留餐饮服务业专用烟道和废气等污染防治设施的安装位置"
theorem rule_cb6296618fdc_54 (f : Key → Fact) :
    evaluate check_cb6296618fdc_54 f = .opposed ↔ Opposed check_cb6296618fdc_54 f :=
  opposed_iff _ _
example : probes check_cb6296618fdc_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第六十四条（节选）　对单位作出二万元以上罚款、对个人作出一千元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_d115a318d2bd_64 : Clause := .duty "对单位作出二万元以上罚款、对个人作出一千元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_d115a318d2bd_64 (f : Key → Fact) :
    evaluate check_d115a318d2bd_64 f = .opposed ↔ Opposed check_d115a318d2bd_64 f :=
  opposed_iff _ _
example : probes check_d115a318d2bd_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第三十八条（节选）　有关行政管理部门接到报告后，应当及时到现场检查核实并依法处理。
阶段义务
-/
def check_f4013dba9c85_38 : Clause := .duty "有关行政管理部门接到报告后" "" "及时到现场检查核实并依法处理"
theorem rule_f4013dba9c85_38 (f : Key → Fact) :
    evaluate check_f4013dba9c85_38 f = .opposed ↔ Opposed check_f4013dba9c85_38 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十一条（节选）　施工单位完成合同约定的住宅装饰装修内容后，应当向房屋建筑使用者出具住宅装饰装修工程质量保修书和各类管线竣工图。
阶段义务
-/
def check_f4013dba9c85_41 : Clause := .duty "施工单位完成合同约定的住宅装饰装修内容后" "" "向房屋建筑使用者出具住宅装饰装修工程质量保修书和各类管线竣工图"
theorem rule_f4013dba9c85_41 (f : Key → Fact) :
    evaluate check_f4013dba9c85_41 f = .opposed ↔ Opposed check_f4013dba9c85_41 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十二条（节选）　房地产开发企业交付统一装饰装修的住宅时，应当向房屋买受人提供住宅装饰装修工程竣工图、室内空气质量检测报告和包含住宅装饰装修内容的住宅质量保证书、住宅使用说明书。
阶段义务
-/
def check_f4013dba9c85_42 : Clause := .duty "房地产开发企业交付统一装饰装修的住宅时" "" "向房屋买受人提供住宅装饰装修工程竣工图、室内空气质量检测报告和包含住宅装饰装修内容的住宅质量保证书、住宅使用说明书"
theorem rule_f4013dba9c85_42 (f : Key → Fact) :
    evaluate check_f4013dba9c85_42 f = .opposed ↔ Opposed check_f4013dba9c85_42 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第五十七条（节选）　对个人作出三千元以上罚款、对单位作出三万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_99a294d7202d_57 : Clause := .duty "对个人作出三千元以上罚款、对单位作出三万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_99a294d7202d_57 (f : Key → Fact) :
    evaluate check_99a294d7202d_57 f = .opposed ↔ Opposed check_99a294d7202d_57 f :=
  opposed_iff _ _
example : probes check_99a294d7202d_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第十六条（节选）　改革创新工作完成后，有关单位应当组织效果评估。
阶段义务
-/
def check_9d14d03d1de7_16 : Clause := .duty "改革创新工作完成后" "有关单位" "组织效果评估"
theorem rule_9d14d03d1de7_16 (f : Key → Fact) :
    evaluate check_9d14d03d1de7_16 f = .opposed ↔ Opposed check_9d14d03d1de7_16 f :=
  opposed_iff _ _
example : probes check_9d14d03d1de7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十二条（节选）　市、区、县人民政府、人民法院、人民检察院向本级人民代表大会报告工作时，应当报告改革创新工作。
阶段义务
-/
def check_9d14d03d1de7_22 : Clause := .duty "市、区、县人民政府、人民法院、人民检察院向本级人民代表大会报告工作时" "" "报告改革创新工作"
theorem rule_9d14d03d1de7_22 (f : Key → Fact) :
    evaluate check_9d14d03d1de7_22 f = .opposed ↔ Opposed check_9d14d03d1de7_22 f :=
  opposed_iff _ _
example : probes check_9d14d03d1de7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四十条（节选）　新建公共厕所或者对现有公共厕所进行改造时，应当依照规定增加女厕位。
阶段义务
-/
def check_b941546247ee_40 : Clause := .duty "新建公共厕所或者对现有公共厕所进行改造时" "" "依照规定增加女厕位"
theorem rule_b941546247ee_40 (f : Key → Fact) :
    evaluate check_b941546247ee_40 f = .opposed ↔ Opposed check_b941546247ee_40 f :=
  opposed_iff _ _
example : probes check_b941546247ee_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四十七条（节选）　政务咨询投诉举报机构受理投诉、举报后，应当按照部门职责分工及时移交有关行政管理部门处理。
阶段义务
-/
def check_b941546247ee_47 : Clause := .duty "政务咨询投诉举报机构受理投诉、举报后" "" "按照部门职责分工及时移交有关行政管理部门处理"
theorem rule_b941546247ee_47 (f : Key → Fact) :
    evaluate check_b941546247ee_47 f = .opposed ↔ Opposed check_b941546247ee_47 f :=
  opposed_iff _ _
example : probes check_b941546247ee_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第二十四条（节选）　建设工程竣工后，建设单位应当组织竣工验收。
阶段义务
-/
def check_d93acc19c5bc_24 : Clause := .duty "建设工程竣工后" "建设单位" "组织竣工验收"
theorem rule_d93acc19c5bc_24 (f : Key → Fact) :
    evaluate check_d93acc19c5bc_24 f = .opposed ↔ Opposed check_d93acc19c5bc_24 f :=
  opposed_iff _ _
example : probes check_d93acc19c5bc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第五十二条（节选）　对个人作出二千元以上罚款、对单位作出一万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_d93acc19c5bc_52 : Clause := .duty "对个人作出二千元以上罚款、对单位作出一万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_d93acc19c5bc_52 (f : Key → Fact) :
    evaluate check_d93acc19c5bc_52 f = .opposed ↔ Opposed check_d93acc19c5bc_52 f :=
  opposed_iff _ _
example : probes check_d93acc19c5bc_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第十八条（节选）　市、区县在重点建设项目竣工验收和重大科学技术研究项目鉴定时，应当由项目建设单位和科学技术研究项目单位通知市或者区县的档案主管部门对项目的档案进行验收。
阶段义务
-/
def check_99e3e5a0c876_18 : Clause := .duty "市、区县在重点建设项目竣工验收和重大科学技术研究项目鉴定时" "" "由项目建设单位和科学技术研究项目单位通知市或者区县的档案主管部门对项目的档案进行验收"
theorem rule_99e3e5a0c876_18 (f : Key → Fact) :
    evaluate check_99e3e5a0c876_18 f = .opposed ↔ Opposed check_99e3e5a0c876_18 f :=
  opposed_iff _ _
example : probes check_99e3e5a0c876_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第二十一条（节选）　各单位档案工作人员变动时，必须对管理的档案进行交接。
阶段义务
-/
def check_99e3e5a0c876_21 : Clause := .duty "各单位档案工作人员变动时" "" "对管理的档案进行交接"
theorem rule_99e3e5a0c876_21 (f : Key → Fact) :
    evaluate check_99e3e5a0c876_21 f = .opposed ↔ Opposed check_99e3e5a0c876_21 f :=
  opposed_iff _ _
example : probes check_99e3e5a0c876_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第四十一条（节选）　档案主管部门及其工作人员执行行政处罚时，应当依照法律法规的规定进行。
阶段义务
-/
def check_99e3e5a0c876_41 : Clause := .duty "档案主管部门及其工作人员执行行政处罚时" "" "依照法律法规的规定进行"
theorem rule_99e3e5a0c876_41 (f : Key → Fact) :
    evaluate check_99e3e5a0c876_41 f = .opposed ↔ Opposed check_99e3e5a0c876_41 f :=
  opposed_iff _ _
example : probes check_99e3e5a0c876_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第四十二条（节选）　对单位作出六万元以上罚款、对个人作出三千元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_99e3e5a0c876_42 : Clause := .duty "对单位作出六万元以上罚款、对个人作出三千元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_99e3e5a0c876_42 (f : Key → Fact) :
    evaluate check_99e3e5a0c876_42 f = .opposed ↔ Opposed check_99e3e5a0c876_42 f :=
  opposed_iff _ _
example : probes check_99e3e5a0c876_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第十六条（节选）　资源规划主管部门依法对民用建筑项目进行规划审查时，应当征求住房建设行政主管部门、供热行政主管部门的意见。
阶段义务
-/
def check_954c46650cc6_16 : Clause := .duty "资源规划主管部门依法对民用建筑项目进行规划审查时" "" "征求住房建设行政主管部门、供热行政主管部门的意见"
theorem rule_954c46650cc6_16 (f : Key → Fact) :
    evaluate check_954c46650cc6_16 f = .opposed ↔ Opposed check_954c46650cc6_16 f :=
  opposed_iff _ _
example : probes check_954c46650cc6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第四十二条（节选）　城镇排水管理部门、城市污水处理管理部门和生态环境主管部门接到报告后，应当按照各自职责及时核查处理。
阶段义务
-/
def check_13c7196527c7_42 : Clause := .duty "城镇排水管理部门、城市污水处理管理部门和生态环境主管部门接到报告后" "" "按照各自职责及时核查处理"
theorem rule_13c7196527c7_42 (f : Key → Fact) :
    evaluate check_13c7196527c7_42 f = .opposed ↔ Opposed check_13c7196527c7_42 f :=
  opposed_iff _ _
example : probes check_13c7196527c7_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第四十条（节选）　生态环境主管部门在审批环境影响评价文件前，应当征求同级湿地保护行政主管部门的意见。
阶段义务
-/
def check_216763adea20_40 : Clause := .duty "生态环境主管部门在审批环境影响评价文件前" "" "征求同级湿地保护行政主管部门的意见"
theorem rule_216763adea20_40 (f : Key → Fact) :
    evaluate check_216763adea20_40 f = .opposed ↔ Opposed check_216763adea20_40 f :=
  opposed_iff _ _
example : probes check_216763adea20_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第十条（节选）　未经燃气行政主管部门审查同意，受理许可的部门不得做出许可决定。
批准或同意等前提
-/
def check_4e370f67cd8c_10 : Clause := .ban "未经燃气行政主管部门审查同意" "受理许可的部门" "做出许可决定"
theorem rule_4e370f67cd8c_10 (f : Key → Fact) :
    evaluate check_4e370f67cd8c_10 f = .opposed ↔ Opposed check_4e370f67cd8c_10 f :=
  opposed_iff _ _
example : probes check_4e370f67cd8c_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第五十条（节选）　任何单位和个人发现燃气事故或者事故隐患时，应当立即向燃气经营企业、燃气行政主管部门、开发区管理委员会或者公安、消防救援、市场监管等部门报告。
阶段义务
-/
def check_4e370f67cd8c_50 : Clause := .duty "任何单位和个人发现燃气事故或者事故隐患时" "" "立即向燃气经营企业、燃气行政主管部门、开发区管理委员会或者公安、消防救援、市场监管等部门报告"
theorem rule_4e370f67cd8c_50 (f : Key → Fact) :
    evaluate check_4e370f67cd8c_50 f = .opposed ↔ Opposed check_4e370f67cd8c_50 f :=
  opposed_iff _ _
example : probes check_4e370f67cd8c_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第六十二条（节选）　燃气行政主管部门作出五万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_4e370f67cd8c_62 : Clause := .duty "燃气行政主管部门作出五万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_4e370f67cd8c_62 (f : Key → Fact) :
    evaluate check_4e370f67cd8c_62 f = .opposed ↔ Opposed check_4e370f67cd8c_62 f :=
  opposed_iff _ _
example : probes check_4e370f67cd8c_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第五十九条（节选）　建设单位出售物业时，不得向物业买受人承诺减免物业服务费。
阶段禁止
-/
def check_299bd6a0a564_59 : Clause := .ban "建设单位出售物业时" "" "向物业买受人承诺减免物业服务费"
theorem rule_299bd6a0a564_59 (f : Key → Fact) :
    evaluate check_299bd6a0a564_59 f = .opposed ↔ Opposed check_299bd6a0a564_59 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_59 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第六十一条（节选）　物业服务企业承接物业时，应当与业主委员会办理物业交接手续。
阶段义务
-/
def check_299bd6a0a564_61 : Clause := .duty "物业服务企业承接物业时" "" "与业主委员会办理物业交接手续"
theorem rule_299bd6a0a564_61 (f : Key → Fact) :
    evaluate check_299bd6a0a564_61 f = .opposed ↔ Opposed check_299bd6a0a564_61 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八十条（节选）　建设单位在销售物业时，应当将拟出售、附赠或者出租车位、车库的相关信息在销售场所显著位置公示。
阶段义务
-/
def check_299bd6a0a564_80 : Clause := .duty "建设单位在销售物业时" "" "将拟出售、附赠或者出租车位、车库的相关信息在销售场所显著位置公示"
theorem rule_299bd6a0a564_80 (f : Key → Fact) :
    evaluate check_299bd6a0a564_80 f = .opposed ↔ Opposed check_299bd6a0a564_80 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第九十条（节选）　区县物业管理行政主管部门或者开发区管理委员会收到申请后，应当立即赴现场查勘。
阶段义务
-/
def check_299bd6a0a564_90 : Clause := .duty "区县物业管理行政主管部门或者开发区管理委员会收到申请后" "" "立即赴现场查勘"
theorem rule_299bd6a0a564_90 (f : Key → Fact) :
    evaluate check_299bd6a0a564_90 f = .opposed ↔ Opposed check_299bd6a0a564_90 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_90 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百一十一条（节选）　作出二十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_299bd6a0a564_111 : Clause := .duty "作出二十万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_299bd6a0a564_111 (f : Key → Fact) :
    evaluate check_299bd6a0a564_111 f = .opposed ↔ Opposed check_299bd6a0a564_111 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_111 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第十五条（节选）　在商业经营活动和营业性文化娱乐活动中，不得使用高音喇叭、大功率音响器材或者采用其他发出高噪声的方法招揽顾客。
阶段禁止
-/
def check_0ca721803c3d_15 : Clause := .ban "在商业经营活动和营业性文化娱乐活动中" "" "使用高音喇叭、大功率音响器材或者采用其他发出高噪声的方法招揽顾客"
theorem rule_0ca721803c3d_15 (f : Key → Fact) :
    evaluate check_0ca721803c3d_15 f = .opposed ↔ Opposed check_0ca721803c3d_15 f :=
  opposed_iff _ _
example : probes check_0ca721803c3d_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第七十六条（节选）　城市管理部门对单位作出十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_bd90f033091b_76 : Clause := .duty "城市管理部门对单位作出十万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_bd90f033091b_76 (f : Key → Fact) :
    evaluate check_bd90f033091b_76 f = .opposed ↔ Opposed check_bd90f033091b_76 f :=
  opposed_iff _ _
example : probes check_bd90f033091b_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第十七条（节选）　人民法院拍卖、变卖被执行人财产时，应当协助税务机关依法征收该财产在交易过程中被执行人应缴纳的税款。
阶段义务
-/
def check_a364d2d0eba5_17 : Clause := .duty "人民法院拍卖、变卖被执行人财产时" "" "协助税务机关依法征收该财产在交易过程中被执行人应缴纳的税款"
theorem rule_a364d2d0eba5_17 (f : Key → Fact) :
    evaluate check_a364d2d0eba5_17 f = .opposed ↔ Opposed check_a364d2d0eba5_17 f :=
  opposed_iff _ _
example : probes check_a364d2d0eba5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第八条（节选）　上道路行驶时，应当悬挂非机动车号牌。
阶段义务
-/
def check_7a974c3dd5b4_8 : Clause := .duty "上道路行驶时" "" "悬挂非机动车号牌"
theorem rule_7a974c3dd5b4_8 (f : Key → Fact) :
    evaluate check_7a974c3dd5b4_8 f = .opposed ↔ Opposed check_7a974c3dd5b4_8 f :=
  opposed_iff _ _
example : probes check_7a974c3dd5b4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二十六条（节选）　资源规划行政管理部门在审批城市道路沿线的大型建筑以及其他重大建设项目时，应当会同公安机关交通管理部门进行交通影响评价审查。
阶段义务
-/
def check_7a974c3dd5b4_26 : Clause := .duty "资源规划行政管理部门在审批城市道路沿线的大型建筑以及其他重大建设项目时" "" "会同公安机关交通管理部门进行交通影响评价审查"
theorem rule_7a974c3dd5b4_26 (f : Key → Fact) :
    evaluate check_7a974c3dd5b4_26 f = .opposed ↔ Opposed check_7a974c3dd5b4_26 f :=
  opposed_iff _ _
example : probes check_7a974c3dd5b4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第三十条（节选）　车辆遇有警车、消防车、救护车、工程救险车执行紧急任务时，应当主动让行。
阶段义务
-/
def check_7a974c3dd5b4_30 : Clause := .duty "车辆遇有警车、消防车、救护车、工程救险车执行紧急任务时" "" "主动让行"
theorem rule_7a974c3dd5b4_30 (f : Key → Fact) :
    evaluate check_7a974c3dd5b4_30 f = .opposed ↔ Opposed check_7a974c3dd5b4_30 f :=
  opposed_iff _ _
example : probes check_7a974c3dd5b4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四十九条（节选）　家禽、家畜以及宠物在道路上通行时，应当由管理人看管。
阶段义务
-/
def check_7a974c3dd5b4_49 : Clause := .duty "家禽、家畜以及宠物在道路上通行时" "" "由管理人看管"
theorem rule_7a974c3dd5b4_49 (f : Key → Fact) :
    evaluate check_7a974c3dd5b4_49 f = .opposed ↔ Opposed check_7a974c3dd5b4_49 f :=
  opposed_iff _ _
example : probes check_7a974c3dd5b4_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第十二条（节选）　负责建设项目审批的部门在审查集中供热工程项目申请时，应当征求集中供热行政主管部门的意见。
阶段义务
-/
def check_e4c0864c3966_12 : Clause := .duty "负责建设项目审批的部门在审查集中供热工程项目申请时" "" "征求集中供热行政主管部门的意见"
theorem rule_e4c0864c3966_12 (f : Key → Fact) :
    evaluate check_e4c0864c3966_12 f = .opposed ↔ Opposed check_e4c0864c3966_12 f :=
  opposed_iff _ _
example : probes check_e4c0864c3966_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第四十四条（节选）　用户变更用热面积、用热量、用热性质等供用热合同约定的事项时，应当与供热企业协商确定。
阶段义务
-/
def check_e4c0864c3966_44 : Clause := .duty "用户变更用热面积、用热量、用热性质等供用热合同约定的事项时" "" "与供热企业协商确定"
theorem rule_e4c0864c3966_44 (f : Key → Fact) :
    evaluate check_e4c0864c3966_44 f = .opposed ↔ Opposed check_e4c0864c3966_44 f :=
  opposed_iff _ _
example : probes check_e4c0864c3966_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第五十八条（节选）　建设工程开工前，建设单位应当向地下供热管网资料的保存单位查明地下供热管网的相关情况。
阶段义务
-/
def check_e4c0864c3966_58 : Clause := .duty "建设工程开工前" "建设单位" "向地下供热管网资料的保存单位查明地下供热管网的相关情况"
theorem rule_e4c0864c3966_58 (f : Key → Fact) :
    evaluate check_e4c0864c3966_58 f = .opposed ↔ Opposed check_e4c0864c3966_58 f :=
  opposed_iff _ _
example : probes check_e4c0864c3966_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第九条（节选）　市人大财经委员会初步审查预算草案时，应当邀请市人大代表参加。
阶段义务
-/
def check_e4794d8d1fb3_9 : Clause := .duty "市人大财经委员会初步审查预算草案时" "" "邀请市人大代表参加"
theorem rule_e4794d8d1fb3_9 (f : Key → Fact) :
    evaluate check_e4794d8d1fb3_9 f = .opposed ↔ Opposed check_e4794d8d1fb3_9 f :=
  opposed_iff _ _
example : probes check_e4794d8d1fb3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
