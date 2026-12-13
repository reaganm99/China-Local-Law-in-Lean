import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第八条（节选）　元谋县土林保护管理机构（以下简称土林管理机构）在元谋县人民政府领导下负责元谋土林的统一保护管理工作，其主要职责是：（一）宣传贯彻执行有关法律法规和本条例；（二）会同有关部门组织实施元谋土林保护总体规划和开发利用规划；
列举前两项归类核对
-/
def check_bbf0491bf909_8 : Rule :=
  ⟨"元谋县土林保护管理机构（以下简称土林管理机构）在元谋县人民政府领导下负责元谋土林的统一保护管理工作，其主要职责是", .member, "宣传贯彻执行有关法律法规和本条例", "会同有关部门组织实施元谋土林保护总体规划和开发利用规划"⟩
theorem rule_bbf0491bf909_8 (e : Evidence) (i : Position) :
    review check_bbf0491bf909_8 e i = .listed ↔
    e.applies check_bbf0491bf909_8 i (words check_bbf0491bf909_8 i) = .yes ∧
    e.fact check_bbf0491bf909_8 i (words check_bbf0491bf909_8 i) = .yes :=
  positive_iff check_bbf0491bf909_8 e i
example : tests check_bbf0491bf909_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四十条（节选）　城镇规划区禁止下列行为：（一）在公共场所随地吐痰、便溺，乱扔果皮、纸屑、烟头、杂物；（二）随意倾倒垃圾、污水、粪便；
列举前两项禁止核对
-/
def check_64ed5c446ae3_40 : Rule :=
  ⟨"城镇规划区禁止下列行为", .ban, "在公共场所随地吐痰、便溺，乱扔果皮、纸屑、烟头、杂物", "随意倾倒垃圾、污水、粪便"⟩
theorem rule_64ed5c446ae3_40 (e : Evidence) (i : Position) :
    review check_64ed5c446ae3_40 e i = .prohibited ↔
    e.applies check_64ed5c446ae3_40 i (words check_64ed5c446ae3_40 i) = .yes ∧
    e.fact check_64ed5c446ae3_40 i (words check_64ed5c446ae3_40 i) = .yes :=
  positive_iff check_64ed5c446ae3_40 e i
example : tests check_64ed5c446ae3_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
