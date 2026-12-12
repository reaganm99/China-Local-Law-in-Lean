import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第三十二条（节选）　市人民政府应当在常务委员会举行会议前十日，向常务委员会提交下列材料：（一）决算草案；（二）关于决算草案的报告；（三）市审计机关对市本级预算执行和其他财政收支进行审计的审计工作报告。
逐项履行核对
-/
def check_4900fe93bf39_32 : Rule := ⟨.duty, "市人民政府应当在常务委员会举行会议前十日，向常务委员会提交下列材料：", ["决算草案", "关于决算草案的报告", "市审计机关对市本级预算执行和其他财政收支进行审计的审计工作报告"]⟩
theorem rule_4900fe93bf39_32 (e : Evidence) (k : Nat) (s : String) (h : check_4900fe93bf39_32.items[k]? = some s) :
    (review check_4900fe93bf39_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4900fe93bf39_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4900fe93bf39_32 e k s h, applicable check_4900fe93bf39_32 e k s h⟩
example : probes check_4900fe93bf39_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
