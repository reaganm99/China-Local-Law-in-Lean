import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第六条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_02d3bc83e797_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_02d3bc83e797_6 (qualified : Bool) (status : String → Bool) :
    party_02d3bc83e797_6 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_02d3bc83e797_6]
example : party_02d3bc83e797_6 true (fun x => x == "单位") = true := by decide
example : party_02d3bc83e797_6 true (fun x => x == "个人") = true := by decide
example : party_02d3bc83e797_6 true (fun _ => false) = false := by decide
example : party_02d3bc83e797_6 false (fun _ => true) = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第九条（节选）　机关、团体、企业事业单位
列举的两种以上主体身份
-/
def party_42a50e4b00ba_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true))
theorem rule_42a50e4b00ba_9 (qualified : Bool) (status : String → Bool) :
    party_42a50e4b00ba_9 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true) := by simp [party_42a50e4b00ba_9]
example : party_42a50e4b00ba_9 true (fun x => x == "机关") = true := by decide
example : party_42a50e4b00ba_9 true (fun x => x == "事业单位") = true := by decide
example : party_42a50e4b00ba_9 true (fun _ => false) = false := by decide
example : party_42a50e4b00ba_9 false (fun _ => true) = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二十一条（节选）　机关、团体、企业事业单位
列举的两种以上主体身份
-/
def party_42a50e4b00ba_21 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true))
theorem rule_42a50e4b00ba_21 (qualified : Bool) (status : String → Bool) :
    party_42a50e4b00ba_21 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true ∨ status "企业" = true ∨ status "事业单位" = true) := by simp [party_42a50e4b00ba_21]
example : party_42a50e4b00ba_21 true (fun x => x == "机关") = true := by decide
example : party_42a50e4b00ba_21 true (fun x => x == "事业单位") = true := by decide
example : party_42a50e4b00ba_21 true (fun _ => false) = false := by decide
example : party_42a50e4b00ba_21 false (fun _ => true) = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第四十八条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_42a50e4b00ba_48 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_42a50e4b00ba_48 (qualified : Bool) (status : String → Bool) :
    party_42a50e4b00ba_48 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_42a50e4b00ba_48]
example : party_42a50e4b00ba_48 true (fun x => x == "单位") = true := by decide
example : party_42a50e4b00ba_48 true (fun x => x == "个人") = true := by decide
example : party_42a50e4b00ba_48 true (fun _ => false) = false := by decide
example : party_42a50e4b00ba_48 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
