import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第二十六条（节选）　鼓励和支持单位和个人合理利用古码头及其保护范围内其他有保护价值的建（构）筑物设立博物馆、陈列馆、纪念馆、民俗文化演艺馆等公共文化场所，开展与保护相适应的文化创意、文化体验等特色活动。
政策表述与事项
-/
def check_1956de628438_26 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人合理利用古码头及其保护范围内其他有保护价值的建（构）筑物设立博物馆、陈列馆、纪念馆、民俗文化演艺馆等公共文化场所，开展与保护相适应的文化创意、文化体验等特色活动"⟩
theorem rule_1956de628438_26 (e : Evidence) (cs : List Claim) :
    review check_1956de628438_26 e cs = .matchesText ↔ applies check_1956de628438_26 e cs :=
  matches_iff check_1956de628438_26 e cs
example : tests check_1956de628438_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第六条（节选）　鼓励、支持扬尘污染防治的科学研究和技术开发，推广应用扬尘污染防治的新技术、新工艺、新设备和新材料。
政策表述与事项
-/
def check_796a87682c36_6 : Rule := ⟨"", [.encourage, .support], .none, "扬尘污染防治的科学研究和技术开发，推广应用扬尘污染防治的新技术、新工艺、新设备和新材料"⟩
theorem rule_796a87682c36_6 (e : Evidence) (cs : List Claim) :
    review check_796a87682c36_6 e cs = .matchesText ↔ applies check_796a87682c36_6 e cs :=
  matches_iff check_796a87682c36_6 e cs
example : tests check_796a87682c36_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第十二条（节选）　鼓励社会组织和个人依法设立慈善超市、残障群体救助、社区义工等公益志愿服务平台，参加公益志愿服务活动，协助政府相关部门做好文明行为促进工作。
政策表述与事项
-/
def check_5defb0597a9a_12 : Rule := ⟨"", [.encourage], .none, "社会组织和个人依法设立慈善超市、残障群体救助、社区义工等公益志愿服务平台，参加公益志愿服务活动，协助政府相关部门做好文明行为促进工作"⟩
theorem rule_5defb0597a9a_12 (e : Evidence) (cs : List Claim) :
    review check_5defb0597a9a_12 e cs = .matchesText ↔ applies check_5defb0597a9a_12 e cs :=
  matches_iff check_5defb0597a9a_12 e cs
example : tests check_5defb0597a9a_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
