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

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第七条（节选）　有关部门接到举报后，应当及时受理并组织核查、处理。
阶段义务
-/
def check_62cc8d957b21_7 : Clause := .duty "有关部门接到举报后" "" "及时受理并组织核查、处理"
theorem rule_62cc8d957b21_7 (f : Key → Fact) :
    evaluate check_62cc8d957b21_7 f = .opposed ↔ Opposed check_62cc8d957b21_7 f :=
  opposed_iff _ _
example : probes check_62cc8d957b21_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第七条（节选）　有关部门和镇人民政府、街道办事处接到投诉或者举报后，应当及时处理。
阶段义务
-/
def check_df4e2491fc71_7 : Clause := .duty "有关部门和镇人民政府、街道办事处接到投诉或者举报后" "" "及时处理"
theorem rule_df4e2491fc71_7 (f : Key → Fact) :
    evaluate check_df4e2491fc71_7 f = .opposed ↔ Opposed check_df4e2491fc71_7 f :=
  opposed_iff _ _
example : probes check_df4e2491fc71_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第四十一条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_30daabc5cd8f_41 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_30daabc5cd8f_41 (f : Key → Fact) :
    evaluate check_30daabc5cd8f_41 f = .opposed ↔ Opposed check_30daabc5cd8f_41 f :=
  opposed_iff _ _
example : probes check_30daabc5cd8f_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第五十五条（节选）　地方性法规公布后，应当及时在市人民代表大会常务委员会公报和乐山日报、乐山人大网上刊载。
阶段义务
-/
def check_30daabc5cd8f_55 : Clause := .duty "地方性法规公布后" "" "及时在市人民代表大会常务委员会公报和乐山日报、乐山人大网上刊载"
theorem rule_30daabc5cd8f_55 (f : Key → Fact) :
    evaluate check_30daabc5cd8f_55 f = .opposed ↔ Opposed check_30daabc5cd8f_55 f :=
  opposed_iff _ _
example : probes check_30daabc5cd8f_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
