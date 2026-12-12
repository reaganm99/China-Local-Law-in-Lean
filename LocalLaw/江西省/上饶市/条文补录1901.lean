import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第二十二条（节选）　鼓励业主委员会、物业服务人、业主通过制定管理规约或者其他形式，约定本物业管理区域内噪声污染防治要求，由业主共同遵守。
政策表述与事项
-/
def check_8a2ee72a6d2a_22 : Rule := ⟨"", [.encourage], .none, "业主委员会、物业服务人、业主通过制定管理规约或者其他形式，约定本物业管理区域内噪声污染防治要求，由业主共同遵守"⟩
theorem rule_8a2ee72a6d2a_22 (e : Evidence) (cs : List Claim) :
    review check_8a2ee72a6d2a_22 e cs = .matchesText ↔ applies check_8a2ee72a6d2a_22 e cs :=
  matches_iff check_8a2ee72a6d2a_22 e cs
example : tests check_8a2ee72a6d2a_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第八条（节选）　鼓励通过政府和社会资本合作等方式，推进城市市政公用设施、公共交通、便民服务设施等市场化运营。
政策表述与方式
-/
def check_b173d151d448_8 : Rule := ⟨"", [.encourage], .method "通过政府和社会资本合作等方式", "推进城市市政公用设施、公共交通、便民服务设施等市场化运营"⟩
theorem rule_b173d151d448_8 (e : Evidence) (cs : List Claim) :
    review check_b173d151d448_8 e cs = .matchesText ↔ applies check_b173d151d448_8 e cs :=
  matches_iff check_b173d151d448_8 e cs
example : tests check_b173d151d448_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第九条（节选）　鼓励公众参与城市管理志愿服务，促进城市管理志愿服务事业的发展。
政策表述与事项
-/
def check_b173d151d448_9 : Rule := ⟨"", [.encourage], .none, "公众参与城市管理志愿服务，促进城市管理志愿服务事业的发展"⟩
theorem rule_b173d151d448_9 (e : Evidence) (cs : List Claim) :
    review check_b173d151d448_9 e cs = .matchesText ↔ applies check_b173d151d448_9 e cs :=
  matches_iff check_b173d151d448_9 e cs
example : tests check_b173d151d448_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第八条（节选）　鼓励公民、法人和其他组织以捐赠、认领、租赁、投资、提供技术服务等方式，参与婺源传统风貌保护和传承工作。
政策表述与事项
-/
def check_fb85eb19f931_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织以捐赠、认领、租赁、投资、提供技术服务等方式，参与婺源传统风貌保护和传承工作"⟩
theorem rule_fb85eb19f931_8 (e : Evidence) (cs : List Claim) :
    review check_fb85eb19f931_8 e cs = .matchesText ↔ applies check_fb85eb19f931_8 e cs :=
  matches_iff check_fb85eb19f931_8 e cs
example : tests check_fb85eb19f931_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过依法设立弋阳腔表演团体、建设传承和展示场所、捐赠捐助等方式，参与弋阳腔保护传承工作。
政策表述与事项
-/
def check_40f0c8934f18_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过依法设立弋阳腔表演团体、建设传承和展示场所、捐赠捐助等方式，参与弋阳腔保护传承工作"⟩
theorem rule_40f0c8934f18_7 (e : Evidence) (cs : List Claim) :
    review check_40f0c8934f18_7 e cs = .matchesText ↔ applies check_40f0c8934f18_7 e cs :=
  matches_iff check_40f0c8934f18_7 e cs
example : tests check_40f0c8934f18_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第十七条（节选）　鼓励和支持高等学校、博物馆、文化馆、弋阳腔演出团体开展有关弋阳腔历史沿革、表演形式、创新发展等领域的理论研究，推动弋阳腔保护、传承和发展。
政策表述与事项
-/
def check_40f0c8934f18_17 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、博物馆、文化馆、弋阳腔演出团体开展有关弋阳腔历史沿革、表演形式、创新发展等领域的理论研究，推动弋阳腔保护、传承和发展"⟩
theorem rule_40f0c8934f18_17 (e : Evidence) (cs : List Claim) :
    review check_40f0c8934f18_17 e cs = .matchesText ↔ applies check_40f0c8934f18_17 e cs :=
  matches_iff check_40f0c8934f18_17 e cs
example : tests check_40f0c8934f18_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第十九条（节选）　鼓励和支持弋阳腔保护传承机构和演出团体在剧目创作、唱腔音乐、表演形式等方面开展创新实践，创作、编排、演出体现时代特征和人民群众喜爱的精品剧目。
政策表述与事项
-/
def check_40f0c8934f18_19 : Rule := ⟨"", [.encourage, .support], .none, "弋阳腔保护传承机构和演出团体在剧目创作、唱腔音乐、表演形式等方面开展创新实践，创作、编排、演出体现时代特征和人民群众喜爱的精品剧目"⟩
theorem rule_40f0c8934f18_19 (e : Evidence) (cs : List Claim) :
    review check_40f0c8934f18_19 e cs = .matchesText ↔ applies check_40f0c8934f18_19 e cs :=
  matches_iff check_40f0c8934f18_19 e cs
example : tests check_40f0c8934f18_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第十四条（节选）　鼓励、支持矿区生态修复与利用的科技创新和科技成果应用推广，推动矿区生态修复与利用数字化、智能化、绿色化建设，提高矿区生态修复与利用的科学技术水平。
政策表述与事项
-/
def check_b3860ac16f17_14 : Rule := ⟨"", [.encourage, .support], .none, "矿区生态修复与利用的科技创新和科技成果应用推广，推动矿区生态修复与利用数字化、智能化、绿色化建设，提高矿区生态修复与利用的科学技术水平"⟩
theorem rule_b3860ac16f17_14 (e : Evidence) (cs : List Claim) :
    review check_b3860ac16f17_14 e cs = .matchesText ↔ applies check_b3860ac16f17_14 e cs :=
  matches_iff check_b3860ac16f17_14 e cs
example : tests check_b3860ac16f17_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
