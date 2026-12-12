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

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第十一条（节选）　市、县级市规划行政主管部门在审查公共停车场和大中型公共建筑配建、增建、补建停车场的规划设计方案时，应当征求同级公安机关交通管理部门的意见。
阶段义务
-/
def check_b1f0c753829c_11 : Clause := .duty "市、县级市规划行政主管部门在审查公共停车场和大中型公共建筑配建、增建、补建停车场的规划设计方案时" "" "征求同级公安机关交通管理部门的意见"
theorem rule_b1f0c753829c_11 (f : Key → Fact) :
    evaluate check_b1f0c753829c_11 f = .opposed ↔ Opposed check_b1f0c753829c_11 f :=
  opposed_iff _ _
example : probes check_b1f0c753829c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第三十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_8dabf71afec6_37 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_8dabf71afec6_37 (f : Key → Fact) :
    evaluate check_8dabf71afec6_37 f = .opposed ↔ Opposed check_8dabf71afec6_37 f :=
  opposed_iff _ _
example : probes check_8dabf71afec6_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二十九条（节选）　城乡供水主管部门接到报告后，应当通报生态环境、卫生健康等相关部门。
阶段义务
-/
def check_0aad0ee87cbc_29 : Clause := .duty "城乡供水主管部门接到报告后" "" "通报生态环境、卫生健康等相关部门"
theorem rule_0aad0ee87cbc_29 (f : Key → Fact) :
    evaluate check_0aad0ee87cbc_29 f = .opposed ↔ Opposed check_0aad0ee87cbc_29 f :=
  opposed_iff _ _
example : probes check_0aad0ee87cbc_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第三十四条（节选）　发生事故后，事故发生单位以及相关单位应当提供真实、可追溯的气瓶技术资料、文件和记录。
阶段义务
-/
def check_1dd54055c470_34 : Clause := .duty "发生事故后" "事故发生单位以及相关单位" "提供真实、可追溯的气瓶技术资料、文件和记录"
theorem rule_1dd54055c470_34 (f : Key → Fact) :
    evaluate check_1dd54055c470_34 f = .opposed ↔ Opposed check_1dd54055c470_34 f :=
  opposed_iff _ _
example : probes check_1dd54055c470_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第十一条（节选）　船舶在港口停泊期间，应当按照规定留有足以保证船舶安全操作的值班人员。
阶段义务
-/
def check_8fc48d1f0467_11 : Clause := .duty "船舶在港口停泊期间" "" "按照规定留有足以保证船舶安全操作的值班人员"
theorem rule_8fc48d1f0467_11 (f : Key → Fact) :
    evaluate check_8fc48d1f0467_11 f = .opposed ↔ Opposed check_8fc48d1f0467_11 f :=
  opposed_iff _ _
example : probes check_8fc48d1f0467_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第三十六条（节选）　休闲船舶出航期间，应当与码头值班人员保持通信联络畅通。
阶段义务
-/
def check_8fc48d1f0467_36 : Clause := .duty "休闲船舶出航期间" "" "与码头值班人员保持通信联络畅通"
theorem rule_8fc48d1f0467_36 (f : Key → Fact) :
    evaluate check_8fc48d1f0467_36 f = .opposed ↔ Opposed check_8fc48d1f0467_36 f :=
  opposed_iff _ _
example : probes check_8fc48d1f0467_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十一条（节选）　船舶、海上设施、航空器发现海上险情事故或者收到遇险信号时，应当立即向海上搜救中心报告。
阶段义务
-/
def check_8fc48d1f0467_41 : Clause := .duty "船舶、海上设施、航空器发现海上险情事故或者收到遇险信号时" "" "立即向海上搜救中心报告"
theorem rule_8fc48d1f0467_41 (f : Key → Fact) :
    evaluate check_8fc48d1f0467_41 f = .opposed ↔ Opposed check_8fc48d1f0467_41 f :=
  opposed_iff _ _
example : probes check_8fc48d1f0467_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四十五条（节选）　监督检查人员在履行监督检查职责时，应当主动出示执法证件。
阶段义务
-/
def check_96c2df1d4fe3_45 : Clause := .duty "监督检查人员在履行监督检查职责时" "" "主动出示执法证件"
theorem rule_96c2df1d4fe3_45 (f : Key → Fact) :
    evaluate check_96c2df1d4fe3_45 f = .opposed ↔ Opposed check_96c2df1d4fe3_45 f :=
  opposed_iff _ _
example : probes check_96c2df1d4fe3_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
