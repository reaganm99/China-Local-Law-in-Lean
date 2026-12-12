import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第二十四条（节选）　利用御窑厂遗址保护范围和建设控制地带内的国有文物保护单位开展经营性活动，不得有下列情形：（一）背离公共文化属性，以各种名目对公众设置准入门槛；（二）将文物保护单位作为企业资产经营；（三）租赁、承包、转让、抵押文物保护单位，以营利为目的进行商业开发；（四）妨碍公共安全，对文物保护单位造成安全隐患；（五）其他违反法律法规的情形。
逐项禁令核对
-/
def check_8e12f0863989_24 : Rule := ⟨.prohibition, "利用御窑厂遗址保护范围和建设控制地带内的国有文物保护单位开展经营性活动，不得有下列情形：", ["背离公共文化属性，以各种名目对公众设置准入门槛", "将文物保护单位作为企业资产经营", "租赁、承包、转让、抵押文物保护单位，以营利为目的进行商业开发", "妨碍公共安全，对文物保护单位造成安全隐患", "其他违反法律法规的情形"]⟩
theorem rule_8e12f0863989_24 (e : Evidence) (k : Nat) (s : String) (h : check_8e12f0863989_24.items[k]? = some s) :
    (review check_8e12f0863989_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8e12f0863989_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_8e12f0863989_24 e k s h, applicable check_8e12f0863989_24 e k s h⟩
example : probes check_8e12f0863989_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
