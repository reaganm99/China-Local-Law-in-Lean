import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十六条（节选）　鼓励小米生产经营主体对接和开拓市场需求，加强市场营销策划，实施品牌营销战略，发展线上线下销售网络，提高营销水平和溢价能力。
政策表述与事项
-/
def check_d2e50ce4c58f_16 : Rule := ⟨"", [.encourage], .none, "小米生产经营主体对接和开拓市场需求，加强市场营销策划，实施品牌营销战略，发展线上线下销售网络，提高营销水平和溢价能力"⟩
theorem rule_d2e50ce4c58f_16 (e : Evidence) (cs : List Claim) :
    review check_d2e50ce4c58f_16 e cs = .matchesText ↔ applies check_d2e50ce4c58f_16 e cs :=
  matches_iff check_d2e50ce4c58f_16 e cs
example : tests check_d2e50ce4c58f_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第五条（节选）　鼓励嘎查村民委员会、居民委员会将农村牧区人居环境治理纳入村规民约，组织村民和驻村单位等开展人居环境治理。
政策表述与事项
-/
def check_8447f03c27c9_5 : Rule := ⟨"", [.encourage], .none, "嘎查村民委员会、居民委员会将农村牧区人居环境治理纳入村规民约，组织村民和驻村单位等开展人居环境治理"⟩
theorem rule_8447f03c27c9_5 (e : Evidence) (cs : List Claim) :
    review check_8447f03c27c9_5 e cs = .matchesText ↔ applies check_8447f03c27c9_5 e cs :=
  matches_iff check_8447f03c27c9_5 e cs
example : tests check_8447f03c27c9_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第七条（节选）　鼓励利用清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料。
政策表述与事项
-/
def check_8cfeb20a30c7_7 : Rule := ⟨"", [.encourage], .none, "利用清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料"⟩
theorem rule_8cfeb20a30c7_7 (e : Evidence) (cs : List Claim) :
    review check_8cfeb20a30c7_7 e cs = .matchesText ↔ applies check_8cfeb20a30c7_7 e cs :=
  matches_iff check_8cfeb20a30c7_7 e cs
example : tests check_8cfeb20a30c7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十九条（节选）　鼓励单位和个人创作、传播有益于文明行为促进的文学、艺术和自然科学、社会科学、工程技术等作品，普及文明行为规范，褒扬文明行为，批评、谴责不文明行为。
政策表述与事项
-/
def check_ca1911cce052_29 : Rule := ⟨"", [.encourage], .none, "单位和个人创作、传播有益于文明行为促进的文学、艺术和自然科学、社会科学、工程技术等作品，普及文明行为规范，褒扬文明行为，批评、谴责不文明行为"⟩
theorem rule_ca1911cce052_29 (e : Evidence) (cs : List Claim) :
    review check_ca1911cce052_29 e cs = .matchesText ↔ applies check_ca1911cce052_29 e cs :=
  matches_iff check_ca1911cce052_29 e cs
example : tests check_ca1911cce052_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第八条（节选）　鼓励公民、法人和其他组织开展长城保护公益活动，参与长城保护工作。
政策表述与事项
-/
def check_f87695877851_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织开展长城保护公益活动，参与长城保护工作"⟩
theorem rule_f87695877851_8 (e : Evidence) (cs : List Claim) :
    review check_f87695877851_8 e cs = .matchesText ↔ applies check_f87695877851_8 e cs :=
  matches_iff check_f87695877851_8 e cs
example : tests check_f87695877851_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十八条（节选）　鼓励以长城为主题的文化产品开发和文艺作品创作，解读长城历史，阐释长城价值，推动长城文化创造性转化、创新性发展。
政策表述与事项
-/
def check_f87695877851_28 : Rule := ⟨"", [.encourage], .none, "以长城为主题的文化产品开发和文艺作品创作，解读长城历史，阐释长城价值，推动长城文化创造性转化、创新性发展"⟩
theorem rule_f87695877851_28 (e : Evidence) (cs : List Claim) :
    review check_f87695877851_28 e cs = .matchesText ↔ applies check_f87695877851_28 e cs :=
  matches_iff check_f87695877851_28 e cs
example : tests check_f87695877851_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十九条（节选）　鼓励支持社会组织和个人设立长城博物馆、文化馆、图书馆和展览馆，宣传展示长城文化。
政策表述与事项
-/
def check_f87695877851_29 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人设立长城博物馆、文化馆、图书馆和展览馆，宣传展示长城文化"⟩
theorem rule_f87695877851_29 (e : Evidence) (cs : List Claim) :
    review check_f87695877851_29 e cs = .matchesText ↔ applies check_f87695877851_29 e cs :=
  matches_iff check_f87695877851_29 e cs
example : tests check_f87695877851_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
