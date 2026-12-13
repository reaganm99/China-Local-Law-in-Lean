import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第四十二条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_12c85ed2d521_42 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_12c85ed2d521_42 (qualified : Bool) (status : String → Bool) :
    party_12c85ed2d521_42 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_12c85ed2d521_42]
example : party_12c85ed2d521_42 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_12c85ed2d521_42 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_12c85ed2d521_42 true (fun _ => false) = false := by decide
example : party_12c85ed2d521_42 false (fun _ => true) = false := by decide

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第九条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_1c798feebd99_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_1c798feebd99_9 (qualified : Bool) (status : String → Bool) :
    party_1c798feebd99_9 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_1c798feebd99_9]
example : party_1c798feebd99_9 true (fun x => x == "个人") = true := by decide
example : party_1c798feebd99_9 true (fun x => x == "组织") = true := by decide
example : party_1c798feebd99_9 true (fun _ => false) = false := by decide
example : party_1c798feebd99_9 false (fun _ => true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第十三条（节选）　单位、个人
列举的两种以上主体身份
-/
def party_54f2369f4c56_13 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_54f2369f4c56_13 (qualified : Bool) (status : String → Bool) :
    party_54f2369f4c56_13 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_54f2369f4c56_13]
example : party_54f2369f4c56_13 true (fun x => x == "单位") = true := by decide
example : party_54f2369f4c56_13 true (fun x => x == "个人") = true := by decide
example : party_54f2369f4c56_13 true (fun _ => false) = false := by decide
example : party_54f2369f4c56_13 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
