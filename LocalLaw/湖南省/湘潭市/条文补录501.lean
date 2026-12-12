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

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第二十六条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_465b776b4f52_26 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_465b776b4f52_26 (f : Key → Fact) :
    evaluate check_465b776b4f52_26 f = .opposed ↔ Opposed check_465b776b4f52_26 f :=
  opposed_iff _ _
example : probes check_465b776b4f52_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第四十六条（节选）　地方性法规签署公布后，应当及时在常务委员会《公报》《湘潭日报》和湘潭人大网上刊登。
阶段义务
-/
def check_465b776b4f52_46 : Clause := .duty "地方性法规签署公布后" "" "及时在常务委员会《公报》《湘潭日报》和湘潭人大网上刊登"
theorem rule_465b776b4f52_46 (f : Key → Fact) :
    evaluate check_465b776b4f52_46 f = .opposed ↔ Opposed check_465b776b4f52_46 f :=
  opposed_iff _ _
example : probes check_465b776b4f52_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会制定或者修改的地方性法规实施一年后，主要负责执行的部门应当将法规实施情况报告常务委员会。
阶段义务
-/
def check_465b776b4f52_49 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况报告常务委员会"
theorem rule_465b776b4f52_49 (f : Key → Fact) :
    evaluate check_465b776b4f52_49 f = .opposed ↔ Opposed check_465b776b4f52_49 f :=
  opposed_iff _ _
example : probes check_465b776b4f52_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十五条（节选）　城市绿化工程和建设工程的附属绿化工程竣工验收时，组织建设项目竣工验收的单位应当通知项目所在地的市、县(市)城市绿化行政主管部门参与验收。
阶段义务
-/
def check_5ac078019551_35 : Clause := .duty "城市绿化工程和建设工程的附属绿化工程竣工验收时" "组织建设项目竣工验收的单位" "通知项目所在地的市、县(市)城市绿化行政主管部门参与验收"
theorem rule_5ac078019551_35 (f : Key → Fact) :
    evaluate check_5ac078019551_35 f = .opposed ↔ Opposed check_5ac078019551_35 f :=
  opposed_iff _ _
example : probes check_5ac078019551_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十九条（节选）　文明劝导员、监督员在开展宣传、教育、劝导等工作时，应当佩戴统一制作的标识或者出示证件。
阶段义务
-/
def check_d06fbeb054ee_29 : Clause := .duty "文明劝导员、监督员在开展宣传、教育、劝导等工作时" "" "佩戴统一制作的标识或者出示证件"
theorem rule_d06fbeb054ee_29 (f : Key → Fact) :
    evaluate check_d06fbeb054ee_29 f = .opposed ↔ Opposed check_d06fbeb054ee_29 f :=
  opposed_iff _ _
example : probes check_d06fbeb054ee_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第三十二条（节选）　爱国卫生义务监督员在协助开展爱国卫生监督检查时，应当佩戴标志或者出示证件。
阶段义务
-/
def check_5665a8b31a23_32 : Clause := .duty "爱国卫生义务监督员在协助开展爱国卫生监督检查时" "" "佩戴标志或者出示证件"
theorem rule_5665a8b31a23_32 (f : Key → Fact) :
    evaluate check_5665a8b31a23_32 f = .opposed ↔ Opposed check_5665a8b31a23_32 f :=
  opposed_iff _ _
example : probes check_5665a8b31a23_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
