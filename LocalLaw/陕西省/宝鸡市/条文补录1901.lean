import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第六条（节选）　鼓励和支持新技术、新能源、新装备在城市公共交通系统中的推广应用，提高城市公共交通信息化、智能化水平，推动城市公共交通绿色低碳转型，提升运营效率和管理水平。
政策表述与事项
-/
def check_9eb9a0c108b6_6 : Rule := ⟨"", [.encourage, .support], .none, "新技术、新能源、新装备在城市公共交通系统中的推广应用，提高城市公共交通信息化、智能化水平，推动城市公共交通绿色低碳转型，提升运营效率和管理水平"⟩
theorem rule_9eb9a0c108b6_6 (e : Evidence) (cs : List Claim) :
    review check_9eb9a0c108b6_6 e cs = .matchesText ↔ applies check_9eb9a0c108b6_6 e cs :=
  matches_iff check_9eb9a0c108b6_6 e cs
example : tests check_9eb9a0c108b6_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第十条（节选）　鼓励实施地上地下空间依法综合开发，根据设施功能分层设定建设用地使用权。
政策表述与事项
-/
def check_9eb9a0c108b6_10 : Rule := ⟨"", [.encourage], .none, "实施地上地下空间依法综合开发，根据设施功能分层设定建设用地使用权"⟩
theorem rule_9eb9a0c108b6_10 (e : Evidence) (cs : List Claim) :
    review check_9eb9a0c108b6_10 e cs = .matchesText ↔ applies check_9eb9a0c108b6_10 e cs :=
  matches_iff check_9eb9a0c108b6_10 e cs
example : tests check_9eb9a0c108b6_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第十九条（节选）　鼓励向大气排放污染物的企业事业单位和其他生产经营者积极参加环境污染责任保险，降低企业环境风险，保障公众环境权益。
政策表述与事项
-/
def check_0af3265117b0_19 : Rule := ⟨"", [.encourage], .none, "向大气排放污染物的企业事业单位和其他生产经营者积极参加环境污染责任保险，降低企业环境风险，保障公众环境权益"⟩
theorem rule_0af3265117b0_19 (e : Evidence) (cs : List Claim) :
    review check_0af3265117b0_19 e cs = .matchesText ↔ applies check_0af3265117b0_19 e cs :=
  matches_iff check_0af3265117b0_19 e cs
example : tests check_0af3265117b0_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三十一条（节选）　引导、鼓励、支持提前报废高油耗、高排放的机动车和非道路移动机械。
政策表述与事项
-/
def check_0af3265117b0_31 : Rule := ⟨"", [.guide, .encourage, .support], .none, "提前报废高油耗、高排放的机动车和非道路移动机械"⟩
theorem rule_0af3265117b0_31 (e : Evidence) (cs : List Claim) :
    review check_0af3265117b0_31 e cs = .matchesText ↔ applies check_0af3265117b0_31 e cs :=
  matches_iff check_0af3265117b0_31 e cs
example : tests check_0af3265117b0_31 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
