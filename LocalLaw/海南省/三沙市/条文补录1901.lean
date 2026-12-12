import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第三条（节选）　鼓励加强与有关方面的海洋环境保护交流与合作，提高海洋环境治理水平。
政策表述与事项
-/
def check_461eca087b79_3 : Rule := ⟨"", [.encourage], .none, "加强与有关方面的海洋环境保护交流与合作，提高海洋环境治理水平"⟩
theorem rule_461eca087b79_3 (e : Evidence) (cs : List Claim) :
    review check_461eca087b79_3 e cs = .matchesText ↔ applies check_461eca087b79_3 e cs :=
  matches_iff check_461eca087b79_3 e cs
example : tests check_461eca087b79_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第三十条（节选）　鼓励采取多种措施，保护渔业资源，发展生态渔业，促进渔业资源可持续利用。
政策表述与事项
-/
def check_461eca087b79_30 : Rule := ⟨"", [.encourage], .none, "采取多种措施，保护渔业资源，发展生态渔业，促进渔业资源可持续利用"⟩
theorem rule_461eca087b79_30 (e : Evidence) (cs : List Claim) :
    review check_461eca087b79_30 e cs = .matchesText ↔ applies check_461eca087b79_30 e cs :=
  matches_iff check_461eca087b79_30 e cs
example : tests check_461eca087b79_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第三十一条（节选）　鼓励按照可持续、绿色发展原则，在保护海洋环境的前提下，因地制宜采取增殖放流等多种方式开展生态养殖试验。
政策表述与事项
-/
def check_461eca087b79_31 : Rule := ⟨"", [.encourage], .none, "按照可持续、绿色发展原则，在保护海洋环境的前提下，因地制宜采取增殖放流等多种方式开展生态养殖试验"⟩
theorem rule_461eca087b79_31 (e : Evidence) (cs : List Claim) :
    review check_461eca087b79_31 e cs = .matchesText ↔ applies check_461eca087b79_31 e cs :=
  matches_iff check_461eca087b79_31 e cs
example : tests check_461eca087b79_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第十二条（节选）　市人民政府鼓励和支持有条件的单位和个人开展多种形式的海水淡化、污水处理和雨水集蓄工程建设，科学开发利用岛礁现有水资源，并保护其合法权益。
政策表述与资格
-/
def check_625b6affa2c4_12 : Rule := ⟨"市人民政府", [.encourage, .support], .qualification "有条件的", "单位和个人开展多种形式的海水淡化、污水处理和雨水集蓄工程建设，科学开发利用岛礁现有水资源，并保护其合法权益"⟩
theorem rule_625b6affa2c4_12 (e : Evidence) (cs : List Claim) :
    review check_625b6affa2c4_12 e cs = .matchesText ↔ applies check_625b6affa2c4_12 e cs :=
  matches_iff check_625b6affa2c4_12 e cs
example : tests check_625b6affa2c4_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第七条（节选）　鼓励单位和个人在生产、生活中减少生活垃圾的产生，并将产生的便携性生活垃圾携带离岛，按规定处置。
政策表述与事项
-/
def check_1ce80707bce2_7 : Rule := ⟨"", [.encourage], .none, "单位和个人在生产、生活中减少生活垃圾的产生，并将产生的便携性生活垃圾携带离岛，按规定处置"⟩
theorem rule_1ce80707bce2_7 (e : Evidence) (cs : List Claim) :
    review check_1ce80707bce2_7 e cs = .matchesText ↔ applies check_1ce80707bce2_7 e cs :=
  matches_iff check_1ce80707bce2_7 e cs
example : tests check_1ce80707bce2_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
