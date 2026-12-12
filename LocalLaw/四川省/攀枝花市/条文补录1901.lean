import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第八条（节选）　鼓励符合条件的社会组织，依法对污染自然保护区环境、破坏自然保护区生态，损害社会公共利益的行为提起诉讼。
政策表述与资格
-/
def check_b63c04058019_8 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "社会组织，依法对污染自然保护区环境、破坏自然保护区生态，损害社会公共利益的行为提起诉讼"⟩
theorem rule_b63c04058019_8 (e : Evidence) (cs : List Claim) :
    review check_b63c04058019_8 e cs = .matchesText ↔ applies check_b63c04058019_8 e cs :=
  matches_iff check_b63c04058019_8 e cs
example : tests check_b63c04058019_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第四十四条（节选）　鼓励流域内畜禽养殖散养户采取种植养殖相结合的方式，就近就地消纳利用畜禽粪便、污水等养殖废弃物。
政策表述与事项
-/
def check_bfeb50896226_44 : Rule := ⟨"", [.encourage], .none, "流域内畜禽养殖散养户采取种植养殖相结合的方式，就近就地消纳利用畜禽粪便、污水等养殖废弃物"⟩
theorem rule_bfeb50896226_44 (e : Evidence) (cs : List Claim) :
    review check_bfeb50896226_44 e cs = .matchesText ↔ applies check_bfeb50896226_44 e cs :=
  matches_iff check_bfeb50896226_44 e cs
example : tests check_bfeb50896226_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第二十四条（节选）　鼓励、支持、引导单位、组织和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传。
政策表述与事项
-/
def check_541bb13ef9fa_24 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位、组织和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传"⟩
theorem rule_541bb13ef9fa_24 (e : Evidence) (cs : List Claim) :
    review check_541bb13ef9fa_24 e cs = .matchesText ↔ applies check_541bb13ef9fa_24 e cs :=
  matches_iff check_541bb13ef9fa_24 e cs
example : tests check_541bb13ef9fa_24 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十二条（节选）　倡导鲜花祭祀、植树祭祀、网上祭祀等文明祭祀方式，减少森林草原火灾隐患。
政策表述与事项
-/
def check_c23d817f35af_32 : Rule := ⟨"", [.advocate], .none, "鲜花祭祀、植树祭祀、网上祭祀等文明祭祀方式，减少森林草原火灾隐患"⟩
theorem rule_c23d817f35af_32 (e : Evidence) (cs : List Claim) :
    review check_c23d817f35af_32 e cs = .matchesText ↔ applies check_c23d817f35af_32 e cs :=
  matches_iff check_c23d817f35af_32 e cs
example : tests check_c23d817f35af_32 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第九条（节选）　鼓励符合条件的社会组织，依法对污染水源保护区环境、破坏水源保护区生态，损害社会公共利益的行为提起诉讼。
政策表述与资格
-/
def check_db7acd05272a_9 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "社会组织，依法对污染水源保护区环境、破坏水源保护区生态，损害社会公共利益的行为提起诉讼"⟩
theorem rule_db7acd05272a_9 (e : Evidence) (cs : List Claim) :
    review check_db7acd05272a_9 e cs = .matchesText ↔ applies check_db7acd05272a_9 e cs :=
  matches_iff check_db7acd05272a_9 e cs
example : tests check_db7acd05272a_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
