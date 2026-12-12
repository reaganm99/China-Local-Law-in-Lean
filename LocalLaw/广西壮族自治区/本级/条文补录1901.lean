import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第四十六条（节选）　倡导简约适度、绿色低碳、文明健康的生活方式和消费模式，拒绝奢侈浪费。
政策表述与事项
-/
def check_d8d4949f1a9a_46 : Rule := ⟨"", [.advocate], .none, "简约适度、绿色低碳、文明健康的生活方式和消费模式，拒绝奢侈浪费"⟩
theorem rule_d8d4949f1a9a_46 (e : Evidence) (cs : List Claim) :
    review check_d8d4949f1a9a_46 e cs = .matchesText ↔ applies check_d8d4949f1a9a_46 e cs :=
  matches_iff check_d8d4949f1a9a_46 e cs
example : tests check_d8d4949f1a9a_46 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第十八条（节选）　支持发展深远海养殖，建设海上牧场。
政策表述与事项
-/
def check_81ffe1dcd294_18 : Rule := ⟨"", [.support], .none, "发展深远海养殖，建设海上牧场"⟩
theorem rule_81ffe1dcd294_18 (e : Evidence) (cs : List Claim) :
    review check_81ffe1dcd294_18 e cs = .matchesText ↔ applies check_81ffe1dcd294_18 e cs :=
  matches_iff check_81ffe1dcd294_18 e cs
example : tests check_81ffe1dcd294_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第十九条（节选）　鼓励运用先进、实用、高效的新设施、新技术，增强节粮减损能力，有效减少粮食生产、储存、运输、加工等环节损失损耗。
政策表述与事项
-/
def check_81ffe1dcd294_19 : Rule := ⟨"", [.encourage], .none, "运用先进、实用、高效的新设施、新技术，增强节粮减损能力，有效减少粮食生产、储存、运输、加工等环节损失损耗"⟩
theorem rule_81ffe1dcd294_19 (e : Evidence) (cs : List Claim) :
    review check_81ffe1dcd294_19 e cs = .matchesText ↔ applies check_81ffe1dcd294_19 e cs :=
  matches_iff check_81ffe1dcd294_19 e cs
example : tests check_81ffe1dcd294_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第五十条（节选）　县级以上人民政府鼓励、引导饮用水水源周边企业，以及运输危险品的车辆、船舶投保环境污染责任保险。
政策表述与事项
-/
def check_7196138b4e4e_50 : Rule := ⟨"县级以上人民政府", [.encourage, .guide], .none, "饮用水水源周边企业，以及运输危险品的车辆、船舶投保环境污染责任保险"⟩
theorem rule_7196138b4e4e_50 (e : Evidence) (cs : List Claim) :
    review check_7196138b4e4e_50 e cs = .matchesText ↔ applies check_7196138b4e4e_50 e cs :=
  matches_iff check_7196138b4e4e_50 e cs
example : tests check_7196138b4e4e_50 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
