import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第三十六条（节选）　专门委员会审议法规案时，根据需要，可以要求有关机关、团体或者组织派负责人说明情况。
可选申请及提议
-/
def check_33bf3bc0a0e0_36 : Rule := ⟨"专门委员会审议法规案时，根据需要，", some "根据需要", none, .request, "要求", "有关机关、团体或者组织派负责人说明情况"⟩
theorem rule_33bf3bc0a0e0_36 (e : Evidence) (c : Claim) :
    review check_33bf3bc0a0e0_36 e c = .supported ↔ supported check_33bf3bc0a0e0_36 e c :=
  supported_iff check_33bf3bc0a0e0_36 e c
example : tests check_33bf3bc0a0e0_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
