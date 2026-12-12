import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第十四条（节选）　鼓励、支持农业生产经营组织和农民采取秸秆机械化粉碎还田、快速腐熟还田、堆沤还田和制作有机肥等方式，提高秸秆肥料化利用水平。
政策表述与事项
-/
def check_d9b303518fd9_14 : Rule := ⟨"", [.encourage, .support], .none, "农业生产经营组织和农民采取秸秆机械化粉碎还田、快速腐熟还田、堆沤还田和制作有机肥等方式，提高秸秆肥料化利用水平"⟩
theorem rule_d9b303518fd9_14 (e : Evidence) (cs : List Claim) :
    review check_d9b303518fd9_14 e cs = .matchesText ↔ applies check_d9b303518fd9_14 e cs :=
  matches_iff check_d9b303518fd9_14 e cs
example : tests check_d9b303518fd9_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第十五条（节选）　鼓励、支持农业生产经营组织和农民利用秸秆生产优质饲料，推行秸秆直饲、黄贮、青贮等饲料化利用方式。
政策表述与事项
-/
def check_d9b303518fd9_15 : Rule := ⟨"", [.encourage, .support], .none, "农业生产经营组织和农民利用秸秆生产优质饲料，推行秸秆直饲、黄贮、青贮等饲料化利用方式"⟩
theorem rule_d9b303518fd9_15 (e : Evidence) (cs : List Claim) :
    review check_d9b303518fd9_15 e cs = .matchesText ↔ applies check_d9b303518fd9_15 e cs :=
  matches_iff check_d9b303518fd9_15 e cs
example : tests check_d9b303518fd9_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第十八条（节选）　鼓励、支持农业生产经营组织和农民以秸秆为原料制作加固材料、板材、工艺品等产品，拓展秸秆原料化利用途径。
政策表述与事项
-/
def check_d9b303518fd9_18 : Rule := ⟨"", [.encourage, .support], .none, "农业生产经营组织和农民以秸秆为原料制作加固材料、板材、工艺品等产品，拓展秸秆原料化利用途径"⟩
theorem rule_d9b303518fd9_18 (e : Evidence) (cs : List Claim) :
    review check_d9b303518fd9_18 e cs = .matchesText ↔ applies check_d9b303518fd9_18 e cs :=
  matches_iff check_d9b303518fd9_18 e cs
example : tests check_d9b303518fd9_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第十二条（节选）　鼓励进城落户的农村村民在自愿前提下有偿退出宅基地，并按照谁受益谁补偿的原则给予退出宅基地的村民补偿。
政策表述与事项
-/
def check_200235256754_12 : Rule := ⟨"", [.encourage], .none, "进城落户的农村村民在自愿前提下有偿退出宅基地，并按照谁受益谁补偿的原则给予退出宅基地的村民补偿"⟩
theorem rule_200235256754_12 (e : Evidence) (cs : List Claim) :
    review check_200235256754_12 e cs = .matchesText ↔ applies check_200235256754_12 e cs :=
  matches_iff check_200235256754_12 e cs
example : tests check_200235256754_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第二十五条（节选）　鼓励国家机关、企事业单位在加强安全管理的前提下，在非工作时间向社会公众开放专用停车设施。
政策表述与事项
-/
def check_6354d1eb0403_25 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位在加强安全管理的前提下，在非工作时间向社会公众开放专用停车设施"⟩
theorem rule_6354d1eb0403_25 (e : Evidence) (cs : List Claim) :
    review check_6354d1eb0403_25 e cs = .matchesText ↔ applies check_6354d1eb0403_25 e cs :=
  matches_iff check_6354d1eb0403_25 e cs
example : tests check_6354d1eb0403_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第十六条（节选）　倡导文明祭祀，推广鲜花祭祀、植树祭祀、网上祭祀等方式，减少森林火灾隐患。
政策表述与事项
-/
def check_87b13c36a89b_16 : Rule := ⟨"", [.advocate], .none, "文明祭祀，推广鲜花祭祀、植树祭祀、网上祭祀等方式，减少森林火灾隐患"⟩
theorem rule_87b13c36a89b_16 (e : Evidence) (cs : List Claim) :
    review check_87b13c36a89b_16 e cs = .matchesText ↔ applies check_87b13c36a89b_16 e cs :=
  matches_iff check_87b13c36a89b_16 e cs
example : tests check_87b13c36a89b_16 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
