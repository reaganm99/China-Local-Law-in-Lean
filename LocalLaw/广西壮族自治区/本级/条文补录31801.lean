import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十六条（节选）　法定代表人、主要负责人
列举的两种以上主体身份
-/
def party_666f3d3ea3ae_36 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true))
theorem rule_666f3d3ea3ae_36 (qualified : Bool) (status : String → Bool) :
    party_666f3d3ea3ae_36 qualified status = true ↔ qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true) := by simp [party_666f3d3ea3ae_36]
example : party_666f3d3ea3ae_36 true (fun x => x == "法定代表人") = true := by decide
example : party_666f3d3ea3ae_36 true (fun x => x == "主要负责人") = true := by decide
example : party_666f3d3ea3ae_36 true (fun _ => false) = false := by decide
example : party_666f3d3ea3ae_36 false (fun _ => true) = false := by decide

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十条（节选）　劳动者和用人单位
列举的两种以上主体身份
-/
def party_ee0877faad2f_40 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "劳动者" = true ∨ status "用人单位" = true))
theorem rule_ee0877faad2f_40 (qualified : Bool) (status : String → Bool) :
    party_ee0877faad2f_40 qualified status = true ↔ qualified = true ∧ (status "劳动者" = true ∨ status "用人单位" = true) := by simp [party_ee0877faad2f_40]
example : party_ee0877faad2f_40 true (fun x => x == "劳动者") = true := by decide
example : party_ee0877faad2f_40 true (fun x => x == "用人单位") = true := by decide
example : party_ee0877faad2f_40 true (fun _ => false) = false := by decide
example : party_ee0877faad2f_40 false (fun _ => true) = false := by decide

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第七条（节选）　居民委员会、村民委员会
列举的两种以上主体身份
-/
def party_4857007dc93b_7 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true))
theorem rule_4857007dc93b_7 (qualified : Bool) (status : String → Bool) :
    party_4857007dc93b_7 qualified status = true ↔ qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true) := by simp [party_4857007dc93b_7]
example : party_4857007dc93b_7 true (fun x => x == "居民委员会") = true := by decide
example : party_4857007dc93b_7 true (fun x => x == "村民委员会") = true := by decide
example : party_4857007dc93b_7 true (fun _ => false) = false := by decide
example : party_4857007dc93b_7 false (fun _ => true) = false := by decide

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十二条（节选）　学校、工作单位
列举的两种以上主体身份
-/
def party_4857007dc93b_32 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true))
theorem rule_4857007dc93b_32 (qualified : Bool) (status : String → Bool) :
    party_4857007dc93b_32 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true) := by simp [party_4857007dc93b_32]
example : party_4857007dc93b_32 true (fun x => x == "学校") = true := by decide
example : party_4857007dc93b_32 true (fun x => x == "工作单位") = true := by decide
example : party_4857007dc93b_32 true (fun _ => false) = false := by decide
example : party_4857007dc93b_32 false (fun _ => true) = false := by decide

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第十一条（节选）　父母或者其他监护人
列举的两种以上主体身份
-/
def party_2ede376892dc_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true))
theorem rule_2ede376892dc_11 (qualified : Bool) (status : String → Bool) :
    party_2ede376892dc_11 qualified status = true ↔ qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true) := by simp [party_2ede376892dc_11]
example : party_2ede376892dc_11 true (fun x => x == "父母") = true := by decide
example : party_2ede376892dc_11 true (fun x => x == "其他监护人") = true := by decide
example : party_2ede376892dc_11 true (fun _ => false) = false := by decide
example : party_2ede376892dc_11 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
