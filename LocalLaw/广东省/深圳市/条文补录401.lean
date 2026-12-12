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

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二十条（节选）　团体义工以集体形式开展义工服务活动的，应当将义工服务计划及义工服务活动情况向其所登记的义工联备案。
条件义务
-/
def check_859ead5dff3e_20 : Clause := .duty "团体义工以集体形式开展义工服务活动的" "" "将义工服务计划及义工服务活动情况向其所登记的义工联备案"
theorem rule_859ead5dff3e_20 (f : Key → Fact) :
    evaluate check_859ead5dff3e_20 f = .opposed ↔ Opposed check_859ead5dff3e_20 f :=
  opposed_iff _ _
example : probes check_859ead5dff3e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第三十二条（节选）　服务对象在接受义工服务过程中对义工造成损害的，应当依法承担民事责任。
条件义务
-/
def check_859ead5dff3e_32 : Clause := .duty "服务对象在接受义工服务过程中对义工造成损害的" "" "依法承担民事责任"
theorem rule_859ead5dff3e_32 (f : Key → Fact) :
    evaluate check_859ead5dff3e_32 f = .opposed ↔ Opposed check_859ead5dff3e_32 f :=
  opposed_iff _ _
example : probes check_859ead5dff3e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第二十条（节选）　建议、批评和意见属于联名提交的，应当将办理情况征求意见表寄送领衔代表。
条件义务
-/
def check_abd9cb42a643_20 : Clause := .duty "建议、批评和意见属于联名提交的" "" "将办理情况征求意见表寄送领衔代表"
theorem rule_abd9cb42a643_20 (f : Key → Fact) :
    evaluate check_abd9cb42a643_20 f = .opposed ↔ Opposed check_abd9cb42a643_20 f :=
  opposed_iff _ _
example : probes check_abd9cb42a643_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第二十一条（节选）　承办单位属政府有关部门的，应当将答复同时抄送市政府办公厅。
条件义务
-/
def check_abd9cb42a643_21 : Clause := .duty "承办单位属政府有关部门的" "" "将答复同时抄送市政府办公厅"
theorem rule_abd9cb42a643_21 (f : Key → Fact) :
    evaluate check_abd9cb42a643_21 f = .opposed ↔ Opposed check_abd9cb42a643_21 f :=
  opposed_iff _ _
example : probes check_abd9cb42a643_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第三十一条（节选）　重点建议、批评和意见属于市政府及其工作部门办理的，市政府应当成立由有关部门参加的重点建议、批评和意见办理机构。
条件义务
-/
def check_abd9cb42a643_31 : Clause := .duty "重点建议、批评和意见属于市政府及其工作部门办理的" "市政府" "成立由有关部门参加的重点建议、批评和意见办理机构"
theorem rule_abd9cb42a643_31 (f : Key → Fact) :
    evaluate check_abd9cb42a643_31 f = .opposed ↔ Opposed check_abd9cb42a643_31 f :=
  opposed_iff _ _
example : probes check_abd9cb42a643_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第三十三条（节选）　承办单位在办理过程中需要调整办理方案的，应当按照第三十二条的规定重新提请主任会议审定。
条件义务
-/
def check_abd9cb42a643_33 : Clause := .duty "承办单位在办理过程中需要调整办理方案的" "" "按照第三十二条的规定重新提请主任会议审定"
theorem rule_abd9cb42a643_33 (f : Key → Fact) :
    evaluate check_abd9cb42a643_33 f = .opposed ↔ Opposed check_abd9cb42a643_33 f :=
  opposed_iff _ _
example : probes check_abd9cb42a643_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第六条（节选）　决定任免市人民政府工作部门负责人的，应当报广东省人民政府备案。
条件义务
-/
def check_35651e14deb9_6 : Clause := .duty "决定任免市人民政府工作部门负责人的" "" "报广东省人民政府备案"
theorem rule_35651e14deb9_6 (f : Key → Fact) :
    evaluate check_35651e14deb9_6 f = .opposed ↔ Opposed check_35651e14deb9_6 f :=
  opposed_iff _ _
example : probes check_35651e14deb9_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第十三条（节选）　提请任命新设机构负责人或者组成人员的，应当附有关机关批准设立该机构的文件。
条件义务
-/
def check_35651e14deb9_13 : Clause := .duty "提请任命新设机构负责人或者组成人员的" "" "附有关机关批准设立该机构的文件"
theorem rule_35651e14deb9_13 (f : Key → Fact) :
    evaluate check_35651e14deb9_13 f = .opposed ↔ Opposed check_35651e14deb9_13 f :=
  opposed_iff _ _
example : probes check_35651e14deb9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第十六条（节选）　因特殊原因不能到会的，应当提交书面发言。
条件义务
-/
def check_35651e14deb9_16 : Clause := .duty "因特殊原因不能到会的" "" "提交书面发言"
theorem rule_35651e14deb9_16 (f : Key → Fact) :
    evaluate check_35651e14deb9_16 f = .opposed ↔ Opposed check_35651e14deb9_16 f :=
  opposed_iff _ _
example : probes check_35651e14deb9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二十七条（节选）　因故缺席宣誓的，应当另行安排时间宣誓。
条件义务
-/
def check_35651e14deb9_27 : Clause := .duty "因故缺席宣誓的" "" "另行安排时间宣誓"
theorem rule_35651e14deb9_27 (f : Key → Fact) :
    evaluate check_35651e14deb9_27 f = .opposed ↔ Opposed check_35651e14deb9_27 f :=
  opposed_iff _ _
example : probes check_35651e14deb9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二十九条（节选）　常委会任免工作机构转有关机关、组织调查的，有关机关、组织应当及时将调查情况反馈常委会任免工作机构。
条件义务
-/
def check_35651e14deb9_29 : Clause := .duty "常委会任免工作机构转有关机关、组织调查的" "有关机关、组织" "及时将调查情况反馈常委会任免工作机构"
theorem rule_35651e14deb9_29 (f : Key → Fact) :
    evaluate check_35651e14deb9_29 f = .opposed ↔ Opposed check_35651e14deb9_29 f :=
  opposed_iff _ _
example : probes check_35651e14deb9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第十一条（节选）　办理方案未获得常务委员会会议通过的，市政府应当重新制定办理方案并提请下一次常务委员会会议审议。
条件义务
-/
def check_058c7ceaaf3c_11 : Clause := .duty "办理方案未获得常务委员会会议通过的" "市政府" "重新制定办理方案并提请下一次常务委员会会议审议"
theorem rule_058c7ceaaf3c_11 (f : Key → Fact) :
    evaluate check_058c7ceaaf3c_11 f = .opposed ↔ Opposed check_058c7ceaaf3c_11 f :=
  opposed_iff _ _
example : probes check_058c7ceaaf3c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第十二条（节选）　主持人与听证事项有利害关系或者有其他可能影响听证会公正性的，应当回避。
条件义务
-/
def check_4c4d338f2d56_12 : Clause := .duty "主持人与听证事项有利害关系或者有其他可能影响听证会公正性的" "" "回避"
theorem rule_4c4d338f2d56_12 (f : Key → Fact) :
    evaluate check_4c4d338f2d56_12 f = .opposed ↔ Opposed check_4c4d338f2d56_12 f :=
  opposed_iff _ _
example : probes check_4c4d338f2d56_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第十四条（节选）　公开举行听证会的，听证机构应当公告听证会的时间、地点、出席听证会的人数、听证事项及陈述人、旁听人员报名等有关事项。
条件义务
-/
def check_4c4d338f2d56_14 : Clause := .duty "公开举行听证会的" "听证机构" "公告听证会的时间、地点、出席听证会的人数、听证事项及陈述人、旁听人员报名等有关事项"
theorem rule_4c4d338f2d56_14 (f : Key → Fact) :
    evaluate check_4c4d338f2d56_14 f = .opposed ↔ Opposed check_4c4d338f2d56_14 f :=
  opposed_iff _ _
example : probes check_4c4d338f2d56_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第三十一条（节选）　住房保障申请和申报材料齐全且形式符合要求的，应当予以受理。
条件义务
-/
def check_7257f4aa1490_31 : Clause := .duty "住房保障申请和申报材料齐全且形式符合要求的" "" "予以受理"
theorem rule_7257f4aa1490_31 (f : Key → Fact) :
    evaluate check_7257f4aa1490_31 f = .opposed ↔ Opposed check_7257f4aa1490_31 f :=
  opposed_iff _ _
example : probes check_7257f4aa1490_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第三十七条（节选）　因有关情况发生变动不再符合规定条件的，市主管部门应当取消申请人的轮候资格。
条件义务
-/
def check_7257f4aa1490_37 : Clause := .duty "因有关情况发生变动不再符合规定条件的" "市主管部门" "取消申请人的轮候资格"
theorem rule_7257f4aa1490_37 (f : Key → Fact) :
    evaluate check_7257f4aa1490_37 f = .opposed ↔ Opposed check_7257f4aa1490_37 f :=
  opposed_iff _ _
example : probes check_7257f4aa1490_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第十二条（节选）　未经规划和自然资源部门同意和未征求市公安交管部门意见的，建设单位和施工单位不得擅自变更停车场的设计方案。
条件禁止
-/
def check_e77d893e5646_12 : Clause := .ban "未经规划和自然资源部门同意和未征求市公安交管部门意见的" "建设单位和施工单位" "擅自变更停车场的设计方案"
theorem rule_e77d893e5646_12 (f : Key → Fact) :
    evaluate check_e77d893e5646_12 f = .opposed ↔ Opposed check_e77d893e5646_12 f :=
  opposed_iff _ _
example : probes check_e77d893e5646_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第十五条（节选）　申请开办经营性停车场的，应当向市公安交管部门申请《深圳市经营性停车场许可证》。
条件义务
-/
def check_e77d893e5646_15 : Clause := .duty "申请开办经营性停车场的" "" "向市公安交管部门申请《深圳市经营性停车场许可证》"
theorem rule_e77d893e5646_15 (f : Key → Fact) :
    evaluate check_e77d893e5646_15 f = .opposed ↔ Opposed check_e77d893e5646_15 f :=
  opposed_iff _ _
example : probes check_e77d893e5646_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第四十三条（节选）　机动车驾驶人因过错造成停车场设施或者其他车辆损毁的，应当依法承担相应的赔偿责任。
条件义务
-/
def check_e77d893e5646_43 : Clause := .duty "机动车驾驶人因过错造成停车场设施或者其他车辆损毁的" "" "依法承担相应的赔偿责任"
theorem rule_e77d893e5646_43 (f : Key → Fact) :
    evaluate check_e77d893e5646_43 f = .opposed ↔ Opposed check_e77d893e5646_43 f :=
  opposed_iff _ _
example : probes check_e77d893e5646_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第十条（节选）　通过招募方式确定经营者的，市政府应当事先制定招募的条件和程序并予以公告。
条件义务
-/
def check_0549520b35d8_10 : Clause := .duty "通过招募方式确定经营者的" "市政府" "事先制定招募的条件和程序并予以公告"
theorem rule_0549520b35d8_10 (f : Key → Fact) :
    evaluate check_0549520b35d8_10 f = .opposed ↔ Opposed check_0549520b35d8_10 f :=
  opposed_iff _ _
example : probes check_0549520b35d8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第五十六条（节选）　经营者要求举行听证的，监管部门应当组织听证。
条件义务
-/
def check_0549520b35d8_56 : Clause := .duty "经营者要求举行听证的" "监管部门" "组织听证"
theorem rule_0549520b35d8_56 (f : Key → Fact) :
    evaluate check_0549520b35d8_56 f = .opposed ↔ Opposed check_0549520b35d8_56 f :=
  opposed_iff _ _
example : probes check_0549520b35d8_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第十九条（节选）　市、区主管部门、养犬人、物业管理单位、犬只诊疗机构发现犬只患有、疑似患有狂犬病或者其他严重人畜共患传染性疫病的，应当立即向畜牧兽医行政管理部门报告。
条件义务
-/
def check_34e6d804f432_19 : Clause := .duty "市、区主管部门、养犬人、物业管理单位、犬只诊疗机构发现犬只患有、疑似患有狂犬病或者其他严重人畜共患传染性疫病的" "" "立即向畜牧兽医行政管理部门报告"
theorem rule_34e6d804f432_19 (f : Key → Fact) :
    evaluate check_34e6d804f432_19 f = .opposed ↔ Opposed check_34e6d804f432_19 f :=
  opposed_iff _ _
example : probes check_34e6d804f432_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十六条（节选）　因登记、免疫、诊疗等携带烈性犬出户的，应当将犬只装入犬笼或者为犬只戴嘴套、束犬链。
条件义务
-/
def check_34e6d804f432_26 : Clause := .duty "因登记、免疫、诊疗等携带烈性犬出户的" "" "将犬只装入犬笼或者为犬只戴嘴套、束犬链"
theorem rule_34e6d804f432_26 (f : Key → Fact) :
    evaluate check_34e6d804f432_26 f = .opposed ↔ Opposed check_34e6d804f432_26 f :=
  opposed_iff _ _
example : probes check_34e6d804f432_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_eed50226ea34_30 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_eed50226ea34_30 (f : Key → Fact) :
    evaluate check_eed50226ea34_30 f = .opposed ↔ Opposed check_eed50226ea34_30 f :=
  opposed_iff _ _
example : probes check_eed50226ea34_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五十四条（节选）　法规草案修改稿对法规草案作出重大修改的，应当听取提案人和有关方面的意见。
条件义务
-/
def check_eed50226ea34_54 : Clause := .duty "法规草案修改稿对法规草案作出重大修改的" "" "听取提案人和有关方面的意见"
theorem rule_eed50226ea34_54 (f : Key → Fact) :
    evaluate check_eed50226ea34_54 f = .opposed ↔ Opposed check_eed50226ea34_54 f :=
  opposed_iff _ _
example : probes check_eed50226ea34_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第七十一条（节选）　常务委员会对深圳市法规作出解释的，应当在解释作出后的十五日内报广东省人民代表大会常务委员会备案。
条件义务
-/
def check_eed50226ea34_71 : Clause := .duty "常务委员会对深圳市法规作出解释的" "" "在解释作出后的十五日内报广东省人民代表大会常务委员会备案"
theorem rule_eed50226ea34_71 (f : Key → Fact) :
    evaluate check_eed50226ea34_71 f = .opposed ↔ Opposed check_eed50226ea34_71 f :=
  opposed_iff _ _
example : probes check_eed50226ea34_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第七十九条（节选）　法规要求有关单位对专门事项作出配套的具体规定的，有关单位应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_eed50226ea34_79 : Clause := .duty "法规要求有关单位对专门事项作出配套的具体规定的" "有关单位" "自法规施行之日起一年内作出规定"
theorem rule_eed50226ea34_79 (f : Key → Fact) :
    evaluate check_eed50226ea34_79 f = .opposed ↔ Opposed check_eed50226ea34_79 f :=
  opposed_iff _ _
example : probes check_eed50226ea34_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十条（节选）　需要延长有效期限的，应当在有效期限届满前由市人民代表大会或者常务委员会依照法规修改程序作出决定。
条件义务
-/
def check_eed50226ea34_80 : Clause := .duty "需要延长有效期限的" "" "在有效期限届满前由市人民代表大会或者常务委员会依照法规修改程序作出决定"
theorem rule_eed50226ea34_80 (f : Key → Fact) :
    evaluate check_eed50226ea34_80 f = .opposed ↔ Opposed check_eed50226ea34_80 f :=
  opposed_iff _ _
example : probes check_eed50226ea34_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第二十一条（节选）　员工在法定休假节日期间休假的，用人单位应当支付工资。
条件义务
-/
def check_6ddc9235b69d_21 : Clause := .duty "员工在法定休假节日期间休假的" "用人单位" "支付工资"
theorem rule_6ddc9235b69d_21 (f : Key → Fact) :
    evaluate check_6ddc9235b69d_21 f = .opposed ↔ Opposed check_6ddc9235b69d_21 f :=
  opposed_iff _ _
example : probes check_6ddc9235b69d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第二十二条（节选）　员工依法享受年休假、探亲假、婚假、丧假、产假、陪产假、计划生育手术假等假期的，用人单位应当视为提供正常劳动并支付工资。
条件义务
-/
def check_6ddc9235b69d_22 : Clause := .duty "员工依法享受年休假、探亲假、婚假、丧假、产假、陪产假、计划生育手术假等假期的" "用人单位" "视为提供正常劳动并支付工资"
theorem rule_6ddc9235b69d_22 (f : Key → Fact) :
    evaluate check_6ddc9235b69d_22 f = .opposed ↔ Opposed check_6ddc9235b69d_22 f :=
  opposed_iff _ _
example : probes check_6ddc9235b69d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三十六条（节选）　市人民政府应当按照省人民政府调整最低工资标准的相关规定确定本市的最低工资标准，并向社会公布。
并列义务
-/
def check_6ddc9235b69d_36 : Clause := .both "市人民政府" "按照省人民政府调整最低工资标准的相关规定确定本市的最低工资标准" "向社会公布"
theorem rule_6ddc9235b69d_36 (f : Key → Fact) :
    evaluate check_6ddc9235b69d_36 f = .opposed ↔ Opposed check_6ddc9235b69d_36 f :=
  opposed_iff _ _
example : probes check_6ddc9235b69d_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第二十一条（节选）　学校或者教育部门发现学校区域或者学校周边区域存在危害学生人身安全的情形或者重大安全隐患的，应当即时采取有效的预防措施并向有关部门报告。
条件义务
-/
def check_63f3a9233628_21 : Clause := .duty "学校或者教育部门发现学校区域或者学校周边区域存在危害学生人身安全的情形或者重大安全隐患的" "" "即时采取有效的预防措施并向有关部门报告"
theorem rule_63f3a9233628_21 (f : Key → Fact) :
    evaluate check_63f3a9233628_21 f = .opposed ↔ Opposed check_63f3a9233628_21 f :=
  opposed_iff _ _
example : probes check_63f3a9233628_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第二十三条（节选）　未通过验收的，市教育部门不得发放办学许可证。
条件禁止
-/
def check_63f3a9233628_23 : Clause := .ban "未通过验收的" "市教育部门" "发放办学许可证"
theorem rule_63f3a9233628_23 (f : Key → Fact) :
    evaluate check_63f3a9233628_23 f = .opposed ↔ Opposed check_63f3a9233628_23 f :=
  opposed_iff _ _
example : probes check_63f3a9233628_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三十条（节选）　未取得校车驾驶资格的，不得驾驶校车。
条件禁止
-/
def check_63f3a9233628_30 : Clause := .ban "未取得校车驾驶资格的" "" "驾驶校车"
theorem rule_63f3a9233628_30 (f : Key → Fact) :
    evaluate check_63f3a9233628_30 f = .opposed ↔ Opposed check_63f3a9233628_30 f :=
  opposed_iff _ _
example : probes check_63f3a9233628_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三十二条（节选）　市教育部门、公安机关交通管理部门、交通运输行政管理部门应当建立本市校车联合管理机制，并制定校车安全管理具体规定。
并列义务
-/
def check_63f3a9233628_32 : Clause := .both "市教育部门、公安机关交通管理部门、交通运输行政管理部门" "建立本市校车联合管理机制" "制定校车安全管理具体规定"
theorem rule_63f3a9233628_32 (f : Key → Fact) :
    evaluate check_63f3a9233628_32 f = .opposed ↔ Opposed check_63f3a9233628_32 f :=
  opposed_iff _ _
example : probes check_63f3a9233628_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第四十九条（节选）　教职员工和临时工作人员患有精神疾病、传染性疾病或者有其他情形可能影响学校安全的，教育部门和学校应当采取调整工作岗位、离岗治疗等必要的安全措施。
条件义务
-/
def check_63f3a9233628_49 : Clause := .duty "教职员工和临时工作人员患有精神疾病、传染性疾病或者有其他情形可能影响学校安全的" "教育部门和学校" "采取调整工作岗位、离岗治疗等必要的安全措施"
theorem rule_63f3a9233628_49 (f : Key → Fact) :
    evaluate check_63f3a9233628_49 f = .opposed ↔ Opposed check_63f3a9233628_49 f :=
  opposed_iff _ _
example : probes check_63f3a9233628_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第五十条（节选）　学校应当设立报警求助、应急处置设备和安全通道，并确保其安全有效。
并列义务
-/
def check_63f3a9233628_50 : Clause := .both "学校" "设立报警求助、应急处置设备和安全通道" "确保其安全有效"
theorem rule_63f3a9233628_50 (f : Key → Fact) :
    evaluate check_63f3a9233628_50 f = .opposed ↔ Opposed check_63f3a9233628_50 f :=
  opposed_iff _ _
example : probes check_63f3a9233628_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四条（节选）　市、区人民政府应当制定安全管理工作专项规划，并纳入国民经济和社会发展规划。
并列义务
-/
def check_622b7411ad0a_4 : Clause := .both "市、区人民政府" "制定安全管理工作专项规划" "纳入国民经济和社会发展规划"
theorem rule_622b7411ad0a_4 (f : Key → Fact) :
    evaluate check_622b7411ad0a_4 f = .opposed ↔ Opposed check_622b7411ad0a_4 f :=
  opposed_iff _ _
example : probes check_622b7411ad0a_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十六条（节选）　有关单位拒不整改或者整改达不到安全要求的，有关部门应当依法采取拆除、销毁等措施。
条件义务
-/
def check_622b7411ad0a_16 : Clause := .duty "有关单位拒不整改或者整改达不到安全要求的" "有关部门" "依法采取拆除、销毁等措施"
theorem rule_622b7411ad0a_16 (f : Key → Fact) :
    evaluate check_622b7411ad0a_16 f = .opposed ↔ Opposed check_622b7411ad0a_16 f :=
  opposed_iff _ _
example : probes check_622b7411ad0a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第二十四条（节选）　从业人员未经安全生产教育和培训的，不得上岗作业。
条件禁止
-/
def check_622b7411ad0a_24 : Clause := .ban "从业人员未经安全生产教育和培训的" "" "上岗作业"
theorem rule_622b7411ad0a_24 (f : Key → Fact) :
    evaluate check_622b7411ad0a_24 f = .opposed ↔ Opposed check_622b7411ad0a_24 f :=
  opposed_iff _ _
example : probes check_622b7411ad0a_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第二十七条（节选）　发生生产安全重伤事故（包括急性工业中毒）的，事故发生单位应当对本单位安全生产状况进行专项的自我评价。
条件义务
-/
def check_622b7411ad0a_27 : Clause := .duty "发生生产安全重伤事故（包括急性工业中毒）的" "事故发生单位" "对本单位安全生产状况进行专项的自我评价"
theorem rule_622b7411ad0a_27 (f : Key → Fact) :
    evaluate check_622b7411ad0a_27 f = .opposed ↔ Opposed check_622b7411ad0a_27 f :=
  opposed_iff _ _
example : probes check_622b7411ad0a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第五十条（节选）　市、区人民政府应当按照应急救援的需要组织应急救援队伍，并配备功能完善的医疗卫生救护队伍。
并列义务
-/
def check_622b7411ad0a_50 : Clause := .both "市、区人民政府" "按照应急救援的需要组织应急救援队伍" "配备功能完善的医疗卫生救护队伍"
theorem rule_622b7411ad0a_50 (f : Key → Fact) :
    evaluate check_622b7411ad0a_50 f = .opposed ↔ Opposed check_622b7411ad0a_50 f :=
  opposed_iff _ _
example : probes check_622b7411ad0a_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第十六条（节选）　调解协议因人民法院生效判决、裁定变更、撤销或者确认无效的，人民法院应当将结果反馈调解该纠纷的人民调解委员会。
条件义务
-/
def check_121760d8b423_16 : Clause := .duty "调解协议因人民法院生效判决、裁定变更、撤销或者确认无效的" "人民法院" "将结果反馈调解该纠纷的人民调解委员会"
theorem rule_121760d8b423_16 (f : Key → Fact) :
    evaluate check_121760d8b423_16 f = .opposed ↔ Opposed check_121760d8b423_16 f :=
  opposed_iff _ _
example : probes check_121760d8b423_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第十九条（节选）　受理的单位应当及时核查处理，并及时反馈处理情况。
并列义务
-/
def check_121760d8b423_19 : Clause := .both "受理的单位" "及时核查处理" "及时反馈处理情况"
theorem rule_121760d8b423_19 (f : Key → Fact) :
    evaluate check_121760d8b423_19 f = .opposed ↔ Opposed check_121760d8b423_19 f :=
  opposed_iff _ _
example : probes check_121760d8b423_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第二十二条（节选）　本办法规定市政府以及市政府相关部门制定具体办法的，应当自本办法实施之日起六个月内制定并组织实施。
条件义务
-/
def check_121760d8b423_22 : Clause := .duty "本办法规定市政府以及市政府相关部门制定具体办法的" "" "自本办法实施之日起六个月内制定并组织实施"
theorem rule_121760d8b423_22 (f : Key → Fact) :
    evaluate check_121760d8b423_22 f = .opposed ↔ Opposed check_121760d8b423_22 f :=
  opposed_iff _ _
example : probes check_121760d8b423_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第六条（节选）　市、区人民政府应当制定本行政区域人民防空事业发展总体规划，并纳入国民经济和社会发展规划。
并列义务
-/
def check_e0607738a13c_6 : Clause := .both "市、区人民政府" "制定本行政区域人民防空事业发展总体规划" "纳入国民经济和社会发展规划"
theorem rule_e0607738a13c_6 (f : Key → Fact) :
    evaluate check_e0607738a13c_6 f = .opposed ↔ Opposed check_e0607738a13c_6 f :=
  opposed_iff _ _
example : probes check_e0607738a13c_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第三十三条（节选）　发现安全隐患的，应当及时处理并向人民防空主管部门、住房建设部门、水务部门、城市管理和综合执法部门报告。
条件义务
-/
def check_e0607738a13c_33 : Clause := .duty "发现安全隐患的" "" "及时处理并向人民防空主管部门、住房建设部门、水务部门、城市管理和综合执法部门报告"
theorem rule_e0607738a13c_33 (f : Key → Fact) :
    evaluate check_e0607738a13c_33 f = .opposed ↔ Opposed check_e0607738a13c_33 f :=
  opposed_iff _ _
example : probes check_e0607738a13c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第四十三条（节选）　市、区人民政府应当开展人民防空防恐和防灾减灾救灾宣传教育，并将其纳入国防教育计划和普法教育计划。
并列义务
-/
def check_e0607738a13c_43 : Clause := .both "市、区人民政府" "开展人民防空防恐和防灾减灾救灾宣传教育" "将其纳入国防教育计划和普法教育计划"
theorem rule_e0607738a13c_43 (f : Key → Fact) :
    evaluate check_e0607738a13c_43 f = .opposed ↔ Opposed check_e0607738a13c_43 f :=
  opposed_iff _ _
example : probes check_e0607738a13c_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第五十三条（节选）　本办法规定市人民政府另行制定具体实施办法的，市人民政府应当在本办法施行之日起六个月内制定。
条件义务
-/
def check_e0607738a13c_53 : Clause := .duty "本办法规定市人民政府另行制定具体实施办法的" "市人民政府" "在本办法施行之日起六个月内制定"
theorem rule_e0607738a13c_53 (f : Key → Fact) :
    evaluate check_e0607738a13c_53 f = .opposed ↔ Opposed check_e0607738a13c_53 f :=
  opposed_iff _ _
example : probes check_e0607738a13c_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第七条（节选）　用人单位有会员十人以上或者有职工二十五人以上的，应当自设立或者登记之日起六个月内单独建立基层工会委员会。
条件义务
-/
def check_9e380eab44db_7 : Clause := .duty "用人单位有会员十人以上或者有职工二十五人以上的" "" "自设立或者登记之日起六个月内单独建立基层工会委员会"
theorem rule_9e380eab44db_7 (f : Key → Fact) :
    evaluate check_9e380eab44db_7 f = .opposed ↔ Opposed check_9e380eab44db_7 f :=
  opposed_iff _ _
example : probes check_9e380eab44db_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第九条（节选）　用人单位应当积极配合会员、职工和上级工会依法建立工会，并提供必要的工作时间、场地和其他条件。
并列义务
-/
def check_9e380eab44db_9 : Clause := .both "用人单位" "积极配合会员、职工和上级工会依法建立工会" "提供必要的工作时间、场地和其他条件"
theorem rule_9e380eab44db_9 (f : Key → Fact) :
    evaluate check_9e380eab44db_9 f = .opposed ↔ Opposed check_9e380eab44db_9 f :=
  opposed_iff _ _
example : probes check_9e380eab44db_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第十一条（节选）　女职工人数较多的，应当有女会员担任工会主席、副主席或者常务委员、委员职务。
条件义务
-/
def check_9e380eab44db_11 : Clause := .duty "女职工人数较多的" "" "有女会员担任工会主席、副主席或者常务委员、委员职务"
theorem rule_9e380eab44db_11 (f : Key → Fact) :
    evaluate check_9e380eab44db_11 f = .opposed ↔ Opposed check_9e380eab44db_11 f :=
  opposed_iff _ _
example : probes check_9e380eab44db_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第十五条（节选）　取得社会团体法人资格的，应当按照有关规定定期审验。
条件义务
-/
def check_9e380eab44db_15 : Clause := .duty "取得社会团体法人资格的" "" "按照有关规定定期审验"
theorem rule_9e380eab44db_15 (f : Key → Fact) :
    evaluate check_9e380eab44db_15 f = .opposed ↔ Opposed check_9e380eab44db_15 f :=
  opposed_iff _ _
example : probes check_9e380eab44db_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三十四条（节选）　因工作需要占用更多工作时间的，应当经用人单位同意。
条件义务
-/
def check_9e380eab44db_34 : Clause := .duty "因工作需要占用更多工作时间的" "" "经用人单位同意"
theorem rule_9e380eab44db_34 (f : Key → Fact) :
    evaluate check_9e380eab44db_34 f = .opposed ↔ Opposed check_9e380eab44db_34 f :=
  opposed_iff _ _
example : probes check_9e380eab44db_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第四条（节选）　有关国家机关、社会团体、企业事业组织和个人应当配合执法检查工作，并提供必要的协助。
并列义务
-/
def check_8fc50242d53c_4 : Clause := .both "有关国家机关、社会团体、企业事业组织和个人" "配合执法检查工作" "提供必要的协助"
theorem rule_8fc50242d53c_4 (f : Key → Fact) :
    evaluate check_8fc50242d53c_4 f = .opposed ↔ Opposed check_8fc50242d53c_4 f :=
  opposed_iff _ _
example : probes check_8fc50242d53c_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第九条（节选）　上级人大常委会开展执法检查工作需要下级人大常委会配合的，下级人大常委会应当予以配合。
条件义务
-/
def check_8fc50242d53c_9 : Clause := .duty "上级人大常委会开展执法检查工作需要下级人大常委会配合的" "下级人大常委会" "予以配合"
theorem rule_8fc50242d53c_9 (f : Key → Fact) :
    evaluate check_8fc50242d53c_9 f = .opposed ↔ Opposed check_8fc50242d53c_9 f :=
  opposed_iff _ _
example : probes check_8fc50242d53c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第十条（节选）　市住房建设部门依照本规定暂扣有关资质、资格证书的，应当通报该证书的颁发机关。
条件义务
-/
def check_74ddd4c36ca9_10 : Clause := .duty "市住房建设部门依照本规定暂扣有关资质、资格证书的" "" "通报该证书的颁发机关"
theorem rule_74ddd4c36ca9_10 (f : Key → Fact) :
    evaluate check_74ddd4c36ca9_10 f = .opposed ↔ Opposed check_74ddd4c36ca9_10 f :=
  opposed_iff _ _
example : probes check_74ddd4c36ca9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第十七条（节选）　确需重新装修的，应当经主管部门批准。
条件义务
-/
def check_520bbccb31f3_17 : Clause := .duty "确需重新装修的" "" "经主管部门批准"
theorem rule_520bbccb31f3_17 (f : Key → Fact) :
    evaluate check_520bbccb31f3_17 f = .opposed ↔ Opposed check_520bbccb31f3_17 f :=
  opposed_iff _ _
example : probes check_520bbccb31f3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二十五条（节选）　施工单位、监理单位和回收利用企业应当对施工现场回收利用处置建筑废弃物的种类、数量进行登记，并报主管部门备案。
并列义务
-/
def check_520bbccb31f3_25 : Clause := .both "施工单位、监理单位和回收利用企业" "对施工现场回收利用处置建筑废弃物的种类、数量进行登记" "报主管部门备案"
theorem rule_520bbccb31f3_25 (f : Key → Fact) :
    evaluate check_520bbccb31f3_25 f = .opposed ↔ Opposed check_520bbccb31f3_25 f :=
  opposed_iff _ _
example : probes check_520bbccb31f3_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二十七条（节选）　不同工程项目交换利用建筑余土的，建设单位应当在建筑废弃物减排与处理方案中注明。
条件义务
-/
def check_520bbccb31f3_27 : Clause := .duty "不同工程项目交换利用建筑余土的" "建设单位" "在建筑废弃物减排与处理方案中注明"
theorem rule_520bbccb31f3_27 (f : Key → Fact) :
    evaluate check_520bbccb31f3_27 f = .opposed ↔ Opposed check_520bbccb31f3_27 f :=
  opposed_iff _ _
example : probes check_520bbccb31f3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十条（节选）　受纳场所管理单位应当查明排放单位、车辆牌号、建筑废弃物分类情况以及运载数量后予以接收，并通知主管部门。
并列义务
-/
def check_520bbccb31f3_30 : Clause := .both "受纳场所管理单位" "查明排放单位、车辆牌号、建筑废弃物分类情况以及运载数量后予以接收" "通知主管部门"
theorem rule_520bbccb31f3_30 (f : Key → Fact) :
    evaluate check_520bbccb31f3_30 f = .opposed ↔ Opposed check_520bbccb31f3_30 f :=
  opposed_iff _ _
example : probes check_520bbccb31f3_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第五条（节选）　勘察、设计、施工、监理、检测单位应当依法取得相应的资质证书，并在资质证书核定的范围内承接工程业务。
并列义务
-/
def check_0fff5969e256_5 : Clause := .both "勘察、设计、施工、监理、检测单位" "依法取得相应的资质证书" "在资质证书核定的范围内承接工程业务"
theorem rule_0fff5969e256_5 (f : Key → Fact) :
    evaluate check_0fff5969e256_5 f = .opposed ↔ Opposed check_0fff5969e256_5 f :=
  opposed_iff _ _
example : probes check_0fff5969e256_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第十条（节选）　有关部门应当对违反有关法律、法规和规章的行为记录在案，并通过公共媒体予以公布。
并列义务
-/
def check_0fff5969e256_10 : Clause := .both "有关部门" "对违反有关法律、法规和规章的行为记录在案" "通过公共媒体予以公布"
theorem rule_0fff5969e256_10 (f : Key → Fact) :
    evaluate check_0fff5969e256_10 f = .opposed ↔ Opposed check_0fff5969e256_10 f :=
  opposed_iff _ _
example : probes check_0fff5969e256_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第三十九条（节选）　对技术标准规定进行抽样复试的，应当进行抽样复试。
条件义务
-/
def check_0fff5969e256_39 : Clause := .duty "对技术标准规定进行抽样复试的" "" "进行抽样复试"
theorem rule_0fff5969e256_39 (f : Key → Fact) :
    evaluate check_0fff5969e256_39 f = .opposed ↔ Opposed check_0fff5969e256_39 f :=
  opposed_iff _ _
example : probes check_0fff5969e256_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第五十条（节选）　其他注册执业人员应当在其负责的工作文件上签字，并对相应的工程质量负责。
并列义务
-/
def check_0fff5969e256_50 : Clause := .both "其他注册执业人员" "在其负责的工作文件上签字" "对相应的工程质量负责"
theorem rule_0fff5969e256_50 (f : Key → Fact) :
    evaluate check_0fff5969e256_50 f = .opposed ↔ Opposed check_0fff5969e256_50 f :=
  opposed_iff _ _
example : probes check_0fff5969e256_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第六十二条（节选）　保修期已满两年的，建设单位应当将保修押金退还施工单位。
条件义务
-/
def check_0fff5969e256_62 : Clause := .duty "保修期已满两年的" "建设单位" "将保修押金退还施工单位"
theorem rule_0fff5969e256_62 (f : Key → Fact) :
    evaluate check_0fff5969e256_62 f = .opposed ↔ Opposed check_0fff5969e256_62 f :=
  opposed_iff _ _
example : probes check_0fff5969e256_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第二十二条（节选）　犯罪嫌疑人的近亲属地址不详无法通知的，公安机关、人民检察院、人民法院应当在转交申请时一并告知法律援助机构。
条件义务
-/
def check_f5ff2b8418a7_22 : Clause := .duty "犯罪嫌疑人的近亲属地址不详无法通知的" "公安机关、人民检察院、人民法院" "在转交申请时一并告知法律援助机构"
theorem rule_f5ff2b8418a7_22 (f : Key → Fact) :
    evaluate check_f5ff2b8418a7_22 f = .opposed ↔ Opposed check_f5ff2b8418a7_22 f :=
  opposed_iff _ _
example : probes check_f5ff2b8418a7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第二十三条（节选）　船舶在锚地停泊的，应当向海事部门报告抛锚的时间、位置和下次移船的预计时间。
条件义务
-/
def check_160e86615b3c_23 : Clause := .duty "船舶在锚地停泊的" "" "向海事部门报告抛锚的时间、位置和下次移船的预计时间"
theorem rule_160e86615b3c_23 (f : Key → Fact) :
    evaluate check_160e86615b3c_23 f = .opposed ↔ Opposed check_160e86615b3c_23 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第二十五条（节选）　船舶在港区内拆修锅炉、主机、锚机、舵机或者试航的，应当在作业前向海事部门报告。
条件义务
-/
def check_160e86615b3c_25 : Clause := .duty "船舶在港区内拆修锅炉、主机、锚机、舵机或者试航的" "" "在作业前向海事部门报告"
theorem rule_160e86615b3c_25 (f : Key → Fact) :
    evaluate check_160e86615b3c_25 f = .opposed ↔ Opposed check_160e86615b3c_25 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第二十六条（节选）　在港口水域进行船舶明火作业的，船舶或者船舶修造企业应当在作业前将作业的时间、地点、部位以及安全措施向海事部门报告。
条件义务
-/
def check_160e86615b3c_26 : Clause := .duty "在港口水域进行船舶明火作业的" "船舶或者船舶修造企业" "在作业前将作业的时间、地点、部位以及安全措施向海事部门报告"
theorem rule_160e86615b3c_26 (f : Key → Fact) :
    evaluate check_160e86615b3c_26 f = .opposed ↔ Opposed check_160e86615b3c_26 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第三十七条（节选）　碰撞、损毁航标的，应当立即向航标维护单位和海事部门报告。
条件义务
-/
def check_160e86615b3c_37 : Clause := .duty "碰撞、损毁航标的" "" "立即向航标维护单位和海事部门报告"
theorem rule_160e86615b3c_37 (f : Key → Fact) :
    evaluate check_160e86615b3c_37 f = .opposed ↔ Opposed check_160e86615b3c_37 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第四十三条（节选）　船舶、设施或者物品在通航海域内搁浅、沉没或者漂浮的，船舶、设施或者其所有人、经营人应当立即报告海事部门。
条件义务
-/
def check_160e86615b3c_43 : Clause := .duty "船舶、设施或者物品在通航海域内搁浅、沉没或者漂浮的" "船舶、设施或者其所有人、经营人" "立即报告海事部门"
theorem rule_160e86615b3c_43 (f : Key → Fact) :
    evaluate check_160e86615b3c_43 f = .opposed ↔ Opposed check_160e86615b3c_43 f :=
  opposed_iff _ _
example : probes check_160e86615b3c_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第七条（节选）　委托机关在办理刑事、行政案件中需要确认涉案物品价格的，应当进行价格鉴证。
条件义务
-/
def check_ea2de79a9e9e_7 : Clause := .duty "委托机关在办理刑事、行政案件中需要确认涉案物品价格的" "" "进行价格鉴证"
theorem rule_ea2de79a9e9e_7 (f : Key → Fact) :
    evaluate check_ea2de79a9e9e_7 f = .opposed ↔ Opposed check_ea2de79a9e9e_7 f :=
  opposed_iff _ _
example : probes check_ea2de79a9e9e_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第十条（节选）　设计、施工单位应当按照已经审核的方案进行设计、施工，并接受市林业主管部门的监督检查。
并列义务
-/
def check_19e478816fca_10 : Clause := .both "设计、施工单位" "按照已经审核的方案进行设计、施工" "接受市林业主管部门的监督检查"
theorem rule_19e478816fca_10 (f : Key → Fact) :
    evaluate check_19e478816fca_10 f = .opposed ↔ Opposed check_19e478816fca_10 f :=
  opposed_iff _ _
example : probes check_19e478816fca_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第十六条（节选）　征用或者占用林地超过国家规定面积的，应当按照规定上报国家有关部门审批。
条件义务
-/
def check_19e478816fca_16 : Clause := .duty "征用或者占用林地超过国家规定面积的" "" "按照规定上报国家有关部门审批"
theorem rule_19e478816fca_16 (f : Key → Fact) :
    evaluate check_19e478816fca_16 f = .opposed ↔ Opposed check_19e478816fca_16 f :=
  opposed_iff _ _
example : probes check_19e478816fca_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第三十六条（节选）　市生态环境部门应当推动提高属于危险废物的有害垃圾处理能力，并加强上述危险废物处理的监督指导。
并列义务
-/
def check_c9757f2a337c_36 : Clause := .both "市生态环境部门" "推动提高属于危险废物的有害垃圾处理能力" "加强上述危险废物处理的监督指导"
theorem rule_c9757f2a337c_36 (f : Key → Fact) :
    evaluate check_c9757f2a337c_36 f = .opposed ↔ Opposed check_c9757f2a337c_36 f :=
  opposed_iff _ _
example : probes check_c9757f2a337c_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第四十二条（节选）　集中用餐的，不得提供一次性餐具。
条件禁止
-/
def check_c9757f2a337c_42 : Clause := .ban "集中用餐的" "" "提供一次性餐具"
theorem rule_c9757f2a337c_42 (f : Key → Fact) :
    evaluate check_c9757f2a337c_42 f = .opposed ↔ Opposed check_c9757f2a337c_42 f :=
  opposed_iff _ _
example : probes check_c9757f2a337c_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十八条（节选）　各区主管部门、街道办事处以及相关单位应当按照规定及时、准确采集垃圾分类全过程信息，并录入生活垃圾分类管理信息平台。
并列义务
-/
def check_c9757f2a337c_58 : Clause := .both "各区主管部门、街道办事处以及相关单位" "按照规定及时、准确采集垃圾分类全过程信息" "录入生活垃圾分类管理信息平台"
theorem rule_c9757f2a337c_58 (f : Key → Fact) :
    evaluate check_c9757f2a337c_58 f = .opposed ↔ Opposed check_c9757f2a337c_58 f :=
  opposed_iff _ _
example : probes check_c9757f2a337c_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十九条（节选）　市、区生态环境部门应当对生活垃圾集中转运和处理有关设施产生的废水、废气、废渣、噪声等污染物排放情况进行监测，并按照规定向社会公布监测信息。
并列义务
-/
def check_c9757f2a337c_59 : Clause := .both "市、区生态环境部门" "对生活垃圾集中转运和处理有关设施产生的废水、废气、废渣、噪声等污染物排放情况进行监测" "按照规定向社会公布监测信息"
theorem rule_c9757f2a337c_59 (f : Key → Fact) :
    evaluate check_c9757f2a337c_59 f = .opposed ↔ Opposed check_c9757f2a337c_59 f :=
  opposed_iff _ _
example : probes check_c9757f2a337c_59 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第六十条（节选）　市住房建设部门应当将生活垃圾分类要求纳入物业服务合同示范文本和绿色物业管理评价体系，并将物业服务企业违反生活垃圾分类管理规定受到行政处罚的有关信息纳入物业服务企业信用信息档案。
并列义务
-/
def check_c9757f2a337c_60 : Clause := .both "市住房建设部门" "将生活垃圾分类要求纳入物业服务合同示范文本和绿色物业管理评价体系" "将物业服务企业违反生活垃圾分类管理规定受到行政处罚的有关信息纳入物业服务企业信用信息档案"
theorem rule_c9757f2a337c_60 (f : Key → Fact) :
    evaluate check_c9757f2a337c_60 f = .opposed ↔ Opposed check_c9757f2a337c_60 f :=
  opposed_iff _ _
example : probes check_c9757f2a337c_60 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第六十一条（节选）　市、区主管部门应当向社会公布投诉举报电话，并提供网络投诉举报途径。
并列义务
-/
def check_c9757f2a337c_61 : Clause := .both "市、区主管部门" "向社会公布投诉举报电话" "提供网络投诉举报途径"
theorem rule_c9757f2a337c_61 (f : Key → Fact) :
    evaluate check_c9757f2a337c_61 f = .opposed ↔ Opposed check_c9757f2a337c_61 f :=
  opposed_iff _ _
example : probes check_c9757f2a337c_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第三十三条（节选）　从事洗浴、游泳、水上娱乐等业务的，应当安装使用循环用水设施和其他节约用水设施。
条件义务
-/
def check_cbe905faf8ac_33 : Clause := .duty "从事洗浴、游泳、水上娱乐等业务的" "" "安装使用循环用水设施和其他节约用水设施"
theorem rule_cbe905faf8ac_33 (f : Key → Fact) :
    evaluate check_cbe905faf8ac_33 f = .opposed ↔ Opposed check_cbe905faf8ac_33 f :=
  opposed_iff _ _
example : probes check_cbe905faf8ac_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第三十六条（节选）　市水务主管部门应当会同有关部门制定节水型工艺、设备、器具名录，并定期向社会公布。
并列义务
-/
def check_cbe905faf8ac_36 : Clause := .both "市水务主管部门" "会同有关部门制定节水型工艺、设备、器具名录" "定期向社会公布"
theorem rule_cbe905faf8ac_36 (f : Key → Fact) :
    evaluate check_cbe905faf8ac_36 f = .opposed ↔ Opposed check_cbe905faf8ac_36 f :=
  opposed_iff _ _
example : probes check_cbe905faf8ac_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十三条（节选）　自身无法利用的，应当交售给再生资源回收经营者。
条件义务
-/
def check_b8df6aa54308_13 : Clause := .duty "自身无法利用的" "" "交售给再生资源回收经营者"
theorem rule_b8df6aa54308_13 (f : Key → Fact) :
    evaluate check_b8df6aa54308_13 f = .opposed ↔ Opposed check_b8df6aa54308_13 f :=
  opposed_iff _ _
example : probes check_b8df6aa54308_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第十五条（节选）　市场经营者发现不合格农产品的，应当督促市场内的农产品经营者销毁。
条件义务
-/
def check_cff8faa8eba1_15 : Clause := .duty "市场经营者发现不合格农产品的" "" "督促市场内的农产品经营者销毁"
theorem rule_cff8faa8eba1_15 (f : Key → Fact) :
    evaluate check_cff8faa8eba1_15 f = .opposed ↔ Opposed check_cff8faa8eba1_15 f :=
  opposed_iff _ _
example : probes check_cff8faa8eba1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
