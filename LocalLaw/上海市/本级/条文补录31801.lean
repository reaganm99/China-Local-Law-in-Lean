import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二十三条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_d51453dc2516_23 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_d51453dc2516_23 (qualified : Bool) (status : String → Bool) :
    party_d51453dc2516_23 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_d51453dc2516_23]
example : party_d51453dc2516_23 true (fun x => x == "单位") = true := by decide
example : party_d51453dc2516_23 true (fun x => x == "个人") = true := by decide
example : party_d51453dc2516_23 true (fun _ => false) = false := by decide
example : party_d51453dc2516_23 false (fun _ => true) = false := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第三条（节选）　劳动者与用人单位
列举的两种以上主体身份
-/
def party_0c5515efa38c_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "劳动者" = true ∨ status "用人单位" = true))
theorem rule_0c5515efa38c_3 (qualified : Bool) (status : String → Bool) :
    party_0c5515efa38c_3 qualified status = true ↔ qualified = true ∧ (status "劳动者" = true ∨ status "用人单位" = true) := by simp [party_0c5515efa38c_3]
example : party_0c5515efa38c_3 true (fun x => x == "劳动者") = true := by decide
example : party_0c5515efa38c_3 true (fun x => x == "用人单位") = true := by decide
example : party_0c5515efa38c_3 true (fun _ => false) = false := by decide
example : party_0c5515efa38c_3 false (fun _ => true) = false := by decide

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二条（节选）　组织和个人
列举的两种以上主体身份
-/
def party_e8af45c92c0a_2 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_e8af45c92c0a_2 (qualified : Bool) (status : String → Bool) :
    party_e8af45c92c0a_2 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_e8af45c92c0a_2]
example : party_e8af45c92c0a_2 true (fun x => x == "个人") = true := by decide
example : party_e8af45c92c0a_2 true (fun x => x == "组织") = true := by decide
example : party_e8af45c92c0a_2 true (fun _ => false) = false := by decide
example : party_e8af45c92c0a_2 false (fun _ => true) = false := by decide

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第五条（节选）　单位或个人
列举的两种以上主体身份
-/
def party_9902f1bb7bab_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_9902f1bb7bab_5 (qualified : Bool) (status : String → Bool) :
    party_9902f1bb7bab_5 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_9902f1bb7bab_5]
example : party_9902f1bb7bab_5 true (fun x => x == "单位") = true := by decide
example : party_9902f1bb7bab_5 true (fun x => x == "个人") = true := by decide
example : party_9902f1bb7bab_5 true (fun _ => false) = false := by decide
example : party_9902f1bb7bab_5 false (fun _ => true) = false := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五条（节选）　机关、团体
列举的两种以上主体身份
-/
def party_7fa2c991aff9_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true))
theorem rule_7fa2c991aff9_5 (qualified : Bool) (status : String → Bool) :
    party_7fa2c991aff9_5 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true) := by simp [party_7fa2c991aff9_5]
example : party_7fa2c991aff9_5 true (fun x => x == "机关") = true := by decide
example : party_7fa2c991aff9_5 true (fun x => x == "团体") = true := by decide
example : party_7fa2c991aff9_5 true (fun _ => false) = false := by decide
example : party_7fa2c991aff9_5 false (fun _ => true) = false := by decide

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十七条（节选）　组织或者个人
列举的两种以上主体身份
-/
def party_7e9c7fa3b794_27 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_7e9c7fa3b794_27 (qualified : Bool) (status : String → Bool) :
    party_7e9c7fa3b794_27 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_7e9c7fa3b794_27]
example : party_7e9c7fa3b794_27 true (fun x => x == "个人") = true := by decide
example : party_7e9c7fa3b794_27 true (fun x => x == "组织") = true := by decide
example : party_7e9c7fa3b794_27 true (fun _ => false) = false := by decide
example : party_7e9c7fa3b794_27 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
