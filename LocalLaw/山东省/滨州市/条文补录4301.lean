import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十二条（节选）　吕剧代表性传承人享有下列权利：（一）开展吕剧技艺展示、传授以及创作、研究等活动；（二）自主选择、培养吕剧传承人；（三）依法使用相关的实物、场所和资料等；（四）依法获取代表性传承人补助经费；（五）对吕剧文化保护传承工作提出意见或者建议。
逐项权利核对
-/
def check_a942eebba908_12 : Rule := ⟨.right, "吕剧代表性传承人享有下列权利：", ["开展吕剧技艺展示、传授以及创作、研究等活动", "自主选择、培养吕剧传承人", "依法使用相关的实物、场所和资料等", "依法获取代表性传承人补助经费", "对吕剧文化保护传承工作提出意见或者建议"]⟩
theorem rule_a942eebba908_12 (e : Evidence) (k : Nat) (s : String) (h : check_a942eebba908_12.items[k]? = some s) :
    (review check_a942eebba908_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a942eebba908_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a942eebba908_12 e k s h, applicable check_a942eebba908_12 e k s h⟩
example : probes check_a942eebba908_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
