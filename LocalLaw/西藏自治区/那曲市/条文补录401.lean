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

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第二十二条（节选）　提请常务委员会审议的重大事项属于人民代表大会职权范围内的，应当依法提请人民代表大会讨论、决定。
条件义务
-/
def check_a5cd4a92aa86_22 : Clause := .duty "提请常务委员会审议的重大事项属于人民代表大会职权范围内的" "" "依法提请人民代表大会讨论、决定"
theorem rule_a5cd4a92aa86_22 (f : Key → Fact) :
    evaluate check_a5cd4a92aa86_22 f = .opposed ↔ Opposed check_a5cd4a92aa86_22 f :=
  opposed_iff _ _
example : probes check_a5cd4a92aa86_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第三十一条（节选）　质询案以书面答复的，应当由受质询机关负责人签署。
条件义务
-/
def check_a5cd4a92aa86_31 : Clause := .duty "质询案以书面答复的" "" "由受质询机关负责人签署"
theorem rule_a5cd4a92aa86_31 (f : Key → Fact) :
    evaluate check_a5cd4a92aa86_31 f = .opposed ↔ Opposed check_a5cd4a92aa86_31 f :=
  opposed_iff _ _
example : probes check_a5cd4a92aa86_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第九条（节选）　市人民政府应当将立法所需经费列入本级财政预算，并予以保障。
并列义务
-/
def check_ad4a4313dbf9_9 : Clause := .both "市人民政府" "将立法所需经费列入本级财政预算" "予以保障"
theorem rule_ad4a4313dbf9_9 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_9 f = .opposed ↔ Opposed check_ad4a4313dbf9_9 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第二十四条（节选）　不列入议程的，应当向市人民代表大会报告或者向提案人作出说明。
条件义务
-/
def check_ad4a4313dbf9_24 : Clause := .duty "不列入议程的" "" "向市人民代表大会报告或者向提案人作出说明"
theorem rule_ad4a4313dbf9_24 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_24 f = .opposed ↔ Opposed check_ad4a4313dbf9_24 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十五条（节选）　不列入会议议程的，应当向市人民代表大会常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ad4a4313dbf9_35 : Clause := .duty "不列入会议议程的" "" "向市人民代表大会常务委员会会议报告或者向提案人说明"
theorem rule_ad4a4313dbf9_35 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_35 f = .opposed ↔ Opposed check_ad4a4313dbf9_35 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第四十二条（节选）　对市人民代表大会有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_ad4a4313dbf9_42 : Clause := .duty "对市人民代表大会有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_ad4a4313dbf9_42 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_42 f = .opposed ↔ Opposed check_ad4a4313dbf9_42 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第七十一条（节选）　地方性法规明确要求对专门事项作出配套的具体规定的，有关国家机关应当自地方性法规施行之日起一年内作出规定。
条件义务
-/
def check_ad4a4313dbf9_71 : Clause := .duty "地方性法规明确要求对专门事项作出配套的具体规定的" "有关国家机关" "自地方性法规施行之日起一年内作出规定"
theorem rule_ad4a4313dbf9_71 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_71 f = .opposed ↔ Opposed check_ad4a4313dbf9_71 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第七十二条（节选）　制定和修改的地方性法规实施满两年的，法规实施机关应当向市人民代表大会常务委员会书面报告法规实施情况。
条件义务
-/
def check_ad4a4313dbf9_72 : Clause := .duty "制定和修改的地方性法规实施满两年的" "法规实施机关" "向市人民代表大会常务委员会书面报告法规实施情况"
theorem rule_ad4a4313dbf9_72 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_72 f = .opposed ↔ Opposed check_ad4a4313dbf9_72 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第七十六条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_ad4a4313dbf9_76 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_ad4a4313dbf9_76 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_76 f = .opposed ↔ Opposed check_ad4a4313dbf9_76 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四十五条（节选）　对不符合标准的，应当责令有关单位限期改造。
条件义务
-/
def check_758078a36296_45 : Clause := .duty "对不符合标准的" "" "责令有关单位限期改造"
theorem rule_758078a36296_45 (f : Key → Fact) :
    evaluate check_758078a36296_45 f = .opposed ↔ Opposed check_758078a36296_45 f :=
  opposed_iff _ _
example : probes check_758078a36296_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十九条（节选）　车站、广场、街道等公共场所和公共交通工具具备相应条件的，应当按照规定刊播公益广告。
条件义务
-/
def check_ab5c970de08e_29 : Clause := .duty "车站、广场、街道等公共场所和公共交通工具具备相应条件的" "" "按照规定刊播公益广告"
theorem rule_ab5c970de08e_29 (f : Key → Fact) :
    evaluate check_ab5c970de08e_29 f = .opposed ↔ Opposed check_ab5c970de08e_29 f :=
  opposed_iff _ _
example : probes check_ab5c970de08e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第三十五条（节选）　对违法行为依法不予行政处罚的，行政机关应当对当事人进行教育。
条件义务
-/
def check_ab5c970de08e_35 : Clause := .duty "对违法行为依法不予行政处罚的" "行政机关" "对当事人进行教育"
theorem rule_ab5c970de08e_35 (f : Key → Fact) :
    evaluate check_ab5c970de08e_35 f = .opposed ↔ Opposed check_ab5c970de08e_35 f :=
  opposed_iff _ _
example : probes check_ab5c970de08e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第二十九条（节选）　市、县（区）人民政府林业草原主管部门应当会同市场监督管理、商务、特色产业发展、公安等有关部门对那曲冬虫夏草市场进行监督检查，并建立违法行为投诉、举报制度。
并列义务
-/
def check_5972f075a288_29 : Clause := .both "市、县（区）人民政府林业草原主管部门" "会同市场监督管理、商务、特色产业发展、公安等有关部门对那曲冬虫夏草市场进行监督检查" "建立违法行为投诉、举报制度"
theorem rule_5972f075a288_29 (f : Key → Fact) :
    evaluate check_5972f075a288_29 f = .opposed ↔ Opposed check_5972f075a288_29 f :=
  opposed_iff _ _
example : probes check_5972f075a288_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第二十一条（节选）　市、县（区）人民政府应当组织对分散式饮用水水源水质每年至少抽样检测一次，并公示检测结果。
并列义务
-/
def check_fad54f77c27e_21 : Clause := .both "市、县（区）人民政府" "组织对分散式饮用水水源水质每年至少抽样检测一次" "公示检测结果"
theorem rule_fad54f77c27e_21 (f : Key → Fact) :
    evaluate check_fad54f77c27e_21 f = .opposed ↔ Opposed check_fad54f77c27e_21 f :=
  opposed_iff _ _
example : probes check_fad54f77c27e_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第三十一条（节选）　市、县（区）人民政府及其有关部门应当依法编制饮用水安全突发事件应急预案，并定期组织演练。
并列义务
-/
def check_fad54f77c27e_31 : Clause := .both "市、县（区）人民政府及其有关部门" "依法编制饮用水安全突发事件应急预案" "定期组织演练"
theorem rule_fad54f77c27e_31 (f : Key → Fact) :
    evaluate check_fad54f77c27e_31 f = .opposed ↔ Opposed check_fad54f77c27e_31 f :=
  opposed_iff _ _
example : probes check_fad54f77c27e_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
