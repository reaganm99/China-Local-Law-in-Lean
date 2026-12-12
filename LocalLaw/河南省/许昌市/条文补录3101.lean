import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第十九条（节选）　如遇异常低温天气，市、县（市）人民政府可以决定提前供热或者延期停热，
可选决策程序
-/
def check_c1de39ad20a4_19 : Rule := ⟨"如遇异常低温天气，市、县（市）人民政府", none, none, .decision, "决定", "提前供热或者延期停热"⟩
theorem rule_c1de39ad20a4_19 (e : Evidence) (c : Claim) :
    review check_c1de39ad20a4_19 e c = .supported ↔ supported check_c1de39ad20a4_19 e c :=
  supported_iff check_c1de39ad20a4_19 e c
example : tests check_c1de39ad20a4_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
