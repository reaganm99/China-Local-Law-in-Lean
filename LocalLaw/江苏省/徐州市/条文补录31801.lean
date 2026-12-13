import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第十二条（节选）　村民委员会、居民委员会
列举的两种以上主体身份
-/
def party_9d4a8e95732d_12 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true))
theorem rule_9d4a8e95732d_12 (qualified : Bool) (status : String → Bool) :
    party_9d4a8e95732d_12 qualified status = true ↔ qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true) := by simp [party_9d4a8e95732d_12]
example : party_9d4a8e95732d_12 true (fun x => x == "居民委员会") = true := by decide
example : party_9d4a8e95732d_12 true (fun x => x == "村民委员会") = true := by decide
example : party_9d4a8e95732d_12 true (fun _ => false) = false := by decide
example : party_9d4a8e95732d_12 false (fun _ => true) = false := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四十五条（节选）　机关、团体
列举的两种以上主体身份
-/
def party_8d4a2f4ec2d1_45 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true))
theorem rule_8d4a2f4ec2d1_45 (qualified : Bool) (status : String → Bool) :
    party_8d4a2f4ec2d1_45 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true) := by simp [party_8d4a2f4ec2d1_45]
example : party_8d4a2f4ec2d1_45 true (fun x => x == "机关") = true := by decide
example : party_8d4a2f4ec2d1_45 true (fun x => x == "团体") = true := by decide
example : party_8d4a2f4ec2d1_45 true (fun _ => false) = false := by decide
example : party_8d4a2f4ec2d1_45 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
