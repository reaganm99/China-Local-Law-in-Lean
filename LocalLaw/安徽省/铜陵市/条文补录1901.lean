import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第十四条（节选）　鼓励城市公共汽车客运经营企业利用运力资源，提供通勤、通学等多样化定制公交服务。
政策表述与事项
-/
def check_aac4e6e41bc1_14 : Rule := ⟨"", [.encourage], .none, "城市公共汽车客运经营企业利用运力资源，提供通勤、通学等多样化定制公交服务"⟩
theorem rule_aac4e6e41bc1_14 (e : Evidence) (cs : List Claim) :
    review check_aac4e6e41bc1_14 e cs = .matchesText ↔ applies check_aac4e6e41bc1_14 e cs :=
  matches_iff check_aac4e6e41bc1_14 e cs
example : tests check_aac4e6e41bc1_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第五条（节选）　鼓励单位和个人以投资、捐资、认建、认养等方式，参与城市绿化建设和养护。
政策表述与事项
-/
def check_118ab32d3244_5 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认建、认养等方式，参与城市绿化建设和养护"⟩
theorem rule_118ab32d3244_5 (e : Evidence) (cs : List Claim) :
    review check_118ab32d3244_5 e cs = .matchesText ↔ applies check_118ab32d3244_5 e cs :=
  matches_iff check_118ab32d3244_5 e cs
example : tests check_118ab32d3244_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二十八条（节选）　鼓励和支持工业遗产保护责任人在妥善保护的前提下，将工业遗产向公众开放。
政策表述与事项
-/
def check_6215f8bd69db_28 : Rule := ⟨"", [.encourage, .support], .none, "工业遗产保护责任人在妥善保护的前提下，将工业遗产向公众开放"⟩
theorem rule_6215f8bd69db_28 (e : Evidence) (cs : List Claim) :
    review check_6215f8bd69db_28 e cs = .matchesText ↔ applies check_6215f8bd69db_28 e cs :=
  matches_iff check_6215f8bd69db_28 e cs
example : tests check_6215f8bd69db_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第十五条（节选）　鼓励公民见义勇为。
政策表述与事项
-/
def check_96e99a09e514_15 : Rule := ⟨"", [.encourage], .none, "公民见义勇为"⟩
theorem rule_96e99a09e514_15 (e : Evidence) (cs : List Claim) :
    review check_96e99a09e514_15 e cs = .matchesText ↔ applies check_96e99a09e514_15 e cs :=
  matches_iff check_96e99a09e514_15 e cs
example : tests check_96e99a09e514_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第十一条（节选）　鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处置设施的建设和运营。
政策表述与事项
-/
def check_31ab88d00845_11 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与生活垃圾分类投放、收集、运输、处置设施的建设和运营"⟩
theorem rule_31ab88d00845_11 (e : Evidence) (cs : List Claim) :
    review check_31ab88d00845_11 e cs = .matchesText ↔ applies check_31ab88d00845_11 e cs :=
  matches_iff check_31ab88d00845_11 e cs
example : tests check_31ab88d00845_11 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第二十二条（节选）　鼓励探索采用智能回收平台等方式，提高生活垃圾分类投放的准确率。
政策表述与事项
-/
def check_31ab88d00845_22 : Rule := ⟨"", [.encourage], .none, "探索采用智能回收平台等方式，提高生活垃圾分类投放的准确率"⟩
theorem rule_31ab88d00845_22 (e : Evidence) (cs : List Claim) :
    review check_31ab88d00845_22 e cs = .matchesText ↔ applies check_31ab88d00845_22 e cs :=
  matches_iff check_31ab88d00845_22 e cs
example : tests check_31ab88d00845_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第十七条（节选）　引导和支持个人和单位合理利用非物质文化遗产资源开发具有地方特色的旅游商品、动漫产品、影视作品、文化创意产品等文化产品，提供观赏、体验等文化服务。
政策表述与事项
-/
def check_474061609a1e_17 : Rule := ⟨"", [.guide, .support], .none, "个人和单位合理利用非物质文化遗产资源开发具有地方特色的旅游商品、动漫产品、影视作品、文化创意产品等文化产品，提供观赏、体验等文化服务"⟩
theorem rule_474061609a1e_17 (e : Evidence) (cs : List Claim) :
    review check_474061609a1e_17 e cs = .matchesText ↔ applies check_474061609a1e_17 e cs :=
  matches_iff check_474061609a1e_17 e cs
example : tests check_474061609a1e_17 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第十八条（节选）　引导和支持有条件的文化生态保护区、非物质文化遗产传习基地、保护单位、代表性传承人开发特色文化旅游、乡村旅游品牌项目。
政策表述与资格
-/
def check_474061609a1e_18 : Rule := ⟨"", [.guide, .support], .qualification "有条件的", "文化生态保护区、非物质文化遗产传习基地、保护单位、代表性传承人开发特色文化旅游、乡村旅游品牌项目"⟩
theorem rule_474061609a1e_18 (e : Evidence) (cs : List Claim) :
    review check_474061609a1e_18 e cs = .matchesText ↔ applies check_474061609a1e_18 e cs :=
  matches_iff check_474061609a1e_18 e cs
example : tests check_474061609a1e_18 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
