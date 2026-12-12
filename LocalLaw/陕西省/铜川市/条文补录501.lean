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

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第三十条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_75f8636c416e_30 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_75f8636c416e_30 (f : Key → Fact) :
    evaluate check_75f8636c416e_30 f = .opposed ↔ Opposed check_75f8636c416e_30 f :=
  opposed_iff _ _
example : probes check_75f8636c416e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第五十三条（节选）　向市人民代表大会常务委员会提出法规案时，应当提供第三方评估报告。
阶段义务
-/
def check_75f8636c416e_53 : Clause := .duty "向市人民代表大会常务委员会提出法规案时" "" "提供第三方评估报告"
theorem rule_75f8636c416e_53 (f : Key → Fact) :
    evaluate check_75f8636c416e_53 f = .opposed ↔ Opposed check_75f8636c416e_53 f :=
  opposed_iff _ _
example : probes check_75f8636c416e_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_75f8636c416e_62 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_75f8636c416e_62 (f : Key → Fact) :
    evaluate check_75f8636c416e_62 f = .opposed ↔ Opposed check_75f8636c416e_62 f :=
  opposed_iff _ _
example : probes check_75f8636c416e_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第二十五条（节选）　在设计用于商业经营的建筑物时，应当预留餐饮业专用烟道和废气、噪声等污染防治设施的安装位置。
阶段义务
-/
def check_4b13ea9cd0e2_25 : Clause := .duty "在设计用于商业经营的建筑物时" "" "预留餐饮业专用烟道和废气、噪声等污染防治设施的安装位置"
theorem rule_4b13ea9cd0e2_25 (f : Key → Fact) :
    evaluate check_4b13ea9cd0e2_25 f = .opposed ↔ Opposed check_4b13ea9cd0e2_25 f :=
  opposed_iff _ _
example : probes check_4b13ea9cd0e2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第十四条（节选）　自然资源部门在核发建设用地规划许可证时，应当列明该项目的年径流总量控制率等海绵城市建设管控指标。
阶段义务
-/
def check_68bf4bd9a833_14 : Clause := .duty "自然资源部门在核发建设用地规划许可证时" "" "列明该项目的年径流总量控制率等海绵城市建设管控指标"
theorem rule_68bf4bd9a833_14 (f : Key → Fact) :
    evaluate check_68bf4bd9a833_14 f = .opposed ↔ Opposed check_68bf4bd9a833_14 f :=
  opposed_iff _ _
example : probes check_68bf4bd9a833_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第十八条（节选）　海绵城市设施移交后，建设单位应当及时确定运行维护单位。
阶段义务
-/
def check_68bf4bd9a833_18 : Clause := .duty "海绵城市设施移交后" "建设单位" "及时确定运行维护单位"
theorem rule_68bf4bd9a833_18 (f : Key → Fact) :
    evaluate check_68bf4bd9a833_18 f = .opposed ↔ Opposed check_68bf4bd9a833_18 f :=
  opposed_iff _ _
example : probes check_68bf4bd9a833_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十四条（节选）　发展改革部门制定循环经济发展扶持政策时，应当对符合本市城市功能需要和相关产业发展导向的生活垃圾分类项目予以支持。
阶段义务
-/
def check_b3e9e3a88205_14 : Clause := .duty "发展改革部门制定循环经济发展扶持政策时" "" "对符合本市城市功能需要和相关产业发展导向的生活垃圾分类项目予以支持"
theorem rule_b3e9e3a88205_14 (f : Key → Fact) :
    evaluate check_b3e9e3a88205_14 f = .opposed ↔ Opposed check_b3e9e3a88205_14 f :=
  opposed_iff _ _
example : probes check_b3e9e3a88205_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二十六条（节选）　民政、交通运输、文化和旅游等部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时，应当包含照金革命旧址相关内容。
阶段义务
-/
def check_0b59817a509b_26 : Clause := .duty "民政、交通运输、文化和旅游等部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时" "" "包含照金革命旧址相关内容"
theorem rule_0b59817a509b_26 (f : Key → Fact) :
    evaluate check_0b59817a509b_26 f = .opposed ↔ Opposed check_0b59817a509b_26 f :=
  opposed_iff _ _
example : probes check_0b59817a509b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
