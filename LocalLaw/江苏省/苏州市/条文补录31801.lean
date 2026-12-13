import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第四十五条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_d5bf01dbb330_45 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_d5bf01dbb330_45 (qualified : Bool) (status : String → Bool) :
    party_d5bf01dbb330_45 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_d5bf01dbb330_45]
example : party_d5bf01dbb330_45 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_d5bf01dbb330_45 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_d5bf01dbb330_45 true (fun _ => false) = false := by decide
example : party_d5bf01dbb330_45 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
