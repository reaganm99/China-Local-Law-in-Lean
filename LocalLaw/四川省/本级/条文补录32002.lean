import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第六条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_2734ba00ba2a_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_2734ba00ba2a_6 (qualified : Bool) (status : String → Bool) :
    party_2734ba00ba2a_6 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_2734ba00ba2a_6]
example : party_2734ba00ba2a_6 true (fun x => x == "单位") = true := by decide
example : party_2734ba00ba2a_6 true (fun x => x == "个人") = true := by decide
example : party_2734ba00ba2a_6 true (fun _ => false) = false := by decide
example : party_2734ba00ba2a_6 false (fun _ => true) = false := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第三十八条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_2734ba00ba2a_38 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_2734ba00ba2a_38 (qualified : Bool) (status : String → Bool) :
    party_2734ba00ba2a_38 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_2734ba00ba2a_38]
example : party_2734ba00ba2a_38 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_2734ba00ba2a_38 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_2734ba00ba2a_38 true (fun _ => false) = false := by decide
example : party_2734ba00ba2a_38 false (fun _ => true) = false := by decide

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第九条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_3aff882d0371_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_3aff882d0371_9 (qualified : Bool) (status : String → Bool) :
    party_3aff882d0371_9 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_3aff882d0371_9]
example : party_3aff882d0371_9 true (fun x => x == "单位") = true := by decide
example : party_3aff882d0371_9 true (fun x => x == "个人") = true := by decide
example : party_3aff882d0371_9 true (fun _ => false) = false := by decide
example : party_3aff882d0371_9 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
