import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第十四条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_1f71c0aa5ab6_14 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_1f71c0aa5ab6_14 (qualified : Bool) (status : String → Bool) :
    party_1f71c0aa5ab6_14 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_1f71c0aa5ab6_14]
example : party_1f71c0aa5ab6_14 true (fun x => x == "个人") = true := by decide
example : party_1f71c0aa5ab6_14 true (fun x => x == "组织") = true := by decide
example : party_1f71c0aa5ab6_14 true (fun _ => false) = false := by decide
example : party_1f71c0aa5ab6_14 false (fun _ => true) = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第二十一条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_6a34983e078d_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_6a34983e078d_21 (qualified : Bool) (status : String → Bool) :
    party_6a34983e078d_21 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_6a34983e078d_21]
example : party_6a34983e078d_21 true (fun x => x == "单位") = true := by decide
example : party_6a34983e078d_21 true (fun x => x == "个人") = true := by decide
example : party_6a34983e078d_21 true (fun _ => false) = false := by decide
example : party_6a34983e078d_21 false (fun _ => true) = false := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第十一条（节选）　单位或个人
列举的两种以上主体身份
-/
def party_93bd5f27463b_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_93bd5f27463b_11 (qualified : Bool) (status : String → Bool) :
    party_93bd5f27463b_11 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_93bd5f27463b_11]
example : party_93bd5f27463b_11 true (fun x => x == "单位") = true := by decide
example : party_93bd5f27463b_11 true (fun x => x == "个人") = true := by decide
example : party_93bd5f27463b_11 true (fun _ => false) = false := by decide
example : party_93bd5f27463b_11 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
