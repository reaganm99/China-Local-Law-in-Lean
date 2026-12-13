import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第二十三条（节选）　可以采用年度核对的方式进行
明示许可的行为范围
-/
def permittedChoice_34a2ba448c9c_23 (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "采用" ∧ aim = "年度核对的方式进行")
theorem rule_34a2ba448c9c_23 (a b : String) :
    permittedChoice_34a2ba448c9c_23 (some true) a b = true ↔ a = "采用" ∧ b = "年度核对的方式进行" := by simp [permittedChoice_34a2ba448c9c_23]
example : permittedChoice_34a2ba448c9c_23 (some true) "采用" "年度核对的方式进行" = true := by decide
example : permittedChoice_34a2ba448c9c_23 (some true) "采用" "其他事项" = false := by decide
example : permittedChoice_34a2ba448c9c_23 none "采用" "年度核对的方式进行" = false := by decide

end LocalLaw.Supplement
