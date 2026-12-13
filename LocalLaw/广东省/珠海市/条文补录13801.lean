import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第十二条（节选）　房地产开发商和商铺业主不得向购房者或者承租者作出违反本条例规定的服务项目选址承诺。
适用语境与禁止行为
-/
def check_6fe909cd165b_12 : Rule :=
  ⟨"房地产开发商和商铺业主", "房地产开发商和商铺业主", "", "向购房者或者承租者作出违反本条例规定的服务项目选址承诺", .ban⟩
theorem rule_6fe909cd165b_12 (e : Evidence) :
    review check_6fe909cd165b_12 e = outcome check_6fe909cd165b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fe909cd165b_12.context = .yes ∧ e.party check_6fe909cd165b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fe909cd165b_12.action = .yes ∧ qualification check_6fe909cd165b_12 e = .yes :=
  review_iff check_6fe909cd165b_12 e
example : tests check_6fe909cd165b_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第二十三条（节选）　服务项目排放污染物不得超过国家或者地方规定的污染物排放标准。
适用语境与禁止行为
-/
def check_6fe909cd165b_23 : Rule :=
  ⟨"服务项目排放污染物", "服务项目排放污染物", "", "超过国家或者地方规定的污染物排放标准", .ban⟩
theorem rule_6fe909cd165b_23 (e : Evidence) :
    review check_6fe909cd165b_23 e = outcome check_6fe909cd165b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fe909cd165b_23.context = .yes ∧ e.party check_6fe909cd165b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fe909cd165b_23.action = .yes ∧ qualification check_6fe909cd165b_23 e = .yes :=
  review_iff check_6fe909cd165b_23 e
example : tests check_6fe909cd165b_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
