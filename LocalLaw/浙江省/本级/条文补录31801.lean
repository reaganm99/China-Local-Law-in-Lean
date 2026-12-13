import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第十七条（节选）　生产者、经营者
列举的两种以上主体身份
-/
def party_ea62e8493e30_17 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "生产者" = true ∨ status "经营者" = true))
theorem rule_ea62e8493e30_17 (qualified : Bool) (status : String → Bool) :
    party_ea62e8493e30_17 qualified status = true ↔ qualified = true ∧ (status "生产者" = true ∨ status "经营者" = true) := by simp [party_ea62e8493e30_17]
example : party_ea62e8493e30_17 true (fun x => x == "生产者") = true := by decide
example : party_ea62e8493e30_17 true (fun x => x == "经营者") = true := by decide
example : party_ea62e8493e30_17 true (fun _ => false) = false := by decide
example : party_ea62e8493e30_17 false (fun _ => true) = false := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第二十六条（节选）　用人单位和劳动者
列举的两种以上主体身份
-/
def party_b368bf21137f_26 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "劳动者" = true ∨ status "用人单位" = true))
theorem rule_b368bf21137f_26 (qualified : Bool) (status : String → Bool) :
    party_b368bf21137f_26 qualified status = true ↔ qualified = true ∧ (status "劳动者" = true ∨ status "用人单位" = true) := by simp [party_b368bf21137f_26]
example : party_b368bf21137f_26 true (fun x => x == "劳动者") = true := by decide
example : party_b368bf21137f_26 true (fun x => x == "用人单位") = true := by decide
example : party_b368bf21137f_26 true (fun _ => false) = false := by decide
example : party_b368bf21137f_26 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
