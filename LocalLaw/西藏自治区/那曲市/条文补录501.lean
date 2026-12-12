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

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十三条（节选）　市人民代表大会常务委员会在确定立法规划、立法计划前，应当将立法规划、立法计划草案报送自治区人民代表大会常务委员会征求意见。
阶段义务
-/
def check_ad4a4313dbf9_13 : Clause := .duty "市人民代表大会常务委员会在确定立法规划、立法计划前" "" "将立法规划、立法计划草案报送自治区人民代表大会常务委员会征求意见"
theorem rule_ad4a4313dbf9_13 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_13 f = .opposed ↔ Opposed check_ad4a4313dbf9_13 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第四十四条（节选）　市人民代表大会专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_ad4a4313dbf9_44 : Clause := .duty "市人民代表大会专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_ad4a4313dbf9_44 (f : Key → Fact) :
    evaluate check_ad4a4313dbf9_44 f = .opposed ↔ Opposed check_ad4a4313dbf9_44 f :=
  opposed_iff _ _
example : probes check_ad4a4313dbf9_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第十四条（节选）　生态环境主管部门在批准环境影响评价文件时，应当征求同级林业草原主管部门的意见。
阶段义务
-/
def check_5972f075a288_14 : Clause := .duty "生态环境主管部门在批准环境影响评价文件时" "" "征求同级林业草原主管部门的意见"
theorem rule_5972f075a288_14 (f : Key → Fact) :
    evaluate check_5972f075a288_14 f = .opposed ↔ Opposed check_5972f075a288_14 f :=
  opposed_iff _ _
example : probes check_5972f075a288_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
