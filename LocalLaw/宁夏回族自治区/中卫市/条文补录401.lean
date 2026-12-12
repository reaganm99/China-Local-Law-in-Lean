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

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第十三条（节选）　设定行政许可、行政处罚、行政强制等涉及社会公众切身利益内容的，应当通过论证会、听证会等方式公开听取意见。
条件义务
-/
def check_14fac2b78656_13 : Clause := .duty "设定行政许可、行政处罚、行政强制等涉及社会公众切身利益内容的" "" "通过论证会、听证会等方式公开听取意见"
theorem rule_14fac2b78656_13 (f : Key → Fact) :
    evaluate check_14fac2b78656_13 f = .opposed ↔ Opposed check_14fac2b78656_13 f :=
  opposed_iff _ _
example : probes check_14fac2b78656_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_14fac2b78656_19 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_14fac2b78656_19 (f : Key → Fact) :
    evaluate check_14fac2b78656_19 f = .opposed ↔ Opposed check_14fac2b78656_19 f :=
  opposed_iff _ _
example : probes check_14fac2b78656_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第三十条（节选）　利用人防工程设置停车场的，应当遵守人防工程管理相关规定。
条件义务
-/
def check_be880f346a46_30 : Clause := .duty "利用人防工程设置停车场的" "" "遵守人防工程管理相关规定"
theorem rule_be880f346a46_30 (f : Key → Fact) :
    evaluate check_be880f346a46_30 f = .opposed ↔ Opposed check_be880f346a46_30 f :=
  opposed_iff _ _
example : probes check_be880f346a46_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第五条（节选）　乡（镇）人民政府应当协助有关部门、单位做好饮用水水源的保护、供水设施维护等工作，并指导村（居）民委员会做好相关工作。
并列义务
-/
def check_c4b1c1c3b9c8_5 : Clause := .both "乡（镇）人民政府" "协助有关部门、单位做好饮用水水源的保护、供水设施维护等工作" "指导村（居）民委员会做好相关工作"
theorem rule_c4b1c1c3b9c8_5 (f : Key → Fact) :
    evaluate check_c4b1c1c3b9c8_5 f = .opposed ↔ Opposed check_c4b1c1c3b9c8_5 f :=
  opposed_iff _ _
example : probes check_c4b1c1c3b9c8_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第七条（节选）　市、县（区）人民政府应当规划、建设备用和应急饮用水水源，并加强管理与保护。
并列义务
-/
def check_c4b1c1c3b9c8_7 : Clause := .both "市、县（区）人民政府" "规划、建设备用和应急饮用水水源" "加强管理与保护"
theorem rule_c4b1c1c3b9c8_7 (f : Key → Fact) :
    evaluate check_c4b1c1c3b9c8_7 f = .opposed ↔ Opposed check_c4b1c1c3b9c8_7 f :=
  opposed_iff _ _
example : probes check_c4b1c1c3b9c8_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_c4b1c1c3b9c8_18 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_c4b1c1c3b9c8_18 (f : Key → Fact) :
    evaluate check_c4b1c1c3b9c8_18 f = .opposed ↔ Opposed check_c4b1c1c3b9c8_18 f :=
  opposed_iff _ _
example : probes check_c4b1c1c3b9c8_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第三十条（节选）　施工造成供水设施渗漏可能污染水质的，施工单位应当立即向住房和城乡建设、水、卫生健康行政主管部门、供水单位报告。
条件义务
-/
def check_c4b1c1c3b9c8_30 : Clause := .duty "施工造成供水设施渗漏可能污染水质的" "施工单位" "立即向住房和城乡建设、水、卫生健康行政主管部门、供水单位报告"
theorem rule_c4b1c1c3b9c8_30 (f : Key → Fact) :
    evaluate check_c4b1c1c3b9c8_30 f = .opposed ↔ Opposed check_c4b1c1c3b9c8_30 f :=
  opposed_iff _ _
example : probes check_c4b1c1c3b9c8_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第五条（节选）　市、县（区）人民政府应当将湿地保护纳入国民经济和社会发展规划，并将湿地保护工作所需经费纳入本级财政预算管理。
并列义务
-/
def check_cbccb66906a4_5 : Clause := .both "市、县（区）人民政府" "将湿地保护纳入国民经济和社会发展规划" "将湿地保护工作所需经费纳入本级财政预算管理"
theorem rule_cbccb66906a4_5 (f : Key → Fact) :
    evaluate check_cbccb66906a4_5 f = .opposed ↔ Opposed check_cbccb66906a4_5 f :=
  opposed_iff _ _
example : probes check_cbccb66906a4_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十九条（节选）　因湿地保护、恢复造成湿地所有者或使用者的合法权益受到损害的，市、县（区）人民政府应当给予补偿。
条件义务
-/
def check_cbccb66906a4_19 : Clause := .duty "因湿地保护、恢复造成湿地所有者或使用者的合法权益受到损害的" "市、县（区）人民政府" "给予补偿"
theorem rule_cbccb66906a4_19 (f : Key → Fact) :
    evaluate check_cbccb66906a4_19 f = .opposed ↔ Opposed check_cbccb66906a4_19 f :=
  opposed_iff _ _
example : probes check_cbccb66906a4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
