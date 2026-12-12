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

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十一条（节选）　议案审查委员会提出议案处理意见的报告前，应当充分听取提出议案的代表、市人民代表大会有关专门委员会、常务委员会有关工作机构和其他有关单位的意见。
阶段义务
-/
def check_c2046ba81427_11 : Clause := .duty "议案审查委员会提出议案处理意见的报告前" "" "充分听取提出议案的代表、市人民代表大会有关专门委员会、常务委员会有关工作机构和其他有关单位的意见"
theorem rule_c2046ba81427_11 (f : Key → Fact) :
    evaluate check_c2046ba81427_11 f = .opposed ↔ Opposed check_c2046ba81427_11 f :=
  opposed_iff _ _
example : probes check_c2046ba81427_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十八条（节选）　常务委员会会议审议代表议案审议结果或者处理意见的报告时，应当邀请提出议案的领衔代表列席会议。
阶段义务
-/
def check_c2046ba81427_18 : Clause := .duty "常务委员会会议审议代表议案审议结果或者处理意见的报告时" "" "邀请提出议案的领衔代表列席会议"
theorem rule_c2046ba81427_18 (f : Key → Fact) :
    evaluate check_c2046ba81427_18 f = .opposed ↔ Opposed check_c2046ba81427_18 f :=
  opposed_iff _ _
example : probes check_c2046ba81427_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第六十二条（节选）　行政机关、司法机关在办理涉企案件时，不得以行政或者刑事手段干预经济纠纷。
阶段禁止
-/
def check_2def7840c361_62 : Clause := .ban "行政机关、司法机关在办理涉企案件时" "" "以行政或者刑事手段干预经济纠纷"
theorem rule_2def7840c361_62 (f : Key → Fact) :
    evaluate check_2def7840c361_62 f = .opposed ↔ Opposed check_2def7840c361_62 f :=
  opposed_iff _ _
example : probes check_2def7840c361_62 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第二十七条（节选）　养老机构收住老年人后，应当按照规定向民政部门备案。
阶段义务
-/
def check_0b0128ef2a8e_27 : Clause := .duty "养老机构收住老年人后" "" "按照规定向民政部门备案"
theorem rule_0b0128ef2a8e_27 (f : Key → Fact) :
    evaluate check_0b0128ef2a8e_27 f = .opposed ↔ Opposed check_0b0128ef2a8e_27 f :=
  opposed_iff _ _
example : probes check_0b0128ef2a8e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第十七条（节选）　补偿工程完工后，应当通过水行政主管部门的专项验收。
阶段义务
-/
def check_39f3af7ad3ce_17 : Clause := .duty "补偿工程完工后" "" "通过水行政主管部门的专项验收"
theorem rule_39f3af7ad3ce_17 (f : Key → Fact) :
    evaluate check_39f3af7ad3ce_17 f = .opposed ↔ Opposed check_39f3af7ad3ce_17 f :=
  opposed_iff _ _
example : probes check_39f3af7ad3ce_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十三条（节选）　物业服务人退出物业管理进行交接时，应当在县级物业管理主管部门、镇人民政府、街道办事处的指导、监督下对共用消防设施、器材和消防车通道、消防车登高操作场地、消防疏散通道等的使用维护现状予以确认。
阶段义务
-/
def check_499aab650e6e_13 : Clause := .duty "物业服务人退出物业管理进行交接时" "" "在县级物业管理主管部门、镇人民政府、街道办事处的指导、监督下对共用消防设施、器材和消防车通道、消防车登高操作场地、消防疏散通道等的使用维护现状予以确认"
theorem rule_499aab650e6e_13 (f : Key → Fact) :
    evaluate check_499aab650e6e_13 f = .opposed ↔ Opposed check_499aab650e6e_13 f :=
  opposed_iff _ _
example : probes check_499aab650e6e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十五条（节选）　新建、改建公共建筑、住宅建筑时，建设单位应当按照配建标准规划和配套建设电动自行车集中停放、充电场所。
阶段义务
-/
def check_499aab650e6e_15 : Clause := .duty "新建、改建公共建筑、住宅建筑时" "建设单位" "按照配建标准规划和配套建设电动自行车集中停放、充电场所"
theorem rule_499aab650e6e_15 (f : Key → Fact) :
    evaluate check_499aab650e6e_15 f = .opposed ↔ Opposed check_499aab650e6e_15 f :=
  opposed_iff _ _
example : probes check_499aab650e6e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第九条（节选）　风景区规划经批准后，应当及时向社会公布。
阶段义务
-/
def check_a3db6795d574_9 : Clause := .duty "风景区规划经批准后" "" "及时向社会公布"
theorem rule_a3db6795d574_9 (f : Key → Fact) :
    evaluate check_a3db6795d574_9 f = .opposed ↔ Opposed check_a3db6795d574_9 f :=
  opposed_iff _ _
example : probes check_a3db6795d574_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第二十七条（节选）　施工结束后，应当及时清理现场、恢复原貌。
阶段义务
-/
def check_a3db6795d574_27 : Clause := .duty "施工结束后" "" "及时清理现场、恢复原貌"
theorem rule_a3db6795d574_27 (f : Key → Fact) :
    evaluate check_a3db6795d574_27 f = .opposed ↔ Opposed check_a3db6795d574_27 f :=
  opposed_iff _ _
example : probes check_a3db6795d574_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第十七条（节选）　市、县级人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当包含生态环境损害赔偿工作开展情况。
阶段义务
-/
def check_7e454b7ad512_17 : Clause := .duty "市、县级人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时" "" "包含生态环境损害赔偿工作开展情况"
theorem rule_7e454b7ad512_17 (f : Key → Fact) :
    evaluate check_7e454b7ad512_17 f = .opposed ↔ Opposed check_7e454b7ad512_17 f :=
  opposed_iff _ _
example : probes check_7e454b7ad512_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第二十二条（节选）　轨道交通工程开工后，应当设立控制保护区和特别保护区。
阶段义务
-/
def check_512384e65fdf_22 : Clause := .duty "轨道交通工程开工后" "" "设立控制保护区和特别保护区"
theorem rule_512384e65fdf_22 (f : Key → Fact) :
    evaluate check_512384e65fdf_22 f = .opposed ↔ Opposed check_512384e65fdf_22 f :=
  opposed_iff _ _
example : probes check_512384e65fdf_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
