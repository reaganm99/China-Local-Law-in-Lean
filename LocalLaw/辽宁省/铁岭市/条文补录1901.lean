import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十九条（节选）　鼓励采用清洁环保的先进发电技术处理城乡生活垃圾，实现垃圾减量化、资源化、无害化。
政策表述与事项
-/
def check_4799a4c8793f_19 : Rule := ⟨"", [.encourage], .none, "采用清洁环保的先进发电技术处理城乡生活垃圾，实现垃圾减量化、资源化、无害化"⟩
theorem rule_4799a4c8793f_19 (e : Evidence) (cs : List Claim) :
    review check_4799a4c8793f_19 e cs = .matchesText ↔ applies check_4799a4c8793f_19 e cs :=
  matches_iff check_4799a4c8793f_19 e cs
example : tests check_4799a4c8793f_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第三十五条（节选）　鼓励高等院校、科研机构、学术团体、行业组织、新能源企业及个人交流合作，开展联合开发和科技创新，推进产学研深度融合，加快科技成果转化。
政策表述与事项
-/
def check_4799a4c8793f_35 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、学术团体、行业组织、新能源企业及个人交流合作，开展联合开发和科技创新，推进产学研深度融合，加快科技成果转化"⟩
theorem rule_4799a4c8793f_35 (e : Evidence) (cs : List Claim) :
    review check_4799a4c8793f_35 e cs = .matchesText ↔ applies check_4799a4c8793f_35 e cs :=
  matches_iff check_4799a4c8793f_35 e cs
example : tests check_4799a4c8793f_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第十条（节选）　鼓励和支持畜禽养殖专业户、养殖散户自行配套土地，对畜禽粪便、污水等进行无害化处理后就地就近消纳利用；
政策表述与事项
-/
def check_94e0c61a0ba0_10 : Rule := ⟨"", [.encourage, .support], .none, "畜禽养殖专业户、养殖散户自行配套土地，对畜禽粪便、污水等进行无害化处理后就地就近消纳利用"⟩
theorem rule_94e0c61a0ba0_10 (e : Evidence) (cs : List Claim) :
    review check_94e0c61a0ba0_10 e cs = .matchesText ↔ applies check_94e0c61a0ba0_10 e cs :=
  matches_iff check_94e0c61a0ba0_10 e cs
example : tests check_94e0c61a0ba0_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
