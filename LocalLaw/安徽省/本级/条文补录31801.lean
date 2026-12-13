import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第四条（节选）　监察委员会、人民法院、人民检察院
列举的两种以上主体身份
-/
def party_f14b4dd1680f_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "人民法院" = true ∨ status "监察委员会" = true ∨ status "人民检察院" = true))
theorem rule_f14b4dd1680f_4 (qualified : Bool) (status : String → Bool) :
    party_f14b4dd1680f_4 qualified status = true ↔ qualified = true ∧ (status "人民法院" = true ∨ status "监察委员会" = true ∨ status "人民检察院" = true) := by simp [party_f14b4dd1680f_4]
example : party_f14b4dd1680f_4 true (fun x => x == "人民法院") = true := by decide
example : party_f14b4dd1680f_4 true (fun x => x == "人民检察院") = true := by decide
example : party_f14b4dd1680f_4 true (fun _ => false) = false := by decide
example : party_f14b4dd1680f_4 false (fun _ => true) = false := by decide

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十四条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_a790cf29f769_14 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_a790cf29f769_14 (qualified : Bool) (status : String → Bool) :
    party_a790cf29f769_14 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_a790cf29f769_14]
example : party_a790cf29f769_14 true (fun x => x == "个人") = true := by decide
example : party_a790cf29f769_14 true (fun x => x == "组织") = true := by decide
example : party_a790cf29f769_14 true (fun _ => false) = false := by decide
example : party_a790cf29f769_14 false (fun _ => true) = false := by decide

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二十一条（节选）　父母或者其他监护人
列举的两种以上主体身份
-/
def party_95cb8e645411_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true))
theorem rule_95cb8e645411_21 (qualified : Bool) (status : String → Bool) :
    party_95cb8e645411_21 qualified status = true ↔ qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true) := by simp [party_95cb8e645411_21]
example : party_95cb8e645411_21 true (fun x => x == "父母") = true := by decide
example : party_95cb8e645411_21 true (fun x => x == "其他监护人") = true := by decide
example : party_95cb8e645411_21 true (fun _ => false) = false := by decide
example : party_95cb8e645411_21 false (fun _ => true) = false := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第六条（节选）　生产者、经营者
列举的两种以上主体身份
-/
def party_60c97001bf12_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "生产者" = true ∨ status "经营者" = true))
theorem rule_60c97001bf12_6 (qualified : Bool) (status : String → Bool) :
    party_60c97001bf12_6 qualified status = true ↔ qualified = true ∧ (status "生产者" = true ∨ status "经营者" = true) := by simp [party_60c97001bf12_6]
example : party_60c97001bf12_6 true (fun x => x == "生产者") = true := by decide
example : party_60c97001bf12_6 true (fun x => x == "经营者") = true := by decide
example : party_60c97001bf12_6 true (fun _ => false) = false := by decide
example : party_60c97001bf12_6 false (fun _ => true) = false := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_797aea3f5e44_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_797aea3f5e44_6 (qualified : Bool) (status : String → Bool) :
    party_797aea3f5e44_6 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_797aea3f5e44_6]
example : party_797aea3f5e44_6 true (fun x => x == "单位") = true := by decide
example : party_797aea3f5e44_6 true (fun x => x == "个人") = true := by decide
example : party_797aea3f5e44_6 true (fun _ => false) = false := by decide
example : party_797aea3f5e44_6 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
