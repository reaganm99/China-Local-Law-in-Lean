import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十八条（节选）　起草地方性法规应当深入开展调查研究，主要包括下列内容：（一）现行有关法律、法规、规章、政策对立法事项的规定；（二）立法宗旨目的、调整范围、指导思想、总体思路、主要原则等；（三）省内外可以借鉴的规定和做法；（四）立法事项的理论研究情况；（五）实践中的主要做法、成功经验和存在的问题；（六）有关工作部门、专家学者对立法事项的意见和建议等。
逐项履行核对
-/
def check_b6c931c2d55c_18 : Rule := ⟨.duty, "起草地方性法规应当深入开展调查研究，主要包括下列内容：", ["现行有关法律、法规、规章、政策对立法事项的规定", "立法宗旨目的、调整范围、指导思想、总体思路、主要原则等", "省内外可以借鉴的规定和做法", "立法事项的理论研究情况", "实践中的主要做法、成功经验和存在的问题", "有关工作部门、专家学者对立法事项的意见和建议等"]⟩
theorem rule_b6c931c2d55c_18 (e : Evidence) (k : Nat) (s : String) (h : check_b6c931c2d55c_18.items[k]? = some s) :
    (review check_b6c931c2d55c_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6c931c2d55c_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b6c931c2d55c_18 e k s h, applicable check_b6c931c2d55c_18 e k s h⟩
example : probes check_b6c931c2d55c_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第二十三条（节选）　皇泽寺和千佛崖摩崖造像建设控制地带内不得有下列危及摩崖造像安全及其环境的行为：（一）擅自开山、采矿、采石、挖沙、取土；（二）违法排放废气、废水、废渣等污染物；（三）倾倒、堆放、焚烧垃圾；（四）法律法规规定的其他行为。
逐项禁令核对
-/
def check_c754e6bd564d_23 : Rule := ⟨.prohibition, "皇泽寺和千佛崖摩崖造像建设控制地带内不得有下列危及摩崖造像安全及其环境的行为：", ["擅自开山、采矿、采石、挖沙、取土", "违法排放废气、废水、废渣等污染物", "倾倒、堆放、焚烧垃圾", "法律法规规定的其他行为"]⟩
theorem rule_c754e6bd564d_23 (e : Evidence) (k : Nat) (s : String) (h : check_c754e6bd564d_23.items[k]? = some s) :
    (review check_c754e6bd564d_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c754e6bd564d_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c754e6bd564d_23 e k s h, applicable check_c754e6bd564d_23 e k s h⟩
example : probes check_c754e6bd564d_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
