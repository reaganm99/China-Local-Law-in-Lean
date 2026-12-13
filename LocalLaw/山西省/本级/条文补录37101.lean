import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第三十九条（节选）　代表候选人名单以姓名笔画排列。经过预选确定的候选人，按得票多少的顺序排列。
预选改变候选人排序依据
-/
-- 核对排序依据。笔划与笔画在输入中统一，不推断同票时的先后。
def preselectionKey_4d4f4eb0ccae_39 (preselected : Bool) (criterion : String) : Bool :=
  criterion == (if preselected then "得票多少" else "姓名笔画")
theorem rule_4d4f4eb0ccae_39 : preselectionKey_4d4f4eb0ccae_39 true "得票多少" = true ∧ preselectionKey_4d4f4eb0ccae_39 true "姓名笔画" = false := by decide
example : preselectionKey_4d4f4eb0ccae_39 true "得票多少" = true := by decide
example : preselectionKey_4d4f4eb0ccae_39 false "姓名笔画" = true := by decide
example : preselectionKey_4d4f4eb0ccae_39 true "姓名笔画" = false := by decide
example : preselectionKey_4d4f4eb0ccae_39 false "得票多少" = false := by decide

end LocalLaw.Supplement
