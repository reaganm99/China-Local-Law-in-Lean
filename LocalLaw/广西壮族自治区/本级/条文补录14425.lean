import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十三条（节选）　支持片区建设国际化社区。
政策表述与事项
-/
def check_c0adb6b0108b_53 : Rule := ⟨"", [.support], .none, "片区建设国际化社区"⟩
theorem rule_c0adb6b0108b_53 (e : Evidence) (cs : List Claim) :
    review check_c0adb6b0108b_53 e cs = .matchesText ↔ applies check_c0adb6b0108b_53 e cs :=
  matches_iff check_c0adb6b0108b_53 e cs
example : tests check_c0adb6b0108b_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十七条（节选）　鼓励取得非中医类别医师资格的医师学习研究和运用中医理论与诊疗技术。
政策表述与事项
-/
def check_3caa8f7fb4e6_17 : Rule := ⟨"", [.encourage], .none, "取得非中医类别医师资格的医师学习研究和运用中医理论与诊疗技术"⟩
theorem rule_3caa8f7fb4e6_17 (e : Evidence) (cs : List Claim) :
    review check_3caa8f7fb4e6_17 e cs = .matchesText ↔ applies check_3caa8f7fb4e6_17 e cs :=
  matches_iff check_3caa8f7fb4e6_17 e cs
example : tests check_3caa8f7fb4e6_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
