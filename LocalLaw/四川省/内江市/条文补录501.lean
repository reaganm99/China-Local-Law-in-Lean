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

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第四十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_0ce8f41ab7e1_45 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_0ce8f41ab7e1_45 (f : Key → Fact) :
    evaluate check_0ce8f41ab7e1_45 f = .opposed ↔ Opposed check_0ce8f41ab7e1_45 f :=
  opposed_iff _ _
example : probes check_0ce8f41ab7e1_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第二十三条（节选）　新区开发、旧城改建、住宅小区建设、城市道路拓建以及其他大型公用建筑建设时，项目建设单位应当按照设置规定和标准建设环境卫生设施。
阶段义务
-/
def check_3a2a65458642_23 : Clause := .duty "新区开发、旧城改建、住宅小区建设、城市道路拓建以及其他大型公用建筑建设时" "项目建设单位" "按照设置规定和标准建设环境卫生设施"
theorem rule_3a2a65458642_23 (f : Key → Fact) :
    evaluate check_3a2a65458642_23 f = .opposed ↔ Opposed check_3a2a65458642_23 f :=
  opposed_iff _ _
example : probes check_3a2a65458642_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第八条（节选）　编制海绵城市建设专项规划时，应当广泛听取有关部门、专家和社会公众的意见。
阶段义务
-/
def check_d9e259300634_8 : Clause := .duty "编制海绵城市建设专项规划时" "" "广泛听取有关部门、专家和社会公众的意见"
theorem rule_d9e259300634_8 (f : Key → Fact) :
    evaluate check_d9e259300634_8 f = .opposed ↔ Opposed check_d9e259300634_8 f :=
  opposed_iff _ _
example : probes check_d9e259300634_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第十五条（节选）　相关职能部门在出具联合验收意见书或者质量监督报告时，应当载明海绵城市建设相关内容的落实情况。
阶段义务
-/
def check_d9e259300634_15 : Clause := .duty "相关职能部门在出具联合验收意见书或者质量监督报告时" "" "载明海绵城市建设相关内容的落实情况"
theorem rule_d9e259300634_15 (f : Key → Fact) :
    evaluate check_d9e259300634_15 f = .opposed ↔ Opposed check_d9e259300634_15 f :=
  opposed_iff _ _
example : probes check_d9e259300634_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
