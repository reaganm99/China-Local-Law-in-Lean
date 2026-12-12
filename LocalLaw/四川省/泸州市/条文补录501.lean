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

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第三十四条（节选）　接到申请后，市人民政府自然资源和规划行政主管部门应当会同住房和城乡建设、林业竹业、生态环境、水务等有关部门进行验收并出具相应的书面意见。
阶段义务
-/
def check_351d3dfb8959_34 : Clause := .duty "接到申请后" "市人民政府自然资源和规划行政主管部门" "会同住房和城乡建设、林业竹业、生态环境、水务等有关部门进行验收并出具相应的书面意见"
theorem rule_351d3dfb8959_34 (f : Key → Fact) :
    evaluate check_351d3dfb8959_34 f = .opposed ↔ Opposed check_351d3dfb8959_34 f :=
  opposed_iff _ _
example : probes check_351d3dfb8959_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十一条（节选）　规章立项前，市人民政府应当书面征求市人民代表大会常务委员会的意见。
阶段义务
-/
def check_27c17fb32b75_11 : Clause := .duty "规章立项前" "市人民政府" "书面征求市人民代表大会常务委员会的意见"
theorem rule_27c17fb32b75_11 (f : Key → Fact) :
    evaluate check_27c17fb32b75_11 f = .opposed ↔ Opposed check_27c17fb32b75_11 f :=
  opposed_iff _ _
example : probes check_27c17fb32b75_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第五十一条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_27c17fb32b75_51 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_27c17fb32b75_51 (f : Key → Fact) :
    evaluate check_27c17fb32b75_51 f = .opposed ↔ Opposed check_27c17fb32b75_51 f :=
  opposed_iff _ _
example : probes check_27c17fb32b75_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第十条（节选）　编制海绵城市建设专项规划时，应当广泛听取有关部门、专家和社会公众的意见。
阶段义务
-/
def check_23566d75acb0_10 : Clause := .duty "编制海绵城市建设专项规划时" "" "广泛听取有关部门、专家和社会公众的意见"
theorem rule_23566d75acb0_10 (f : Key → Fact) :
    evaluate check_23566d75acb0_10 f = .opposed ↔ Opposed check_23566d75acb0_10 f :=
  opposed_iff _ _
example : probes check_23566d75acb0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第十三条（节选）　市、县人民政府自然资源和规划主管部门在供应城市建设用地时，应当会同同级住房城乡建设主管部门依据详细规划将海绵城市建设主要指标纳入规划条件。
阶段义务
-/
def check_23566d75acb0_13 : Clause := .duty "市、县人民政府自然资源和规划主管部门在供应城市建设用地时" "" "会同同级住房城乡建设主管部门依据详细规划将海绵城市建设主要指标纳入规划条件"
theorem rule_23566d75acb0_13 (f : Key → Fact) :
    evaluate check_23566d75acb0_13 f = .opposed ↔ Opposed check_23566d75acb0_13 f :=
  opposed_iff _ _
example : probes check_23566d75acb0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第十八条（节选）　市、县（区）人民政府在编制历史文化名城名镇名村、风景名胜区、传统村落、乡村振兴以及文化和旅游等专项规划时，应当体现红色资源保护传承的要求。
阶段义务
-/
def check_4236045c0ac9_18 : Clause := .duty "市、县（区）人民政府在编制历史文化名城名镇名村、风景名胜区、传统村落、乡村振兴以及文化和旅游等专项规划时" "" "体现红色资源保护传承的要求"
theorem rule_4236045c0ac9_18 (f : Key → Fact) :
    evaluate check_4236045c0ac9_18 f = .opposed ↔ Opposed check_4236045c0ac9_18 f :=
  opposed_iff _ _
example : probes check_4236045c0ac9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第二十五条（节选）　实施强制拆除时，具有强制拆除权的机关应当责令当事人搬出违法建（构）筑物内的财物。
阶段义务
-/
def check_c33ddbb2cd12_25 : Clause := .duty "实施强制拆除时" "具有强制拆除权的机关" "责令当事人搬出违法建（构）筑物内的财物"
theorem rule_c33ddbb2cd12_25 (f : Key → Fact) :
    evaluate check_c33ddbb2cd12_25 f = .opposed ↔ Opposed check_c33ddbb2cd12_25 f :=
  opposed_iff _ _
example : probes check_c33ddbb2cd12_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
