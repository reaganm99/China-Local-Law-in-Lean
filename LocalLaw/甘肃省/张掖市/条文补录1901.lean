import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第二十二条（节选）　支持村民委员会组织动员村民广泛参与村庄环境脏乱差整治，清理私搭乱建、乱堆乱放，整治残垣断壁，保持村庄环境美观、整洁、有序。
政策表述与事项
-/
def check_93011bd100b7_22 : Rule := ⟨"", [.support], .none, "村民委员会组织动员村民广泛参与村庄环境脏乱差整治，清理私搭乱建、乱堆乱放，整治残垣断壁，保持村庄环境美观、整洁、有序"⟩
theorem rule_93011bd100b7_22 (e : Evidence) (cs : List Claim) :
    review check_93011bd100b7_22 e cs = .matchesText ↔ applies check_93011bd100b7_22 e cs :=
  matches_iff check_93011bd100b7_22 e cs
example : tests check_93011bd100b7_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第六条（节选）　鼓励和支持城市绿化科学研究和先进技术推广应用，加强重要乡土树种草种资源和植物新品种的收集保护、开发利用、种苗繁育等关键技术和设施研发，促进科技成果转化与应用。
政策表述与事项
-/
def check_5a6c76bd6ca1_6 : Rule := ⟨"", [.encourage, .support], .none, "城市绿化科学研究和先进技术推广应用，加强重要乡土树种草种资源和植物新品种的收集保护、开发利用、种苗繁育等关键技术和设施研发，促进科技成果转化与应用"⟩
theorem rule_5a6c76bd6ca1_6 (e : Evidence) (cs : List Claim) :
    review check_5a6c76bd6ca1_6 e cs = .matchesText ↔ applies check_5a6c76bd6ca1_6 e cs :=
  matches_iff check_5a6c76bd6ca1_6 e cs
example : tests check_5a6c76bd6ca1_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第二十七条（节选）　鼓励社会资本参与城市公共交通设施建设和运营，实现经营主体的多元化和市场运营的有序竞争。
政策表述与事项
-/
def check_36941edfa4e5_27 : Rule := ⟨"", [.encourage], .none, "社会资本参与城市公共交通设施建设和运营，实现经营主体的多元化和市场运营的有序竞争"⟩
theorem rule_36941edfa4e5_27 (e : Evidence) (cs : List Claim) :
    review check_36941edfa4e5_27 e cs = .matchesText ↔ applies check_36941edfa4e5_27 e cs :=
  matches_iff check_36941edfa4e5_27 e cs
example : tests check_36941edfa4e5_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第十九条（节选）　倡导全民阅读，推进县（区）图书馆、乡镇（街道）综合文化站、农家（社区）书屋建设，打造城市书房、文化驿站、文化礼堂、文化广场等公共文化空间，形成覆盖全面、便利可及的公共文化设施网络。
政策表述与事项
-/
def check_f91168fe104d_19 : Rule := ⟨"", [.advocate], .none, "全民阅读，推进县（区）图书馆、乡镇（街道）综合文化站、农家（社区）书屋建设，打造城市书房、文化驿站、文化礼堂、文化广场等公共文化空间，形成覆盖全面、便利可及的公共文化设施网络"⟩
theorem rule_f91168fe104d_19 (e : Evidence) (cs : List Claim) :
    review check_f91168fe104d_19 e cs = .matchesText ↔ applies check_f91168fe104d_19 e cs :=
  matches_iff check_f91168fe104d_19 e cs
example : tests check_f91168fe104d_19 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第二十一条（节选）　鼓励支持见义勇为，依法保护见义勇为人员。
政策表述与事项
-/
def check_f91168fe104d_21 : Rule := ⟨"", [.encourage, .support], .none, "见义勇为，依法保护见义勇为人员"⟩
theorem rule_f91168fe104d_21 (e : Evidence) (cs : List Claim) :
    review check_f91168fe104d_21 e cs = .matchesText ↔ applies check_f91168fe104d_21 e cs :=
  matches_iff check_f91168fe104d_21 e cs
example : tests check_f91168fe104d_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
