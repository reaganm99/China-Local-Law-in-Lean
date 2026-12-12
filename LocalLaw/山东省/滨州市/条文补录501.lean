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

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第七条（节选）　供热主管部门在提出意见前，应当就供热设施的建设标准等内容征求供热企业的意见。
阶段义务
-/
def check_5d7cb166ef77_7 : Clause := .duty "供热主管部门在提出意见前" "" "就供热设施的建设标准等内容征求供热企业的意见"
theorem rule_5d7cb166ef77_7 (f : Key → Fact) :
    evaluate check_5d7cb166ef77_7 f = .opposed ↔ Opposed check_5d7cb166ef77_7 f :=
  opposed_iff _ _
example : probes check_5d7cb166ef77_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第三十四条（节选）　检查和维护时，相关单位和个人应当予以配合。
阶段义务
-/
def check_5d7cb166ef77_34 : Clause := .duty "检查和维护时" "相关单位和个人" "予以配合"
theorem rule_5d7cb166ef77_34 (f : Key → Fact) :
    evaluate check_5d7cb166ef77_34 f = .opposed ↔ Opposed check_5d7cb166ef77_34 f :=
  opposed_iff _ _
example : probes check_5d7cb166ef77_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十三条（节选）　常务委员会会议审议地方性法规案时，应当保证常务委员会组成人员和列席会议的人大代表有充足的时间发表意见。
阶段义务
-/
def check_de3dc0281809_43 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "保证常务委员会组成人员和列席会议的人大代表有充足的时间发表意见"
theorem rule_de3dc0281809_43 (f : Key → Fact) :
    evaluate check_de3dc0281809_43 f = .opposed ↔ Opposed check_de3dc0281809_43 f :=
  opposed_iff _ _
example : probes check_de3dc0281809_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十八条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_de3dc0281809_48 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_de3dc0281809_48 (f : Key → Fact) :
    evaluate check_de3dc0281809_48 f = .opposed ↔ Opposed check_de3dc0281809_48 f :=
  opposed_iff _ _
example : probes check_de3dc0281809_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第二十八条（节选）　建设单位或者个人在申请建设工程竣工规划核实前，应当自行拆除建设项目规划许可中不予保留的建筑物、构筑物和其他设施。
阶段义务
-/
def check_0c9ba6bfcf7f_28 : Clause := .duty "建设单位或者个人在申请建设工程竣工规划核实前" "" "自行拆除建设项目规划许可中不予保留的建筑物、构筑物和其他设施"
theorem rule_0c9ba6bfcf7f_28 (f : Key → Fact) :
    evaluate check_0c9ba6bfcf7f_28 f = .opposed ↔ Opposed check_0c9ba6bfcf7f_28 f :=
  opposed_iff _ _
example : probes check_0c9ba6bfcf7f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第十二条（节选）　新建、改建、扩建、大中修城区道路确定设计方案前，建设单位应当书面征求规划、住房和城乡建设、城市管理行政执法、环境保护、公安机关交通管理等行政主管部门的意见。
阶段义务
-/
def check_ab4a4b09ee0a_12 : Clause := .duty "新建、改建、扩建、大中修城区道路确定设计方案前" "建设单位" "书面征求规划、住房和城乡建设、城市管理行政执法、环境保护、公安机关交通管理等行政主管部门的意见"
theorem rule_ab4a4b09ee0a_12 (f : Key → Fact) :
    evaluate check_ab4a4b09ee0a_12 f = .opposed ↔ Opposed check_ab4a4b09ee0a_12 f :=
  opposed_iff _ _
example : probes check_ab4a4b09ee0a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十一条（节选）　市、县（市）人民政府自然资源规划部门依法提出或者明确规划条件时，应当根据控制性详细规划和城市景观风貌保护规划将城市景观风貌控制和引导要求列入规划条件。
阶段义务
-/
def check_6b1adc7dcc75_21 : Clause := .duty "市、县（市）人民政府自然资源规划部门依法提出或者明确规划条件时" "" "根据控制性详细规划和城市景观风貌保护规划将城市景观风貌控制和引导要求列入规划条件"
theorem rule_6b1adc7dcc75_21 (f : Key → Fact) :
    evaluate check_6b1adc7dcc75_21 f = .opposed ↔ Opposed check_6b1adc7dcc75_21 f :=
  opposed_iff _ _
example : probes check_6b1adc7dcc75_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第十条（节选）　工程建设项目的附属绿化工程设计方案按照基本建设程序审批时，应当有城市绿化行政主管部门参加审查。
阶段义务
-/
def check_2047fc9d98bc_10 : Clause := .duty "工程建设项目的附属绿化工程设计方案按照基本建设程序审批时" "" "有城市绿化行政主管部门参加审查"
theorem rule_2047fc9d98bc_10 (f : Key → Fact) :
    evaluate check_2047fc9d98bc_10 f = .opposed ↔ Opposed check_2047fc9d98bc_10 f :=
  opposed_iff _ _
example : probes check_2047fc9d98bc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第十七条（节选）　首次引进外来植物种类时，应当组织有关专家进行论证。
阶段义务
-/
def check_2047fc9d98bc_17 : Clause := .duty "首次引进外来植物种类时" "" "组织有关专家进行论证"
theorem rule_2047fc9d98bc_17 (f : Key → Fact) :
    evaluate check_2047fc9d98bc_17 f = .opposed ↔ Opposed check_2047fc9d98bc_17 f :=
  opposed_iff _ _
example : probes check_2047fc9d98bc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第二十二条（节选）　民政、交通运输、旅游等部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时，应当包含革命遗址遗迹相关内容。
阶段义务
-/
def check_c429629f25af_22 : Clause := .duty "民政、交通运输、旅游等部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时" "" "包含革命遗址遗迹相关内容"
theorem rule_c429629f25af_22 (f : Key → Fact) :
    evaluate check_c429629f25af_22 f = .opposed ↔ Opposed check_c429629f25af_22 f :=
  opposed_iff _ _
example : probes check_c429629f25af_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第二十四条（节选）　文物行政部门接到报告后，应当及时处理。
阶段义务
-/
def check_c429629f25af_24 : Clause := .duty "文物行政部门接到报告后" "" "及时处理"
theorem rule_c429629f25af_24 (f : Key → Fact) :
    evaluate check_c429629f25af_24 f = .opposed ↔ Opposed check_c429629f25af_24 f :=
  opposed_iff _ _
example : probes check_c429629f25af_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第六条（节选）　有关单位开展精神文明创建和卫生创建活动时，应当将生活垃圾分类的实施情况纳入评选标准。
阶段义务
-/
def check_d22a4a909097_6 : Clause := .duty "有关单位开展精神文明创建和卫生创建活动时" "" "将生活垃圾分类的实施情况纳入评选标准"
theorem rule_d22a4a909097_6 (f : Key → Fact) :
    evaluate check_d22a4a909097_6 f = .opposed ↔ Opposed check_d22a4a909097_6 f :=
  opposed_iff _ _
example : probes check_d22a4a909097_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第二十八条（节选）　使用管理和维护保养单位以及应急处置平台接到乘客被困等报警后，应当按照应急救援专项预案即时响应处置。
阶段义务
-/
def check_292afea25931_28 : Clause := .duty "使用管理和维护保养单位以及应急处置平台接到乘客被困等报警后" "" "按照应急救援专项预案即时响应处置"
theorem rule_292afea25931_28 (f : Key → Fact) :
    evaluate check_292afea25931_28 f = .opposed ↔ Opposed check_292afea25931_28 f :=
  opposed_iff _ _
example : probes check_292afea25931_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
