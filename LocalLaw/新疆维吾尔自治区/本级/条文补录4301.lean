import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二十七条（节选）　当事人可以依法自主选择下列途径化解矛盾纠纷：（一）和解；（二）调解；（三）行政裁决；（四）行政复议；（五）仲裁；（六）诉讼；（七）法律、法规规定的其他途径。
逐项权限核对
-/
def check_ddd6bba47abd_27 : Rule := ⟨.option, "当事人可以依法自主选择下列途径化解矛盾纠纷：", ["和解", "调解", "行政裁决", "行政复议", "仲裁", "诉讼", "法律、法规规定的其他途径"]⟩
theorem rule_ddd6bba47abd_27 (e : Evidence) (k : Nat) (s : String) (h : check_ddd6bba47abd_27.items[k]? = some s) :
    (review check_ddd6bba47abd_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ddd6bba47abd_27 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_ddd6bba47abd_27 e k s h, applicable check_ddd6bba47abd_27 e k s h⟩
example : probes check_ddd6bba47abd_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
