import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第十九条（节选）　国有、集体所有蚕场可以采取自主经营、租赁经营、委托经营、合作经营等方式放养柞蚕。
可选办理方式
-/
def check_70e8aa592c56_19 : Rule := ⟨"国有、集体所有蚕场", none, none, .method, "采取", "自主经营、租赁经营、委托经营、合作经营等方式放养柞蚕"⟩
theorem rule_70e8aa592c56_19 (e : Evidence) (c : Claim) :
    review check_70e8aa592c56_19 e c = .supported ↔ supported check_70e8aa592c56_19 e c :=
  supported_iff check_70e8aa592c56_19 e c
example : tests check_70e8aa592c56_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
