import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《天津市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef
原文节选
第十四条（节选）　居民委员会、村民委员会
列举的两种以上主体身份
-/
def party_a3fc973fb8b5_14 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true))
theorem rule_a3fc973fb8b5_14 (qualified : Bool) (status : String → Bool) :
    party_a3fc973fb8b5_14 qualified status = true ↔ qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true) := by simp [party_a3fc973fb8b5_14]
example : party_a3fc973fb8b5_14 true (fun x => x == "居民委员会") = true := by decide
example : party_a3fc973fb8b5_14 true (fun x => x == "村民委员会") = true := by decide
example : party_a3fc973fb8b5_14 true (fun _ => false) = false := by decide
example : party_a3fc973fb8b5_14 false (fun _ => true) = false := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第十八条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_c64f659481e4_18 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_c64f659481e4_18 (qualified : Bool) (status : String → Bool) :
    party_c64f659481e4_18 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_c64f659481e4_18]
example : party_c64f659481e4_18 true (fun x => x == "单位") = true := by decide
example : party_c64f659481e4_18 true (fun x => x == "个人") = true := by decide
example : party_c64f659481e4_18 true (fun _ => false) = false := by decide
example : party_c64f659481e4_18 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
