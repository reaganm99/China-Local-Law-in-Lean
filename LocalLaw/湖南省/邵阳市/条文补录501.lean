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

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十八条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_75fba41cc3e6_28 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_75fba41cc3e6_28 (f : Key → Fact) :
    evaluate check_75fba41cc3e6_28 f = .opposed ↔ Opposed check_75fba41cc3e6_28 f :=
  opposed_iff _ _
example : probes check_75fba41cc3e6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第十四条（节选）　城市绿化工程竣工后，建设单位应当按照相关规定向城市绿化养护管理责任人办理移交手续。
阶段义务
-/
def check_20e99a3c1324_14 : Clause := .duty "城市绿化工程竣工后" "建设单位" "按照相关规定向城市绿化养护管理责任人办理移交手续"
theorem rule_20e99a3c1324_14 (f : Key → Fact) :
    evaluate check_20e99a3c1324_14 f = .opposed ↔ Opposed check_20e99a3c1324_14 f :=
  opposed_iff _ _
example : probes check_20e99a3c1324_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第二十三条（节选）　文明行为引导员、监督员对不文明行为进行劝阻、制止时，应当文明用语、规范举止。
阶段义务
-/
def check_e495f8387536_23 : Clause := .duty "文明行为引导员、监督员对不文明行为进行劝阻、制止时" "" "文明用语、规范举止"
theorem rule_e495f8387536_23 (f : Key → Fact) :
    evaluate check_e495f8387536_23 f = .opposed ↔ Opposed check_e495f8387536_23 f :=
  opposed_iff _ _
example : probes check_e495f8387536_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第五条（节选）　武冈市人民政府向本级人民代表大会常务委员会或者乡镇人民政府向本级人民代表大会报告城乡规划的实施情况时，应当将武冈历史文化名城保护情况作为重要内容。
阶段义务
-/
def check_18fa914de3e6_5 : Clause := .duty "武冈市人民政府向本级人民代表大会常务委员会或者乡镇人民政府向本级人民代表大会报告城乡规划的实施情况时" "" "将武冈历史文化名城保护情况作为重要内容"
theorem rule_18fa914de3e6_5 (f : Key → Fact) :
    evaluate check_18fa914de3e6_5 f = .opposed ↔ Opposed check_18fa914de3e6_5 f :=
  opposed_iff _ _
example : probes check_18fa914de3e6_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第六条（节选）　武冈市人民政府自然资源主管部门核发建设工程规划许可证前，应当征求武冈市人民政府住房和城乡建设、文物主管部门、古城保护中心的意见。
阶段义务
-/
def check_18fa914de3e6_6 : Clause := .duty "武冈市人民政府自然资源主管部门核发建设工程规划许可证前" "" "征求武冈市人民政府住房和城乡建设、文物主管部门、古城保护中心的意见"
theorem rule_18fa914de3e6_6 (f : Key → Fact) :
    evaluate check_18fa914de3e6_6 f = .opposed ↔ Opposed check_18fa914de3e6_6 f :=
  opposed_iff _ _
example : probes check_18fa914de3e6_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
