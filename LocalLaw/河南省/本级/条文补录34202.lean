import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十五条（节选）　可以开展多种形式的境外投资
明示许可的行为范围
-/
def permittedChoice_06a9b1e47c9b_25 (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "开展" ∧ aim = "多种形式的境外投资")
theorem rule_06a9b1e47c9b_25 (a b : String) :
    permittedChoice_06a9b1e47c9b_25 (some true) a b = true ↔ a = "开展" ∧ b = "多种形式的境外投资" := by simp [permittedChoice_06a9b1e47c9b_25]
example : permittedChoice_06a9b1e47c9b_25 (some true) "开展" "多种形式的境外投资" = true := by decide
example : permittedChoice_06a9b1e47c9b_25 (some true) "开展" "其他事项" = false := by decide
example : permittedChoice_06a9b1e47c9b_25 none "开展" "多种形式的境外投资" = false := by decide

end LocalLaw.Supplement
