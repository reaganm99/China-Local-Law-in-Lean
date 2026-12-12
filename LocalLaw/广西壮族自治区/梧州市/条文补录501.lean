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

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二十条（节选）　建设单位向自然资源主管部门报审建设工程设计方案时，应当同时报送附属绿化工程设计方案。
阶段义务
-/
def check_2f3a3e84ee96_20 : Clause := .duty "建设单位向自然资源主管部门报审建设工程设计方案时" "" "同时报送附属绿化工程设计方案"
theorem rule_2f3a3e84ee96_20 (f : Key → Fact) :
    evaluate check_2f3a3e84ee96_20 f = .opposed ↔ Opposed check_2f3a3e84ee96_20 f :=
  opposed_iff _ _
example : probes check_2f3a3e84ee96_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第二十六条（节选）　人畜共患传染病疫情流行期间，农贸市场内一切单位和个人必须严格遵守县级以上人民政府以及相关主管部门、疾病预防控制机构和医疗机构的防控措施。
阶段义务
-/
def check_9ea75464c5aa_26 : Clause := .duty "人畜共患传染病疫情流行期间" "农贸市场内一切单位和个人" "严格遵守县级以上人民政府以及相关主管部门、疾病预防控制机构和医疗机构的防控措施"
theorem rule_9ea75464c5aa_26 (f : Key → Fact) :
    evaluate check_9ea75464c5aa_26 f = .opposed ↔ Opposed check_9ea75464c5aa_26 f :=
  opposed_iff _ _
example : probes check_9ea75464c5aa_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第二十一条（节选）　在有效处置之前，应当采取设置安全警示标志、护栏等临时防护措施。
阶段义务
-/
def check_51a243f639ad_21 : Clause := .duty "在有效处置之前" "" "采取设置安全警示标志、护栏等临时防护措施"
theorem rule_51a243f639ad_21 (f : Key → Fact) :
    evaluate check_51a243f639ad_21 f = .opposed ↔ Opposed check_51a243f639ad_21 f :=
  opposed_iff _ _
example : probes check_51a243f639ad_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第九条（节选）　提出立法项目建议时，应当采用书面形式。
阶段义务
-/
def check_611093d40eb6_9 : Clause := .duty "提出立法项目建议时" "" "采用书面形式"
theorem rule_611093d40eb6_9 (f : Key → Fact) :
    evaluate check_611093d40eb6_9 f = .opposed ↔ Opposed check_611093d40eb6_9 f :=
  opposed_iff _ _
example : probes check_611093d40eb6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
