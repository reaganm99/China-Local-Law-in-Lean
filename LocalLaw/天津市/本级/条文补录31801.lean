import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第十一条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_47538edad17c_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_47538edad17c_11 (qualified : Bool) (status : String → Bool) :
    party_47538edad17c_11 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_47538edad17c_11]
example : party_47538edad17c_11 true (fun x => x == "单位") = true := by decide
example : party_47538edad17c_11 true (fun x => x == "个人") = true := by decide
example : party_47538edad17c_11 true (fun _ => false) = false := by decide
example : party_47538edad17c_11 false (fun _ => true) = false := by decide

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第十条（节选）　机关、团体
列举的两种以上主体身份
-/
def party_cdf1fbc5e57d_10 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true))
theorem rule_cdf1fbc5e57d_10 (qualified : Bool) (status : String → Bool) :
    party_cdf1fbc5e57d_10 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true) := by simp [party_cdf1fbc5e57d_10]
example : party_cdf1fbc5e57d_10 true (fun x => x == "机关") = true := by decide
example : party_cdf1fbc5e57d_10 true (fun x => x == "团体") = true := by decide
example : party_cdf1fbc5e57d_10 true (fun _ => false) = false := by decide
example : party_cdf1fbc5e57d_10 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
