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

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第六条（节选）　保护区主管部门应当做好保护区配套资金的安排落实工作，并加强保护区科学研究、森林防火等基础设施建设。
并列义务
-/
def check_f3c4a32e9515_6 : Clause := .both "保护区主管部门" "做好保护区配套资金的安排落实工作" "加强保护区科学研究、森林防火等基础设施建设"
theorem rule_f3c4a32e9515_6 (f : Key → Fact) :
    evaluate check_f3c4a32e9515_6 f = .opposed ↔ Opposed check_f3c4a32e9515_6 f :=
  opposed_iff _ _
example : probes check_f3c4a32e9515_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第三十四条（节选）　对有关的专门委员会或者常务委员会有关工作机构的重要意见没有采纳的，应当向有关的专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_84393de6381b_34 : Clause := .duty "对有关的专门委员会或者常务委员会有关工作机构的重要意见没有采纳的" "" "向有关的专门委员会或者常务委员会有关工作机构反馈"
theorem rule_84393de6381b_34 (f : Key → Fact) :
    evaluate check_84393de6381b_34 f = .opposed ↔ Opposed check_84393de6381b_34 f :=
  opposed_iff _ _
example : probes check_84393de6381b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第六十三条（节选）　有关国家机关未能在期限内做出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_84393de6381b_63 : Clause := .duty "有关国家机关未能在期限内做出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_84393de6381b_63 (f : Key → Fact) :
    evaluate check_84393de6381b_63 f = .opposed ↔ Opposed check_84393de6381b_63 f :=
  opposed_iff _ _
example : probes check_84393de6381b_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第二十一条（节选）　户外广告设施闲置的，设施的所有者、使用者或者管理者应当无偿用公益广告内容覆盖。
条件义务
-/
def check_9b3e344dd748_21 : Clause := .duty "户外广告设施闲置的" "设施的所有者、使用者或者管理者" "无偿用公益广告内容覆盖"
theorem rule_9b3e344dd748_21 (f : Key → Fact) :
    evaluate check_9b3e344dd748_21 f = .opposed ↔ Opposed check_9b3e344dd748_21 f :=
  opposed_iff _ _
example : probes check_9b3e344dd748_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三十九条（节选）　实施委托的，应当向城市市容和环境卫生主管部门备案。
条件义务
-/
def check_9b3e344dd748_39 : Clause := .duty "实施委托的" "" "向城市市容和环境卫生主管部门备案"
theorem rule_9b3e344dd748_39 (f : Key → Fact) :
    evaluate check_9b3e344dd748_39 f = .opposed ↔ Opposed check_9b3e344dd748_39 f :=
  opposed_iff _ _
example : probes check_9b3e344dd748_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第二十二条（节选）　因调整绿线减少规划绿地的，应当落实新的规划绿地。
条件义务
-/
def check_716b915a4f5e_22 : Clause := .duty "因调整绿线减少规划绿地的" "" "落实新的规划绿地"
theorem rule_716b915a4f5e_22 (f : Key → Fact) :
    evaluate check_716b915a4f5e_22 f = .opposed ↔ Opposed check_716b915a4f5e_22 f :=
  opposed_iff _ _
example : probes check_716b915a4f5e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十五条（节选）　市、旗（市、区）人民政府市场监督管理部门应当指导电梯使用单位、维护保养单位制定电梯事故应急救援专项预案，并按照规定组织演练。
并列义务
-/
def check_cfd7fc1dd184_35 : Clause := .both "市、旗（市、区）人民政府市场监督管理部门" "指导电梯使用单位、维护保养单位制定电梯事故应急救援专项预案" "按照规定组织演练"
theorem rule_cfd7fc1dd184_35 (f : Key → Fact) :
    evaluate check_cfd7fc1dd184_35 f = .opposed ↔ Opposed check_cfd7fc1dd184_35 f :=
  opposed_iff _ _
example : probes check_cfd7fc1dd184_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第三十三条（节选）　市、旗（市、区）人民政府自然资源主管部门应当将绿色矿山建设要求纳入采矿权出让条件，并在采矿权出让合同中明确绿色矿山建设相关要求和未建成绿色矿山的违约责任。
并列义务
-/
def check_9440267c77ff_33 : Clause := .both "市、旗（市、区）人民政府自然资源主管部门" "将绿色矿山建设要求纳入采矿权出让条件" "在采矿权出让合同中明确绿色矿山建设相关要求和未建成绿色矿山的违约责任"
theorem rule_9440267c77ff_33 (f : Key → Fact) :
    evaluate check_9440267c77ff_33 f = .opposed ↔ Opposed check_9440267c77ff_33 f :=
  opposed_iff _ _
example : probes check_9440267c77ff_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第十五条（节选）　市、旗（市、区）人民政府文化主管部门应当建立非物质文化遗产代表性传承人档案，并及时更新相关信息。
并列义务
-/
def check_091e3df74af0_15 : Clause := .both "市、旗（市、区）人民政府文化主管部门" "建立非物质文化遗产代表性传承人档案" "及时更新相关信息"
theorem rule_091e3df74af0_15 (f : Key → Fact) :
    evaluate check_091e3df74af0_15 f = .opposed ↔ Opposed check_091e3df74af0_15 f :=
  opposed_iff _ _
example : probes check_091e3df74af0_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
