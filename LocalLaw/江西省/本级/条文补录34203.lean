import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第四十五条（节选）　可以依法申请人民法院强制执行
明示许可的行为范围
-/
def permittedChoice_313f0374b5f5_45 (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "依法申请" ∧ aim = "人民法院强制执行")
theorem rule_313f0374b5f5_45 (a b : String) :
    permittedChoice_313f0374b5f5_45 (some true) a b = true ↔ a = "依法申请" ∧ b = "人民法院强制执行" := by simp [permittedChoice_313f0374b5f5_45]
example : permittedChoice_313f0374b5f5_45 (some true) "依法申请" "人民法院强制执行" = true := by decide
example : permittedChoice_313f0374b5f5_45 (some true) "依法申请" "其他事项" = false := by decide
example : permittedChoice_313f0374b5f5_45 none "依法申请" "人民法院强制执行" = false := by decide

end LocalLaw.Supplement
