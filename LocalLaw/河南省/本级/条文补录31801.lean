import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十二条（节选）　学校、幼儿园
列举的两种以上主体身份
-/
def party_88c8522c2377_22 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "幼儿园" = true))
theorem rule_88c8522c2377_22 (qualified : Bool) (status : String → Bool) :
    party_88c8522c2377_22 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "幼儿园" = true) := by simp [party_88c8522c2377_22]
example : party_88c8522c2377_22 true (fun x => x == "学校") = true := by decide
example : party_88c8522c2377_22 true (fun x => x == "幼儿园") = true := by decide
example : party_88c8522c2377_22 true (fun _ => false) = false := by decide
example : party_88c8522c2377_22 false (fun _ => true) = false := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第四条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_d3a4547c00b5_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_d3a4547c00b5_4 (qualified : Bool) (status : String → Bool) :
    party_d3a4547c00b5_4 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_d3a4547c00b5_4]
example : party_d3a4547c00b5_4 true (fun x => x == "单位") = true := by decide
example : party_d3a4547c00b5_4 true (fun x => x == "个人") = true := by decide
example : party_d3a4547c00b5_4 true (fun _ => false) = false := by decide
example : party_d3a4547c00b5_4 false (fun _ => true) = false := by decide

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第十二条（节选）　机关、团体
列举的两种以上主体身份
-/
def party_5dacc0773899_12 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true))
theorem rule_5dacc0773899_12 (qualified : Bool) (status : String → Bool) :
    party_5dacc0773899_12 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true) := by simp [party_5dacc0773899_12]
example : party_5dacc0773899_12 true (fun x => x == "机关") = true := by decide
example : party_5dacc0773899_12 true (fun x => x == "团体") = true := by decide
example : party_5dacc0773899_12 true (fun _ => false) = false := by decide
example : party_5dacc0773899_12 false (fun _ => true) = false := by decide

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第三条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_f9862573d194_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_f9862573d194_3 (qualified : Bool) (status : String → Bool) :
    party_f9862573d194_3 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_f9862573d194_3]
example : party_f9862573d194_3 true (fun x => x == "国家机关") = true := by decide
example : party_f9862573d194_3 true (fun x => x == "事业单位") = true := by decide
example : party_f9862573d194_3 true (fun _ => false) = false := by decide
example : party_f9862573d194_3 false (fun _ => true) = false := by decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第二十八条（节选）　公民、法人和其他组织
列举的两种以上主体身份
-/
def party_ac54bbdeaf28_28 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "公民" = true ∨ status "法人" = true ∨ status "其他组织" = true))
theorem rule_ac54bbdeaf28_28 (qualified : Bool) (status : String → Bool) :
    party_ac54bbdeaf28_28 qualified status = true ↔ qualified = true ∧ (status "公民" = true ∨ status "法人" = true ∨ status "其他组织" = true) := by simp [party_ac54bbdeaf28_28]
example : party_ac54bbdeaf28_28 true (fun x => x == "公民") = true := by decide
example : party_ac54bbdeaf28_28 true (fun x => x == "其他组织") = true := by decide
example : party_ac54bbdeaf28_28 true (fun _ => false) = false := by decide
example : party_ac54bbdeaf28_28 false (fun _ => true) = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十八条（节选）　单位或个人
列举的两种以上主体身份
-/
def party_1dfc8830a085_18 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_1dfc8830a085_18 (qualified : Bool) (status : String → Bool) :
    party_1dfc8830a085_18 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_1dfc8830a085_18]
example : party_1dfc8830a085_18 true (fun x => x == "单位") = true := by decide
example : party_1dfc8830a085_18 true (fun x => x == "个人") = true := by decide
example : party_1dfc8830a085_18 true (fun _ => false) = false := by decide
example : party_1dfc8830a085_18 false (fun _ => true) = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第二十条（节选）　单位或个人
列举的两种以上主体身份
-/
def party_1dfc8830a085_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_1dfc8830a085_20 (qualified : Bool) (status : String → Bool) :
    party_1dfc8830a085_20 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_1dfc8830a085_20]
example : party_1dfc8830a085_20 true (fun x => x == "单位") = true := by decide
example : party_1dfc8830a085_20 true (fun x => x == "个人") = true := by decide
example : party_1dfc8830a085_20 true (fun _ => false) = false := by decide
example : party_1dfc8830a085_20 false (fun _ => true) = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第二十一条（节选）　单位或个人
列举的两种以上主体身份
-/
def party_1dfc8830a085_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_1dfc8830a085_21 (qualified : Bool) (status : String → Bool) :
    party_1dfc8830a085_21 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_1dfc8830a085_21]
example : party_1dfc8830a085_21 true (fun x => x == "单位") = true := by decide
example : party_1dfc8830a085_21 true (fun x => x == "个人") = true := by decide
example : party_1dfc8830a085_21 true (fun _ => false) = false := by decide
example : party_1dfc8830a085_21 false (fun _ => true) = false := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第六条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_c61207ddad50_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_c61207ddad50_6 (qualified : Bool) (status : String → Bool) :
    party_c61207ddad50_6 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_c61207ddad50_6]
example : party_c61207ddad50_6 true (fun x => x == "单位") = true := by decide
example : party_c61207ddad50_6 true (fun x => x == "个人") = true := by decide
example : party_c61207ddad50_6 true (fun _ => false) = false := by decide
example : party_c61207ddad50_6 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
