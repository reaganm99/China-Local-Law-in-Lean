import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第十条（节选）　鼓励建设单位、产权人委托供水单位统一规范建设二次供水设施，促进节能降耗。
政策表述与事项
-/
def check_294fc514050a_10 : Rule := ⟨"", [.encourage], .none, "建设单位、产权人委托供水单位统一规范建设二次供水设施，促进节能降耗"⟩
theorem rule_294fc514050a_10 (e : Evidence) (cs : List Claim) :
    review check_294fc514050a_10 e cs = .matchesText ↔ applies check_294fc514050a_10 e cs :=
  matches_iff check_294fc514050a_10 e cs
example : tests check_294fc514050a_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十七条（节选）　鼓励相关部门、行业协会和科研机构等开展重点单位生产活动与气象要素关系研究，提高重点单位气象灾害防御能力。
政策表述与事项
-/
def check_bfac67d6177d_17 : Rule := ⟨"", [.encourage], .none, "相关部门、行业协会和科研机构等开展重点单位生产活动与气象要素关系研究，提高重点单位气象灾害防御能力"⟩
theorem rule_bfac67d6177d_17 (e : Evidence) (cs : List Claim) :
    review check_bfac67d6177d_17 e cs = .matchesText ↔ applies check_bfac67d6177d_17 e cs :=
  matches_iff check_bfac67d6177d_17 e cs
example : tests check_bfac67d6177d_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第二十七条（节选）　鼓励运用人工智能、虚拟现实等现代科技手段对统万城遗址及其文物进行数字化展示和传播，增强互动性和体验性。
政策表述与事项
-/
def check_e57a31b82af3_27 : Rule := ⟨"", [.encourage], .none, "运用人工智能、虚拟现实等现代科技手段对统万城遗址及其文物进行数字化展示和传播，增强互动性和体验性"⟩
theorem rule_e57a31b82af3_27 (e : Evidence) (cs : List Claim) :
    review check_e57a31b82af3_27 e cs = .matchesText ↔ applies check_e57a31b82af3_27 e cs :=
  matches_iff check_e57a31b82af3_27 e cs
example : tests check_e57a31b82af3_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过创作研究、人才培养、捐赠捐助、志愿服务、提供设施等方式，参与陕北民歌保护传承发展工作。
政策表述与事项
-/
def check_ec45eede29ec_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过创作研究、人才培养、捐赠捐助、志愿服务、提供设施等方式，参与陕北民歌保护传承发展工作"⟩
theorem rule_ec45eede29ec_7 (e : Evidence) (cs : List Claim) :
    review check_ec45eede29ec_7 e cs = .matchesText ↔ applies check_ec45eede29ec_7 e cs :=
  matches_iff check_ec45eede29ec_7 e cs
example : tests check_ec45eede29ec_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十二条（节选）　鼓励陕北民歌表演团体、代表性传承人等与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态。
政策表述与事项
-/
def check_ec45eede29ec_22 : Rule := ⟨"", [.encourage], .none, "陕北民歌表演团体、代表性传承人等与互联网平台加强合作，建设在线剧院、数字剧场，培育发展线上演播展演等传播形式，加快发展新型文化业态"⟩
theorem rule_ec45eede29ec_22 (e : Evidence) (cs : List Claim) :
    review check_ec45eede29ec_22 e cs = .matchesText ↔ applies check_ec45eede29ec_22 e cs :=
  matches_iff check_ec45eede29ec_22 e cs
example : tests check_ec45eede29ec_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十四条（节选）　鼓励和支持高等学校、职业学校、陕北民歌表演团体、创作研究机构、从业人员等，在陕北民歌的曲目创作、唱腔音乐、表演形式、舞台美术等方面开展创新实践，创作、编排、演出体现时代特征和人民群众喜爱的精品曲目。
政策表述与事项
-/
def check_ec45eede29ec_24 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、职业学校、陕北民歌表演团体、创作研究机构、从业人员等，在陕北民歌的曲目创作、唱腔音乐、表演形式、舞台美术等方面开展创新实践，创作、编排、演出体现时代特征和人民群众喜爱的精品曲目"⟩
theorem rule_ec45eede29ec_24 (e : Evidence) (cs : List Claim) :
    review check_ec45eede29ec_24 e cs = .matchesText ↔ applies check_ec45eede29ec_24 e cs :=
  matches_iff check_ec45eede29ec_24 e cs
example : tests check_ec45eede29ec_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
