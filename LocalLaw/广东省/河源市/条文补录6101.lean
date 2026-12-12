import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第三条（节选）　具体包括：（一）恐龙化石（含恐龙骨骼、恐龙牙齿等实体化石和恐龙蛋、恐龙足迹等遗迹化石）；（二）含有恐龙化石的典型地层剖面；
列举前两项归类核对
-/
def check_ba3344b437b2_3 : Rule :=
  ⟨"具体包括", .member, "恐龙化石（含恐龙骨骼、恐龙牙齿等实体化石和恐龙蛋、恐龙足迹等遗迹化石）", "含有恐龙化石的典型地层剖面"⟩
theorem rule_ba3344b437b2_3 (e : Evidence) (i : Position) :
    review check_ba3344b437b2_3 e i = .listed ↔
    e.applies check_ba3344b437b2_3 i (words check_ba3344b437b2_3 i) = .yes ∧
    e.fact check_ba3344b437b2_3 i (words check_ba3344b437b2_3 i) = .yes :=
  positive_iff check_ba3344b437b2_3 e i
example : tests check_ba3344b437b2_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第七条（节选）　恐龙地质遗迹类自然保护区管理机构负责自然保护区的具体管理和保护工作，主要职责是：（一）贯彻执行有关恐龙地质遗迹保护的法律法规和方针政策；（二）制定自然保护区管理制度，统一管理自然保护区；
列举前两项归类核对
-/
def check_ba3344b437b2_7 : Rule :=
  ⟨"恐龙地质遗迹类自然保护区管理机构负责自然保护区的具体管理和保护工作，主要职责是", .member, "贯彻执行有关恐龙地质遗迹保护的法律法规和方针政策", "制定自然保护区管理制度，统一管理自然保护区"⟩
theorem rule_ba3344b437b2_7 (e : Evidence) (i : Position) :
    review check_ba3344b437b2_7 e i = .listed ↔
    e.applies check_ba3344b437b2_7 i (words check_ba3344b437b2_7 i) = .yes ∧
    e.fact check_ba3344b437b2_7 i (words check_ba3344b437b2_7 i) = .yes :=
  positive_iff check_ba3344b437b2_7 e i
example : tests check_ba3344b437b2_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
