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

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第二十九条（节选）　发生洪涝灾害后，各级人民政府应当组织有关部门、单位做好灾区的生活供给、卫生防疫、救灾物资供应、治安管理、学校复课、恢复生产和重建等救灾工作以及各项城市防洪排涝工程设施灾毁的修复工作。
阶段义务
-/
def check_1d6a08926a99_29 : Clause := .duty "发生洪涝灾害后" "各级人民政府" "组织有关部门、单位做好灾区的生活供给、卫生防疫、救灾物资供应、治安管理、学校复课、恢复生产和重建等救灾工作以及各项城市防洪排涝工程设施灾毁的修复工作"
theorem rule_1d6a08926a99_29 (f : Key → Fact) :
    evaluate check_1d6a08926a99_29 f = .opposed ↔ Opposed check_1d6a08926a99_29 f :=
  opposed_iff _ _
example : probes check_1d6a08926a99_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十一条（节选）　对不可移动朱子文化遗存进行修缮时，应当将修缮方案书面报所在地的县级文化文物主管部门批准。
阶段义务
-/
def check_e2baa7a7ae66_21 : Clause := .duty "对不可移动朱子文化遗存进行修缮时" "" "将修缮方案书面报所在地的县级文化文物主管部门批准"
theorem rule_e2baa7a7ae66_21 (f : Key → Fact) :
    evaluate check_e2baa7a7ae66_21 f = .opposed ↔ Opposed check_e2baa7a7ae66_21 f :=
  opposed_iff _ _
example : probes check_e2baa7a7ae66_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十七条（节选）　在征集、收购时，应当遵循公平、自愿原则。
阶段义务
-/
def check_e2baa7a7ae66_27 : Clause := .duty "在征集、收购时" "" "遵循公平、自愿原则"
theorem rule_e2baa7a7ae66_27 (f : Key → Fact) :
    evaluate check_e2baa7a7ae66_27 f = .opposed ↔ Opposed check_e2baa7a7ae66_27 f :=
  opposed_iff _ _
example : probes check_e2baa7a7ae66_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第二十四条（节选）　海绵城市设施竣工验收合格后，应当及时移交运营维护单位。
阶段义务
-/
def check_fe51e9f285c0_24 : Clause := .duty "海绵城市设施竣工验收合格后" "" "及时移交运营维护单位"
theorem rule_fe51e9f285c0_24 (f : Key → Fact) :
    evaluate check_fe51e9f285c0_24 f = .opposed ↔ Opposed check_fe51e9f285c0_24 f :=
  opposed_iff _ _
example : probes check_fe51e9f285c0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第二十八条（节选）　民政、交通运输、城乡建设、城市管理、旅游等部门在制作辖区地图、公众服务平台开发、公共交通站台建设、旅游交通标志和设施标牌设置、市政设施设计等时，应当包含革命旧址相关内容。
阶段义务
-/
def check_d39b0398f916_28 : Clause := .duty "民政、交通运输、城乡建设、城市管理、旅游等部门在制作辖区地图、公众服务平台开发、公共交通站台建设、旅游交通标志和设施标牌设置、市政设施设计等时" "" "包含革命旧址相关内容"
theorem rule_d39b0398f916_28 (f : Key → Fact) :
    evaluate check_d39b0398f916_28 f = .opposed ↔ Opposed check_d39b0398f916_28 f :=
  opposed_iff _ _
example : probes check_d39b0398f916_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十六条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等有关部门。
阶段义务
-/
def check_a11bec652210_26 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等有关部门"
theorem rule_a11bec652210_26 (f : Key → Fact) :
    evaluate check_a11bec652210_26 f = .opposed ↔ Opposed check_a11bec652210_26 f :=
  opposed_iff _ _
example : probes check_a11bec652210_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
