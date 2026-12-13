import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第五条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_ee848b5b04cf_5 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_ee848b5b04cf_5 (qualified : Bool) (status : String → Bool) :
    party_ee848b5b04cf_5 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_ee848b5b04cf_5]
example : party_ee848b5b04cf_5 true (fun x => x == "单位") = true := by decide
example : party_ee848b5b04cf_5 true (fun x => x == "个人") = true := by decide
example : party_ee848b5b04cf_5 true (fun _ => false) = false := by decide
example : party_ee848b5b04cf_5 false (fun _ => true) = false := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第二十九条（节选）　法定代表人、主要负责人
列举的两种以上主体身份
-/
def party_bc12a371715c_29 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true))
theorem rule_bc12a371715c_29 (qualified : Bool) (status : String → Bool) :
    party_bc12a371715c_29 qualified status = true ↔ qualified = true ∧ (status "法定代表人" = true ∨ status "主要负责人" = true) := by simp [party_bc12a371715c_29]
example : party_bc12a371715c_29 true (fun x => x == "法定代表人") = true := by decide
example : party_bc12a371715c_29 true (fun x => x == "主要负责人") = true := by decide
example : party_bc12a371715c_29 true (fun _ => false) = false := by decide
example : party_bc12a371715c_29 false (fun _ => true) = false := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第四十三条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_1a1749b365d1_43 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_1a1749b365d1_43 (qualified : Bool) (status : String → Bool) :
    party_1a1749b365d1_43 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_1a1749b365d1_43]
example : party_1a1749b365d1_43 true (fun x => x == "企业") = true := by decide
example : party_1a1749b365d1_43 true (fun x => x == "事业单位") = true := by decide
example : party_1a1749b365d1_43 true (fun _ => false) = false := by decide
example : party_1a1749b365d1_43 false (fun _ => true) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第三十三条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_ffc39548f648_33 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_ffc39548f648_33 (qualified : Bool) (status : String → Bool) :
    party_ffc39548f648_33 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_ffc39548f648_33]
example : party_ffc39548f648_33 true (fun x => x == "单位") = true := by decide
example : party_ffc39548f648_33 true (fun x => x == "个人") = true := by decide
example : party_ffc39548f648_33 true (fun _ => false) = false := by decide
example : party_ffc39548f648_33 false (fun _ => true) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第四十条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_ffc39548f648_40 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_ffc39548f648_40 (qualified : Bool) (status : String → Bool) :
    party_ffc39548f648_40 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_ffc39548f648_40]
example : party_ffc39548f648_40 true (fun x => x == "单位") = true := by decide
example : party_ffc39548f648_40 true (fun x => x == "个人") = true := by decide
example : party_ffc39548f648_40 true (fun _ => false) = false := by decide
example : party_ffc39548f648_40 false (fun _ => true) = false := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十六条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_9a527fc6e3f4_26 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_9a527fc6e3f4_26 (qualified : Bool) (status : String → Bool) :
    party_9a527fc6e3f4_26 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_9a527fc6e3f4_26]
example : party_9a527fc6e3f4_26 true (fun x => x == "单位") = true := by decide
example : party_9a527fc6e3f4_26 true (fun x => x == "个人") = true := by decide
example : party_9a527fc6e3f4_26 true (fun _ => false) = false := by decide
example : party_9a527fc6e3f4_26 false (fun _ => true) = false := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第四十四条（节选）　有关部门及其工作人员
单位和所属人员的关联身份
-/
def party_ff0f08617738_44 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "有关部门" = true ∨ (status "工作人员" = true ∧ affiliation "有关部门" = true)))
theorem rule_ff0f08617738_44 (qualified : Bool) (status affiliation : String → Bool) :
    party_ff0f08617738_44 qualified status affiliation = true ↔ qualified = true ∧ (status "有关部门" = true ∨ (status "工作人员" = true ∧ affiliation "有关部门" = true)) := by simp [party_ff0f08617738_44]
example : party_ff0f08617738_44 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_ff0f08617738_44 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_ff0f08617738_44 true (fun x => x == "有关部门") (fun _ => false) = true := by decide

end LocalLaw.Supplement
