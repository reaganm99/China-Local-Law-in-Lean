import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第二十二条（节选）　有下列情形之一确需移植树木的，应当经城市绿化主管部门批准；移植树木未成活的，应当按照有关规定补植树木或者采取其他补救措施：（一）城市建设需要；（二）严重影响居民居住安全；
按引导语核对前两项的归属
-/
def check_bf6d1108ee5d_22 : Rule :=
  ⟨"有下列情形之一确需移植树木的，应当经城市绿化主管部门批准；移植树木未成活的，应当按照有关规定补植树木或者采取其他补救措施", .member, "城市建设需要", "严重影响居民居住安全"⟩
theorem rule_bf6d1108ee5d_22 (e : Evidence) (i : Position) :
    review check_bf6d1108ee5d_22 e i = .listed ↔
    e.applies check_bf6d1108ee5d_22 i (words check_bf6d1108ee5d_22 i) = .yes ∧
    e.fact check_bf6d1108ee5d_22 i (words check_bf6d1108ee5d_22 i) = .yes :=
  positive_iff check_bf6d1108ee5d_22 e i
example : tests check_bf6d1108ee5d_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十三条（节选）　失信信息限制在下列范围：（一）违反信用承诺制度受到责任追究的信息；（二）欠缴依法应当缴纳的税款、社会保险费、行政事业性收费、政府性基金等信息；
按引导语核对前两项的归属
-/
def check_7d8aeb5944ad_13 : Rule :=
  ⟨"失信信息限制在下列范围", .member, "违反信用承诺制度受到责任追究的信息", "欠缴依法应当缴纳的税款、社会保险费、行政事业性收费、政府性基金等信息"⟩
theorem rule_7d8aeb5944ad_13 (e : Evidence) (i : Position) :
    review check_7d8aeb5944ad_13 e i = .listed ↔
    e.applies check_7d8aeb5944ad_13 i (words check_7d8aeb5944ad_13 i) = .yes ∧
    e.fact check_7d8aeb5944ad_13 i (words check_7d8aeb5944ad_13 i) = .yes :=
  positive_iff check_7d8aeb5944ad_13 e i
example : tests check_7d8aeb5944ad_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十四条（节选）　失信惩戒措施补充清单确定的惩戒措施，应当限制在下列范围：（一）约谈、告诫、责令整改；（二）在行政管理和公共服务中，不适用信用承诺制等相关便利化规定；
按引导语核对前两项的归属
-/
def check_7d8aeb5944ad_24 : Rule :=
  ⟨"失信惩戒措施补充清单确定的惩戒措施，应当限制在下列范围", .member, "约谈、告诫、责令整改", "在行政管理和公共服务中，不适用信用承诺制等相关便利化规定"⟩
theorem rule_7d8aeb5944ad_24 (e : Evidence) (i : Position) :
    review check_7d8aeb5944ad_24 e i = .listed ↔
    e.applies check_7d8aeb5944ad_24 i (words check_7d8aeb5944ad_24 i) = .yes ∧
    e.fact check_7d8aeb5944ad_24 i (words check_7d8aeb5944ad_24 i) = .yes :=
  positive_iff check_7d8aeb5944ad_24 e i
example : tests check_7d8aeb5944ad_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
