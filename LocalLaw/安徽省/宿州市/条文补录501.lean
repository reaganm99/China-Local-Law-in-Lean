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

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第十一条（节选）　自然资源和规划部门在审定时，应当征求同级城市管理等有关部门意见。
阶段义务
-/
def check_ad63e44c3c02_11 : Clause := .duty "自然资源和规划部门在审定时" "" "征求同级城市管理等有关部门意见"
theorem rule_ad63e44c3c02_11 (f : Key → Fact) :
    evaluate check_ad63e44c3c02_11 f = .opposed ↔ Opposed check_ad63e44c3c02_11 f :=
  opposed_iff _ _
example : probes check_ad63e44c3c02_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门在组织编制国土空间规划、详细规划以及文物保护、文化旅游等相关专项规划时，应当将淮海战役红色资源保护作为重要内容。
阶段义务
-/
def check_194f2de6a466_14 : Clause := .duty "市、县（区）人民政府及其有关部门在组织编制国土空间规划、详细规划以及文物保护、文化旅游等相关专项规划时" "" "将淮海战役红色资源保护作为重要内容"
theorem rule_194f2de6a466_14 (f : Key → Fact) :
    evaluate check_194f2de6a466_14 f = .opposed ↔ Opposed check_194f2de6a466_14 f :=
  opposed_iff _ _
example : probes check_194f2de6a466_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第八条（节选）　市、县（区）人民政府在每年向本级人民代表大会或者常务委员会报告环境状况和环境保护目标完成情况时，应当报告饮用水水源地的保护情况。
阶段义务
-/
def check_3287b0b949c7_8 : Clause := .duty "市、县（区）人民政府在每年向本级人民代表大会或者常务委员会报告环境状况和环境保护目标完成情况时" "" "报告饮用水水源地的保护情况"
theorem rule_3287b0b949c7_8 (f : Key → Fact) :
    evaluate check_3287b0b949c7_8 f = .opposed ↔ Opposed check_3287b0b949c7_8 f :=
  opposed_iff _ _
example : probes check_3287b0b949c7_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第三十二条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等有关部门。
阶段义务
-/
def check_3287b0b949c7_32 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等有关部门"
theorem rule_3287b0b949c7_32 (f : Key → Fact) :
    evaluate check_3287b0b949c7_32 f = .opposed ↔ Opposed check_3287b0b949c7_32 f :=
  opposed_iff _ _
example : probes check_3287b0b949c7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第七条（节选）　市、县（区）人民政府农业农村部门在组织编制高标准农田建设规划时，应当征求同级发展改革、财政、自然资源和规划、交通运输、水利、林业、电力等有关部门和单位意见。
阶段义务
-/
def check_0245da39adc3_7 : Clause := .duty "市、县（区）人民政府农业农村部门在组织编制高标准农田建设规划时" "" "征求同级发展改革、财政、自然资源和规划、交通运输、水利、林业、电力等有关部门和单位意见"
theorem rule_0245da39adc3_7 (f : Key → Fact) :
    evaluate check_0245da39adc3_7 f = .opposed ↔ Opposed check_0245da39adc3_7 f :=
  opposed_iff _ _
example : probes check_0245da39adc3_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
