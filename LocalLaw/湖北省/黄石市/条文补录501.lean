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

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第三十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_f063caa8ad81_35 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_f063caa8ad81_35 (f : Key → Fact) :
    evaluate check_f063caa8ad81_35 f = .opposed ↔ Opposed check_f063caa8ad81_35 f :=
  opposed_iff _ _
example : probes check_f063caa8ad81_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第十七条（节选）　站点和线路依法调整后，应当及时更改站牌内容。
阶段义务
-/
def check_80299e21f8eb_17 : Clause := .duty "站点和线路依法调整后" "" "及时更改站牌内容"
theorem rule_80299e21f8eb_17 (f : Key → Fact) :
    evaluate check_80299e21f8eb_17 f = .opposed ↔ Opposed check_80299e21f8eb_17 f :=
  opposed_iff _ _
example : probes check_80299e21f8eb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十七条（节选）　环境卫生设施规划设计、竣工验收时，应当征求市、县（市、区）城市管理部门意见。
阶段义务
-/
def check_87aa5a181f3a_37 : Clause := .duty "环境卫生设施规划设计、竣工验收时" "" "征求市、县（市、区）城市管理部门意见"
theorem rule_87aa5a181f3a_37 (f : Key → Fact) :
    evaluate check_87aa5a181f3a_37 f = .opposed ↔ Opposed check_87aa5a181f3a_37 f :=
  opposed_iff _ _
example : probes check_87aa5a181f3a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第十四条（节选）　房屋转让或者出租、出借时，房屋安全责任人应当将涉及房屋安全的基本情况书面告知受让人或者承租人、借用人。
阶段义务
-/
def check_706422380809_14 : Clause := .duty "房屋转让或者出租、出借时" "房屋安全责任人" "将涉及房屋安全的基本情况书面告知受让人或者承租人、借用人"
theorem rule_706422380809_14 (f : Key → Fact) :
    evaluate check_706422380809_14 f = .opposed ↔ Opposed check_706422380809_14 f :=
  opposed_iff _ _
example : probes check_706422380809_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第二十二条（节选）　志愿服务组织依照规定在公共场所开展志愿服务活动时，相关组织和个人应当提供便利。
阶段义务
-/
def check_c5c7a528b6c9_22 : Clause := .duty "志愿服务组织依照规定在公共场所开展志愿服务活动时" "相关组织和个人" "提供便利"
theorem rule_c5c7a528b6c9_22 (f : Key → Fact) :
    evaluate check_c5c7a528b6c9_22 f = .opposed ↔ Opposed check_c5c7a528b6c9_22 f :=
  opposed_iff _ _
example : probes check_c5c7a528b6c9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第十九条（节选）　历史遗留废弃矿山的生态修复工程竣工后，项目承担单位应当按照竣工验收的相关规定办理验收。
阶段义务
-/
def check_8b5312fe23c7_19 : Clause := .duty "历史遗留废弃矿山的生态修复工程竣工后" "项目承担单位" "按照竣工验收的相关规定办理验收"
theorem rule_8b5312fe23c7_19 (f : Key → Fact) :
    evaluate check_8b5312fe23c7_19 f = .opposed ↔ Opposed check_8b5312fe23c7_19 f :=
  opposed_iff _ _
example : probes check_8b5312fe23c7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十五条（节选）　供水主管部门接到报告后，应当通报本级生态环境、卫生健康、水行政等部门。
阶段义务
-/
def check_915e26d67ffc_25 : Clause := .duty "供水主管部门接到报告后" "" "通报本级生态环境、卫生健康、水行政等部门"
theorem rule_915e26d67ffc_25 (f : Key → Fact) :
    evaluate check_915e26d67ffc_25 f = .opposed ↔ Opposed check_915e26d67ffc_25 f :=
  opposed_iff _ _
example : probes check_915e26d67ffc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十六条（节选）　市、县（市、区）人民政府生态环境主管部门发现水质未达标时，应当及时向本级人民政府报告。
阶段义务
-/
def check_915e26d67ffc_26 : Clause := .duty "市、县（市、区）人民政府生态环境主管部门发现水质未达标时" "" "及时向本级人民政府报告"
theorem rule_915e26d67ffc_26 (f : Key → Fact) :
    evaluate check_915e26d67ffc_26 f = .opposed ↔ Opposed check_915e26d67ffc_26 f :=
  opposed_iff _ _
example : probes check_915e26d67ffc_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
