import Std

/-
《玉溪市易门铜矿国家工业遗产保护和利用条例》 · 2024年11月29日公布，2025年5月1日施行
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
-/

namespace LocalLaw.«云南省».«玉溪市».«玉溪市易门铜矿国家工业遗产保护和利用条例»

/- 原文 · 第十条（节选，含引导语及第一项）
第十条　禁止下列破坏或者损害工业遗产的行为：
（一）损坏或者擅自移动、拆除工业遗产标志和其他工业遗产保护设施；
-/

inductive Action where
  | damage | move | remove

/-- 输入对象已确定为工业遗产标志或其他工业遗产保护设施。 -/
def prohibitedUnderItemOne (action : Action) (authorized : Bool) : Bool :=
  match action with
  | .damage => true
  | .move | .remove => !authorized

theorem movementOrRemovalRequiresAuthorization (authorized : Bool) :
    (prohibitedUnderItemOne .move authorized = true ↔ authorized = false) ∧
    (prohibitedUnderItemOne .remove authorized = true ↔ authorized = false) ∧
    prohibitedUnderItemOne .damage authorized = true := by
  cases authorized <;> decide

example : prohibitedUnderItemOne .move true = false := by decide
example : prohibitedUnderItemOne .remove false = true := by decide
example : prohibitedUnderItemOne .damage true = true := by decide

end LocalLaw.«云南省».«玉溪市».«玉溪市易门铜矿国家工业遗产保护和利用条例»
