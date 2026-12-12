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

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十四条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_94b268257578_34 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_94b268257578_34 (f : Key → Fact) :
    evaluate check_94b268257578_34 f = .opposed ↔ Opposed check_94b268257578_34 f :=
  opposed_iff _ _
example : probes check_94b268257578_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第五十七条（节选）　有关国家机关未能在期限内作出配套规定的，应当向常务委员会报告。
条件义务
-/
def check_94b268257578_57 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向常务委员会报告"
theorem rule_94b268257578_57 (f : Key → Fact) :
    evaluate check_94b268257578_57 f = .opposed ↔ Opposed check_94b268257578_57 f :=
  opposed_iff _ _
example : probes check_94b268257578_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第五十九条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_94b268257578_59 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_94b268257578_59 (f : Key → Fact) :
    evaluate check_94b268257578_59 f = .opposed ↔ Opposed check_94b268257578_59 f :=
  opposed_iff _ _
example : probes check_94b268257578_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第十五条（节选）　业主对住宅专项维修资金、物业共有部分经营收益、业主大会和业主委员会工作经费等相关财务收支情况有异议的，业主委员会应当作出答复。
条件义务
-/
def check_da7643d3e17b_15 : Clause := .duty "业主对住宅专项维修资金、物业共有部分经营收益、业主大会和业主委员会工作经费等相关财务收支情况有异议的" "业主委员会" "作出答复"
theorem rule_da7643d3e17b_15 (f : Key → Fact) :
    evaluate check_da7643d3e17b_15 f = .opposed ↔ Opposed check_da7643d3e17b_15 f :=
  opposed_iff _ _
example : probes check_da7643d3e17b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第四十二条（节选）　业主大会决定自行管理住宅专项维修资金的，应当接受房屋行政主管部门的监督。
条件义务
-/
def check_da7643d3e17b_42 : Clause := .duty "业主大会决定自行管理住宅专项维修资金的" "" "接受房屋行政主管部门的监督"
theorem rule_da7643d3e17b_42 (f : Key → Fact) :
    evaluate check_da7643d3e17b_42 f = .opposed ↔ Opposed check_da7643d3e17b_42 f :=
  opposed_iff _ _
example : probes check_da7643d3e17b_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第二十一条（节选）　政府投资建设的公共停车场和道路停车泊位委托第三方经营的，应当通过招投标、竞争性谈判等方式确定经营者。
条件义务
-/
def check_eda5b6702c72_21 : Clause := .duty "政府投资建设的公共停车场和道路停车泊位委托第三方经营的" "" "通过招投标、竞争性谈判等方式确定经营者"
theorem rule_eda5b6702c72_21 (f : Key → Fact) :
    evaluate check_eda5b6702c72_21 f = .opposed ↔ Opposed check_eda5b6702c72_21 f :=
  opposed_iff _ _
example : probes check_eda5b6702c72_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第九条（节选）　县（市、区）交通运输部门应当会同乡镇人民政府制定农村公路年度养护计划，并组织实施。
并列义务
-/
def check_755d4a1cd18f_9 : Clause := .both "县（市、区）交通运输部门" "会同乡镇人民政府制定农村公路年度养护计划" "组织实施"
theorem rule_755d4a1cd18f_9 (f : Key → Fact) :
    evaluate check_755d4a1cd18f_9 f = .opposed ↔ Opposed check_755d4a1cd18f_9 f :=
  opposed_iff _ _
example : probes check_755d4a1cd18f_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十条（节选）　县（市、区）交通运输部门应当按照国家规定开展农村公路技术状况检测和评定，并将检测和评定结果作为实施年度农村公路养护的重要依据。
并列义务
-/
def check_755d4a1cd18f_10 : Clause := .both "县（市、区）交通运输部门" "按照国家规定开展农村公路技术状况检测和评定" "将检测和评定结果作为实施年度农村公路养护的重要依据"
theorem rule_755d4a1cd18f_10 (f : Key → Fact) :
    evaluate check_755d4a1cd18f_10 f = .opposed ↔ Opposed check_755d4a1cd18f_10 f :=
  opposed_iff _ _
example : probes check_755d4a1cd18f_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第三十六条（节选）　未经验线合格的，不得继续施工。
条件禁止
-/
def check_1e8de67a4b4a_36 : Clause := .ban "未经验线合格的" "" "继续施工"
theorem rule_1e8de67a4b4a_36 (f : Key → Fact) :
    evaluate check_1e8de67a4b4a_36 f = .opposed ↔ Opposed check_1e8de67a4b4a_36 f :=
  opposed_iff _ _
example : probes check_1e8de67a4b4a_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四十二条（节选）　有条件的，应当配套建设地下综合管廊。
条件义务
-/
def check_1e8de67a4b4a_42 : Clause := .duty "有条件的" "" "配套建设地下综合管廊"
theorem rule_1e8de67a4b4a_42 (f : Key → Fact) :
    evaluate check_1e8de67a4b4a_42 f = .opposed ↔ Opposed check_1e8de67a4b4a_42 f :=
  opposed_iff _ _
example : probes check_1e8de67a4b4a_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第十三条（节选）　因工程建设或者其他特殊情况需要临时占用或者挖掘城市道路的，应当事先征得市政工程主管部门和公安交通管理部门的同意。
条件义务
-/
def check_43dd72750018_13 : Clause := .duty "因工程建设或者其他特殊情况需要临时占用或者挖掘城市道路的" "" "事先征得市政工程主管部门和公安交通管理部门的同意"
theorem rule_43dd72750018_13 (f : Key → Fact) :
    evaluate check_43dd72750018_13 f = .opposed ↔ Opposed check_43dd72750018_13 f :=
  opposed_iff _ _
example : probes check_43dd72750018_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第三十四条（节选）　携犬只出户的，应当束牵引带。
条件义务
-/
def check_43dd72750018_34 : Clause := .duty "携犬只出户的" "" "束牵引带"
theorem rule_43dd72750018_34 (f : Key → Fact) :
    evaluate check_43dd72750018_34 f = .opposed ↔ Opposed check_43dd72750018_34 f :=
  opposed_iff _ _
example : probes check_43dd72750018_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第三十九条（节选）　无法避让的，建设单位应当在施工结束后及时恢复绿地原状。
条件义务
-/
def check_43dd72750018_39 : Clause := .duty "无法避让的" "建设单位" "在施工结束后及时恢复绿地原状"
theorem rule_43dd72750018_39 (f : Key → Fact) :
    evaluate check_43dd72750018_39 f = .opposed ↔ Opposed check_43dd72750018_39 f :=
  opposed_iff _ _
example : probes check_43dd72750018_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第十三条（节选）　设计方案未经审查或者审查不合格的，城乡规划主管部门不得核发建设工程规划许可证。
条件禁止
-/
def check_9a0586dae762_13 : Clause := .ban "设计方案未经审查或者审查不合格的" "城乡规划主管部门" "核发建设工程规划许可证"
theorem rule_9a0586dae762_13 (f : Key → Fact) :
    evaluate check_9a0586dae762_13 f = .opposed ↔ Opposed check_9a0586dae762_13 f :=
  opposed_iff _ _
example : probes check_9a0586dae762_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第十九条（节选）　因养护管理不当造成绿化苗木受损、死亡、缺株或者设施损坏的，应当及时补植、修复或者采取其他补救措施。
条件义务
-/
def check_9a0586dae762_19 : Clause := .duty "因养护管理不当造成绿化苗木受损、死亡、缺株或者设施损坏的" "" "及时补植、修复或者采取其他补救措施"
theorem rule_9a0586dae762_19 (f : Key → Fact) :
    evaluate check_9a0586dae762_19 f = .opposed ↔ Opposed check_9a0586dae762_19 f :=
  opposed_iff _ _
example : probes check_9a0586dae762_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第二十条（节选）　树木生长影响采光、通风、居住安全和城市管线、交通、建（构）筑物安全的，养护管理责任人应当及时组织修剪。
条件义务
-/
def check_9a0586dae762_20 : Clause := .duty "树木生长影响采光、通风、居住安全和城市管线、交通、建（构）筑物安全的" "养护管理责任人" "及时组织修剪"
theorem rule_9a0586dae762_20 (f : Key → Fact) :
    evaluate check_9a0586dae762_20 f = .opposed ↔ Opposed check_9a0586dae762_20 f :=
  opposed_iff _ _
example : probes check_9a0586dae762_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第二十二条（节选）　经批准移植树木的，申请人应当在适宜树木生长的季节按照有关技术规范进行移植。
条件义务
-/
def check_9a0586dae762_22 : Clause := .duty "经批准移植树木的" "申请人" "在适宜树木生长的季节按照有关技术规范进行移植"
theorem rule_9a0586dae762_22 (f : Key → Fact) :
    evaluate check_9a0586dae762_22 f = .opposed ↔ Opposed check_9a0586dae762_22 f :=
  opposed_iff _ _
example : probes check_9a0586dae762_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第九条（节选）　对不符合国土空间用途管制要求的，自然资源和城乡建设主管部门不得办理规划许可。
条件禁止
-/
def check_8876d6ab3c17_9 : Clause := .ban "对不符合国土空间用途管制要求的" "自然资源和城乡建设主管部门" "办理规划许可"
theorem rule_8876d6ab3c17_9 (f : Key → Fact) :
    evaluate check_8876d6ab3c17_9 f = .opposed ↔ Opposed check_8876d6ab3c17_9 f :=
  opposed_iff _ _
example : probes check_8876d6ab3c17_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第十一条（节选）　已经建成的，市、县（市、区）人民政府应当限期予以关闭、搬迁、转产或者改造。
条件义务
-/
def check_8876d6ab3c17_11 : Clause := .duty "已经建成的" "市、县（市、区）人民政府" "限期予以关闭、搬迁、转产或者改造"
theorem rule_8876d6ab3c17_11 (f : Key → Fact) :
    evaluate check_8876d6ab3c17_11 f = .opposed ↔ Opposed check_8876d6ab3c17_11 f :=
  opposed_iff _ _
example : probes check_8876d6ab3c17_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十一条（节选）　市、县（市、区）人民政府生态环境、水行政等主管部门应当按照各自职责对府澴河流域水质、水文等进行监测，并共享监测信息。
并列义务
-/
def check_8876d6ab3c17_31 : Clause := .both "市、县（市、区）人民政府生态环境、水行政等主管部门" "按照各自职责对府澴河流域水质、水文等进行监测" "共享监测信息"
theorem rule_8876d6ab3c17_31 (f : Key → Fact) :
    evaluate check_8876d6ab3c17_31 f = .opposed ↔ Opposed check_8876d6ab3c17_31 f :=
  opposed_iff _ _
example : probes check_8876d6ab3c17_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第三十一条（节选）　市、县（市、区）精神文明建设指导委员会及其办事机构应当组织制定不文明行为重点治理清单，并定期进行调整。
并列义务
-/
def check_f8042fac423a_31 : Clause := .both "市、县（市、区）精神文明建设指导委员会及其办事机构" "组织制定不文明行为重点治理清单" "定期进行调整"
theorem rule_f8042fac423a_31 (f : Key → Fact) :
    evaluate check_f8042fac423a_31 f = .opposed ↔ Opposed check_f8042fac423a_31 f :=
  opposed_iff _ _
example : probes check_f8042fac423a_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_20238084f8b0_18 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_20238084f8b0_18 (f : Key → Fact) :
    evaluate check_20238084f8b0_18 f = .opposed ↔ Opposed check_20238084f8b0_18 f :=
  opposed_iff _ _
example : probes check_20238084f8b0_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第十八条（节选）　海绵城市设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_f565945dc484_18 : Clause := .ban "海绵城市设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_f565945dc484_18 (f : Key → Fact) :
    evaluate check_f565945dc484_18 f = .opposed ↔ Opposed check_f565945dc484_18 f :=
  opposed_iff _ _
example : probes check_f565945dc484_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
