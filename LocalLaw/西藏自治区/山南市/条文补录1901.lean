import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第二十七条（节选）　鼓励村（居）民参与各类公益性、福利性、群众性活动，开展自助、互助志愿服务。
政策表述与事项
-/
def check_22bdd2e2cd33_27 : Rule := ⟨"", [.encourage], .none, "村（居）民参与各类公益性、福利性、群众性活动，开展自助、互助志愿服务"⟩
theorem rule_22bdd2e2cd33_27 (e : Evidence) (cs : List Claim) :
    review check_22bdd2e2cd33_27 e cs = .matchesText ↔ applies check_22bdd2e2cd33_27 e cs :=
  matches_iff check_22bdd2e2cd33_27 e cs
example : tests check_22bdd2e2cd33_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第三十一条（节选）　鼓励和支持保险机构开展绿化保险，逐步扩大绿化保险品种和范围。
政策表述与事项
-/
def check_97f37fe3d4c7_31 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开展绿化保险，逐步扩大绿化保险品种和范围"⟩
theorem rule_97f37fe3d4c7_31 (e : Evidence) (cs : List Claim) :
    review check_97f37fe3d4c7_31 e cs = .matchesText ↔ applies check_97f37fe3d4c7_31 e cs :=
  matches_iff check_97f37fe3d4c7_31 e cs
example : tests check_97f37fe3d4c7_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第二十三条（节选）　鼓励和引导公民、法人或者其他组织积极参加河湖管理保护，自愿担任义务巡查员、社会监督员等，为河湖管理提供志愿服务。
政策表述与事项
-/
def check_cff69a0b8181_23 : Rule := ⟨"", [.encourage, .guide], .none, "公民、法人或者其他组织积极参加河湖管理保护，自愿担任义务巡查员、社会监督员等，为河湖管理提供志愿服务"⟩
theorem rule_cff69a0b8181_23 (e : Evidence) (cs : List Claim) :
    review check_cff69a0b8181_23 e cs = .matchesText ↔ applies check_cff69a0b8181_23 e cs :=
  matches_iff check_cff69a0b8181_23 e cs
example : tests check_cff69a0b8181_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十五条（节选）　鼓励金融机构开发符合文化旅游业特点的金融产品，加大金融扶持力度。
政策表述与事项
-/
def check_1e7beb315855_25 : Rule := ⟨"", [.encourage], .none, "金融机构开发符合文化旅游业特点的金融产品，加大金融扶持力度"⟩
theorem rule_1e7beb315855_25 (e : Evidence) (cs : List Claim) :
    review check_1e7beb315855_25 e cs = .matchesText ↔ applies check_1e7beb315855_25 e cs :=
  matches_iff check_1e7beb315855_25 e cs
example : tests check_1e7beb315855_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第三十条（节选）　鼓励教育主管部门、各级各类学校和干部培训机构利用红色文化资源及有关烈士陵园、博物馆、纪念馆，组织开展现场教学、主题教育、社会实践等教育教学活动。
政策表述与事项
-/
def check_5b6f965d9a34_30 : Rule := ⟨"", [.encourage], .none, "教育主管部门、各级各类学校和干部培训机构利用红色文化资源及有关烈士陵园、博物馆、纪念馆，组织开展现场教学、主题教育、社会实践等教育教学活动"⟩
theorem rule_5b6f965d9a34_30 (e : Evidence) (cs : List Claim) :
    review check_5b6f965d9a34_30 e cs = .matchesText ↔ applies check_5b6f965d9a34_30 e cs :=
  matches_iff check_5b6f965d9a34_30 e cs
example : tests check_5b6f965d9a34_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第三十二条（节选）　鼓励和支持以传承弘扬红色文化资源为主题的文艺作品创作，编辑出版与红色文化资源相关的通俗读物，努力推出更多思想精深、艺术精湛、制作精良的精品力作。
政策表述与事项
-/
def check_5b6f965d9a34_32 : Rule := ⟨"", [.encourage, .support], .none, "以传承弘扬红色文化资源为主题的文艺作品创作，编辑出版与红色文化资源相关的通俗读物，努力推出更多思想精深、艺术精湛、制作精良的精品力作"⟩
theorem rule_5b6f965d9a34_32 (e : Evidence) (cs : List Claim) :
    review check_5b6f965d9a34_32 e cs = .matchesText ↔ applies check_5b6f965d9a34_32 e cs :=
  matches_iff check_5b6f965d9a34_32 e cs
example : tests check_5b6f965d9a34_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十六条（节选）　鼓励和引导公民、法人或者其他组织积极参与羊卓雍错保护，为羊卓雍错保护提供志愿服务。
政策表述与事项
-/
def check_0a781e34c219_26 : Rule := ⟨"", [.encourage, .guide], .none, "公民、法人或者其他组织积极参与羊卓雍错保护，为羊卓雍错保护提供志愿服务"⟩
theorem rule_0a781e34c219_26 (e : Evidence) (cs : List Claim) :
    review check_0a781e34c219_26 e cs = .matchesText ↔ applies check_0a781e34c219_26 e cs :=
  matches_iff check_0a781e34c219_26 e cs
example : tests check_0a781e34c219_26 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第七条（节选）　鼓励科研院所、高等学校与企业等合作，为科技成果转化与利用提供技术集成、推广等服务。
政策表述与事项
-/
def check_c45053ce1cc2_7 : Rule := ⟨"", [.encourage], .none, "科研院所、高等学校与企业等合作，为科技成果转化与利用提供技术集成、推广等服务"⟩
theorem rule_c45053ce1cc2_7 (e : Evidence) (cs : List Claim) :
    review check_c45053ce1cc2_7 e cs = .matchesText ↔ applies check_c45053ce1cc2_7 e cs :=
  matches_iff check_c45053ce1cc2_7 e cs
example : tests check_c45053ce1cc2_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十九条（节选）　鼓励依法利用河流、湖泊、草原、森林、湿地、沙滩、冰川等开展生态旅游、乡村旅游，促进生态旅游业发展。
政策表述与事项
-/
def check_c45053ce1cc2_39 : Rule := ⟨"", [.encourage], .none, "依法利用河流、湖泊、草原、森林、湿地、沙滩、冰川等开展生态旅游、乡村旅游，促进生态旅游业发展"⟩
theorem rule_c45053ce1cc2_39 (e : Evidence) (cs : List Claim) :
    review check_c45053ce1cc2_39 e cs = .matchesText ↔ applies check_c45053ce1cc2_39 e cs :=
  matches_iff check_c45053ce1cc2_39 e cs
example : tests check_c45053ce1cc2_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
