import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第十条（节选）　鼓励民宿经营者投保安全生产责任险、公众责任险、自然灾害险等商业保险，防范经营风险。
政策表述与事项
-/
def check_1a0c1522651b_10 : Rule := ⟨"", [.encourage], .none, "民宿经营者投保安全生产责任险、公众责任险、自然灾害险等商业保险，防范经营风险"⟩
theorem rule_1a0c1522651b_10 (e : Evidence) (cs : List Claim) :
    review check_1a0c1522651b_10 e cs = .matchesText ↔ applies check_1a0c1522651b_10 e cs :=
  matches_iff check_1a0c1522651b_10 e cs
example : tests check_1a0c1522651b_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第十五条（节选）　鼓励支持民宿经营者与本地手工艺传承人、非物质文化遗产项目保护单位合作，通过驻点教学、联合研发等方式，提升服务品质与文化内涵。
政策表述与事项
-/
def check_1a0c1522651b_15 : Rule := ⟨"", [.encourage, .support], .none, "民宿经营者与本地手工艺传承人、非物质文化遗产项目保护单位合作，通过驻点教学、联合研发等方式，提升服务品质与文化内涵"⟩
theorem rule_1a0c1522651b_15 (e : Evidence) (cs : List Claim) :
    review check_1a0c1522651b_15 e cs = .matchesText ↔ applies check_1a0c1522651b_15 e cs :=
  matches_iff check_1a0c1522651b_15 e cs
example : tests check_1a0c1522651b_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第二十八条（节选）　鼓励采取政府购买服务的方式，向社会组织购买专业管护服务。
政策表述与事项
-/
def check_f5e18b26812c_28 : Rule := ⟨"", [.encourage], .none, "采取政府购买服务的方式，向社会组织购买专业管护服务"⟩
theorem rule_f5e18b26812c_28 (e : Evidence) (cs : List Claim) :
    review check_f5e18b26812c_28 e cs = .matchesText ↔ applies check_f5e18b26812c_28 e cs :=
  matches_iff check_f5e18b26812c_28 e cs
example : tests check_f5e18b26812c_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第三十一条（节选）　鼓励和支持社会力量参与红色文化旅游开发，研究开发红色文化创意产品，提升红色文化旅游内涵和影响力。
政策表述与事项
-/
def check_baf2b0814e43_31 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与红色文化旅游开发，研究开发红色文化创意产品，提升红色文化旅游内涵和影响力"⟩
theorem rule_baf2b0814e43_31 (e : Evidence) (cs : List Claim) :
    review check_baf2b0814e43_31 e cs = .matchesText ↔ applies check_baf2b0814e43_31 e cs :=
  matches_iff check_baf2b0814e43_31 e cs
example : tests check_baf2b0814e43_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第三十三条（节选）　鼓励和支持以传承弘扬红色文化为主题的文艺作品创作，编辑出版与红色文化相关的通俗读物，努力推出思想精深、艺术精湛、制作精良的精品力作。
政策表述与事项
-/
def check_baf2b0814e43_33 : Rule := ⟨"", [.encourage, .support], .none, "以传承弘扬红色文化为主题的文艺作品创作，编辑出版与红色文化相关的通俗读物，努力推出思想精深、艺术精湛、制作精良的精品力作"⟩
theorem rule_baf2b0814e43_33 (e : Evidence) (cs : List Claim) :
    review check_baf2b0814e43_33 e cs = .matchesText ↔ applies check_baf2b0814e43_33 e cs :=
  matches_iff check_baf2b0814e43_33 e cs
example : tests check_baf2b0814e43_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第七条（节选）　鼓励科研院所、高等学校与企业等合作，为生态保护科技成果转化与利用提供技术集成、推广等服务。
政策表述与事项
-/
def check_bca12989c8dc_7 : Rule := ⟨"", [.encourage], .none, "科研院所、高等学校与企业等合作，为生态保护科技成果转化与利用提供技术集成、推广等服务"⟩
theorem rule_bca12989c8dc_7 (e : Evidence) (cs : List Claim) :
    review check_bca12989c8dc_7 e cs = .matchesText ↔ applies check_bca12989c8dc_7 e cs :=
  matches_iff check_bca12989c8dc_7 e cs
example : tests check_bca12989c8dc_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十二条（节选）　鼓励依法利用河流、湖泊、草原、森林、湿地等开展生态旅游、乡村旅游，促进生态旅游业发展。
政策表述与事项
-/
def check_bca12989c8dc_42 : Rule := ⟨"", [.encourage], .none, "依法利用河流、湖泊、草原、森林、湿地等开展生态旅游、乡村旅游，促进生态旅游业发展"⟩
theorem rule_bca12989c8dc_42 (e : Evidence) (cs : List Claim) :
    review check_bca12989c8dc_42 e cs = .matchesText ↔ applies check_bca12989c8dc_42 e cs :=
  matches_iff check_bca12989c8dc_42 e cs
example : tests check_bca12989c8dc_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十四条（节选）　倡导公民绿色消费，践行文明、低碳、节俭的生活方式，自觉履行生态保护义务。
政策表述与事项
-/
def check_bca12989c8dc_44 : Rule := ⟨"", [.advocate], .none, "公民绿色消费，践行文明、低碳、节俭的生活方式，自觉履行生态保护义务"⟩
theorem rule_bca12989c8dc_44 (e : Evidence) (cs : List Claim) :
    review check_bca12989c8dc_44 e cs = .matchesText ↔ applies check_bca12989c8dc_44 e cs :=
  matches_iff check_bca12989c8dc_44 e cs
example : tests check_bca12989c8dc_44 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
