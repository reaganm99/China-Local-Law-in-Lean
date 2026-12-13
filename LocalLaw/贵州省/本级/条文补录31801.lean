import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二十三条（节选）　公民、法人或者其他组织
列举的两种以上主体身份
-/
def party_edf5d9e01731_23 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "公民" = true ∨ status "法人" = true ∨ status "其他组织" = true))
theorem rule_edf5d9e01731_23 (qualified : Bool) (status : String → Bool) :
    party_edf5d9e01731_23 qualified status = true ↔ qualified = true ∧ (status "公民" = true ∨ status "法人" = true ∨ status "其他组织" = true) := by simp [party_edf5d9e01731_23]
example : party_edf5d9e01731_23 true (fun x => x == "公民") = true := by decide
example : party_edf5d9e01731_23 true (fun x => x == "其他组织") = true := by decide
example : party_edf5d9e01731_23 true (fun _ => false) = false := by decide
example : party_edf5d9e01731_23 false (fun _ => true) = false := by decide

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第二十一条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_be512f61fbd4_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_be512f61fbd4_21 (qualified : Bool) (status : String → Bool) :
    party_be512f61fbd4_21 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_be512f61fbd4_21]
example : party_be512f61fbd4_21 true (fun x => x == "国家机关") = true := by decide
example : party_be512f61fbd4_21 true (fun x => x == "事业单位") = true := by decide
example : party_be512f61fbd4_21 true (fun _ => false) = false := by decide
example : party_be512f61fbd4_21 false (fun _ => true) = false := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第七条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_662daf1c56b6_7 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_662daf1c56b6_7 (qualified : Bool) (status : String → Bool) :
    party_662daf1c56b6_7 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_662daf1c56b6_7]
example : party_662daf1c56b6_7 true (fun x => x == "单位") = true := by decide
example : party_662daf1c56b6_7 true (fun x => x == "个人") = true := by decide
example : party_662daf1c56b6_7 true (fun _ => false) = false := by decide
example : party_662daf1c56b6_7 false (fun _ => true) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第十七条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_41498039b0bb_17 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_41498039b0bb_17 (qualified : Bool) (status : String → Bool) :
    party_41498039b0bb_17 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_41498039b0bb_17]
example : party_41498039b0bb_17 true (fun x => x == "单位") = true := by decide
example : party_41498039b0bb_17 true (fun x => x == "个人") = true := by decide
example : party_41498039b0bb_17 true (fun _ => false) = false := by decide
example : party_41498039b0bb_17 false (fun _ => true) = false := by decide

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第二十条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_4f9d5559754f_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_4f9d5559754f_20 (qualified : Bool) (status : String → Bool) :
    party_4f9d5559754f_20 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_4f9d5559754f_20]
example : party_4f9d5559754f_20 true (fun x => x == "个人") = true := by decide
example : party_4f9d5559754f_20 true (fun x => x == "组织") = true := by decide
example : party_4f9d5559754f_20 true (fun _ => false) = false := by decide
example : party_4f9d5559754f_20 false (fun _ => true) = false := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三十九条（节选）　邮政企业及其从业人员
单位和所属人员的关联身份
-/
def party_9f258ebe6e1e_39 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)))
theorem rule_9f258ebe6e1e_39 (qualified : Bool) (status affiliation : String → Bool) :
    party_9f258ebe6e1e_39 qualified status affiliation = true ↔ qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)) := by simp [party_9f258ebe6e1e_39]
example : party_9f258ebe6e1e_39 true (fun x => x == "从业人员") (fun _ => true) = true := by decide
example : party_9f258ebe6e1e_39 true (fun x => x == "从业人员") (fun _ => false) = false := by decide
example : party_9f258ebe6e1e_39 true (fun x => x == "邮政企业") (fun _ => false) = true := by decide

end LocalLaw.Supplement
