import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第六条（节选）　鼓励和支持城市绿化科学技术研究，培育和引进适应本地自然条件、地域特色的多样化植物品种，优化植物配置类型。
政策表述与事项
-/
def check_cf94f0279985_6 : Rule := ⟨"", [.encourage, .support], .none, "城市绿化科学技术研究，培育和引进适应本地自然条件、地域特色的多样化植物品种，优化植物配置类型"⟩
theorem rule_cf94f0279985_6 (e : Evidence) (cs : List Claim) :
    review check_cf94f0279985_6 e cs = .matchesText ↔ applies check_cf94f0279985_6 e cs :=
  matches_iff check_cf94f0279985_6 e cs
example : tests check_cf94f0279985_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第二十四条（节选）　鼓励单位和个人在公安机关交通管理部门和有关部门的指导下，参与维护城市道路交通秩序的志愿服务。
政策表述与事项
-/
def check_cec91aac5cfd_24 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门和有关部门的指导下，参与维护城市道路交通秩序的志愿服务"⟩
theorem rule_cec91aac5cfd_24 (e : Evidence) (cs : List Claim) :
    review check_cec91aac5cfd_24 e cs = .matchesText ↔ applies check_cec91aac5cfd_24 e cs :=
  matches_iff check_cec91aac5cfd_24 e cs
example : tests check_cec91aac5cfd_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十八条（节选）　鼓励媒体提高公益广告投入比例，加强旅游形象、旅游产品、文明旅游等宣传推广。
政策表述与事项
-/
def check_a488190405c7_28 : Rule := ⟨"", [.encourage], .none, "媒体提高公益广告投入比例，加强旅游形象、旅游产品、文明旅游等宣传推广"⟩
theorem rule_a488190405c7_28 (e : Evidence) (cs : List Claim) :
    review check_a488190405c7_28 e cs = .matchesText ↔ applies check_a488190405c7_28 e cs :=
  matches_iff check_a488190405c7_28 e cs
example : tests check_a488190405c7_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
