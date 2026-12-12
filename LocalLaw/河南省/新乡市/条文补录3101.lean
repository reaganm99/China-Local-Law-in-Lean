import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十四条（节选）　市、县（市）人民政府可以根据气温变化，决定提前供热或者延期停热，
可选决策程序
-/
def check_31d9dd2d0ee7_14 : Rule := ⟨"市、县（市）人民政府", none, some "根据气温变化", .decision, "决定", "提前供热或者延期停热"⟩
theorem rule_31d9dd2d0ee7_14 (e : Evidence) (c : Claim) :
    review check_31d9dd2d0ee7_14 e c = .supported ↔ supported check_31d9dd2d0ee7_14 e c :=
  supported_iff check_31d9dd2d0ee7_14 e c
example : tests check_31d9dd2d0ee7_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
