import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十一条（节选）　可以邀请专门机构和专业人员协助调查
明示许可的行为范围
-/
def permittedChoice_e68acf1bd3be_31 (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "邀请" ∧ aim = "专门机构和专业人员协助调查")
theorem rule_e68acf1bd3be_31 (a b : String) :
    permittedChoice_e68acf1bd3be_31 (some true) a b = true ↔ a = "邀请" ∧ b = "专门机构和专业人员协助调查" := by simp [permittedChoice_e68acf1bd3be_31]
example : permittedChoice_e68acf1bd3be_31 (some true) "邀请" "专门机构和专业人员协助调查" = true := by decide
example : permittedChoice_e68acf1bd3be_31 (some true) "邀请" "其他事项" = false := by decide
example : permittedChoice_e68acf1bd3be_31 none "邀请" "专门机构和专业人员协助调查" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十三条（节选）　可以提请上级指挥机构对应对处置进行支援或者协调其他指挥机构予以协助
明示许可的行为范围
-/
def permittedChoice_e68acf1bd3be_33 (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "提请" ∧ aim = "上级指挥机构对应对处置进行支援或者协调其他指挥机构予以协助")
theorem rule_e68acf1bd3be_33 (a b : String) :
    permittedChoice_e68acf1bd3be_33 (some true) a b = true ↔ a = "提请" ∧ b = "上级指挥机构对应对处置进行支援或者协调其他指挥机构予以协助" := by simp [permittedChoice_e68acf1bd3be_33]
example : permittedChoice_e68acf1bd3be_33 (some true) "提请" "上级指挥机构对应对处置进行支援或者协调其他指挥机构予以协助" = true := by decide
example : permittedChoice_e68acf1bd3be_33 (some true) "提请" "其他事项" = false := by decide
example : permittedChoice_e68acf1bd3be_33 none "提请" "上级指挥机构对应对处置进行支援或者协调其他指挥机构予以协助" = false := by decide

end LocalLaw.Supplement
