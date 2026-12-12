import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十一条（节选）　鼓励科学技术研究开发机构、高等学校、企业围绕重点产业，开展关键核心技术攻关。
政策表述与事项
-/
def check_4d6c492a59f3_11 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校、企业围绕重点产业，开展关键核心技术攻关"⟩
theorem rule_4d6c492a59f3_11 (e : Evidence) (cs : List Claim) :
    review check_4d6c492a59f3_11 e cs = .matchesText ↔ applies check_4d6c492a59f3_11 e cs :=
  matches_iff check_4d6c492a59f3_11 e cs
example : tests check_4d6c492a59f3_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十二条（节选）　鼓励和引导科学技术研究开发机构、高等学校按照先使用后付费方式将科技成果许可给中小微企业使用。
政策表述与事项
-/
def check_4d6c492a59f3_12 : Rule := ⟨"", [.encourage, .guide], .none, "科学技术研究开发机构、高等学校按照先使用后付费方式将科技成果许可给中小微企业使用"⟩
theorem rule_4d6c492a59f3_12 (e : Evidence) (cs : List Claim) :
    review check_4d6c492a59f3_12 e cs = .matchesText ↔ applies check_4d6c492a59f3_12 e cs :=
  matches_iff check_4d6c492a59f3_12 e cs
example : tests check_4d6c492a59f3_12 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第二十条（节选）　支持科学技术研究开发机构、高等学校与企业共建人才共享机制，创新校企人才互聘共享模式。
政策表述与事项
-/
def check_4d6c492a59f3_20 : Rule := ⟨"", [.support], .none, "科学技术研究开发机构、高等学校与企业共建人才共享机制，创新校企人才互聘共享模式"⟩
theorem rule_4d6c492a59f3_20 (e : Evidence) (cs : List Claim) :
    review check_4d6c492a59f3_20 e cs = .matchesText ↔ applies check_4d6c492a59f3_20 e cs :=
  matches_iff check_4d6c492a59f3_20 e cs
example : tests check_4d6c492a59f3_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
