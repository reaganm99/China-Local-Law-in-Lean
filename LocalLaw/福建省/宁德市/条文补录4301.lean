import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第九条（节选）　禁止单位和个人实施下列行为：（一）拼装电动自行车;（二）加装、改装电动自行车的动力装置，拆除、改动限速装置，或者换装不符合强制性国家标准的电动机和蓄电池；（三）在电动自行车上加装车篷、伞具、高分贝音响等改变外形结构影响通行安全的装置；（四）其他更改电动自行车定型技术参数、影响电动自行车通行安全的加装、改装行为。
逐项禁令核对
-/
def check_1663955cf742_9 : Rule := ⟨.prohibition, "禁止单位和个人实施下列行为：", ["拼装电动自行车", "加装、改装电动自行车的动力装置，拆除、改动限速装置，或者换装不符合强制性国家标准的电动机和蓄电池", "在电动自行车上加装车篷、伞具、高分贝音响等改变外形结构影响通行安全的装置", "其他更改电动自行车定型技术参数、影响电动自行车通行安全的加装、改装行为"]⟩
theorem rule_1663955cf742_9 (e : Evidence) (k : Nat) (s : String) (h : check_1663955cf742_9.items[k]? = some s) :
    (review check_1663955cf742_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1663955cf742_9 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1663955cf742_9 e k s h, applicable check_1663955cf742_9 e k s h⟩
example : probes check_1663955cf742_9 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
