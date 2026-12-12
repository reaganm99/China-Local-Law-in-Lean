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

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第六十八条（节选）　地方性法规草案经常务委员会会议第一次审议后，常务委员会法制工作机构应当向省人民代表大会常务委员会法制工作机构及时通报情况。
阶段义务
-/
def check_6afa2c987780_68 : Clause := .duty "地方性法规草案经常务委员会会议第一次审议后" "常务委员会法制工作机构" "向省人民代表大会常务委员会法制工作机构及时通报情况"
theorem rule_6afa2c987780_68 (f : Key → Fact) :
    evaluate check_6afa2c987780_68 f = .opposed ↔ Opposed check_6afa2c987780_68 f :=
  opposed_iff _ _
example : probes check_6afa2c987780_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第六十九条（节选）　报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料。
阶段义务
-/
def check_6afa2c987780_69 : Clause := .duty "报请批准时" "" "按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料"
theorem rule_6afa2c987780_69 (f : Key → Fact) :
    evaluate check_6afa2c987780_69 f = .opposed ↔ Opposed check_6afa2c987780_69 f :=
  opposed_iff _ _
example : probes check_6afa2c987780_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第三十二条（节选）　城市公园行政主管部门在实施行政处罚时，应当坚持处罚与教育相结合。
阶段义务
-/
def check_e1337683b5ad_32 : Clause := .duty "城市公园行政主管部门在实施行政处罚时" "" "坚持处罚与教育相结合"
theorem rule_e1337683b5ad_32 (f : Key → Fact) :
    evaluate check_e1337683b5ad_32 f = .opposed ↔ Opposed check_e1337683b5ad_32 f :=
  opposed_iff _ _
example : probes check_e1337683b5ad_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第七条（节选）　流域内的县（市）人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当包含本行政区域内安肇新河流域水环境保护、水污染防治工作情况。
阶段义务
-/
def check_3807ba8aef1f_7 : Clause := .duty "流域内的县（市）人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时" "" "包含本行政区域内安肇新河流域水环境保护、水污染防治工作情况"
theorem rule_3807ba8aef1f_7 (f : Key → Fact) :
    evaluate check_3807ba8aef1f_7 f = .opposed ↔ Opposed check_3807ba8aef1f_7 f :=
  opposed_iff _ _
example : probes check_3807ba8aef1f_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第十四条（节选）　发生突发水污染事件时，事发地人民政府及其生态环境主管部门应当及时通报相邻行政区域同级人民政府及其生态环境主管部门。
阶段义务
-/
def check_3807ba8aef1f_14 : Clause := .duty "发生突发水污染事件时" "事发地人民政府及其生态环境主管部门" "及时通报相邻行政区域同级人民政府及其生态环境主管部门"
theorem rule_3807ba8aef1f_14 (f : Key → Fact) :
    evaluate check_3807ba8aef1f_14 f = .opposed ↔ Opposed check_3807ba8aef1f_14 f :=
  opposed_iff _ _
example : probes check_3807ba8aef1f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第十四条（节选）　高标准农田建设项目竣工后，施工单位应当向项目法人出具质量保修书。
阶段义务
-/
def check_eb61a839c594_14 : Clause := .duty "高标准农田建设项目竣工后" "施工单位" "向项目法人出具质量保修书"
theorem rule_eb61a839c594_14 (f : Key → Fact) :
    evaluate check_eb61a839c594_14 f = .opposed ↔ Opposed check_eb61a839c594_14 f :=
  opposed_iff _ _
example : probes check_eb61a839c594_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第十六条（节选）　县级以上人民政府市场监督管理部门在办理有关登记或者许可时，应当告知申请从事餐饮服务、集体供餐、食品生产加工的单位与取得餐厨废弃物经营性收集、运输、处置许可证的单位签订餐厨废弃物收集、运输、处置协议。
阶段义务
-/
def check_da97ba154304_16 : Clause := .duty "县级以上人民政府市场监督管理部门在办理有关登记或者许可时" "" "告知申请从事餐饮服务、集体供餐、食品生产加工的单位与取得餐厨废弃物经营性收集、运输、处置许可证的单位签订餐厨废弃物收集、运输、处置协议"
theorem rule_da97ba154304_16 (f : Key → Fact) :
    evaluate check_da97ba154304_16 f = .opposed ↔ Opposed check_da97ba154304_16 f :=
  opposed_iff _ _
example : probes check_da97ba154304_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第十八条（节选）　餐厨废弃物产生单位和收集、运输、处置单位在交付、接收餐厨废弃物时，应当完整、准确填写联单上的相关内容。
阶段义务
-/
def check_da97ba154304_18 : Clause := .duty "餐厨废弃物产生单位和收集、运输、处置单位在交付、接收餐厨废弃物时" "" "完整、准确填写联单上的相关内容"
theorem rule_da97ba154304_18 (f : Key → Fact) :
    evaluate check_da97ba154304_18 f = .opposed ↔ Opposed check_da97ba154304_18 f :=
  opposed_iff _ _
example : probes check_da97ba154304_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
