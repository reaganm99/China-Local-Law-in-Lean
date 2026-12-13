import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二十三条（节选）　学校、幼儿园
列举的两种以上主体身份
-/
def party_3dc590c7f321_23 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "幼儿园" = true))
theorem rule_3dc590c7f321_23 (qualified : Bool) (status : String → Bool) :
    party_3dc590c7f321_23 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "幼儿园" = true) := by simp [party_3dc590c7f321_23]
example : party_3dc590c7f321_23 true (fun x => x == "学校") = true := by decide
example : party_3dc590c7f321_23 true (fun x => x == "幼儿园") = true := by decide
example : party_3dc590c7f321_23 true (fun _ => false) = false := by decide
example : party_3dc590c7f321_23 false (fun _ => true) = false := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第三十二条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_8049c53ef6ec_32 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_8049c53ef6ec_32 (qualified : Bool) (status : String → Bool) :
    party_8049c53ef6ec_32 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_8049c53ef6ec_32]
example : party_8049c53ef6ec_32 true (fun x => x == "单位") = true := by decide
example : party_8049c53ef6ec_32 true (fun x => x == "个人") = true := by decide
example : party_8049c53ef6ec_32 true (fun _ => false) = false := by decide
example : party_8049c53ef6ec_32 false (fun _ => true) = false := by decide

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第三条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_1034aad14dff_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_1034aad14dff_3 (qualified : Bool) (status : String → Bool) :
    party_1034aad14dff_3 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_1034aad14dff_3]
example : party_1034aad14dff_3 true (fun x => x == "国家机关") = true := by decide
example : party_1034aad14dff_3 true (fun x => x == "事业单位") = true := by decide
example : party_1034aad14dff_3 true (fun _ => false) = false := by decide
example : party_1034aad14dff_3 false (fun _ => true) = false := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第九条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_bd47c9e6c64a_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_bd47c9e6c64a_9 (qualified : Bool) (status : String → Bool) :
    party_bd47c9e6c64a_9 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_bd47c9e6c64a_9]
example : party_bd47c9e6c64a_9 true (fun x => x == "单位") = true := by decide
example : party_bd47c9e6c64a_9 true (fun x => x == "个人") = true := by decide
example : party_bd47c9e6c64a_9 true (fun _ => false) = false := by decide
example : party_bd47c9e6c64a_9 false (fun _ => true) = false := by decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第二十九条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_e4717c4274ad_29 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_e4717c4274ad_29 (qualified : Bool) (status : String → Bool) :
    party_e4717c4274ad_29 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_e4717c4274ad_29]
example : party_e4717c4274ad_29 true (fun x => x == "企业") = true := by decide
example : party_e4717c4274ad_29 true (fun x => x == "事业单位") = true := by decide
example : party_e4717c4274ad_29 true (fun _ => false) = false := by decide
example : party_e4717c4274ad_29 false (fun _ => true) = false := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第四十四条（节选）　邮政企业及其从业人员
单位和所属人员的关联身份
-/
def party_16f0dc247c9c_44 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)))
theorem rule_16f0dc247c9c_44 (qualified : Bool) (status affiliation : String → Bool) :
    party_16f0dc247c9c_44 qualified status affiliation = true ↔ qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)) := by simp [party_16f0dc247c9c_44]
example : party_16f0dc247c9c_44 true (fun x => x == "从业人员") (fun _ => true) = true := by decide
example : party_16f0dc247c9c_44 true (fun x => x == "从业人员") (fun _ => false) = false := by decide
example : party_16f0dc247c9c_44 true (fun x => x == "邮政企业") (fun _ => false) = true := by decide

end LocalLaw.Supplement
