import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第五十条（节选）　有关部门及其工作人员
单位和所属人员的关联身份
-/
def party_e3d8dc5376ba_50 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "有关部门" = true ∨ (status "工作人员" = true ∧ affiliation "有关部门" = true)))
theorem rule_e3d8dc5376ba_50 (qualified : Bool) (status affiliation : String → Bool) :
    party_e3d8dc5376ba_50 qualified status affiliation = true ↔ qualified = true ∧ (status "有关部门" = true ∨ (status "工作人员" = true ∧ affiliation "有关部门" = true)) := by simp [party_e3d8dc5376ba_50]
example : party_e3d8dc5376ba_50 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_e3d8dc5376ba_50 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_e3d8dc5376ba_50 true (fun x => x == "有关部门") (fun _ => false) = true := by decide

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第十七条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_0499cfb75e65_17 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_0499cfb75e65_17 (qualified : Bool) (status : String → Bool) :
    party_0499cfb75e65_17 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_0499cfb75e65_17]
example : party_0499cfb75e65_17 true (fun x => x == "单位") = true := by decide
example : party_0499cfb75e65_17 true (fun x => x == "个人") = true := by decide
example : party_0499cfb75e65_17 true (fun _ => false) = false := by decide
example : party_0499cfb75e65_17 false (fun _ => true) = false := by decide

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第五十一条（节选）　国家机关及其工作人员
单位和所属人员的关联身份
-/
def party_a981f432ac65_51 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ (status "工作人员" = true ∧ affiliation "国家机关" = true)))
theorem rule_a981f432ac65_51 (qualified : Bool) (status affiliation : String → Bool) :
    party_a981f432ac65_51 qualified status affiliation = true ↔ qualified = true ∧ (status "国家机关" = true ∨ (status "工作人员" = true ∧ affiliation "国家机关" = true)) := by simp [party_a981f432ac65_51]
example : party_a981f432ac65_51 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_a981f432ac65_51 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_a981f432ac65_51 true (fun x => x == "国家机关") (fun _ => false) = true := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三十二条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_4345d502c9a6_32 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_4345d502c9a6_32 (qualified : Bool) (status : String → Bool) :
    party_4345d502c9a6_32 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_4345d502c9a6_32]
example : party_4345d502c9a6_32 true (fun x => x == "单位") = true := by decide
example : party_4345d502c9a6_32 true (fun x => x == "个人") = true := by decide
example : party_4345d502c9a6_32 true (fun _ => false) = false := by decide
example : party_4345d502c9a6_32 false (fun _ => true) = false := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第三十五条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_480a04fad682_35 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_480a04fad682_35 (qualified : Bool) (status : String → Bool) :
    party_480a04fad682_35 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_480a04fad682_35]
example : party_480a04fad682_35 true (fun x => x == "单位") = true := by decide
example : party_480a04fad682_35 true (fun x => x == "个人") = true := by decide
example : party_480a04fad682_35 true (fun _ => false) = false := by decide
example : party_480a04fad682_35 false (fun _ => true) = false := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第五十九条（节选）　企业、事业单位
列举的两种以上主体身份
-/
def party_116a26f32e0c_59 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_116a26f32e0c_59 (qualified : Bool) (status : String → Bool) :
    party_116a26f32e0c_59 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_116a26f32e0c_59]
example : party_116a26f32e0c_59 true (fun x => x == "企业") = true := by decide
example : party_116a26f32e0c_59 true (fun x => x == "事业单位") = true := by decide
example : party_116a26f32e0c_59 true (fun _ => false) = false := by decide
example : party_116a26f32e0c_59 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
