import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第五十九条（节选）　单位及其工作人员
单位和所属人员的关联身份
-/
def party_476f89d34f92_59 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ (status "工作人员" = true ∧ affiliation "单位" = true)))
theorem rule_476f89d34f92_59 (qualified : Bool) (status affiliation : String → Bool) :
    party_476f89d34f92_59 qualified status affiliation = true ↔ qualified = true ∧ (status "单位" = true ∨ (status "工作人员" = true ∧ affiliation "单位" = true)) := by simp [party_476f89d34f92_59]
example : party_476f89d34f92_59 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_476f89d34f92_59 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_476f89d34f92_59 true (fun x => x == "单位") (fun _ => false) = true := by decide

end LocalLaw.Supplement
