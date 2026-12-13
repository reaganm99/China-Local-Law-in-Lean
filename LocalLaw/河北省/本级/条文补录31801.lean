import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第七条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_91cccdceef71_7 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_91cccdceef71_7 (qualified : Bool) (status : String → Bool) :
    party_91cccdceef71_7 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_91cccdceef71_7]
example : party_91cccdceef71_7 true (fun x => x == "单位") = true := by decide
example : party_91cccdceef71_7 true (fun x => x == "个人") = true := by decide
example : party_91cccdceef71_7 true (fun _ => false) = false := by decide
example : party_91cccdceef71_7 false (fun _ => true) = false := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第十条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_a64179e8574b_10 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_a64179e8574b_10 (qualified : Bool) (status : String → Bool) :
    party_a64179e8574b_10 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_a64179e8574b_10]
example : party_a64179e8574b_10 true (fun x => x == "单位") = true := by decide
example : party_a64179e8574b_10 true (fun x => x == "个人") = true := by decide
example : party_a64179e8574b_10 true (fun _ => false) = false := by decide
example : party_a64179e8574b_10 false (fun _ => true) = false := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第四十一条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_78fa0e06bc4f_41 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_78fa0e06bc4f_41 (qualified : Bool) (status : String → Bool) :
    party_78fa0e06bc4f_41 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_78fa0e06bc4f_41]
example : party_78fa0e06bc4f_41 true (fun x => x == "国家机关") = true := by decide
example : party_78fa0e06bc4f_41 true (fun x => x == "事业单位") = true := by decide
example : party_78fa0e06bc4f_41 true (fun _ => false) = false := by decide
example : party_78fa0e06bc4f_41 false (fun _ => true) = false := by decide

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第二十二条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_68f1d18be020_22 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_68f1d18be020_22 (qualified : Bool) (status : String → Bool) :
    party_68f1d18be020_22 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_68f1d18be020_22]
example : party_68f1d18be020_22 true (fun x => x == "单位") = true := by decide
example : party_68f1d18be020_22 true (fun x => x == "个人") = true := by decide
example : party_68f1d18be020_22 true (fun _ => false) = false := by decide
example : party_68f1d18be020_22 false (fun _ => true) = false := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第三十二条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_66b50374a6d6_32 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_66b50374a6d6_32 (qualified : Bool) (status : String → Bool) :
    party_66b50374a6d6_32 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_66b50374a6d6_32]
example : party_66b50374a6d6_32 true (fun x => x == "单位") = true := by decide
example : party_66b50374a6d6_32 true (fun x => x == "个人") = true := by decide
example : party_66b50374a6d6_32 true (fun _ => false) = false := by decide
example : party_66b50374a6d6_32 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
