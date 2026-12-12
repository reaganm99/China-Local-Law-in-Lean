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

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第十条（节选）　立法建议项目列入市人民代表大会常务委员会立法规划和立法计划前，应当进行论证。
阶段义务
-/
def check_39c4f781ddd1_10 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会立法规划和立法计划前" "" "进行论证"
theorem rule_39c4f781ddd1_10 (f : Key → Fact) :
    evaluate check_39c4f781ddd1_10 f = .opposed ↔ Opposed check_39c4f781ddd1_10 f :=
  opposed_iff _ _
example : probes check_39c4f781ddd1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第十二条（节选）　水产养殖尾水用于农田灌溉或者其他用途时，应当符合国家或省相应的水质标准。
阶段义务
-/
def check_9c88f3b46281_12 : Clause := .duty "水产养殖尾水用于农田灌溉或者其他用途时" "" "符合国家或省相应的水质标准"
theorem rule_9c88f3b46281_12 (f : Key → Fact) :
    evaluate check_9c88f3b46281_12 f = .opposed ↔ Opposed check_9c88f3b46281_12 f :=
  opposed_iff _ _
example : probes check_9c88f3b46281_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第十三条（节选）　自然资源、旅游、交通、民政等主管部门制作辖区地图与路标指引、设置旅游交通标志和设施标牌、开发公众服务平台时，应当包含石望铸钱遗址相关内容。
阶段义务
-/
def check_e518e128b07e_13 : Clause := .duty "自然资源、旅游、交通、民政等主管部门制作辖区地图与路标指引、设置旅游交通标志和设施标牌、开发公众服务平台时" "" "包含石望铸钱遗址相关内容"
theorem rule_e518e128b07e_13 (f : Key → Fact) :
    evaluate check_e518e128b07e_13 f = .opposed ↔ Opposed check_e518e128b07e_13 f :=
  opposed_iff _ _
example : probes check_e518e128b07e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
