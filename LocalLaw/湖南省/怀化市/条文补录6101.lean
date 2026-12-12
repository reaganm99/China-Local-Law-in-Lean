import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《怀化市平安建设源头治理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570
原文节选
第五条（节选）　网格化服务管理工作主要包括下列事项：（一）宣传平安建设有关法律法规和国家方针政策，弘扬社会主义核心价值观；（二）依法采集、登记、核实网格内的实有人口、房屋、单位等基础数据、动态信息；
列举前两项归类核对
-/
def check_a5249065f86b_5 : Rule :=
  ⟨"网格化服务管理工作主要包括下列事项", .member, "宣传平安建设有关法律法规和国家方针政策，弘扬社会主义核心价值观", "依法采集、登记、核实网格内的实有人口、房屋、单位等基础数据、动态信息"⟩
theorem rule_a5249065f86b_5 (e : Evidence) (i : Position) :
    review check_a5249065f86b_5 e i = .listed ↔
    e.applies check_a5249065f86b_5 i (words check_a5249065f86b_5 i) = .yes ∧
    e.fact check_a5249065f86b_5 i (words check_a5249065f86b_5 i) = .yes :=
  positive_iff check_a5249065f86b_5 e i
example : tests check_a5249065f86b_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第一条（节选）　主要包括：（一）与通道转兵、芷江受降、湘西剿匪等重大历史事件、革命运动相关的物质遗存；（二）与向警予、粟裕、滕代远等老一辈无产阶级革命家相关的物质遗存；
列举前两项归类核对
-/
def check_632cbe3493c1_1 : Rule :=
  ⟨"主要包括", .member, "与通道转兵、芷江受降、湘西剿匪等重大历史事件、革命运动相关的物质遗存", "与向警予、粟裕、滕代远等老一辈无产阶级革命家相关的物质遗存"⟩
theorem rule_632cbe3493c1_1 (e : Evidence) (i : Position) :
    review check_632cbe3493c1_1 e i = .listed ↔
    e.applies check_632cbe3493c1_1 i (words check_632cbe3493c1_1 i) = .yes ∧
    e.fact check_632cbe3493c1_1 i (words check_632cbe3493c1_1 i) = .yes :=
  positive_iff check_632cbe3493c1_1 e i
example : tests check_632cbe3493c1_1 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
