import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第六条（节选）　鼓励支持城市公共汽电车客运应用新技术、新能源、新装备，推广使用具有无障碍设施的车辆，提高公共汽电车客运信息化、智能化、便捷化水平。
政策表述与事项
-/
def check_897f0c3823e0_6 : Rule := ⟨"", [.encourage, .support], .none, "城市公共汽电车客运应用新技术、新能源、新装备，推广使用具有无障碍设施的车辆，提高公共汽电车客运信息化、智能化、便捷化水平"⟩
theorem rule_897f0c3823e0_6 (e : Evidence) (cs : List Claim) :
    review check_897f0c3823e0_6 e cs = .matchesText ↔ applies check_897f0c3823e0_6 e cs :=
  matches_iff check_897f0c3823e0_6 e cs
example : tests check_897f0c3823e0_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第十六条（节选）　鼓励支持运营企业在符合国土空间总体规划和用途管制要求且不影响城市公共交通功能和规模的前提下，按照国家有关规定依法对城市公共汽电车客运设施用地进行综合开发利用。
政策表述与事项
-/
def check_897f0c3823e0_16 : Rule := ⟨"", [.encourage, .support], .none, "运营企业在符合国土空间总体规划和用途管制要求且不影响城市公共交通功能和规模的前提下，按照国家有关规定依法对城市公共汽电车客运设施用地进行综合开发利用"⟩
theorem rule_897f0c3823e0_16 (e : Evidence) (cs : List Claim) :
    review check_897f0c3823e0_16 e cs = .matchesText ↔ applies check_897f0c3823e0_16 e cs :=
  matches_iff check_897f0c3823e0_16 e cs
example : tests check_897f0c3823e0_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第十四条（节选）　鼓励引导公众践行绿色低碳生活方式，履行源头减量义务，使用环保布袋、纸袋、可降解塑料购物袋以及其他替代制品，减少使用不可降解一次性塑料制品。
政策表述与事项
-/
def check_7c1199979800_14 : Rule := ⟨"", [.encourage, .guide], .none, "公众践行绿色低碳生活方式，履行源头减量义务，使用环保布袋、纸袋、可降解塑料购物袋以及其他替代制品，减少使用不可降解一次性塑料制品"⟩
theorem rule_7c1199979800_14 (e : Evidence) (cs : List Claim) :
    review check_7c1199979800_14 e cs = .matchesText ↔ applies check_7c1199979800_14 e cs :=
  matches_iff check_7c1199979800_14 e cs
example : tests check_7c1199979800_14 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第七条（节选）　鼓励、支持河湖保护与管理领域科学技术的研究及应用，提高河湖保护与管理的科学化水平。
政策表述与事项
-/
def check_dca7a61bd553_7 : Rule := ⟨"", [.encourage, .support], .none, "河湖保护与管理领域科学技术的研究及应用，提高河湖保护与管理的科学化水平"⟩
theorem rule_dca7a61bd553_7 (e : Evidence) (cs : List Claim) :
    review check_dca7a61bd553_7 e cs = .matchesText ↔ applies check_dca7a61bd553_7 e cs :=
  matches_iff check_dca7a61bd553_7 e cs
example : tests check_dca7a61bd553_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第八条（节选）　鼓励支持黑臭水体防治相关科学研究和创新，开展智能监管，推行清洁生产，推广应用黑臭水体防治先进技术、工艺、设备等。
政策表述与事项
-/
def check_eef22d6a95b2_8 : Rule := ⟨"", [.encourage, .support], .none, "黑臭水体防治相关科学研究和创新，开展智能监管，推行清洁生产，推广应用黑臭水体防治先进技术、工艺、设备等"⟩
theorem rule_eef22d6a95b2_8 (e : Evidence) (cs : List Claim) :
    review check_eef22d6a95b2_8 e cs = .matchesText ↔ applies check_eef22d6a95b2_8 e cs :=
  matches_iff check_eef22d6a95b2_8 e cs
example : tests check_eef22d6a95b2_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
