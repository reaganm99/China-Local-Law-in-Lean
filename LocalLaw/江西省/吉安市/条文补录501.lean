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

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第十条（节选）　自然资源主管部门在住宅物业建设项目规划许可过程中，应当按照规划条件和相关规范对住宅物业基础设施和公共配套设施的设计指标及其具体部位进行审查。
阶段义务
-/
def check_a557d4ea7abe_10 : Clause := .duty "自然资源主管部门在住宅物业建设项目规划许可过程中" "" "按照规划条件和相关规范对住宅物业基础设施和公共配套设施的设计指标及其具体部位进行审查"
theorem rule_a557d4ea7abe_10 (f : Key → Fact) :
    evaluate check_a557d4ea7abe_10 f = .opposed ↔ Opposed check_a557d4ea7abe_10 f :=
  opposed_iff _ _
example : probes check_a557d4ea7abe_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第二十四条（节选）　尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后，矿山企业应当按照国家有关环境保护等规定进行封场。
阶段义务
-/
def check_eae65785ef36_24 : Clause := .duty "尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后" "矿山企业" "按照国家有关环境保护等规定进行封场"
theorem rule_eae65785ef36_24 (f : Key → Fact) :
    evaluate check_eae65785ef36_24 f = .opposed ↔ Opposed check_eae65785ef36_24 f :=
  opposed_iff _ _
example : probes check_eae65785ef36_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第十条（节选）　编制立法规划项目库和拟订年度立法计划前，应当通过新闻媒体等向社会公开征集立法建议项目。
阶段义务
-/
def check_66c67b599b06_10 : Clause := .duty "编制立法规划项目库和拟订年度立法计划前" "" "通过新闻媒体等向社会公开征集立法建议项目"
theorem rule_66c67b599b06_10 (f : Key → Fact) :
    evaluate check_66c67b599b06_10 f = .opposed ↔ Opposed check_66c67b599b06_10 f :=
  opposed_iff _ _
example : probes check_66c67b599b06_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第十一条（节选）　有关机关、单位提出立法建议项目时，应当报送地方性法规建议稿。
阶段义务
-/
def check_66c67b599b06_11 : Clause := .duty "有关机关、单位提出立法建议项目时" "" "报送地方性法规建议稿"
theorem rule_66c67b599b06_11 (f : Key → Fact) :
    evaluate check_66c67b599b06_11 f = .opposed ↔ Opposed check_66c67b599b06_11 f :=
  opposed_iff _ _
example : probes check_66c67b599b06_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第四十条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_66c67b599b06_40 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_66c67b599b06_40 (f : Key → Fact) :
    evaluate check_66c67b599b06_40 f = .opposed ↔ Opposed check_66c67b599b06_40 f :=
  opposed_iff _ _
example : probes check_66c67b599b06_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五十三条（节选）　地方性法规公布后，应当及时在《吉安市人民代表大会常务委员会公报》和中国人大网、吉安人大网以及《井冈山报》上刊载。
阶段义务
-/
def check_66c67b599b06_53 : Clause := .duty "地方性法规公布后" "" "及时在《吉安市人民代表大会常务委员会公报》和中国人大网、吉安人大网以及《井冈山报》上刊载"
theorem rule_66c67b599b06_53 (f : Key → Fact) :
    evaluate check_66c67b599b06_53 f = .opposed ↔ Opposed check_66c67b599b06_53 f :=
  opposed_iff _ _
example : probes check_66c67b599b06_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
