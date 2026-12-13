import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第七条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_4ca40e61779d_7 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_4ca40e61779d_7 (qualified : Bool) (status : String → Bool) :
    party_4ca40e61779d_7 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_4ca40e61779d_7]
example : party_4ca40e61779d_7 true (fun x => x == "单位") = true := by decide
example : party_4ca40e61779d_7 true (fun x => x == "个人") = true := by decide
example : party_4ca40e61779d_7 true (fun _ => false) = false := by decide
example : party_4ca40e61779d_7 false (fun _ => true) = false := by decide

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三十条（节选）　学校、工作单位
列举的两种以上主体身份
-/
def party_a22419e101fd_30 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true))
theorem rule_a22419e101fd_30 (qualified : Bool) (status : String → Bool) :
    party_a22419e101fd_30 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true) := by simp [party_a22419e101fd_30]
example : party_a22419e101fd_30 true (fun x => x == "学校") = true := by decide
example : party_a22419e101fd_30 true (fun x => x == "工作单位") = true := by decide
example : party_a22419e101fd_30 true (fun _ => false) = false := by decide
example : party_a22419e101fd_30 false (fun _ => true) = false := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第五条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_355d2b53d59e_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_355d2b53d59e_5 (qualified : Bool) (status : String → Bool) :
    party_355d2b53d59e_5 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_355d2b53d59e_5]
example : party_355d2b53d59e_5 true (fun x => x == "单位") = true := by decide
example : party_355d2b53d59e_5 true (fun x => x == "个人") = true := by decide
example : party_355d2b53d59e_5 true (fun _ => false) = false := by decide
example : party_355d2b53d59e_5 false (fun _ => true) = false := by decide

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第二十七条（节选）　人民政府及其有关部门
单位和所属人员的关联身份
-/
def party_39a728ffefc6_27 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "人民政府" = true ∨ (status "有关部门" = true ∧ affiliation "人民政府" = true)))
theorem rule_39a728ffefc6_27 (qualified : Bool) (status affiliation : String → Bool) :
    party_39a728ffefc6_27 qualified status affiliation = true ↔ qualified = true ∧ (status "人民政府" = true ∨ (status "有关部门" = true ∧ affiliation "人民政府" = true)) := by simp [party_39a728ffefc6_27]
example : party_39a728ffefc6_27 true (fun x => x == "有关部门") (fun _ => true) = true := by decide
example : party_39a728ffefc6_27 true (fun x => x == "有关部门") (fun _ => false) = false := by decide
example : party_39a728ffefc6_27 true (fun x => x == "人民政府") (fun _ => false) = true := by decide

end LocalLaw.Supplement
