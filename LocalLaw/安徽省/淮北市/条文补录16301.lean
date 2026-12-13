import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第三十五条（节选）　经业主共同决定，公共收益可以用于下列支出：（一）补充专项维修资金；（二）维修、更新、改造、增设共用部位、共用设施设备，但物业服务合同另有约定的除外；
按引导语核对前两项的归属
-/
def check_edf1389b5a53_35 : Rule :=
  ⟨"经业主共同决定，公共收益可以用于下列支出", .member, "补充专项维修资金", "维修、更新、改造、增设共用部位、共用设施设备，但物业服务合同另有约定的除外"⟩
theorem rule_edf1389b5a53_35 (e : Evidence) (i : Position) :
    review check_edf1389b5a53_35 e i = .listed ↔
    e.applies check_edf1389b5a53_35 i (words check_edf1389b5a53_35 i) = .yes ∧
    e.fact check_edf1389b5a53_35 i (words check_edf1389b5a53_35 i) = .yes :=
  positive_iff check_edf1389b5a53_35 e i
example : tests check_edf1389b5a53_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第十四条（节选）　居家养老服务主要包括以下内容：（一）助餐、助浴、助洁、助行、代办等生活照料服务；（二）家庭护理、健康体检、医疗康复、保健指导、家庭病床、安宁疗护等康复护理服务；
按引导语核对前两项的归属
-/
def check_3ac151d1dd43_14 : Rule :=
  ⟨"居家养老服务主要包括以下内容", .member, "助餐、助浴、助洁、助行、代办等生活照料服务", "家庭护理、健康体检、医疗康复、保健指导、家庭病床、安宁疗护等康复护理服务"⟩
theorem rule_3ac151d1dd43_14 (e : Evidence) (i : Position) :
    review check_3ac151d1dd43_14 e i = .listed ↔
    e.applies check_3ac151d1dd43_14 i (words check_3ac151d1dd43_14 i) = .yes ∧
    e.fact check_3ac151d1dd43_14 i (words check_3ac151d1dd43_14 i) = .yes :=
  positive_iff check_3ac151d1dd43_14 e i
example : tests check_3ac151d1dd43_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
