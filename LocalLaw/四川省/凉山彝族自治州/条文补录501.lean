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

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第二十八条（节选）　对携带婴幼儿从事涉毒违法犯罪活动的嫌疑人采取强制措施时，办案机关应当将相关情况书面通知嫌疑人户籍所在地或者现居住地乡（镇）人民政府、街道办事处。
阶段义务
-/
def check_baacb5e44359_28 : Clause := .duty "对携带婴幼儿从事涉毒违法犯罪活动的嫌疑人采取强制措施时" "办案机关" "将相关情况书面通知嫌疑人户籍所在地或者现居住地乡（镇）人民政府、街道办事处"
theorem rule_baacb5e44359_28 (f : Key → Fact) :
    evaluate check_baacb5e44359_28 f = .opposed ↔ Opposed check_baacb5e44359_28 f :=
  opposed_iff _ _
example : probes check_baacb5e44359_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第三十三条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_c870e5fa9ef4_33 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_c870e5fa9ef4_33 (f : Key → Fact) :
    evaluate check_c870e5fa9ef4_33 f = .opposed ↔ Opposed check_c870e5fa9ef4_33 f :=
  opposed_iff _ _
example : probes check_c870e5fa9ef4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第四十九条（节选）　根据审查要求或者审查建议实施审查工作结束后，常务委员会法制工作委员会应当在三十日内将审查结果书面告知自治州人民政府和审查要求、审查建议的提请人。
阶段义务
-/
def check_c870e5fa9ef4_49 : Clause := .duty "根据审查要求或者审查建议实施审查工作结束后" "常务委员会法制工作委员会" "在三十日内将审查结果书面告知自治州人民政府和审查要求、审查建议的提请人"
theorem rule_c870e5fa9ef4_49 (f : Key → Fact) :
    evaluate check_c870e5fa9ef4_49 f = .opposed ↔ Opposed check_c870e5fa9ef4_49 f :=
  opposed_iff _ _
example : probes check_c870e5fa9ef4_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
