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

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第十一条（节选）　市人民政府在批准北之江流域水资源保护规划前，应当提请市人民代表大会常务委员会审议。
阶段义务
-/
def check_657404751534_11 : Clause := .duty "市人民政府在批准北之江流域水资源保护规划前" "" "提请市人民代表大会常务委员会审议"
theorem rule_657404751534_11 (f : Key → Fact) :
    evaluate check_657404751534_11 f = .opposed ↔ Opposed check_657404751534_11 f :=
  opposed_iff _ _
example : probes check_657404751534_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十一条（节选）　治理期间，应当暂停审批新增入河（湖）排污口。
阶段义务
-/
def check_657404751534_21 : Clause := .duty "治理期间" "" "暂停审批新增入河（湖）排污口"
theorem rule_657404751534_21 (f : Key → Fact) :
    evaluate check_657404751534_21 f = .opposed ↔ Opposed check_657404751534_21 f :=
  opposed_iff _ _
example : probes check_657404751534_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十四条（节选）　封山育林区域公布实施后，设定该封山育林区的人民政府应当负责组织对封山育林区进行日常巡查。
阶段义务
-/
def check_657404751534_24 : Clause := .duty "封山育林区域公布实施后" "设定该封山育林区的人民政府" "负责组织对封山育林区进行日常巡查"
theorem rule_657404751534_24 (f : Key → Fact) :
    evaluate check_657404751534_24 f = .opposed ↔ Opposed check_657404751534_24 f :=
  opposed_iff _ _
example : probes check_657404751534_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第二十条（节选）　工程设计方案在报城乡建设规划部门批准前，应当征得国家文物行政部门同意。
阶段义务
-/
def check_d6eb366b492e_20 : Clause := .duty "工程设计方案在报城乡建设规划部门批准前" "" "征得国家文物行政部门同意"
theorem rule_d6eb366b492e_20 (f : Key → Fact) :
    evaluate check_d6eb366b492e_20 f = .opposed ↔ Opposed check_d6eb366b492e_20 f :=
  opposed_iff _ _
example : probes check_d6eb366b492e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
