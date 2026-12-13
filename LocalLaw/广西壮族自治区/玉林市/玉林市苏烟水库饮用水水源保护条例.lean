import Std

/- 《玉林市苏烟水库饮用水水源保护条例》
玉林市人民代表大会常务委员会 · 索引公布日 2021-04-21，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市苏烟水库饮用水水源保护条例»

/- 原文
第三条　苏烟水库饮用水水源保护遵循保护优先、预防为主、综合治理、公众参与、损害担责、确保安全的原则。
-/

/- 水源保护原则节选。本条同时规定保护优先、预防为主、公众参与 -/
def reservoirPrinciplesRequireParticipationRule (protectionFirst preventionFirst publicParticipation : Bool) : Bool :=
  protectionFirst && preventionFirst && publicParticipation
theorem reservoirPrinciplesRequireParticipation : reservoirPrinciplesRequireParticipationRule true true false = false := by rfl
example : reservoirPrinciplesRequireParticipationRule true true true = true := by decide
example : reservoirPrinciplesRequireParticipationRule true true false = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市苏烟水库饮用水水源保护条例»
