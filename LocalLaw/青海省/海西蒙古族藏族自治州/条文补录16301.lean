import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十七条（节选）　城镇管理主管部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）无法定依据或者违反法定程序执法的；（二）违反规定执法，给公民、法人或者其他组织造成损害的；
按引导语核对前两项的归属
-/
def check_0a398d4df8c8_67 : Rule :=
  ⟨"城镇管理主管部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "无法定依据或者违反法定程序执法的", "违反规定执法，给公民、法人或者其他组织造成损害的"⟩
theorem rule_0a398d4df8c8_67 (e : Evidence) (i : Position) :
    review check_0a398d4df8c8_67 e i = .listed ↔
    e.applies check_0a398d4df8c8_67 i (words check_0a398d4df8c8_67 i) = .yes ∧
    e.fact check_0a398d4df8c8_67 i (words check_0a398d4df8c8_67 i) = .yes :=
  positive_iff check_0a398d4df8c8_67 e i
example : tests check_0a398d4df8c8_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
