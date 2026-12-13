import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第八条（节选）　可以提请国家安全机关或者公安机关配合开展安全保护工作
明示许可的行为范围
-/
def permittedChoice_563c5e062326_8 (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "提请" ∧ aim = "国家安全机关或者公安机关配合开展安全保护工作")
theorem rule_563c5e062326_8 (a b : String) :
    permittedChoice_563c5e062326_8 (some true) a b = true ↔ a = "提请" ∧ b = "国家安全机关或者公安机关配合开展安全保护工作" := by simp [permittedChoice_563c5e062326_8]
example : permittedChoice_563c5e062326_8 (some true) "提请" "国家安全机关或者公安机关配合开展安全保护工作" = true := by decide
example : permittedChoice_563c5e062326_8 (some true) "提请" "其他事项" = false := by decide
example : permittedChoice_563c5e062326_8 none "提请" "国家安全机关或者公安机关配合开展安全保护工作" = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第三十一条（节选）　可以恢复工作、学习、入托
明示许可的行为范围
-/
def permittedChoice_2393661c19f3_31 (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "恢复" ∧ aim = "工作、学习、入托")
theorem rule_2393661c19f3_31 (a b : String) :
    permittedChoice_2393661c19f3_31 (some true) a b = true ↔ a = "恢复" ∧ b = "工作、学习、入托" := by simp [permittedChoice_2393661c19f3_31]
example : permittedChoice_2393661c19f3_31 (some true) "恢复" "工作、学习、入托" = true := by decide
example : permittedChoice_2393661c19f3_31 (some true) "恢复" "其他事项" = false := by decide
example : permittedChoice_2393661c19f3_31 none "恢复" "工作、学习、入托" = false := by decide

end LocalLaw.Supplement
