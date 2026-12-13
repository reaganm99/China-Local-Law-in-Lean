import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，对标国际高标准市场规则体系，以市场主体需求为导向，以政府职能转变为核心，以体制机制创新为支撑，规范监管执法，优化政务服务，完善法治保障，持续打造“连心城、贴心港”的连云港营商环境品牌。
同一义务下的连续要求记录
-/
def check_ee3cb8939a94_3 : Rule :=
  ⟨"优化营商环境", ["坚持市场化、法治化、国际化原则", "对标国际高标准市场规则体系", "以市场主体需求为导向", "以政府职能转变为核心", "以体制机制创新为支撑", "规范监管执法", "优化政务服务", "完善法治保障", "持续打造“连心城、贴心港”的连云港营商环境品牌"]⟩
theorem rule_ee3cb8939a94_3 (e : Evidence) :
    complete check_ee3cb8939a94_3 e = true ↔ e.sameCase = true ∧ e.context check_ee3cb8939a94_3.subject = .yes ∧
      (∃ a ∈ check_ee3cb8939a94_3.actions, documented check_ee3cb8939a94_3 e a = true) ∧
      ∀ a ∈ check_ee3cb8939a94_3.actions, e.applicable a = .no ∨ documented check_ee3cb8939a94_3 e a = true :=
  complete_iff check_ee3cb8939a94_3 e
set_option maxRecDepth 4096 in
example : tests check_ee3cb8939a94_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
