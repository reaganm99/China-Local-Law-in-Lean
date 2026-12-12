import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第七条（节选）　鼓励合理应用地膜覆盖减量技术，推动地膜科学使用。
政策表述与事项
-/
def check_011a6b502191_7 : Rule := ⟨"", [.encourage], .none, "合理应用地膜覆盖减量技术，推动地膜科学使用"⟩
theorem rule_011a6b502191_7 (e : Evidence) (cs : List Claim) :
    review check_011a6b502191_7 e cs = .matchesText ↔ applies check_011a6b502191_7 e cs :=
  matches_iff check_011a6b502191_7 e cs
example : tests check_011a6b502191_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十条（节选）　鼓励农村土地承包方与受让方在签订土地经营权流转合同时，对地膜的回收作出约定。
政策表述与事项
-/
def check_011a6b502191_10 : Rule := ⟨"", [.encourage], .none, "农村土地承包方与受让方在签订土地经营权流转合同时，对地膜的回收作出约定"⟩
theorem rule_011a6b502191_10 (e : Evidence) (cs : List Claim) :
    review check_011a6b502191_10 e cs = .matchesText ↔ applies check_011a6b502191_10 e cs :=
  matches_iff check_011a6b502191_10 e cs
example : tests check_011a6b502191_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十一条（节选）　鼓励地膜回收利用企业与苏木乡镇废旧地膜贮运站、嘎查村回收网点建立合作机制，积极开展废旧地膜回收加工再利用。
政策表述与事项
-/
def check_011a6b502191_11 : Rule := ⟨"", [.encourage], .none, "地膜回收利用企业与苏木乡镇废旧地膜贮运站、嘎查村回收网点建立合作机制，积极开展废旧地膜回收加工再利用"⟩
theorem rule_011a6b502191_11 (e : Evidence) (cs : List Claim) :
    review check_011a6b502191_11 e cs = .matchesText ↔ applies check_011a6b502191_11 e cs :=
  matches_iff check_011a6b502191_11 e cs
example : tests check_011a6b502191_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第三十二条（节选）　鼓励单位和个人以投资、捐资、认养、植树纪念等形式，参与园林绿地的建设和保护。
政策表述与事项
-/
def check_3b4c1bf9b062_32 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认养、植树纪念等形式，参与园林绿地的建设和保护"⟩
theorem rule_3b4c1bf9b062_32 (e : Evidence) (cs : List Claim) :
    review check_3b4c1bf9b062_32 e cs = .matchesText ↔ applies check_3b4c1bf9b062_32 e cs :=
  matches_iff check_3b4c1bf9b062_32 e cs
example : tests check_3b4c1bf9b062_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
