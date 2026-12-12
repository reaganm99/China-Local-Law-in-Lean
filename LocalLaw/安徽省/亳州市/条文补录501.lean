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

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第二十二条（节选）　临时占用期满后，应当及时归还并在规定的期限内恢复原状。
阶段义务
-/
def check_cf94f0279985_22 : Clause := .duty "临时占用期满后" "" "及时归还并在规定的期限内恢复原状"
theorem rule_cf94f0279985_22 (f : Key → Fact) :
    evaluate check_cf94f0279985_22 f = .opposed ↔ Opposed check_cf94f0279985_22 f :=
  opposed_iff _ _
example : probes check_cf94f0279985_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第七条（节选）　新建、改建、扩建城市道路时，应当建设和优化交叉路口、非机动车道、人行道、行人过街设施和无障碍设施。
阶段义务
-/
def check_cec91aac5cfd_7 : Clause := .duty "新建、改建、扩建城市道路时" "" "建设和优化交叉路口、非机动车道、人行道、行人过街设施和无障碍设施"
theorem rule_cec91aac5cfd_7 (f : Key → Fact) :
    evaluate check_cec91aac5cfd_7 f = .opposed ↔ Opposed check_cec91aac5cfd_7 f :=
  opposed_iff _ _
example : probes check_cec91aac5cfd_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文节选
第七条（节选）　街道办事处、乡镇人民政府或者城市管理部门在接到物业服务人的报告后，应当依法对违法行为予以处理。
阶段义务
-/
def check_4f72969ad21d_7 : Clause := .duty "街道办事处、乡镇人民政府或者城市管理部门在接到物业服务人的报告后" "" "依法对违法行为予以处理"
theorem rule_4f72969ad21d_7 (f : Key → Fact) :
    evaluate check_4f72969ad21d_7 f = .opposed ↔ Opposed check_4f72969ad21d_7 f :=
  opposed_iff _ _
example : probes check_4f72969ad21d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
