import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第十条（节选）　鼓励、支持高等学校、科研单位参与传统村落保护利用的研究和建设，增强传统村落旅游发展的文化特色和吸引力。
政策表述与事项
-/
def check_01c33a4a831a_10 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研单位参与传统村落保护利用的研究和建设，增强传统村落旅游发展的文化特色和吸引力"⟩
theorem rule_01c33a4a831a_10 (e : Evidence) (cs : List Claim) :
    review check_01c33a4a831a_10 e cs = .matchesText ↔ applies check_01c33a4a831a_10 e cs :=
  matches_iff check_01c33a4a831a_10 e cs
example : tests check_01c33a4a831a_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第十三条（节选）　鼓励单位和个人依法通过捐资捐赠、投资、入股、租赁等方式，参与传统村落保护和发展。
政策表述与事项
-/
def check_01c33a4a831a_13 : Rule := ⟨"", [.encourage], .none, "单位和个人依法通过捐资捐赠、投资、入股、租赁等方式，参与传统村落保护和发展"⟩
theorem rule_01c33a4a831a_13 (e : Evidence) (cs : List Claim) :
    review check_01c33a4a831a_13 e cs = .matchesText ↔ applies check_01c33a4a831a_13 e cs :=
  matches_iff check_01c33a4a831a_13 e cs
example : tests check_01c33a4a831a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第十条（节选）　鼓励和支持地方特色食品生产经营者实施品牌战略，进行质量认证、商标注册，创建驰名商标，申报老字号、非物质文化遗产代表性项目及其代表性传承人。
政策表述与事项
-/
def check_94c339873187_10 : Rule := ⟨"", [.encourage, .support], .none, "地方特色食品生产经营者实施品牌战略，进行质量认证、商标注册，创建驰名商标，申报老字号、非物质文化遗产代表性项目及其代表性传承人"⟩
theorem rule_94c339873187_10 (e : Evidence) (cs : List Claim) :
    review check_94c339873187_10 e cs = .matchesText ↔ applies check_94c339873187_10 e cs :=
  matches_iff check_94c339873187_10 e cs
example : tests check_94c339873187_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第十七条（节选）　鼓励和支持公民实施与自身能力适应的见义勇为行为，关爱、褒扬见义勇为人员。
政策表述与事项
-/
def check_e495f8387536_17 : Rule := ⟨"", [.encourage, .support], .none, "公民实施与自身能力适应的见义勇为行为，关爱、褒扬见义勇为人员"⟩
theorem rule_e495f8387536_17 (e : Evidence) (cs : List Claim) :
    review check_e495f8387536_17 e cs = .matchesText ↔ applies check_e495f8387536_17 e cs :=
  matches_iff check_e495f8387536_17 e cs
example : tests check_e495f8387536_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
