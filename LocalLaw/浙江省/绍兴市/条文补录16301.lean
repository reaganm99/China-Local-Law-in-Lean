import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第十九条（节选）　禁止在城市轨道交通特别保护区内进行除下列工程以外的建设活动：（一）交通设施、水利设施、市政公用设施、城市绿化、环卫设施、人防设施的新建、改建、扩建工程；（二）特别保护区划定前已经取得规划许可的建设工程；
按引导语核对前两项的归属
-/
def check_1cd8e404c84f_19 : Rule :=
  ⟨"禁止在城市轨道交通特别保护区内进行除下列工程以外的建设活动", .member, "交通设施、水利设施、市政公用设施、城市绿化、环卫设施、人防设施的新建、改建、扩建工程", "特别保护区划定前已经取得规划许可的建设工程"⟩
theorem rule_1cd8e404c84f_19 (e : Evidence) (i : Position) :
    review check_1cd8e404c84f_19 e i = .listed ↔
    e.applies check_1cd8e404c84f_19 i (words check_1cd8e404c84f_19 i) = .yes ∧
    e.fact check_1cd8e404c84f_19 i (words check_1cd8e404c84f_19 i) = .yes :=
  positive_iff check_1cd8e404c84f_19 e i
example : tests check_1cd8e404c84f_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十四条（节选）　居家养老服务主要包括下列内容:（一）托养服务、生活照料、家政服务、康复辅助器具租赁等日常生活服务；（二）家庭护理、保健指导、医疗康复、安宁疗护等医疗卫生健康服务；
按引导语核对前两项的归属
-/
def check_289913d1a614_14 : Rule :=
  ⟨"居家养老服务主要包括下列内容", .member, "托养服务、生活照料、家政服务、康复辅助器具租赁等日常生活服务", "家庭护理、保健指导、医疗康复、安宁疗护等医疗卫生健康服务"⟩
theorem rule_289913d1a614_14 (e : Evidence) (i : Position) :
    review check_289913d1a614_14 e i = .listed ↔
    e.applies check_289913d1a614_14 i (words check_289913d1a614_14 i) = .yes ∧
    e.fact check_289913d1a614_14 i (words check_289913d1a614_14 i) = .yes :=
  positive_iff check_289913d1a614_14 e i
example : tests check_289913d1a614_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
