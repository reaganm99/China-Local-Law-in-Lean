import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第三条（节选）　湖滨生态休闲区属于可以依法建设区域。
可选组织及规划
-/
def check_d08131d3167d_3 : Rule := ⟨"湖滨生态休闲区属于", none, some "依法", .organization, "建设", "区域"⟩
theorem rule_d08131d3167d_3 (e : Evidence) (c : Claim) :
    review check_d08131d3167d_3 e c = .supported ↔ supported check_d08131d3167d_3 e c :=
  supported_iff check_d08131d3167d_3 e c
example : tests check_d08131d3167d_3 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
