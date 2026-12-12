import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第七条（节选）　鼓励、支持市容和环境卫生科学技术的研究、应用和推广，采用节能环保的新技术、新能源。
政策表述与事项
-/
def check_a6c9aa1e22f1_7 : Rule := ⟨"", [.encourage, .support], .none, "市容和环境卫生科学技术的研究、应用和推广，采用节能环保的新技术、新能源"⟩
theorem rule_a6c9aa1e22f1_7 (e : Evidence) (cs : List Claim) :
    review check_a6c9aa1e22f1_7 e cs = .matchesText ↔ applies check_a6c9aa1e22f1_7 e cs :=
  matches_iff check_a6c9aa1e22f1_7 e cs
example : tests check_a6c9aa1e22f1_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十九条（节选）　鼓励有关部门和单位共享利用区域淮海战役红色资源，开展党史学习教育、爱国主义教育、理想信念教育，进行现场教学、红色寻访、社会实践等活动。
政策表述与事项
-/
def check_797cf8e6ff6f_39 : Rule := ⟨"", [.encourage], .none, "有关部门和单位共享利用区域淮海战役红色资源，开展党史学习教育、爱国主义教育、理想信念教育，进行现场教学、红色寻访、社会实践等活动"⟩
theorem rule_797cf8e6ff6f_39 (e : Evidence) (cs : List Claim) :
    review check_797cf8e6ff6f_39 e cs = .matchesText ↔ applies check_797cf8e6ff6f_39 e cs :=
  matches_iff check_797cf8e6ff6f_39 e cs
example : tests check_797cf8e6ff6f_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第十五条（节选）　鼓励市、县、区人民政府探索建立黄河故道生态林生态产品价值实现机制，提高林业碳汇功能，培育碳汇项目，参与全国温室气体自愿减排市场交易。
政策表述与事项
-/
def check_aba14773c211_15 : Rule := ⟨"", [.encourage], .none, "市、县、区人民政府探索建立黄河故道生态林生态产品价值实现机制，提高林业碳汇功能，培育碳汇项目，参与全国温室气体自愿减排市场交易"⟩
theorem rule_aba14773c211_15 (e : Evidence) (cs : List Claim) :
    review check_aba14773c211_15 e cs = .matchesText ↔ applies check_aba14773c211_15 e cs :=
  matches_iff check_aba14773c211_15 e cs
example : tests check_aba14773c211_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
