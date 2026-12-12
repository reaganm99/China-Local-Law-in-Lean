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

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第十四条（节选）　法规草案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的，起草单位应当依法采取听证会、论证会等形式听取意见。
条件义务
-/
def check_2655412843ea_14 : Clause := .duty "法规草案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的" "起草单位" "依法采取听证会、论证会等形式听取意见"
theorem rule_2655412843ea_14 (f : Key → Fact) :
    evaluate check_2655412843ea_14 f = .opposed ↔ Opposed check_2655412843ea_14 f :=
  opposed_iff _ _
example : probes check_2655412843ea_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第十六条（节选）　采取修正、修订方式修改地方性法规的，应当提交修改前后对照文本。
条件义务
-/
def check_2655412843ea_16 : Clause := .duty "采取修正、修订方式修改地方性法规的" "" "提交修改前后对照文本"
theorem rule_2655412843ea_16 (f : Key → Fact) :
    evaluate check_2655412843ea_16 f = .opposed ↔ Opposed check_2655412843ea_16 f :=
  opposed_iff _ _
example : probes check_2655412843ea_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第三十四条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_2655412843ea_34 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_2655412843ea_34 (f : Key → Fact) :
    evaluate check_2655412843ea_34 f = .opposed ↔ Opposed check_2655412843ea_34 f :=
  opposed_iff _ _
example : probes check_2655412843ea_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第四十条（节选）　对有关的专门委员会提出的审议意见没有采纳的，应当向其反馈。
条件义务
-/
def check_2655412843ea_40 : Clause := .duty "对有关的专门委员会提出的审议意见没有采纳的" "" "向其反馈"
theorem rule_2655412843ea_40 (f : Key → Fact) :
    evaluate check_2655412843ea_40 f = .opposed ↔ Opposed check_2655412843ea_40 f :=
  opposed_iff _ _
example : probes check_2655412843ea_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第七十二条（节选）　市人民政府规章实施满两年需要继续实施规章所规定的行政措施的，应当提请本级人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_2655412843ea_72 : Clause := .duty "市人民政府规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请本级人民代表大会或者常务委员会制定地方性法规"
theorem rule_2655412843ea_72 (f : Key → Fact) :
    evaluate check_2655412843ea_72 f = .opposed ↔ Opposed check_2655412843ea_72 f :=
  opposed_iff _ _
example : probes check_2655412843ea_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第二十条（节选）　接到投诉举报的部门应当及时处理，并对投诉举报人的相关信息保密。
并列义务
-/
def check_f9203c805ef7_20 : Clause := .both "接到投诉举报的部门" "及时处理" "对投诉举报人的相关信息保密"
theorem rule_f9203c805ef7_20 (f : Key → Fact) :
    evaluate check_f9203c805ef7_20 f = .opposed ↔ Opposed check_f9203c805ef7_20 f :=
  opposed_iff _ _
example : probes check_f9203c805ef7_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第十二条（节选）　确需变更的，应当按照原批准程序重新审批。
条件义务
-/
def check_4ab6886f219c_12 : Clause := .duty "确需变更的" "" "按照原批准程序重新审批"
theorem rule_4ab6886f219c_12 (f : Key → Fact) :
    evaluate check_4ab6886f219c_12 f = .opposed ↔ Opposed check_4ab6886f219c_12 f :=
  opposed_iff _ _
example : probes check_4ab6886f219c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第三十二条（节选）　因特殊情况确需迁移的，应当按照有关规定办理相关手续。
条件义务
-/
def check_4ab6886f219c_32 : Clause := .duty "因特殊情况确需迁移的" "" "按照有关规定办理相关手续"
theorem rule_4ab6886f219c_32 (f : Key → Fact) :
    evaluate check_4ab6886f219c_32 f = .opposed ↔ Opposed check_4ab6886f219c_32 f :=
  opposed_iff _ _
example : probes check_4ab6886f219c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第二十条（节选）　举报人举报所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
条件禁止
-/
def check_ded606e038a1_20 : Clause := .ban "举报人举报所在单位的" "该单位" "以解除、变更劳动合同或者其他方式对举报人进行打击报复"
theorem rule_ded606e038a1_20 (f : Key → Fact) :
    evaluate check_ded606e038a1_20 f = .opposed ↔ Opposed check_ded606e038a1_20 f :=
  opposed_iff _ _
example : probes check_ded606e038a1_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第三十三条（节选）　已建成的，应当限期搬迁。
条件义务
-/
def check_ded606e038a1_33 : Clause := .duty "已建成的" "" "限期搬迁"
theorem rule_ded606e038a1_33 (f : Key → Fact) :
    evaluate check_ded606e038a1_33 f = .opposed ↔ Opposed check_ded606e038a1_33 f :=
  opposed_iff _ _
example : probes check_ded606e038a1_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第三十七条（节选）　施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、土方开挖湿法作业、路面硬化、冲洗地面和车辆等有效防尘降尘措施。
并列义务
-/
def check_ded606e038a1_37 : Clause := .both "施工单位" "在施工工地设置硬质围挡" "采取覆盖、分段作业、择时施工、洒水抑尘、土方开挖湿法作业、路面硬化、冲洗地面和车辆等有效防尘降尘措施"
theorem rule_ded606e038a1_37 (f : Key → Fact) :
    evaluate check_ded606e038a1_37 f = .opposed ↔ Opposed check_ded606e038a1_37 f :=
  opposed_iff _ _
example : probes check_ded606e038a1_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第十二条（节选）　卫生健康主管部门设置固定献血屋（点）或者流动献血车的，应当报省人民政府卫生健康主管部门备案。
条件义务
-/
def check_cffd34ff9a46_12 : Clause := .duty "卫生健康主管部门设置固定献血屋（点）或者流动献血车的" "" "报省人民政府卫生健康主管部门备案"
theorem rule_cffd34ff9a46_12 (f : Key → Fact) :
    evaluate check_cffd34ff9a46_12 f = .opposed ↔ Opposed check_cffd34ff9a46_12 f :=
  opposed_iff _ _
example : probes check_cffd34ff9a46_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十六条（节选）　改变水资源用途的，应当按照国家有关规定办理变更手续。
条件义务
-/
def check_4e54edfe860c_16 : Clause := .duty "改变水资源用途的" "" "按照国家有关规定办理变更手续"
theorem rule_4e54edfe860c_16 (f : Key → Fact) :
    evaluate check_4e54edfe860c_16 f = .opposed ↔ Opposed check_4e54edfe860c_16 f :=
  opposed_iff _ _
example : probes check_4e54edfe860c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十五条（节选）　重点监控用水单位应当按照相关规定安装取用水计量在线监测设备，并保证监测设备正常运行。
并列义务
-/
def check_4e54edfe860c_25 : Clause := .both "重点监控用水单位" "按照相关规定安装取用水计量在线监测设备" "保证监测设备正常运行"
theorem rule_4e54edfe860c_25 (f : Key → Fact) :
    evaluate check_4e54edfe860c_25 f = .opposed ↔ Opposed check_4e54edfe860c_25 f :=
  opposed_iff _ _
example : probes check_4e54edfe860c_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第九条（节选）　确需修改和调整的，应当报原批准机关批准。
条件义务
-/
def check_39c0eee88c4c_9 : Clause := .duty "确需修改和调整的" "" "报原批准机关批准"
theorem rule_39c0eee88c4c_9 (f : Key → Fact) :
    evaluate check_39c0eee88c4c_9 f = .opposed ↔ Opposed check_39c0eee88c4c_9 f :=
  opposed_iff _ _
example : probes check_39c0eee88c4c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十三条（节选）　确需修建的，建设单位应当依法报批。
条件义务
-/
def check_39c0eee88c4c_13 : Clause := .duty "确需修建的" "建设单位" "依法报批"
theorem rule_39c0eee88c4c_13 (f : Key → Fact) :
    evaluate check_39c0eee88c4c_13 f = .opposed ↔ Opposed check_39c0eee88c4c_13 f :=
  opposed_iff _ _
example : probes check_39c0eee88c4c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十四条（节选）　发现土地发生沙化或者沙化程度加重的，应当及时报告本级人民政府。
条件义务
-/
def check_39c0eee88c4c_14 : Clause := .duty "发现土地发生沙化或者沙化程度加重的" "" "及时报告本级人民政府"
theorem rule_39c0eee88c4c_14 (f : Key → Fact) :
    evaluate check_39c0eee88c4c_14 f = .opposed ↔ Opposed check_39c0eee88c4c_14 f :=
  opposed_iff _ _
example : probes check_39c0eee88c4c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十五条（节选）　气象主管机构应当对大风、沙尘暴天气进行监测、预报、预警，并及时向本级人民政府报告。
并列义务
-/
def check_39c0eee88c4c_15 : Clause := .both "气象主管机构" "对大风、沙尘暴天气进行监测、预报、预警" "及时向本级人民政府报告"
theorem rule_39c0eee88c4c_15 (f : Key → Fact) :
    evaluate check_39c0eee88c4c_15 f = .opposed ↔ Opposed check_39c0eee88c4c_15 f :=
  opposed_iff _ _
example : probes check_39c0eee88c4c_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三十条（节选）　对因防治措施不力造成土地沙化或者沙化加重的，应当责令建设单位限期进行治理。
条件义务
-/
def check_39c0eee88c4c_30 : Clause := .duty "对因防治措施不力造成土地沙化或者沙化加重的" "" "责令建设单位限期进行治理"
theorem rule_39c0eee88c4c_30 (f : Key → Fact) :
    evaluate check_39c0eee88c4c_30 f = .opposed ↔ Opposed check_39c0eee88c4c_30 f :=
  opposed_iff _ _
example : probes check_39c0eee88c4c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三十五条（节选）　社会资本参与防沙治沙的，当地人民政府应当给予鼓励和支持。
条件义务
-/
def check_39c0eee88c4c_35 : Clause := .duty "社会资本参与防沙治沙的" "当地人民政府" "给予鼓励和支持"
theorem rule_39c0eee88c4c_35 (f : Key → Fact) :
    evaluate check_39c0eee88c4c_35 f = .opposed ↔ Opposed check_39c0eee88c4c_35 f :=
  opposed_iff _ _
example : probes check_39c0eee88c4c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
