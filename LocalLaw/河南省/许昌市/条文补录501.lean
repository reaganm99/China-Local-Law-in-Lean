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

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二十三条（节选）　新区开发、旧区改造时，应当按照环境卫生专项规划及设置标准配套建设环境卫生设施。
阶段义务
-/
def check_9835f3a0e0aa_23 : Clause := .duty "新区开发、旧区改造时" "" "按照环境卫生专项规划及设置标准配套建设环境卫生设施"
theorem rule_9835f3a0e0aa_23 (f : Key → Fact) :
    evaluate check_9835f3a0e0aa_23 f = .opposed ↔ Opposed check_9835f3a0e0aa_23 f :=
  opposed_iff _ _
example : probes check_9835f3a0e0aa_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十二条（节选）　居住区附属绿化工程竣工后，建设单位应当将附属绿化用地平面图在居住区显著位置永久公示。
阶段义务
-/
def check_a4212af67cb9_12 : Clause := .duty "居住区附属绿化工程竣工后" "建设单位" "将附属绿化用地平面图在居住区显著位置永久公示"
theorem rule_a4212af67cb9_12 (f : Key → Fact) :
    evaluate check_a4212af67cb9_12 f = .opposed ↔ Opposed check_a4212af67cb9_12 f :=
  opposed_iff _ _
example : probes check_a4212af67cb9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第十四条（节选）　市人民代表大会及其常务委员会制定涉及贾鲁河保护的地方性法规时，应当加强与郑州市、开封市、周口市在立项、起草、审议等环节的沟通协调。
阶段义务
-/
def check_603d82e533de_14 : Clause := .duty "市人民代表大会及其常务委员会制定涉及贾鲁河保护的地方性法规时" "" "加强与郑州市、开封市、周口市在立项、起草、审议等环节的沟通协调"
theorem rule_603d82e533de_14 (f : Key → Fact) :
    evaluate check_603d82e533de_14 f = .opposed ↔ Opposed check_603d82e533de_14 f :=
  opposed_iff _ _
example : probes check_603d82e533de_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十五条（节选）　竣工验收合格后，建设单位应当及时将共用供热设施、建设工程图纸及相关技术资料等无偿移交给热经营企业运行、管理。
阶段义务
-/
def check_c1de39ad20a4_15 : Clause := .duty "竣工验收合格后" "建设单位" "及时将共用供热设施、建设工程图纸及相关技术资料等无偿移交给热经营企业运行、管理"
theorem rule_c1de39ad20a4_15 (f : Key → Fact) :
    evaluate check_c1de39ad20a4_15 f = .opposed ↔ Opposed check_c1de39ad20a4_15 f :=
  opposed_iff _ _
example : probes check_c1de39ad20a4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三十二条（节选）　建设单位在建设工程开工前，应当向城建档案管理机构或者热生产企业、热经营企业查明有关地下供热管线的情况。
阶段义务
-/
def check_c1de39ad20a4_32 : Clause := .duty "建设单位在建设工程开工前" "" "向城建档案管理机构或者热生产企业、热经营企业查明有关地下供热管线的情况"
theorem rule_c1de39ad20a4_32 (f : Key → Fact) :
    evaluate check_c1de39ad20a4_32 f = .opposed ↔ Opposed check_c1de39ad20a4_32 f :=
  opposed_iff _ _
example : probes check_c1de39ad20a4_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
