import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第十九条（节选）　市和县区人民政府按照国家有关规定可以设立特色产业发展基金，
可选组织及规划
-/
def check_0d26eba84595_19 : Rule := ⟨"市和县区人民政府按照国家有关规定", none, none, .organization, "设立", "特色产业发展基金"⟩
theorem rule_0d26eba84595_19 (e : Evidence) (c : Claim) :
    review check_0d26eba84595_19 e c = .supported ↔ supported check_0d26eba84595_19 e c :=
  supported_iff check_0d26eba84595_19 e c
example : tests check_0d26eba84595_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
