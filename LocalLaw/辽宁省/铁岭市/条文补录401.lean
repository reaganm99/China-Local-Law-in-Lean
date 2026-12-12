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

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_7ec78885903d_36 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_7ec78885903d_36 (f : Key → Fact) :
    evaluate check_7ec78885903d_36 f = .opposed ↔ Opposed check_7ec78885903d_36 f :=
  opposed_iff _ _
example : probes check_7ec78885903d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四十七条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_7ec78885903d_47 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_7ec78885903d_47 (f : Key → Fact) :
    evaluate check_7ec78885903d_47 f = .opposed ↔ Opposed check_7ec78885903d_47 f :=
  opposed_iff _ _
example : probes check_7ec78885903d_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第七十条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_7ec78885903d_70 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_7ec78885903d_70 (f : Key → Fact) :
    evaluate check_7ec78885903d_70 f = .opposed ↔ Opposed check_7ec78885903d_70 f :=
  opposed_iff _ _
example : probes check_7ec78885903d_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立健全农村生活垃圾分类及资源化利用工作资金投入保障机制，并纳入本级财政预算。
并列义务
-/
def check_50c6c4896d6c_9 : Clause := .both "市、县（市、区）人民政府" "建立健全农村生活垃圾分类及资源化利用工作资金投入保障机制" "纳入本级财政预算"
theorem rule_50c6c4896d6c_9 (f : Key → Fact) :
    evaluate check_50c6c4896d6c_9 f = .opposed ↔ Opposed check_50c6c4896d6c_9 f :=
  opposed_iff _ _
example : probes check_50c6c4896d6c_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第十九条（节选）　需要在道路及其他公共场地设置公安、交通、路灯、民政、环保、电力、邮政、通信等公共设施的，应当按照城市市容和环境卫生行政主管部门有关规定办理。
条件义务
-/
def check_833ce8ac83b0_19 : Clause := .duty "需要在道路及其他公共场地设置公安、交通、路灯、民政、环保、电力、邮政、通信等公共设施的" "" "按照城市市容和环境卫生行政主管部门有关规定办理"
theorem rule_833ce8ac83b0_19 (f : Key → Fact) :
    evaluate check_833ce8ac83b0_19 f = .opposed ↔ Opposed check_833ce8ac83b0_19 f :=
  opposed_iff _ _
example : probes check_833ce8ac83b0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第十四条（节选）　居住区业主大会或者业主大会授权的业主委员会向城市管理部门提出施划指导申请的，城市管理部门应当会同公安机关交通管理部门、消防救援机构给予施划指导。
条件义务
-/
def check_b2fa615ae99b_14 : Clause := .duty "居住区业主大会或者业主大会授权的业主委员会向城市管理部门提出施划指导申请的" "城市管理部门" "会同公安机关交通管理部门、消防救援机构给予施划指导"
theorem rule_b2fa615ae99b_14 (f : Key → Fact) :
    evaluate check_b2fa615ae99b_14 f = .opposed ↔ Opposed check_b2fa615ae99b_14 f :=
  opposed_iff _ _
example : probes check_b2fa615ae99b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第十六条（节选）　市、县（市、区）人民政府应当定期组织相关部门开展停车资源普查，并将普查结果纳入城市停车管理信息平台。
并列义务
-/
def check_b2fa615ae99b_16 : Clause := .both "市、县（市、区）人民政府" "定期组织相关部门开展停车资源普查" "将普查结果纳入城市停车管理信息平台"
theorem rule_b2fa615ae99b_16 (f : Key → Fact) :
    evaluate check_b2fa615ae99b_16 f = .opposed ↔ Opposed check_b2fa615ae99b_16 f :=
  opposed_iff _ _
example : probes check_b2fa615ae99b_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十四条（节选）　新能源项目征收土地的，应当依法给予公平、合理的补偿。
条件义务
-/
def check_4799a4c8793f_34 : Clause := .duty "新能源项目征收土地的" "" "依法给予公平、合理的补偿"
theorem rule_4799a4c8793f_34 (f : Key → Fact) :
    evaluate check_4799a4c8793f_34 f = .opposed ↔ Opposed check_4799a4c8793f_34 f :=
  opposed_iff _ _
example : probes check_4799a4c8793f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第十七条（节选）　已投入使用的设施设备及相关管线尚未移交专业经营单位维护管理的，物业管理行政主管部门应当组织专业经营单位按照国家有关规定进行验收。
条件义务
-/
def check_834934156f6d_17 : Clause := .duty "已投入使用的设施设备及相关管线尚未移交专业经营单位维护管理的" "物业管理行政主管部门" "组织专业经营单位按照国家有关规定进行验收"
theorem rule_834934156f6d_17 (f : Key → Fact) :
    evaluate check_834934156f6d_17 f = .opposed ↔ Opposed check_834934156f6d_17 f :=
  opposed_iff _ _
example : probes check_834934156f6d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第五十四条（节选）　物业发生转移或者灭失的，业主或者物业使用人应当结清物业费。
条件义务
-/
def check_834934156f6d_54 : Clause := .duty "物业发生转移或者灭失的" "业主或者物业使用人" "结清物业费"
theorem rule_834934156f6d_54 (f : Key → Fact) :
    evaluate check_834934156f6d_54 f = .opposed ↔ Opposed check_834934156f6d_54 f :=
  opposed_iff _ _
example : probes check_834934156f6d_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第七十一条（节选）　市、县（市、区）人民政府应当对配套设施不齐全、环境较差的老旧住宅区进行改造整治，并向社会公布改造整治规划和年度计划。
并列义务
-/
def check_834934156f6d_71 : Clause := .both "市、县（市、区）人民政府" "对配套设施不齐全、环境较差的老旧住宅区进行改造整治" "向社会公布改造整治规划和年度计划"
theorem rule_834934156f6d_71 (f : Key → Fact) :
    evaluate check_834934156f6d_71 f = .opposed ↔ Opposed check_834934156f6d_71 f :=
  opposed_iff _ _
example : probes check_834934156f6d_71 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第十九条（节选）　在未设定停车地点停车的，不得妨碍其他车辆和行人安全通行。
条件禁止
-/
def check_9eb4f95aee79_19 : Clause := .ban "在未设定停车地点停车的" "" "妨碍其他车辆和行人安全通行"
theorem rule_9eb4f95aee79_19 (f : Key → Fact) :
    evaluate check_9eb4f95aee79_19 f = .opposed ↔ Opposed check_9eb4f95aee79_19 f :=
  opposed_iff _ _
example : probes check_9eb4f95aee79_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第二十二条（节选）　因抢救伤员需变动现场的，应当标明位置。
条件义务
-/
def check_9eb4f95aee79_22 : Clause := .duty "因抢救伤员需变动现场的" "" "标明位置"
theorem rule_9eb4f95aee79_22 (f : Key → Fact) :
    evaluate check_9eb4f95aee79_22 f = .opposed ↔ Opposed check_9eb4f95aee79_22 f :=
  opposed_iff _ _
example : probes check_9eb4f95aee79_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
