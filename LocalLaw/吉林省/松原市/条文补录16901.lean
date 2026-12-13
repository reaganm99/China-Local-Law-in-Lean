import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第二十一条（节选）　石油勘探、开发、储运单位应当采取措施，减少大气污染：（一）对石油开发作业产生的套管气（伴生气）及其他可燃性气体进行回收、处理或者综合利用；（二）油气集输过程采用密闭集输工艺，安装套管气回收装置；
按共同前提逐项核对前两项归属
-/
def check_ccb20c851112_21 : Rule :=
  ⟨"石油勘探、开发、储运单位应当采取措施，减少大气污染", .member, "对石油开发作业产生的套管气（伴生气）及其他可燃性气体进行回收、处理或者综合利用", "油气集输过程采用密闭集输工艺，安装套管气回收装置"⟩
theorem rule_ccb20c851112_21 (e : Evidence) (i : Position) :
    review check_ccb20c851112_21 e i = .listed ↔
    e.applies check_ccb20c851112_21 i (words check_ccb20c851112_21 i) = .yes ∧
    e.fact check_ccb20c851112_21 i (words check_ccb20c851112_21 i) = .yes :=
  positive_iff check_ccb20c851112_21 e i
example : tests check_ccb20c851112_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第十六条（节选）　公共场所爱国卫生责任区域及责任分工：(一)市、县（市、区）主次干道由所辖行政区域城市管理执法部门负责；(二)车行隧道、公路、铁路、桥梁、专用道路、公共广场、人行天桥、人行地下通道、人行隧道由管理单位或者经营单位负责；
按共同前提逐项核对前两项归属
-/
def check_a3af22f897c6_16 : Rule :=
  ⟨"公共场所爱国卫生责任区域及责任分工", .member, "市、县（市、区）主次干道由所辖行政区域城市管理执法部门负责", "车行隧道、公路、铁路、桥梁、专用道路、公共广场、人行天桥、人行地下通道、人行隧道由管理单位或者经营单位负责"⟩
theorem rule_a3af22f897c6_16 (e : Evidence) (i : Position) :
    review check_a3af22f897c6_16 e i = .listed ↔
    e.applies check_a3af22f897c6_16 i (words check_a3af22f897c6_16 i) = .yes ∧
    e.fact check_a3af22f897c6_16 i (words check_a3af22f897c6_16 i) = .yes :=
  positive_iff check_a3af22f897c6_16 e i
example : tests check_a3af22f897c6_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
