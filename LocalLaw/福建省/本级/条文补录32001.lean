import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第四条（节选）　任何组织和个人
列举的两种以上主体身份
-/
def party_2dcc2e042df1_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_2dcc2e042df1_4 (qualified : Bool) (status : String → Bool) :
    party_2dcc2e042df1_4 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_2dcc2e042df1_4]
example : party_2dcc2e042df1_4 true (fun x => x == "个人") = true := by decide
example : party_2dcc2e042df1_4 true (fun x => x == "组织") = true := by decide
example : party_2dcc2e042df1_4 true (fun _ => false) = false := by decide
example : party_2dcc2e042df1_4 false (fun _ => true) = false := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第二十一条（节选）　单位、个人
列举的两种以上主体身份
-/
def party_2dcc2e042df1_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_2dcc2e042df1_21 (qualified : Bool) (status : String → Bool) :
    party_2dcc2e042df1_21 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_2dcc2e042df1_21]
example : party_2dcc2e042df1_21 true (fun x => x == "单位") = true := by decide
example : party_2dcc2e042df1_21 true (fun x => x == "个人") = true := by decide
example : party_2dcc2e042df1_21 true (fun _ => false) = false := by decide
example : party_2dcc2e042df1_21 false (fun _ => true) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三条（节选）　个人和组织
列举的两种以上主体身份
-/
def party_d97fede34703_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_d97fede34703_3 (qualified : Bool) (status : String → Bool) :
    party_d97fede34703_3 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_d97fede34703_3]
example : party_d97fede34703_3 true (fun x => x == "个人") = true := by decide
example : party_d97fede34703_3 true (fun x => x == "组织") = true := by decide
example : party_d97fede34703_3 true (fun _ => false) = false := by decide
example : party_d97fede34703_3 false (fun _ => true) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十九条（节选）　个人和组织
列举的两种以上主体身份
-/
def party_d97fede34703_39 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_d97fede34703_39 (qualified : Bool) (status : String → Bool) :
    party_d97fede34703_39 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_d97fede34703_39]
example : party_d97fede34703_39 true (fun x => x == "个人") = true := by decide
example : party_d97fede34703_39 true (fun x => x == "组织") = true := by decide
example : party_d97fede34703_39 true (fun _ => false) = false := by decide
example : party_d97fede34703_39 false (fun _ => true) = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第三十四条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_d3a595e3c30e_34 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_d3a595e3c30e_34 (qualified : Bool) (status : String → Bool) :
    party_d3a595e3c30e_34 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_d3a595e3c30e_34]
example : party_d3a595e3c30e_34 true (fun x => x == "企业") = true := by decide
example : party_d3a595e3c30e_34 true (fun x => x == "事业单位") = true := by decide
example : party_d3a595e3c30e_34 true (fun _ => false) = false := by decide
example : party_d3a595e3c30e_34 false (fun _ => true) = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第五十三条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_d3a595e3c30e_53 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_d3a595e3c30e_53 (qualified : Bool) (status : String → Bool) :
    party_d3a595e3c30e_53 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_d3a595e3c30e_53]
example : party_d3a595e3c30e_53 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_d3a595e3c30e_53 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_d3a595e3c30e_53 true (fun _ => false) = false := by decide
example : party_d3a595e3c30e_53 false (fun _ => true) = false := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第十七条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_05f9d2d1a38a_17 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_05f9d2d1a38a_17 (qualified : Bool) (status : String → Bool) :
    party_05f9d2d1a38a_17 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_05f9d2d1a38a_17]
example : party_05f9d2d1a38a_17 true (fun x => x == "国家机关") = true := by decide
example : party_05f9d2d1a38a_17 true (fun x => x == "事业单位") = true := by decide
example : party_05f9d2d1a38a_17 true (fun _ => false) = false := by decide
example : party_05f9d2d1a38a_17 false (fun _ => true) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四十六条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_9a3a72d2880f_46 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_9a3a72d2880f_46 (qualified : Bool) (status : String → Bool) :
    party_9a3a72d2880f_46 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_9a3a72d2880f_46]
example : party_9a3a72d2880f_46 true (fun x => x == "单位") = true := by decide
example : party_9a3a72d2880f_46 true (fun x => x == "个人") = true := by decide
example : party_9a3a72d2880f_46 true (fun _ => false) = false := by decide
example : party_9a3a72d2880f_46 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
