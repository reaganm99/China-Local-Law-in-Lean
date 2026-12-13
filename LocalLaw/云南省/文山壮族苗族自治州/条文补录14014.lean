import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处负责辖区范围内的乡村清洁工作，履行下列职责：（一）制定和组织实施乡村清洁工作计划，落实乡村清洁责任制；（二）组织实施垃圾、污水、废弃物等的清理、收集、贮存、转运、处理和卫生厕所、雨污分离等乡村清洁基础设施建设，维护和管理乡村清洁设施设备，支持村（居）民按照要求建设改造卫生户厕；
列举前两项归类核对
-/
def check_f9aa647760df_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处负责辖区范围内的乡村清洁工作，履行下列职责", .member, "制定和组织实施乡村清洁工作计划，落实乡村清洁责任制", "组织实施垃圾、污水、废弃物等的清理、收集、贮存、转运、处理和卫生厕所、雨污分离等乡村清洁基础设施建设，维护和管理乡村清洁设施设备，支持村（居）民按照要求建设改造卫生户厕"⟩
theorem rule_f9aa647760df_8 (e : Evidence) (i : Position) :
    review check_f9aa647760df_8 e i = .listed ↔
    e.applies check_f9aa647760df_8 i (words check_f9aa647760df_8 i) = .yes ∧
    e.fact check_f9aa647760df_8 i (words check_f9aa647760df_8 i) = .yes :=
  positive_iff check_f9aa647760df_8 e i
example : tests check_f9aa647760df_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第六条（节选）　自治州、县（市）人民政府水行政主管部门负责河道的统一管理与监督，履行下列主要职责：（一）宣传实施有关水法律、法规；（二）组织编制河道规划和年度实施计划；
列举前两项归类核对
-/
def check_9f296c1890c0_6 : Rule :=
  ⟨"自治州、县（市）人民政府水行政主管部门负责河道的统一管理与监督，履行下列主要职责", .member, "宣传实施有关水法律、法规", "组织编制河道规划和年度实施计划"⟩
theorem rule_9f296c1890c0_6 (e : Evidence) (i : Position) :
    review check_9f296c1890c0_6 e i = .listed ↔
    e.applies check_9f296c1890c0_6 i (words check_9f296c1890c0_6 i) = .yes ∧
    e.fact check_9f296c1890c0_6 i (words check_9f296c1890c0_6 i) = .yes :=
  positive_iff check_9f296c1890c0_6 e i
example : tests check_9f296c1890c0_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
