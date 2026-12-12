import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立矿山生态修复协作和信息共享机制，推进相关部门协调联动和公共数据互联共享，依法公开下列信息：（一）生态修复规划及其执行情况；（二）重点治理区及修复情况；（三）生态修复项目实施情况；（四）生态修复工作监督检查情况；（五）生态修复违法行为查处情况；（六）其他应当公开的信息。
逐项履行核对
-/
def check_8b5312fe23c7_24 : Rule := ⟨.duty, "市、县（市、区）人民政府应当建立矿山生态修复协作和信息共享机制，推进相关部门协调联动和公共数据互联共享，依法公开下列信息：", ["生态修复规划及其执行情况", "重点治理区及修复情况", "生态修复项目实施情况", "生态修复工作监督检查情况", "生态修复违法行为查处情况", "其他应当公开的信息"]⟩
theorem rule_8b5312fe23c7_24 (e : Evidence) (k : Nat) (s : String) (h : check_8b5312fe23c7_24.items[k]? = some s) :
    (review check_8b5312fe23c7_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8b5312fe23c7_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8b5312fe23c7_24 e k s h, applicable check_8b5312fe23c7_24 e k s h⟩
example : probes check_8b5312fe23c7_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
