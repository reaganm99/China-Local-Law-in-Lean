import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二十三条（节选）　鼓励企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物综合利用。
政策表述与事项
-/
def check_83843349cb10_23 : Rule := ⟨"", [.encourage], .none, "企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物综合利用"⟩
theorem rule_83843349cb10_23 (e : Evidence) (cs : List Claim) :
    review check_83843349cb10_23 e cs = .matchesText ↔ applies check_83843349cb10_23 e cs :=
  matches_iff check_83843349cb10_23 e cs
example : tests check_83843349cb10_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第八条（节选）　鼓励报刊、广播、影视、网络等新闻媒体开展公益性的消防安全知识宣传，对居民住宅区火灾隐患整治情况进行舆论监督。
政策表述与事项
-/
def check_589576e42ca4_8 : Rule := ⟨"", [.encourage], .none, "报刊、广播、影视、网络等新闻媒体开展公益性的消防安全知识宣传，对居民住宅区火灾隐患整治情况进行舆论监督"⟩
theorem rule_589576e42ca4_8 (e : Evidence) (cs : List Claim) :
    review check_589576e42ca4_8 e cs = .matchesText ↔ applies check_589576e42ca4_8 e cs :=
  matches_iff check_589576e42ca4_8 e cs
example : tests check_589576e42ca4_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第七条（节选）　鼓励和引导国家机关人员、企业事业单位人员、人大代表、政协委员、法律工作者、社会工作者、志愿者、新就业群体等参与网格化服务管理。
政策表述与事项
-/
def check_b000c7a555cc_7 : Rule := ⟨"", [.encourage, .guide], .none, "国家机关人员、企业事业单位人员、人大代表、政协委员、法律工作者、社会工作者、志愿者、新就业群体等参与网格化服务管理"⟩
theorem rule_b000c7a555cc_7 (e : Evidence) (cs : List Claim) :
    review check_b000c7a555cc_7 e cs = .matchesText ↔ applies check_b000c7a555cc_7 e cs :=
  matches_iff check_b000c7a555cc_7 e cs
example : tests check_b000c7a555cc_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第六条（节选）　鼓励利用清洁能源、工业余热和可再生能源，研究开发和推广应用节能、高效、环保、安全的供热新技术、新工艺、新材料、新设备。
政策表述与事项
-/
def check_31d9dd2d0ee7_6 : Rule := ⟨"", [.encourage], .none, "利用清洁能源、工业余热和可再生能源，研究开发和推广应用节能、高效、环保、安全的供热新技术、新工艺、新材料、新设备"⟩
theorem rule_31d9dd2d0ee7_6 (e : Evidence) (cs : List Claim) :
    review check_31d9dd2d0ee7_6 e cs = .matchesText ↔ applies check_31d9dd2d0ee7_6 e cs :=
  matches_iff check_31d9dd2d0ee7_6 e cs
example : tests check_31d9dd2d0ee7_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
