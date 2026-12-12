import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第三十二条（节选）　鼓励利用铜仁古城内的传统民居开设传统商铺、传统工艺作坊、客栈、茶室等经营服务场所，展示原有居民生产生活形态。
政策表述与事项
-/
def check_4e55d11009e5_32 : Rule := ⟨"", [.encourage], .none, "利用铜仁古城内的传统民居开设传统商铺、传统工艺作坊、客栈、茶室等经营服务场所，展示原有居民生产生活形态"⟩
theorem rule_4e55d11009e5_32 (e : Evidence) (cs : List Claim) :
    review check_4e55d11009e5_32 e cs = .matchesText ↔ applies check_4e55d11009e5_32 e cs :=
  matches_iff check_4e55d11009e5_32 e cs
example : tests check_4e55d11009e5_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第二十五条（节选）　鼓励村（居）民依法以房屋、资金、劳务和农村土地经营权等入股的方式参与传统村落保护利用，从事生态旅游、民宿、农家乐、农耕体验、特色手工艺、摄影美术、文化创意等特色经营活动。
政策表述与事项
-/
def check_04718a3f0212_25 : Rule := ⟨"", [.encourage], .none, "村（居）民依法以房屋、资金、劳务和农村土地经营权等入股的方式参与传统村落保护利用，从事生态旅游、民宿、农家乐、农耕体验、特色手工艺、摄影美术、文化创意等特色经营活动"⟩
theorem rule_04718a3f0212_25 (e : Evidence) (cs : List Claim) :
    review check_04718a3f0212_25 e cs = .matchesText ↔ applies check_04718a3f0212_25 e cs :=
  matches_iff check_04718a3f0212_25 e cs
example : tests check_04718a3f0212_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第二十五条（节选）　鼓励和支持机关、企业事业组织向社会开放本单位厕所、停车场（位），以及利用本单位场所、设施设立爱心服务点。
政策表述与事项
-/
def check_3a95945bff37_25 : Rule := ⟨"", [.encourage, .support], .none, "机关、企业事业组织向社会开放本单位厕所、停车场（位），以及利用本单位场所、设施设立爱心服务点"⟩
theorem rule_3a95945bff37_25 (e : Evidence) (cs : List Claim) :
    review check_3a95945bff37_25 e cs = .matchesText ↔ applies check_3a95945bff37_25 e cs :=
  matches_iff check_3a95945bff37_25 e cs
example : tests check_3a95945bff37_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第二十四条（节选）　鼓励高等院校、科研机构等单位和个人开展红色遗址遗迹学术研究，创作有关文学、影视、音乐等文艺作品，开发红色创意产品，促进红色文化传播。
政策表述与事项
-/
def check_810167d00c5b_24 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构等单位和个人开展红色遗址遗迹学术研究，创作有关文学、影视、音乐等文艺作品，开发红色创意产品，促进红色文化传播"⟩
theorem rule_810167d00c5b_24 (e : Evidence) (cs : List Claim) :
    review check_810167d00c5b_24 e cs = .matchesText ↔ applies check_810167d00c5b_24 e cs :=
  matches_iff check_810167d00c5b_24 e cs
example : tests check_810167d00c5b_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第二十三条（节选）　鼓励和支持公民、法人和其他组织依法利用非物质文化遗产资源，培育、发展具有地方特色的旅游、文化创意产业。
政策表述与事项
-/
def check_98f66b22d8a6_23 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法利用非物质文化遗产资源，培育、发展具有地方特色的旅游、文化创意产业"⟩
theorem rule_98f66b22d8a6_23 (e : Evidence) (cs : List Claim) :
    review check_98f66b22d8a6_23 e cs = .matchesText ↔ applies check_98f66b22d8a6_23 e cs :=
  matches_iff check_98f66b22d8a6_23 e cs
example : tests check_98f66b22d8a6_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
