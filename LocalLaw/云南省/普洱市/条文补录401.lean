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

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第三十六条（节选）　对常务委员会组成人员和有关委员会的重要审议意见没有采纳的，应当向其说明。
条件义务
-/
def check_d7c735d0cee7_36 : Clause := .duty "对常务委员会组成人员和有关委员会的重要审议意见没有采纳的" "" "向其说明"
theorem rule_d7c735d0cee7_36 (f : Key → Fact) :
    evaluate check_d7c735d0cee7_36 f = .opposed ↔ Opposed check_d7c735d0cee7_36 f :=
  opposed_iff _ _
example : probes check_d7c735d0cee7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第五十条（节选）　地方性法规明确要求有关机关对专门事项作出配套的具体规定的，有关机关应当自地方性法规施行之日起1年内作出规定。
条件义务
-/
def check_d7c735d0cee7_50 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套的具体规定的" "有关机关" "自地方性法规施行之日起1年内作出规定"
theorem rule_d7c735d0cee7_50 (f : Key → Fact) :
    evaluate check_d7c735d0cee7_50 f = .opposed ↔ Opposed check_d7c735d0cee7_50 f :=
  opposed_iff _ _
example : probes check_d7c735d0cee7_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第八条（节选）　市、县（区）人民政府应当将养老服务设施建设用地纳入国土空间规划和土地利用年度计划，并在土地利用年度计划中优先安排。
并列义务
-/
def check_0e62bd00764a_8 : Clause := .both "市、县（区）人民政府" "将养老服务设施建设用地纳入国土空间规划和土地利用年度计划" "在土地利用年度计划中优先安排"
theorem rule_0e62bd00764a_8 (f : Key → Fact) :
    evaluate check_0e62bd00764a_8 f = .opposed ↔ Opposed check_0e62bd00764a_8 f :=
  opposed_iff _ _
example : probes check_0e62bd00764a_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十八条（节选）　市、县（区）民政、审计、财政等部门应当对养老服务机构、组织使用政府补贴、补助资金情况进行监督、检查，并依法公布监督检查结果。
并列义务
-/
def check_0e62bd00764a_38 : Clause := .both "市、县（区）民政、审计、财政等部门" "对养老服务机构、组织使用政府补贴、补助资金情况进行监督、检查" "依法公布监督检查结果"
theorem rule_0e62bd00764a_38 (f : Key → Fact) :
    evaluate check_0e62bd00764a_38 f = .opposed ↔ Opposed check_0e62bd00764a_38 f :=
  opposed_iff _ _
example : probes check_0e62bd00764a_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第四十一条（节选）　市、县（区）民政部门应当加强对养老服务机构预收服务费用等行为的监管，并制定具体管理办法。
并列义务
-/
def check_0e62bd00764a_41 : Clause := .both "市、县（区）民政部门" "加强对养老服务机构预收服务费用等行为的监管" "制定具体管理办法"
theorem rule_0e62bd00764a_41 (f : Key → Fact) :
    evaluate check_0e62bd00764a_41 f = .opposed ↔ Opposed check_0e62bd00764a_41 f :=
  opposed_iff _ _
example : probes check_0e62bd00764a_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十六条（节选）　国家机关、企事业单位、社会组织应当将文明行为规范纳入职业规范要求，并把文明行为培训作为入职、岗位培训的重要内容。
并列义务
-/
def check_0e8aec98c0c4_26 : Clause := .both "国家机关、企事业单位、社会组织" "将文明行为规范纳入职业规范要求" "把文明行为培训作为入职、岗位培训的重要内容"
theorem rule_0e8aec98c0c4_26 (f : Key → Fact) :
    evaluate check_0e8aec98c0c4_26 f = .opposed ↔ Opposed check_0e8aec98c0c4_26 f :=
  opposed_iff _ _
example : probes check_0e8aec98c0c4_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第十八条（节选）　采砂作业方式、机具需要变更的，应当向作出许可决定的县（区）人民政府水行政主管部门申请办理变更手续。
条件义务
-/
def check_4f12ed2a15e7_18 : Clause := .duty "采砂作业方式、机具需要变更的" "" "向作出许可决定的县（区）人民政府水行政主管部门申请办理变更手续"
theorem rule_4f12ed2a15e7_18 (f : Key → Fact) :
    evaluate check_4f12ed2a15e7_18 f = .opposed ↔ Opposed check_4f12ed2a15e7_18 f :=
  opposed_iff _ _
example : probes check_4f12ed2a15e7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十七条（节选）　公安、卫生健康、供水、供电、供气、通信、城市管理、综合行政执法、邮政等单位以及消防救援机构进入物业管理区域提供服务或者履行监管职责的，业主、物业服务人应当按照有关规定予以配合。
条件义务
-/
def check_445492ab2ce7_37 : Clause := .duty "公安、卫生健康、供水、供电、供气、通信、城市管理、综合行政执法、邮政等单位以及消防救援机构进入物业管理区域提供服务或者履行监管职责的" "业主、物业服务人" "按照有关规定予以配合"
theorem rule_445492ab2ce7_37 (f : Key → Fact) :
    evaluate check_445492ab2ce7_37 f = .opposed ↔ Opposed check_445492ab2ce7_37 f :=
  opposed_iff _ _
example : probes check_445492ab2ce7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十八条（节选）　未交存首期专项维修资金的，开发建设单位不得将房屋交付买受人。
条件禁止
-/
def check_445492ab2ce7_38 : Clause := .ban "未交存首期专项维修资金的" "开发建设单位" "将房屋交付买受人"
theorem rule_445492ab2ce7_38 (f : Key → Fact) :
    evaluate check_445492ab2ce7_38 f = .opposed ↔ Opposed check_445492ab2ce7_38 f :=
  opposed_iff _ _
example : probes check_445492ab2ce7_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第十三条（节选）　市、县（区）人民政府应当加强茶马古道沿线交通、市政公用、生活服务、公共文化体育和旅游等基础设施建设，并将茶马古道文化元素融入城镇建设和美丽乡村建设。
并列义务
-/
def check_a6f9c0e63912_13 : Clause := .both "市、县（区）人民政府" "加强茶马古道沿线交通、市政公用、生活服务、公共文化体育和旅游等基础设施建设" "将茶马古道文化元素融入城镇建设和美丽乡村建设"
theorem rule_a6f9c0e63912_13 (f : Key → Fact) :
    evaluate check_a6f9c0e63912_13 f = .opposed ↔ Opposed check_a6f9c0e63912_13 f :=
  opposed_iff _ _
example : probes check_a6f9c0e63912_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
