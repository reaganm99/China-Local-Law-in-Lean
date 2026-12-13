import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_4291c2ce2b84_10 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_4291c2ce2b84_10 (qualified : Bool) (status : String → Bool) :
    party_4291c2ce2b84_10 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_4291c2ce2b84_10]
example : party_4291c2ce2b84_10 true (fun x => x == "单位") = true := by decide
example : party_4291c2ce2b84_10 true (fun x => x == "个人") = true := by decide
example : party_4291c2ce2b84_10 true (fun _ => false) = false := by decide
example : party_4291c2ce2b84_10 false (fun _ => true) = false := by decide

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第四条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_0df572eb6a0a_4 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_0df572eb6a0a_4 (qualified : Bool) (status : String → Bool) :
    party_0df572eb6a0a_4 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_0df572eb6a0a_4]
example : party_0df572eb6a0a_4 true (fun x => x == "单位") = true := by decide
example : party_0df572eb6a0a_4 true (fun x => x == "个人") = true := by decide
example : party_0df572eb6a0a_4 true (fun _ => false) = false := by decide
example : party_0df572eb6a0a_4 false (fun _ => true) = false := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十条（节选）　机关、团体
列举的两种以上主体身份
-/
def party_3cb78e362f64_20 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true))
theorem rule_3cb78e362f64_20 (qualified : Bool) (status : String → Bool) :
    party_3cb78e362f64_20 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true) := by simp [party_3cb78e362f64_20]
example : party_3cb78e362f64_20 true (fun x => x == "机关") = true := by decide
example : party_3cb78e362f64_20 true (fun x => x == "团体") = true := by decide
example : party_3cb78e362f64_20 true (fun _ => false) = false := by decide
example : party_3cb78e362f64_20 false (fun _ => true) = false := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三十八条（节选）　机关、团体、企业、事业单位
列举的两种以上主体身份
-/
def party_3cb78e362f64_38 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true))
theorem rule_3cb78e362f64_38 (qualified : Bool) (status : String → Bool) :
    party_3cb78e362f64_38 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true) := by simp [party_3cb78e362f64_38]
example : party_3cb78e362f64_38 true (fun x => x == "机关") = true := by decide
example : party_3cb78e362f64_38 true (fun x => x == "事业单位") = true := by decide
example : party_3cb78e362f64_38 true (fun _ => false) = false := by decide
example : party_3cb78e362f64_38 false (fun _ => true) = false := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第四十条（节选）　任何组织或者个人
列举的两种以上主体身份
-/
def party_38e54e2cbd06_40 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "个人" = true ∨ status "组织" = true))
theorem rule_38e54e2cbd06_40 (qualified : Bool) (status : String → Bool) :
    party_38e54e2cbd06_40 qualified status = true ↔ qualified = true ∧ (status "个人" = true ∨ status "组织" = true) := by simp [party_38e54e2cbd06_40]
example : party_38e54e2cbd06_40 true (fun x => x == "个人") = true := by decide
example : party_38e54e2cbd06_40 true (fun x => x == "组织") = true := by decide
example : party_38e54e2cbd06_40 true (fun _ => false) = false := by decide
example : party_38e54e2cbd06_40 false (fun _ => true) = false := by decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第四十二条（节选）　父母或其他监护人
列举的两种以上主体身份
-/
def party_32b7abce4e02_42 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true))
theorem rule_32b7abce4e02_42 (qualified : Bool) (status : String → Bool) :
    party_32b7abce4e02_42 qualified status = true ↔ qualified = true ∧ (status "父母" = true ∨ status "其他监护人" = true) := by simp [party_32b7abce4e02_42]
example : party_32b7abce4e02_42 true (fun x => x == "父母") = true := by decide
example : party_32b7abce4e02_42 true (fun x => x == "其他监护人") = true := by decide
example : party_32b7abce4e02_42 true (fun _ => false) = false := by decide
example : party_32b7abce4e02_42 false (fun _ => true) = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第十二条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_ba49bb382bdf_12 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_ba49bb382bdf_12 (qualified : Bool) (status : String → Bool) :
    party_ba49bb382bdf_12 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_ba49bb382bdf_12]
example : party_ba49bb382bdf_12 true (fun x => x == "单位") = true := by decide
example : party_ba49bb382bdf_12 true (fun x => x == "个人") = true := by decide
example : party_ba49bb382bdf_12 true (fun _ => false) = false := by decide
example : party_ba49bb382bdf_12 false (fun _ => true) = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第十七条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_ba49bb382bdf_17 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_ba49bb382bdf_17 (qualified : Bool) (status : String → Bool) :
    party_ba49bb382bdf_17 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_ba49bb382bdf_17]
example : party_ba49bb382bdf_17 true (fun x => x == "单位") = true := by decide
example : party_ba49bb382bdf_17 true (fun x => x == "个人") = true := by decide
example : party_ba49bb382bdf_17 true (fun _ => false) = false := by decide
example : party_ba49bb382bdf_17 false (fun _ => true) = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十一条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_ba49bb382bdf_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_ba49bb382bdf_21 (qualified : Bool) (status : String → Bool) :
    party_ba49bb382bdf_21 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_ba49bb382bdf_21]
example : party_ba49bb382bdf_21 true (fun x => x == "单位") = true := by decide
example : party_ba49bb382bdf_21 true (fun x => x == "个人") = true := by decide
example : party_ba49bb382bdf_21 true (fun _ => false) = false := by decide
example : party_ba49bb382bdf_21 false (fun _ => true) = false := by decide

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第六条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_8db6c6f9919e_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_8db6c6f9919e_6 (qualified : Bool) (status : String → Bool) :
    party_8db6c6f9919e_6 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_8db6c6f9919e_6]
example : party_8db6c6f9919e_6 true (fun x => x == "单位") = true := by decide
example : party_8db6c6f9919e_6 true (fun x => x == "个人") = true := by decide
example : party_8db6c6f9919e_6 true (fun _ => false) = false := by decide
example : party_8db6c6f9919e_6 false (fun _ => true) = false := by decide

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第二十一条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_7035628d2f11_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_7035628d2f11_21 (qualified : Bool) (status : String → Bool) :
    party_7035628d2f11_21 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_7035628d2f11_21]
example : party_7035628d2f11_21 true (fun x => x == "单位") = true := by decide
example : party_7035628d2f11_21 true (fun x => x == "个人") = true := by decide
example : party_7035628d2f11_21 true (fun _ => false) = false := by decide
example : party_7035628d2f11_21 false (fun _ => true) = false := by decide

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第十八条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_c65493e8105c_18 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_c65493e8105c_18 (qualified : Bool) (status : String → Bool) :
    party_c65493e8105c_18 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_c65493e8105c_18]
example : party_c65493e8105c_18 true (fun x => x == "企业") = true := by decide
example : party_c65493e8105c_18 true (fun x => x == "事业单位") = true := by decide
example : party_c65493e8105c_18 true (fun _ => false) = false := by decide
example : party_c65493e8105c_18 false (fun _ => true) = false := by decide

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第二十九条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_edb296c1ed6e_29 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_edb296c1ed6e_29 (qualified : Bool) (status : String → Bool) :
    party_edb296c1ed6e_29 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_edb296c1ed6e_29]
example : party_edb296c1ed6e_29 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_edb296c1ed6e_29 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_edb296c1ed6e_29 true (fun _ => false) = false := by decide
example : party_edb296c1ed6e_29 false (fun _ => true) = false := by decide

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第八条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_b37d833d52df_8 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_b37d833d52df_8 (qualified : Bool) (status : String → Bool) :
    party_b37d833d52df_8 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_b37d833d52df_8]
example : party_b37d833d52df_8 true (fun x => x == "单位") = true := by decide
example : party_b37d833d52df_8 true (fun x => x == "个人") = true := by decide
example : party_b37d833d52df_8 true (fun _ => false) = false := by decide
example : party_b37d833d52df_8 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
