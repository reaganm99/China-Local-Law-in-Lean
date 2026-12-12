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

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四十条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_995ca5643240_40 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_995ca5643240_40 (f : Key → Fact) :
    evaluate check_995ca5643240_40 f = .opposed ↔ Opposed check_995ca5643240_40 f :=
  opposed_iff _ _
example : probes check_995ca5643240_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六十五条（节选）　地方性法规、自治条例、单行条例部分条文被修改或者废止的，应当公布新的法规文本。
条件义务
-/
def check_995ca5643240_65 : Clause := .duty "地方性法规、自治条例、单行条例部分条文被修改或者废止的" "" "公布新的法规文本"
theorem rule_995ca5643240_65 (f : Key → Fact) :
    evaluate check_995ca5643240_65 f = .opposed ↔ Opposed check_995ca5643240_65 f :=
  opposed_iff _ _
example : probes check_995ca5643240_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六十六条（节选）　有关机关未能在期限内作出配套规定的，应当向常务委员会说明情况。
条件义务
-/
def check_995ca5643240_66 : Clause := .duty "有关机关未能在期限内作出配套规定的" "" "向常务委员会说明情况"
theorem rule_995ca5643240_66 (f : Key → Fact) :
    evaluate check_995ca5643240_66 f = .opposed ↔ Opposed check_995ca5643240_66 f :=
  opposed_iff _ _
example : probes check_995ca5643240_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六十八条（节选）　制定和修改后的地方性法规、自治条例、单行条例实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_995ca5643240_68 : Clause := .duty "制定和修改后的地方性法规、自治条例、单行条例实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_995ca5643240_68 (f : Key → Fact) :
    evaluate check_995ca5643240_68 f = .opposed ↔ Opposed check_995ca5643240_68 f :=
  opposed_iff _ _
example : probes check_995ca5643240_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第十八条（节选）　列席会议人员因病或者其他原因不能列席会议的，应当向秘书处书面请假。
条件义务
-/
def check_ff1f610a09ca_18 : Clause := .duty "列席会议人员因病或者其他原因不能列席会议的" "" "向秘书处书面请假"
theorem rule_ff1f610a09ca_18 (f : Key → Fact) :
    evaluate check_ff1f610a09ca_18 f = .opposed ↔ Opposed check_ff1f610a09ca_18 f :=
  opposed_iff _ _
example : probes check_ff1f610a09ca_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第四十五条（节选）　自治州人民代表大会常务委员会接受辞职的，应当报自治州人民代表大会下次会议备案。
条件义务
-/
def check_ff1f610a09ca_45 : Clause := .duty "自治州人民代表大会常务委员会接受辞职的" "" "报自治州人民代表大会下次会议备案"
theorem rule_ff1f610a09ca_45 (f : Key → Fact) :
    evaluate check_ff1f610a09ca_45 f = .opposed ↔ Opposed check_ff1f610a09ca_45 f :=
  opposed_iff _ _
example : probes check_ff1f610a09ca_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第五十条（节选）　质询案以书面答复的，应当由受质询机关的主要负责人签署。
条件义务
-/
def check_ff1f610a09ca_50 : Clause := .duty "质询案以书面答复的" "" "由受质询机关的主要负责人签署"
theorem rule_ff1f610a09ca_50 (f : Key → Fact) :
    evaluate check_ff1f610a09ca_50 f = .opposed ↔ Opposed check_ff1f610a09ca_50 f :=
  opposed_iff _ _
example : probes check_ff1f610a09ca_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第五十三条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_ff1f610a09ca_53 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_ff1f610a09ca_53 (f : Key → Fact) :
    evaluate check_ff1f610a09ca_53 f = .opposed ↔ Opposed check_ff1f610a09ca_53 f :=
  opposed_iff _ _
example : probes check_ff1f610a09ca_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
