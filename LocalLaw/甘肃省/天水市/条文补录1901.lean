import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十六条（节选）　鼓励知识产权公共服务机构和法律服务机构，依法为伏羲祭典非物质文化遗产项目保护单位、代表性传承人、行业协会或者其他组织提供专业指导、咨询、代理和信息服务。
政策表述与事项
-/
def check_ca3df2e419b8_26 : Rule := ⟨"", [.encourage], .none, "知识产权公共服务机构和法律服务机构，依法为伏羲祭典非物质文化遗产项目保护单位、代表性传承人、行业协会或者其他组织提供专业指导、咨询、代理和信息服务"⟩
theorem rule_ca3df2e419b8_26 (e : Evidence) (cs : List Claim) :
    review check_ca3df2e419b8_26 e cs = .matchesText ↔ applies check_ca3df2e419b8_26 e cs :=
  matches_iff check_ca3df2e419b8_26 e cs
example : tests check_ca3df2e419b8_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十八条（节选）　鼓励支持公民、法人和其他组织在有效保护、合理利用伏羲文化资源的基础上，开发伏羲文化产品、服务和旅游项目，创新伏羲文化旅游发展模式。
政策表述与事项
-/
def check_ca3df2e419b8_28 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织在有效保护、合理利用伏羲文化资源的基础上，开发伏羲文化产品、服务和旅游项目，创新伏羲文化旅游发展模式"⟩
theorem rule_ca3df2e419b8_28 (e : Evidence) (cs : List Claim) :
    review check_ca3df2e419b8_28 e cs = .matchesText ↔ applies check_ca3df2e419b8_28 e cs :=
  matches_iff check_ca3df2e419b8_28 e cs
example : tests check_ca3df2e419b8_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十六条（节选）　鼓励社会组织和个人开展与大地湾遗址相关的文化交流、文艺创作、创意设计、旅游开发，研发特色文化产品和衍生产品，拓展文化服务内容。
政策表述与事项
-/
def check_a1631e0166f2_26 : Rule := ⟨"", [.encourage], .none, "社会组织和个人开展与大地湾遗址相关的文化交流、文艺创作、创意设计、旅游开发，研发特色文化产品和衍生产品，拓展文化服务内容"⟩
theorem rule_a1631e0166f2_26 (e : Evidence) (cs : List Claim) :
    review check_a1631e0166f2_26 e cs = .matchesText ↔ applies check_a1631e0166f2_26 e cs :=
  matches_iff check_a1631e0166f2_26 e cs
example : tests check_a1631e0166f2_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二十九条（节选）　鼓励和支持高等院校、科研机构和专家学者开展大地湾遗址研究阐释，挖掘遗址内涵与价值，加强国内外遗址保护学术交流合作，推动文化遗产资源的社会共享和活化利用。
政策表述与事项
-/
def check_a1631e0166f2_29 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构和专家学者开展大地湾遗址研究阐释，挖掘遗址内涵与价值，加强国内外遗址保护学术交流合作，推动文化遗产资源的社会共享和活化利用"⟩
theorem rule_a1631e0166f2_29 (e : Evidence) (cs : List Claim) :
    review check_a1631e0166f2_29 e cs = .matchesText ↔ applies check_a1631e0166f2_29 e cs :=
  matches_iff check_a1631e0166f2_29 e cs
example : tests check_a1631e0166f2_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第十三条（节选）　倡导孝老爱亲、家庭和睦、勤俭持家、邻里团结，树立良好家风。
政策表述与事项
-/
def check_0b7f46101442_13 : Rule := ⟨"", [.advocate], .none, "孝老爱亲、家庭和睦、勤俭持家、邻里团结，树立良好家风"⟩
theorem rule_0b7f46101442_13 (e : Evidence) (cs : List Claim) :
    review check_0b7f46101442_13 e cs = .matchesText ↔ applies check_0b7f46101442_13 e cs :=
  matches_iff check_0b7f46101442_13 e cs
example : tests check_0b7f46101442_13 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第六十二条（节选）　鼓励支持反映渭河流域历史文化、风土民情、生态文明、发展成就的文学、戏剧、音乐、舞蹈、曲艺、杂技、美术、摄影等文艺创作，丰富城乡居民精神文化生活，打造渭河流域文化品牌，提升渭河文化影响力。
政策表述与事项
-/
def check_0deb042d1e21_62 : Rule := ⟨"", [.encourage, .support], .none, "反映渭河流域历史文化、风土民情、生态文明、发展成就的文学、戏剧、音乐、舞蹈、曲艺、杂技、美术、摄影等文艺创作，丰富城乡居民精神文化生活，打造渭河流域文化品牌，提升渭河文化影响力"⟩
theorem rule_0deb042d1e21_62 (e : Evidence) (cs : List Claim) :
    review check_0deb042d1e21_62 e cs = .matchesText ↔ applies check_0deb042d1e21_62 e cs :=
  matches_iff check_0deb042d1e21_62 e cs
example : tests check_0deb042d1e21_62 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第五条（节选）　支持标准化生产与适度规模种植，发展种养结合、资源循环利用的生态农业，提升果品品质和产业综合效益。
政策表述与事项
-/
def check_355c0388731a_5 : Rule := ⟨"", [.support], .none, "标准化生产与适度规模种植，发展种养结合、资源循环利用的生态农业，提升果品品质和产业综合效益"⟩
theorem rule_355c0388731a_5 (e : Evidence) (cs : List Claim) :
    review check_355c0388731a_5 e cs = .matchesText ↔ applies check_355c0388731a_5 e cs :=
  matches_iff check_355c0388731a_5 e cs
example : tests check_355c0388731a_5 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
