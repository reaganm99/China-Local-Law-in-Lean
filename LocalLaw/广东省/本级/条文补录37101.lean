import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十四条（节选）　各项职务的正式候选人名单按姓名笔划顺序排列。经过预选的，按得票多少的顺序排列。
预选改变候选人排序依据
-/
-- 核对排序依据。笔划与笔画在输入中统一，不推断同票时的先后。
def preselectionKey_de57a38d7235_44 (preselected : Bool) (criterion : String) : Bool :=
  criterion == (if preselected then "得票多少" else "姓名笔画")
theorem rule_de57a38d7235_44 : preselectionKey_de57a38d7235_44 true "得票多少" = true ∧ preselectionKey_de57a38d7235_44 true "姓名笔画" = false := by decide
example : preselectionKey_de57a38d7235_44 true "得票多少" = true := by decide
example : preselectionKey_de57a38d7235_44 false "姓名笔画" = true := by decide
example : preselectionKey_de57a38d7235_44 true "姓名笔画" = false := by decide
example : preselectionKey_de57a38d7235_44 false "得票多少" = false := by decide

end LocalLaw.Supplement
