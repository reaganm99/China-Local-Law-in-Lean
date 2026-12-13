import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第四十二条（节选）　有权拒绝其进站、乘车
明示许可的行为范围
-/
def permittedChoice_36842c2a0965_42 (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "拒绝" ∧ aim = "其进站、乘车")
theorem rule_36842c2a0965_42 (a b : String) :
    permittedChoice_36842c2a0965_42 (some true) a b = true ↔ a = "拒绝" ∧ b = "其进站、乘车" := by simp [permittedChoice_36842c2a0965_42]
example : permittedChoice_36842c2a0965_42 (some true) "拒绝" "其进站、乘车" = true := by decide
example : permittedChoice_36842c2a0965_42 (some true) "拒绝" "其他事项" = false := by decide
example : permittedChoice_36842c2a0965_42 none "拒绝" "其进站、乘车" = false := by decide

end LocalLaw.Supplement
