import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第四十条（节选）　对损坏公共财产和公共设施的可以收取赔偿费和修复费。
可选办理方式
-/
def check_c7cd60342733_40 : Rule := ⟨"对损坏公共财产和公共设施的", none, none, .method, "收取", "赔偿费和修复费"⟩
theorem rule_c7cd60342733_40 (e : Evidence) (c : Claim) :
    review check_c7cd60342733_40 e c = .supported ↔ supported check_c7cd60342733_40 e c :=
  supported_iff check_c7cd60342733_40 e c
example : tests check_c7cd60342733_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
