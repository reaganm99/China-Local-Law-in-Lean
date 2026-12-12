import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第九条（节选）　公民应当自觉遵守下列公共秩序文明行为规范：（一）语言文明，不在公共场所大声喧哗，不争吵谩骂，不说脏话粗话；（二）举止文明，衣着得体，不故意袒露身体；（三）等候服务时依次排队，搭乘电梯时先出后进，使用楼梯、自动扶梯时靠其右侧上下；（四）开展广场舞、露天演唱等健身娱乐活动时，应当合理使用场地、设施和音响器材，噪声值不超过社会生活环境噪声排放标准；（五）文明上网，不编造、散布虚假信息，不传播低级媚俗信息；（六）法律、法规中规定的其他公共秩序文明行为规范。
逐项履行核对
-/
def check_94b247d91894_9 : Rule := ⟨.duty, "公民应当自觉遵守下列公共秩序文明行为规范：", ["语言文明，不在公共场所大声喧哗，不争吵谩骂，不说脏话粗话", "举止文明，衣着得体，不故意袒露身体", "等候服务时依次排队，搭乘电梯时先出后进，使用楼梯、自动扶梯时靠其右侧上下", "开展广场舞、露天演唱等健身娱乐活动时，应当合理使用场地、设施和音响器材，噪声值不超过社会生活环境噪声排放标准", "文明上网，不编造、散布虚假信息，不传播低级媚俗信息", "法律、法规中规定的其他公共秩序文明行为规范"]⟩
theorem rule_94b247d91894_9 (e : Evidence) (k : Nat) (s : String) (h : check_94b247d91894_9.items[k]? = some s) :
    (review check_94b247d91894_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_94b247d91894_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_94b247d91894_9 e k s h, applicable check_94b247d91894_9 e k s h⟩
example : probes check_94b247d91894_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
