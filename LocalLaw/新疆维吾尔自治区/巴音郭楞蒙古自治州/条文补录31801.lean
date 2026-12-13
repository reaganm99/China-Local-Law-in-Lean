import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第三十三条（节选）　部门及其工作人员
单位和所属人员的关联身份
-/
def party_07393a494025_33 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "部门" = true ∨ (status "工作人员" = true ∧ affiliation "部门" = true)))
theorem rule_07393a494025_33 (qualified : Bool) (status affiliation : String → Bool) :
    party_07393a494025_33 qualified status affiliation = true ↔ qualified = true ∧ (status "部门" = true ∨ (status "工作人员" = true ∧ affiliation "部门" = true)) := by simp [party_07393a494025_33]
example : party_07393a494025_33 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_07393a494025_33 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_07393a494025_33 true (fun x => x == "部门") (fun _ => false) = true := by decide

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十四条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_4649d597b744_14 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_4649d597b744_14 (qualified : Bool) (status : String → Bool) :
    party_4649d597b744_14 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_4649d597b744_14]
example : party_4649d597b744_14 true (fun x => x == "单位") = true := by decide
example : party_4649d597b744_14 true (fun x => x == "个人") = true := by decide
example : party_4649d597b744_14 true (fun _ => false) = false := by decide
example : party_4649d597b744_14 false (fun _ => true) = false := by decide

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二十一条（节选）　机关、团体、企事业单位
列举的两种以上主体身份
-/
def party_abde26052107_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true))
theorem rule_abde26052107_21 (qualified : Bool) (status : String → Bool) :
    party_abde26052107_21 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true) := by simp [party_abde26052107_21]
example : party_abde26052107_21 true (fun x => x == "机关") = true := by decide
example : party_abde26052107_21 true (fun x => x == "事业单位") = true := by decide
example : party_abde26052107_21 true (fun _ => false) = false := by decide
example : party_abde26052107_21 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
