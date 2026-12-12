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

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第十八条（节选）　农业农村主管部门、拉鲁湿地管理机构应当加强水系巡查，并在醒目位置设置警示标志。
并列义务
-/
def check_235a1e614333_18 : Clause := .both "农业农村主管部门、拉鲁湿地管理机构" "加强水系巡查" "在醒目位置设置警示标志"
theorem rule_235a1e614333_18 (f : Key → Fact) :
    evaluate check_235a1e614333_18 f = .opposed ↔ Opposed check_235a1e614333_18 f :=
  opposed_iff _ _
example : probes check_235a1e614333_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第二十三条（节选）　由市人大常委会任命、决定任命和批准任命的国家机关工作人员因离休、退休或调动工作离岗的，提请机关应当提请市人大常委会免职。
条件义务
-/
def check_bf5276af94bf_23 : Clause := .duty "由市人大常委会任命、决定任命和批准任命的国家机关工作人员因离休、退休或调动工作离岗的" "提请机关" "提请市人大常委会免职"
theorem rule_bf5276af94bf_23 (f : Key → Fact) :
    evaluate check_bf5276af94bf_23 f = .opposed ↔ Opposed check_bf5276af94bf_23 f :=
  opposed_iff _ _
example : probes check_bf5276af94bf_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十一条（节选）　提请常务委员会审议的重大事项属于人民代表大会职权范围内的，应当依法提请人民代表大会讨论、决定。
条件义务
-/
def check_53f650789672_21 : Clause := .duty "提请常务委员会审议的重大事项属于人民代表大会职权范围内的" "" "依法提请人民代表大会讨论、决定"
theorem rule_53f650789672_21 (f : Key → Fact) :
    evaluate check_53f650789672_21 f = .opposed ↔ Opposed check_53f650789672_21 f :=
  opposed_iff _ _
example : probes check_53f650789672_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十二条（节选）　质询案以书面答复的，应当由受质询机关主要负责人签署。
条件义务
-/
def check_53f650789672_32 : Clause := .duty "质询案以书面答复的" "" "由受质询机关主要负责人签署"
theorem rule_53f650789672_32 (f : Key → Fact) :
    evaluate check_53f650789672_32 f = .opposed ↔ Opposed check_53f650789672_32 f :=
  opposed_iff _ _
example : probes check_53f650789672_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十七条（节选）　常务委员会组成人员和列席人员需要查阅或者修正其发言记录的，应当在会议期间向记录人员提出。
条件义务
-/
def check_53f650789672_37 : Clause := .duty "常务委员会组成人员和列席人员需要查阅或者修正其发言记录的" "" "在会议期间向记录人员提出"
theorem rule_53f650789672_37 (f : Key → Fact) :
    evaluate check_53f650789672_37 f = .opposed ↔ Opposed check_53f650789672_37 f :=
  opposed_iff _ _
example : probes check_53f650789672_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第二十二条（节选）　因病或者其他特殊原因不能列席的，应当按照规定请假。
条件义务
-/
def check_ebd26707a46a_22 : Clause := .duty "因病或者其他特殊原因不能列席的" "" "按照规定请假"
theorem rule_ebd26707a46a_22 (f : Key → Fact) :
    evaluate check_ebd26707a46a_22 f = .opposed ↔ Opposed check_ebd26707a46a_22 f :=
  opposed_iff _ _
example : probes check_ebd26707a46a_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十一条（节选）　市人民代表大会常务委员会决定接受辞职的，应当报市人民代表大会下次会议备案。
条件义务
-/
def check_ebd26707a46a_41 : Clause := .duty "市人民代表大会常务委员会决定接受辞职的" "" "报市人民代表大会下次会议备案"
theorem rule_ebd26707a46a_41 (f : Key → Fact) :
    evaluate check_ebd26707a46a_41 f = .opposed ↔ Opposed check_ebd26707a46a_41 f :=
  opposed_iff _ _
example : probes check_ebd26707a46a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十六条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_ebd26707a46a_46 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_ebd26707a46a_46 (f : Key → Fact) :
    evaluate check_ebd26707a46a_46 f = .opposed ↔ Opposed check_ebd26707a46a_46 f :=
  opposed_iff _ _
example : probes check_ebd26707a46a_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十九条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_ebd26707a46a_49 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_ebd26707a46a_49 (f : Key → Fact) :
    evaluate check_ebd26707a46a_49 f = .opposed ↔ Opposed check_ebd26707a46a_49 f :=
  opposed_iff _ _
example : probes check_ebd26707a46a_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十一条（节选）　犬只收容场所对依法登记的走失犬能够确定养犬人的，应当通知养犬人在十五日内认领。
条件义务
-/
def check_d62ee5de5ed7_31 : Clause := .duty "犬只收容场所对依法登记的走失犬能够确定养犬人的" "" "通知养犬人在十五日内认领"
theorem rule_d62ee5de5ed7_31 (f : Key → Fact) :
    evaluate check_d62ee5de5ed7_31 f = .opposed ↔ Opposed check_d62ee5de5ed7_31 f :=
  opposed_iff _ _
example : probes check_d62ee5de5ed7_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十五条（节选）　从事犬只销售、护理等经营活动的，应当依法办理登记、防疫、检疫等相关手续。
条件义务
-/
def check_d62ee5de5ed7_35 : Clause := .duty "从事犬只销售、护理等经营活动的" "" "依法办理登记、防疫、检疫等相关手续"
theorem rule_d62ee5de5ed7_35 (f : Key → Fact) :
    evaluate check_d62ee5de5ed7_35 f = .opposed ↔ Opposed check_d62ee5de5ed7_35 f :=
  opposed_iff _ _
example : probes check_d62ee5de5ed7_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十二条（节选）　有关单位不能按时完成立法计划确定的起草任务的，应当向市人民代表大会常务委员会主任会议说明情况。
条件义务
-/
def check_44fe35306cd6_12 : Clause := .duty "有关单位不能按时完成立法计划确定的起草任务的" "" "向市人民代表大会常务委员会主任会议说明情况"
theorem rule_44fe35306cd6_12 (f : Key → Fact) :
    evaluate check_44fe35306cd6_12 f = .opposed ↔ Opposed check_44fe35306cd6_12 f :=
  opposed_iff _ _
example : probes check_44fe35306cd6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十三条（节选）　不列入市人民代表大会常务委员会会议议程的，应当向市人民代表大会常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_44fe35306cd6_33 : Clause := .duty "不列入市人民代表大会常务委员会会议议程的" "" "向市人民代表大会常务委员会会议报告或者向提案人说明"
theorem rule_44fe35306cd6_33 (f : Key → Fact) :
    evaluate check_44fe35306cd6_33 f = .opposed ↔ Opposed check_44fe35306cd6_33 f :=
  opposed_iff _ _
example : probes check_44fe35306cd6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十九条（节选）　对市人民代表大会有关专门委员会的重要意见没有采纳的，应当向市人民代表大会有关专门委员会反馈。
条件义务
-/
def check_44fe35306cd6_39 : Clause := .duty "对市人民代表大会有关专门委员会的重要意见没有采纳的" "" "向市人民代表大会有关专门委员会反馈"
theorem rule_44fe35306cd6_39 (f : Key → Fact) :
    evaluate check_44fe35306cd6_39 f = .opposed ↔ Opposed check_44fe35306cd6_39 f :=
  opposed_iff _ _
example : probes check_44fe35306cd6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第六十三条（节选）　制定和修改后的地方性法规实施满两年的，法规实施机关应当向市人民代表大会常务委员会书面报告地方性法规实施情况。
条件义务
-/
def check_44fe35306cd6_63 : Clause := .duty "制定和修改后的地方性法规实施满两年的" "法规实施机关" "向市人民代表大会常务委员会书面报告地方性法规实施情况"
theorem rule_44fe35306cd6_63 (f : Key → Fact) :
    evaluate check_44fe35306cd6_63 f = .opposed ↔ Opposed check_44fe35306cd6_63 f :=
  opposed_iff _ _
example : probes check_44fe35306cd6_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第十二条（节选）　南北山绿化主管部门和其他有关主管部门应当对养护管理及安全生产情况进行监督，并给予技术指导。
并列义务
-/
def check_3a6084630615_12 : Clause := .both "南北山绿化主管部门和其他有关主管部门" "对养护管理及安全生产情况进行监督" "给予技术指导"
theorem rule_3a6084630615_12 (f : Key → Fact) :
    evaluate check_3a6084630615_12 f = .opposed ↔ Opposed check_3a6084630615_12 f :=
  opposed_iff _ _
example : probes check_3a6084630615_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第四条（节选）　县级人民政府应当建立和完善城乡规划管理机构，并将城乡规划的编制等经费纳入本级财政预算。
并列义务
-/
def check_e7117aa80d4e_4 : Clause := .both "县级人民政府" "建立和完善城乡规划管理机构" "将城乡规划的编制等经费纳入本级财政预算"
theorem rule_e7117aa80d4e_4 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_4 f = .opposed ↔ Opposed check_e7117aa80d4e_4 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第六条（节选）　城乡规划和建设涉及世界文化遗产、历史文化名城、名镇、名村及历史文化街区保护的，应当遵守《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规的规定。
条件义务
-/
def check_e7117aa80d4e_6 : Clause := .duty "城乡规划和建设涉及世界文化遗产、历史文化名城、名镇、名村及历史文化街区保护的" "" "遵守《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规的规定"
theorem rule_e7117aa80d4e_6 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_6 f = .opposed ↔ Opposed check_e7117aa80d4e_6 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第三十二条（节选）　建设项目沿道路、铁路、河道、绿化带等公共用地安排建设的，建设单位应当按照有关规定征用上述公共用地。
条件义务
-/
def check_e7117aa80d4e_32 : Clause := .duty "建设项目沿道路、铁路、河道、绿化带等公共用地安排建设的" "建设单位" "按照有关规定征用上述公共用地"
theorem rule_e7117aa80d4e_32 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_32 f = .opposed ↔ Opposed check_e7117aa80d4e_32 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第三十三条（节选）　城镇建设需要取得建设用地的，应当申请使用规划城镇建设用地。
条件义务
-/
def check_e7117aa80d4e_33 : Clause := .duty "城镇建设需要取得建设用地的" "" "申请使用规划城镇建设用地"
theorem rule_e7117aa80d4e_33 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_33 f = .opposed ↔ Opposed check_e7117aa80d4e_33 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第四十八条（节选）　自然资源行政主管部门核发规划许可证依据的建设项目批准文件被撤销、撤回、吊销或者土地使用权被收回的，自然资源行政主管部门应当注销相应的规划许可证。
条件义务
-/
def check_e7117aa80d4e_48 : Clause := .duty "自然资源行政主管部门核发规划许可证依据的建设项目批准文件被撤销、撤回、吊销或者土地使用权被收回的" "自然资源行政主管部门" "注销相应的规划许可证"
theorem rule_e7117aa80d4e_48 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_48 f = .opposed ↔ Opposed check_e7117aa80d4e_48 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第四十九条（节选）　有关部门核发的行政许可证件与房屋用途相关的，应当与房屋权属证件记载的用途一致。
条件义务
-/
def check_e7117aa80d4e_49 : Clause := .duty "有关部门核发的行政许可证件与房屋用途相关的" "" "与房屋权属证件记载的用途一致"
theorem rule_e7117aa80d4e_49 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_49 f = .opposed ↔ Opposed check_e7117aa80d4e_49 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第五十一条（节选）　确需修改的，应当按照有关法律、法规规定的条件、程序办理。
条件义务
-/
def check_e7117aa80d4e_51 : Clause := .duty "确需修改的" "" "按照有关法律、法规规定的条件、程序办理"
theorem rule_e7117aa80d4e_51 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_51 f = .opposed ↔ Opposed check_e7117aa80d4e_51 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第五十三条（节选）　各级人民政府修改近期建设规划的，应当将修改后的近期建设规划报总体规划审批机关备案。
条件义务
-/
def check_e7117aa80d4e_53 : Clause := .duty "各级人民政府修改近期建设规划的" "" "将修改后的近期建设规划报总体规划审批机关备案"
theorem rule_e7117aa80d4e_53 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_53 f = .opposed ↔ Opposed check_e7117aa80d4e_53 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第五十六条（节选）　符合规划条件依法转让国有土地使用权的，应当持国有土地使用权出让合同、国有土地使用权转让合同和国有土地使用证到自然资源行政主管部门办理变更登记手续。
条件义务
-/
def check_e7117aa80d4e_56 : Clause := .duty "符合规划条件依法转让国有土地使用权的" "" "持国有土地使用权出让合同、国有土地使用权转让合同和国有土地使用证到自然资源行政主管部门办理变更登记手续"
theorem rule_e7117aa80d4e_56 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_56 f = .opposed ↔ Opposed check_e7117aa80d4e_56 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第五十八条（节选）　需要变更已建成的单体建筑物、构筑物规划使用性质的，应当向自然资源行政主管部门提出书面申请。
条件义务
-/
def check_e7117aa80d4e_58 : Clause := .duty "需要变更已建成的单体建筑物、构筑物规划使用性质的" "" "向自然资源行政主管部门提出书面申请"
theorem rule_e7117aa80d4e_58 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_58 f = .opposed ↔ Opposed check_e7117aa80d4e_58 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第二十一条（节选）　城市公共供水工程需破路或者处理障碍物影响其他公共设施正常运行的，应当向有关部门申请办理手续。
条件义务
-/
def check_5dca7e863091_21 : Clause := .duty "城市公共供水工程需破路或者处理障碍物影响其他公共设施正常运行的" "" "向有关部门申请办理手续"
theorem rule_5dca7e863091_21 (f : Key → Fact) :
    evaluate check_5dca7e863091_21 f = .opposed ↔ Opposed check_5dca7e863091_21 f :=
  opposed_iff _ _
example : probes check_5dca7e863091_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第三十条（节选）　用水单位和个人发现结算计量水表损坏的，应当及时告知城市公共供水单位。
条件义务
-/
def check_5dca7e863091_30 : Clause := .duty "用水单位和个人发现结算计量水表损坏的" "" "及时告知城市公共供水单位"
theorem rule_5dca7e863091_30 (f : Key → Fact) :
    evaluate check_5dca7e863091_30 f = .opposed ↔ Opposed check_5dca7e863091_30 f :=
  opposed_iff _ _
example : probes check_5dca7e863091_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第三十二条（节选）　用水单位和个人改变用水类别、扩大用水范围、变更户名、水表分户、移表或者停止用水的，应当向城市公共供水单位办理变更手续。
条件义务
-/
def check_5dca7e863091_32 : Clause := .duty "用水单位和个人改变用水类别、扩大用水范围、变更户名、水表分户、移表或者停止用水的" "" "向城市公共供水单位办理变更手续"
theorem rule_5dca7e863091_32 (f : Key → Fact) :
    evaluate check_5dca7e863091_32 f = .opposed ↔ Opposed check_5dca7e863091_32 f :=
  opposed_iff _ _
example : probes check_5dca7e863091_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第三十四条（节选）　新建、改建、扩建的建筑物对供水水压要求超过国家规定标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_5dca7e863091_34 : Clause := .duty "新建、改建、扩建的建筑物对供水水压要求超过国家规定标准的" "建设单位" "配套建设二次供水设施"
theorem rule_5dca7e863091_34 (f : Key → Fact) :
    evaluate check_5dca7e863091_34 f = .opposed ↔ Opposed check_5dca7e863091_34 f :=
  opposed_iff _ _
example : probes check_5dca7e863091_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第二十九条（节选）　在城市规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向市、县（区）人民政府自然资源主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_4cba56d63f79_29 : Clause := .duty "在城市规划区内进行建筑物、构筑物、道路、管线和其他工程建设的" "建设单位或者个人" "向市、县（区）人民政府自然资源主管部门申请办理建设工程规划许可证"
theorem rule_4cba56d63f79_29 (f : Key → Fact) :
    evaluate check_4cba56d63f79_29 f = .opposed ↔ Opposed check_4cba56d63f79_29 f :=
  opposed_iff _ _
example : probes check_4cba56d63f79_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第三十条（节选）　市、县（区）人民政府城市管理、园林主管部门和其他有关主管部门应当制定相应的突发事件应急预案，并组织开展应急知识的宣传普及活动和应急演练。
并列义务
-/
def check_4cba56d63f79_30 : Clause := .both "市、县（区）人民政府城市管理、园林主管部门和其他有关主管部门" "制定相应的突发事件应急预案" "组织开展应急知识的宣传普及活动和应急演练"
theorem rule_4cba56d63f79_30 (f : Key → Fact) :
    evaluate check_4cba56d63f79_30 f = .opposed ↔ Opposed check_4cba56d63f79_30 f :=
  opposed_iff _ _
example : probes check_4cba56d63f79_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_4ea976024e74_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_4ea976024e74_9 (f : Key → Fact) :
    evaluate check_4ea976024e74_9 f = .opposed ↔ Opposed check_4ea976024e74_9 f :=
  opposed_iff _ _
example : probes check_4ea976024e74_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十二条（节选）　出现破旧、污损或者丢失的，维护管理单位应当及时维修、更换、清洗或者补设。
条件义务
-/
def check_bd5b83cfad63_22 : Clause := .duty "出现破旧、污损或者丢失的" "维护管理单位" "及时维修、更换、清洗或者补设"
theorem rule_bd5b83cfad63_22 (f : Key → Fact) :
    evaluate check_bd5b83cfad63_22 f = .opposed ↔ Opposed check_bd5b83cfad63_22 f :=
  opposed_iff _ _
example : probes check_bd5b83cfad63_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十八条（节选）　在公共场所设置标语、宣传品的，应当按照市政市容主管部门和相关部门批准的范围、地点、数量、规格、内容和期限设置。
条件义务
-/
def check_bd5b83cfad63_28 : Clause := .duty "在公共场所设置标语、宣传品的" "" "按照市政市容主管部门和相关部门批准的范围、地点、数量、规格、内容和期限设置"
theorem rule_bd5b83cfad63_28 (f : Key → Fact) :
    evaluate check_bd5b83cfad63_28 f = .opposed ↔ Opposed check_bd5b83cfad63_28 f :=
  opposed_iff _ _
example : probes check_bd5b83cfad63_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第三十二条（节选）　夜景照明和路灯照明设施损坏、断亮的，应当及时维修或者更换。
条件义务
-/
def check_bd5b83cfad63_32 : Clause := .duty "夜景照明和路灯照明设施损坏、断亮的" "" "及时维修或者更换"
theorem rule_bd5b83cfad63_32 (f : Key → Fact) :
    evaluate check_bd5b83cfad63_32 f = .opposed ↔ Opposed check_bd5b83cfad63_32 f :=
  opposed_iff _ _
example : probes check_bd5b83cfad63_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第三十六条（节选）　车身不整洁或者破损的，应当及时清洗、维修。
条件义务
-/
def check_bd5b83cfad63_36 : Clause := .duty "车身不整洁或者破损的" "" "及时清洗、维修"
theorem rule_bd5b83cfad63_36 (f : Key → Fact) :
    evaluate check_bd5b83cfad63_36 f = .opposed ↔ Opposed check_bd5b83cfad63_36 f :=
  opposed_iff _ _
example : probes check_bd5b83cfad63_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第十九条（节选）　工程施工单位需要使用施工现场的建筑垃圾用于回填的，应当使用符合回填标准的建筑垃圾。
条件义务
-/
def check_d62f32ccbf35_19 : Clause := .duty "工程施工单位需要使用施工现场的建筑垃圾用于回填的" "" "使用符合回填标准的建筑垃圾"
theorem rule_d62f32ccbf35_19 (f : Key → Fact) :
    evaluate check_d62f32ccbf35_19 f = .opposed ↔ Opposed check_d62f32ccbf35_19 f :=
  opposed_iff _ _
example : probes check_d62f32ccbf35_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第十五条（节选）　道路停车泊位取消的，应当及时清除停车泊位线。
条件义务
-/
def check_a19eb95e29a2_15 : Clause := .duty "道路停车泊位取消的" "" "及时清除停车泊位线"
theorem rule_a19eb95e29a2_15 (f : Key → Fact) :
    evaluate check_a19eb95e29a2_15 f = .opposed ↔ Opposed check_a19eb95e29a2_15 f :=
  opposed_iff _ _
example : probes check_a19eb95e29a2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十九条（节选）　农牧民进行宅基地建设的，应当申请乡村建设规划许可证。
条件义务
-/
def check_b75d8a82e50c_19 : Clause := .duty "农牧民进行宅基地建设的" "" "申请乡村建设规划许可证"
theorem rule_b75d8a82e50c_19 (f : Key → Fact) :
    evaluate check_b75d8a82e50c_19 f = .opposed ↔ Opposed check_b75d8a82e50c_19 f :=
  opposed_iff _ _
example : probes check_b75d8a82e50c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二十四条（节选）　确需变更的，应当经原审批发证机关同意后办理变更手续。
条件义务
-/
def check_b75d8a82e50c_24 : Clause := .duty "确需变更的" "" "经原审批发证机关同意后办理变更手续"
theorem rule_b75d8a82e50c_24 (f : Key → Fact) :
    evaluate check_b75d8a82e50c_24 f = .opposed ↔ Opposed check_b75d8a82e50c_24 f :=
  opposed_iff _ _
example : probes check_b75d8a82e50c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二十五条（节选）　经营者以农牧民住宅从事各类经营活动的，应当依法符合所从事行业对房屋的条件要求。
条件义务
-/
def check_b75d8a82e50c_25 : Clause := .duty "经营者以农牧民住宅从事各类经营活动的" "" "依法符合所从事行业对房屋的条件要求"
theorem rule_b75d8a82e50c_25 (f : Key → Fact) :
    evaluate check_b75d8a82e50c_25 f = .opposed ↔ Opposed check_b75d8a82e50c_25 f :=
  opposed_iff _ _
example : probes check_b75d8a82e50c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第二十条（节选）　在河道管理范围内修建桥梁、码头和临河建筑物等的，应当经县级以上人民政府水主管部门批准。
条件义务
-/
def check_d3f1b09438f5_20 : Clause := .duty "在河道管理范围内修建桥梁、码头和临河建筑物等的" "" "经县级以上人民政府水主管部门批准"
theorem rule_d3f1b09438f5_20 (f : Key → Fact) :
    evaluate check_d3f1b09438f5_20 f = .opposed ↔ Opposed check_d3f1b09438f5_20 f :=
  opposed_iff _ _
example : probes check_d3f1b09438f5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第二十五条（节选）　取用水单位和个人应当在取水口装置经质量技术监督部门认可的计量设施，并按照规定填报取水报表。
并列义务
-/
def check_d3f1b09438f5_25 : Clause := .both "取用水单位和个人" "在取水口装置经质量技术监督部门认可的计量设施" "按照规定填报取水报表"
theorem rule_d3f1b09438f5_25 (f : Key → Fact) :
    evaluate check_d3f1b09438f5_25 f = .opposed ↔ Opposed check_d3f1b09438f5_25 f :=
  opposed_iff _ _
example : probes check_d3f1b09438f5_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四十五条（节选）　业主大会成立后作出选聘或者续聘物业服务人决定的，业主委员会应当与业主大会选聘或者续聘的物业服务人签订书面物业服务合同。
条件义务
-/
def check_6ce3c5d2fad8_45 : Clause := .duty "业主大会成立后作出选聘或者续聘物业服务人决定的" "业主委员会" "与业主大会选聘或者续聘的物业服务人签订书面物业服务合同"
theorem rule_6ce3c5d2fad8_45 (f : Key → Fact) :
    evaluate check_6ce3c5d2fad8_45 f = .opposed ↔ Opposed check_6ce3c5d2fad8_45 f :=
  opposed_iff _ _
example : probes check_6ce3c5d2fad8_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四十九条（节选）　县（区）住房和城乡建设主管部门应当会同街道办事处、乡镇人民政府建立物业服务人及其从业人员、业主委员会在物业管理中的信用档案，并向公众提供查询服务。
并列义务
-/
def check_6ce3c5d2fad8_49 : Clause := .both "县（区）住房和城乡建设主管部门" "会同街道办事处、乡镇人民政府建立物业服务人及其从业人员、业主委员会在物业管理中的信用档案" "向公众提供查询服务"
theorem rule_6ce3c5d2fad8_49 (f : Key → Fact) :
    evaluate check_6ce3c5d2fad8_49 f = .opposed ↔ Opposed check_6ce3c5d2fad8_49 f :=
  opposed_iff _ _
example : probes check_6ce3c5d2fad8_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十三条（节选）　业主出租房屋的，应当按照房屋租赁管理有关规定执行。
条件义务
-/
def check_6ce3c5d2fad8_63 : Clause := .duty "业主出租房屋的" "" "按照房屋租赁管理有关规定执行"
theorem rule_6ce3c5d2fad8_63 (f : Key → Fact) :
    evaluate check_6ce3c5d2fad8_63 f = .opposed ↔ Opposed check_6ce3c5d2fad8_63 f :=
  opposed_iff _ _
example : probes check_6ce3c5d2fad8_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二十九条（节选）　城市绿化主管部门、林业和草原主管部门应当对绿化养护管理情况进行监督，并给予技术指导。
并列义务
-/
def check_e4e2300e5ea0_29 : Clause := .both "城市绿化主管部门、林业和草原主管部门" "对绿化养护管理情况进行监督" "给予技术指导"
theorem rule_e4e2300e5ea0_29 (f : Key → Fact) :
    evaluate check_e4e2300e5ea0_29 f = .opposed ↔ Opposed check_e4e2300e5ea0_29 f :=
  opposed_iff _ _
example : probes check_e4e2300e5ea0_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第三十五条（节选）　市政、交通、电力、通讯等建设项目影响绿化的，建设单位应当在施工前与城市绿化主管部门、林业和草原主管部门商定保护、恢复措施。
条件义务
-/
def check_e4e2300e5ea0_35 : Clause := .duty "市政、交通、电力、通讯等建设项目影响绿化的" "建设单位" "在施工前与城市绿化主管部门、林业和草原主管部门商定保护、恢复措施"
theorem rule_e4e2300e5ea0_35 (f : Key → Fact) :
    evaluate check_e4e2300e5ea0_35 f = .opposed ↔ Opposed check_e4e2300e5ea0_35 f :=
  opposed_iff _ _
example : probes check_e4e2300e5ea0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第二十二条（节选）　未纳入网格化服务管理事项清单的，不得要求网格员办理或者协助办理。
条件禁止
-/
def check_03d3aea62d63_22 : Clause := .ban "未纳入网格化服务管理事项清单的" "" "要求网格员办理或者协助办理"
theorem rule_03d3aea62d63_22 (f : Key → Fact) :
    evaluate check_03d3aea62d63_22 f = .opposed ↔ Opposed check_03d3aea62d63_22 f :=
  opposed_iff _ _
example : probes check_03d3aea62d63_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
