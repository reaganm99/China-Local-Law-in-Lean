import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第十一条（节选）　固原北朝隋唐墓地保护对象包括：（一）保护范围和建设控制地带内，北朝-隋唐时期的墓葬群；（二）埋藏的与墓地墓葬相关的文物；
列举前两项归类核对
-/
def check_0562b9d3673a_11 : Rule :=
  ⟨"固原北朝隋唐墓地保护对象包括", .member, "保护范围和建设控制地带内，北朝-隋唐时期的墓葬群", "埋藏的与墓地墓葬相关的文物"⟩
theorem rule_0562b9d3673a_11 (e : Evidence) (i : Position) :
    review check_0562b9d3673a_11 e i = .listed ↔
    e.applies check_0562b9d3673a_11 i (words check_0562b9d3673a_11 i) = .yes ∧
    e.fact check_0562b9d3673a_11 i (words check_0562b9d3673a_11 i) = .yes :=
  positive_iff check_0562b9d3673a_11 e i
example : tests check_0562b9d3673a_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第七条（节选）　须弥山石窟的保护对象包括：（一）保护范围内的石窟建筑、洞窟崖面、窟前木构建筑、寺院建筑及遗址等全部石窟遗存；（二）洞窟内造像、壁画、题记以及构成洞窟整体的其他部分；
列举前两项分别核对
-/
def check_03a2da79ab3e_7 : Rule :=
  ⟨"须弥山石窟的保护对象包括", .must, "保护范围内的石窟建筑、洞窟崖面、窟前木构建筑、寺院建筑及遗址等全部石窟遗存", "洞窟内造像、壁画、题记以及构成洞窟整体的其他部分"⟩
theorem rule_03a2da79ab3e_7 (e : Evidence) (i : Position) :
    review check_03a2da79ab3e_7 e i = .fulfilled ↔
    e.applies check_03a2da79ab3e_7 i (words check_03a2da79ab3e_7 i) = .yes ∧
    e.fact check_03a2da79ab3e_7 i (words check_03a2da79ab3e_7 i) = .yes :=
  positive_iff check_03a2da79ab3e_7 e i
example : tests check_03a2da79ab3e_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
