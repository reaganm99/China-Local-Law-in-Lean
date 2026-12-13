import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十二条（节选）　医疗机构及其工作人员
单位和所属人员的关联身份
-/
def party_dd8c7fba045f_32 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "医疗机构" = true ∨ (status "工作人员" = true ∧ affiliation "医疗机构" = true)))
theorem rule_dd8c7fba045f_32 (qualified : Bool) (status affiliation : String → Bool) :
    party_dd8c7fba045f_32 qualified status affiliation = true ↔ qualified = true ∧ (status "医疗机构" = true ∨ (status "工作人员" = true ∧ affiliation "医疗机构" = true)) := by simp [party_dd8c7fba045f_32]
example : party_dd8c7fba045f_32 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_dd8c7fba045f_32 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_dd8c7fba045f_32 true (fun x => x == "医疗机构") (fun _ => false) = true := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十四条（节选）　学校、工作单位
列举的两种以上主体身份
-/
def party_dd8c7fba045f_44 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true))
theorem rule_dd8c7fba045f_44 (qualified : Bool) (status : String → Bool) :
    party_dd8c7fba045f_44 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "工作单位" = true) := by simp [party_dd8c7fba045f_44]
example : party_dd8c7fba045f_44 true (fun x => x == "学校") = true := by decide
example : party_dd8c7fba045f_44 true (fun x => x == "工作单位") = true := by decide
example : party_dd8c7fba045f_44 true (fun _ => false) = false := by decide
example : party_dd8c7fba045f_44 false (fun _ => true) = false := by decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十九条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_00d744c7fbe9_29 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_00d744c7fbe9_29 (qualified : Bool) (status : String → Bool) :
    party_00d744c7fbe9_29 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_00d744c7fbe9_29]
example : party_00d744c7fbe9_29 true (fun x => x == "单位") = true := by decide
example : party_00d744c7fbe9_29 true (fun x => x == "个人") = true := by decide
example : party_00d744c7fbe9_29 true (fun _ => false) = false := by decide
example : party_00d744c7fbe9_29 false (fun _ => true) = false := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第十一条（节选）　居民委员会、村民委员会
列举的两种以上主体身份
-/
def party_1d40a7474914_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true))
theorem rule_1d40a7474914_11 (qualified : Bool) (status : String → Bool) :
    party_1d40a7474914_11 qualified status = true ↔ qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true) := by simp [party_1d40a7474914_11]
example : party_1d40a7474914_11 true (fun x => x == "居民委员会") = true := by decide
example : party_1d40a7474914_11 true (fun x => x == "村民委员会") = true := by decide
example : party_1d40a7474914_11 true (fun _ => false) = false := by decide
example : party_1d40a7474914_11 false (fun _ => true) = false := by decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第三条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_5503d16dbad6_3 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_5503d16dbad6_3 (qualified : Bool) (status : String → Bool) :
    party_5503d16dbad6_3 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_5503d16dbad6_3]
example : party_5503d16dbad6_3 true (fun x => x == "国家机关") = true := by decide
example : party_5503d16dbad6_3 true (fun x => x == "事业单位") = true := by decide
example : party_5503d16dbad6_3 true (fun _ => false) = false := by decide
example : party_5503d16dbad6_3 false (fun _ => true) = false := by decide

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第十条（节选）　机关、团体
列举的两种以上主体身份
-/
def party_04dab6aed38c_10 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true))
theorem rule_04dab6aed38c_10 (qualified : Bool) (status : String → Bool) :
    party_04dab6aed38c_10 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true) := by simp [party_04dab6aed38c_10]
example : party_04dab6aed38c_10 true (fun x => x == "机关") = true := by decide
example : party_04dab6aed38c_10 true (fun x => x == "团体") = true := by decide
example : party_04dab6aed38c_10 true (fun _ => false) = false := by decide
example : party_04dab6aed38c_10 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
