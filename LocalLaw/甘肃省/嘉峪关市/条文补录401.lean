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

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第十六条（节选）　饲养犬只的单位应当有专门场所和安全防护设施，并确定专人负责犬只管理。
并列义务
-/
def check_16ad97ea7912_16 : Clause := .both "饲养犬只的单位" "有专门场所和安全防护设施" "确定专人负责犬只管理"
theorem rule_16ad97ea7912_16 (f : Key → Fact) :
    evaluate check_16ad97ea7912_16 f = .opposed ↔ Opposed check_16ad97ea7912_16 f :=
  opposed_iff _ _
example : probes check_16ad97ea7912_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第三十四条（节选）　犬只死亡的，养犬人和犬只经营、诊疗机构应当将犬尸送至农业农村部门指定的无害化处理场所处置。
条件义务
-/
def check_16ad97ea7912_34 : Clause := .duty "犬只死亡的" "养犬人和犬只经营、诊疗机构" "将犬尸送至农业农村部门指定的无害化处理场所处置"
theorem rule_16ad97ea7912_34 (f : Key → Fact) :
    evaluate check_16ad97ea7912_34 f = .opposed ↔ Opposed check_16ad97ea7912_34 f :=
  opposed_iff _ _
example : probes check_16ad97ea7912_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第十二条（节选）　采用校外供餐形式的，应当建立健全引进和退出机制。
条件义务
-/
def check_67362e82c276_12 : Clause := .duty "采用校外供餐形式的" "" "建立健全引进和退出机制"
theorem rule_67362e82c276_12 (f : Key → Fact) :
    evaluate check_67362e82c276_12 f = .opposed ↔ Opposed check_67362e82c276_12 f :=
  opposed_iff _ _
example : probes check_67362e82c276_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第十六条（节选）　餐饮服务提供者通过餐饮外卖平台提供服务的，应当在平台页面上向消费者提供餐品份额、规格、建议食用人数等信息内容。
条件义务
-/
def check_67362e82c276_16 : Clause := .duty "餐饮服务提供者通过餐饮外卖平台提供服务的" "" "在平台页面上向消费者提供餐品份额、规格、建议食用人数等信息内容"
theorem rule_67362e82c276_16 (f : Key → Fact) :
    evaluate check_67362e82c276_16 f = .opposed ↔ Opposed check_67362e82c276_16 f :=
  opposed_iff _ _
example : probes check_67362e82c276_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第二十八条（节选）　景观照明的图案、文字、灯光显示不全的，应当及时修复、更换。
条件义务
-/
def check_67478a49b90c_28 : Clause := .duty "景观照明的图案、文字、灯光显示不全的" "" "及时修复、更换"
theorem rule_67478a49b90c_28 (f : Key → Fact) :
    evaluate check_67478a49b90c_28 f = .opposed ↔ Opposed check_67478a49b90c_28 f :=
  opposed_iff _ _
example : probes check_67478a49b90c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第十条（节选）　立法事项涉及相关利益群体的，应当听取相关利益群体代表的意见。
条件义务
-/
def check_212ad163d4c3_10 : Clause := .duty "立法事项涉及相关利益群体的" "" "听取相关利益群体代表的意见"
theorem rule_212ad163d4c3_10 (f : Key → Fact) :
    evaluate check_212ad163d4c3_10 f = .opposed ↔ Opposed check_212ad163d4c3_10 f :=
  opposed_iff _ _
example : probes check_212ad163d4c3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第二十五条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_212ad163d4c3_25 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_212ad163d4c3_25 (f : Key → Fact) :
    evaluate check_212ad163d4c3_25 f = .opposed ↔ Opposed check_212ad163d4c3_25 f :=
  opposed_iff _ _
example : probes check_212ad163d4c3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第三十一条（节选）　对有关的专门委员会提出的重要意见没有采纳的，应当向其反馈。
条件义务
-/
def check_212ad163d4c3_31 : Clause := .duty "对有关的专门委员会提出的重要意见没有采纳的" "" "向其反馈"
theorem rule_212ad163d4c3_31 (f : Key → Fact) :
    evaluate check_212ad163d4c3_31 f = .opposed ↔ Opposed check_212ad163d4c3_31 f :=
  opposed_iff _ _
example : probes check_212ad163d4c3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第五十五条（节选）　地方性法规部分条文被修改或者废止的，应当全文公布修改后的文本。
条件义务
-/
def check_212ad163d4c3_55 : Clause := .duty "地方性法规部分条文被修改或者废止的" "" "全文公布修改后的文本"
theorem rule_212ad163d4c3_55 (f : Key → Fact) :
    evaluate check_212ad163d4c3_55 f = .opposed ↔ Opposed check_212ad163d4c3_55 f :=
  opposed_iff _ _
example : probes check_212ad163d4c3_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第十五条（节选）　经国务院文物行政部门批准在黑山岩画保护范围内进行考古发掘活动的，应当由市黑山岩画保护管理机构指派专业人员参与。
条件义务
-/
def check_15c215a38152_15 : Clause := .duty "经国务院文物行政部门批准在黑山岩画保护范围内进行考古发掘活动的" "" "由市黑山岩画保护管理机构指派专业人员参与"
theorem rule_15c215a38152_15 (f : Key → Fact) :
    evaluate check_15c215a38152_15 f = .opposed ↔ Opposed check_15c215a38152_15 f :=
  opposed_iff _ _
example : probes check_15c215a38152_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第十六条（节选）　利用黑山岩画或岩画遗存地作为旅游景点、景区进行旅游经营的，必须遵守相关法律法规和规划。
条件义务
-/
def check_15c215a38152_16 : Clause := .duty "利用黑山岩画或岩画遗存地作为旅游景点、景区进行旅游经营的" "" "遵守相关法律法规和规划"
theorem rule_15c215a38152_16 (f : Key → Fact) :
    evaluate check_15c215a38152_16 f = .opposed ↔ Opposed check_15c215a38152_16 f :=
  opposed_iff _ _
example : probes check_15c215a38152_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
