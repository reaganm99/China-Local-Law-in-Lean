import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第二十条（节选）　鼓励以自然村或者村民小组为单元，对房屋外立面的色调风貌、饮水安全、垃圾处理等实施村庄治理，改善村庄人居环境。
政策表述与事项
-/
def check_ae0edef0af31_20 : Rule := ⟨"", [.encourage], .none, "以自然村或者村民小组为单元，对房屋外立面的色调风貌、饮水安全、垃圾处理等实施村庄治理，改善村庄人居环境"⟩
theorem rule_ae0edef0af31_20 (e : Evidence) (cs : List Claim) :
    review check_ae0edef0af31_20 e cs = .matchesText ↔ applies check_ae0edef0af31_20 e cs :=
  matches_iff check_ae0edef0af31_20 e cs
example : tests check_ae0edef0af31_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第三十二条（节选）　鼓励公民、法人和其他组织建立工业遗产专题博物馆，或者向博物馆、图书馆、档案馆等捐赠能反映本地工业发展进程的工业遗产。
政策表述与事项
-/
def check_3914d4ff0e53_32 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织建立工业遗产专题博物馆，或者向博物馆、图书馆、档案馆等捐赠能反映本地工业发展进程的工业遗产"⟩
theorem rule_3914d4ff0e53_32 (e : Evidence) (cs : List Claim) :
    review check_3914d4ff0e53_32 e cs = .matchesText ↔ applies check_3914d4ff0e53_32 e cs :=
  matches_iff check_3914d4ff0e53_32 e cs
example : tests check_3914d4ff0e53_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第三十三条（节选）　鼓励设立非物质工业遗产研究机构，兴办非物质工业遗产保护基地、博物馆、展览馆，开展研究开发、展示展演、传承等非物质工业遗产保护活动。
政策表述与事项
-/
def check_3914d4ff0e53_33 : Rule := ⟨"", [.encourage], .none, "设立非物质工业遗产研究机构，兴办非物质工业遗产保护基地、博物馆、展览馆，开展研究开发、展示展演、传承等非物质工业遗产保护活动"⟩
theorem rule_3914d4ff0e53_33 (e : Evidence) (cs : List Claim) :
    review check_3914d4ff0e53_33 e cs = .matchesText ↔ applies check_3914d4ff0e53_33 e cs :=
  matches_iff check_3914d4ff0e53_33 e cs
example : tests check_3914d4ff0e53_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第八条（节选）　支持已建产业园区改造电力设施，逐步实现直供电方式供电。
政策表述与事项
-/
def check_c4140f9d5dbf_8 : Rule := ⟨"", [.support], .none, "已建产业园区改造电力设施，逐步实现直供电方式供电"⟩
theorem rule_c4140f9d5dbf_8 (e : Evidence) (cs : List Claim) :
    review check_c4140f9d5dbf_8 e cs = .matchesText ↔ applies check_c4140f9d5dbf_8 e cs :=
  matches_iff check_c4140f9d5dbf_8 e cs
example : tests check_c4140f9d5dbf_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
