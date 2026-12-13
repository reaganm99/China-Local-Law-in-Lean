import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十九条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_1db3dfbe6d54_29 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_1db3dfbe6d54_29 (qualified : Bool) (status : String → Bool) :
    party_1db3dfbe6d54_29 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_1db3dfbe6d54_29]
example : party_1db3dfbe6d54_29 true (fun x => x == "单位") = true := by decide
example : party_1db3dfbe6d54_29 true (fun x => x == "个人") = true := by decide
example : party_1db3dfbe6d54_29 true (fun _ => false) = false := by decide
example : party_1db3dfbe6d54_29 false (fun _ => true) = false := by decide

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第五十四条（节选）　部门及其工作人员
单位和所属人员的关联身份
-/
def party_486237c3273b_54 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "部门" = true ∨ (status "工作人员" = true ∧ affiliation "部门" = true)))
theorem rule_486237c3273b_54 (qualified : Bool) (status affiliation : String → Bool) :
    party_486237c3273b_54 qualified status affiliation = true ↔ qualified = true ∧ (status "部门" = true ∨ (status "工作人员" = true ∧ affiliation "部门" = true)) := by simp [party_486237c3273b_54]
example : party_486237c3273b_54 true (fun x => x == "工作人员") (fun _ => true) = true := by decide
example : party_486237c3273b_54 true (fun x => x == "工作人员") (fun _ => false) = false := by decide
example : party_486237c3273b_54 true (fun x => x == "部门") (fun _ => false) = true := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十一条（节选）　学校、幼儿园
列举的两种以上主体身份
-/
def party_26f009961dfc_11 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "幼儿园" = true))
theorem rule_26f009961dfc_11 (qualified : Bool) (status : String → Bool) :
    party_26f009961dfc_11 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "幼儿园" = true) := by simp [party_26f009961dfc_11]
example : party_26f009961dfc_11 true (fun x => x == "学校") = true := by decide
example : party_26f009961dfc_11 true (fun x => x == "幼儿园") = true := by decide
example : party_26f009961dfc_11 true (fun _ => false) = false := by decide
example : party_26f009961dfc_11 false (fun _ => true) = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十五条（节选）　单位或者个人
列举的两种以上主体身份
-/
def party_26f009961dfc_25 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_26f009961dfc_25 (qualified : Bool) (status : String → Bool) :
    party_26f009961dfc_25 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_26f009961dfc_25]
example : party_26f009961dfc_25 true (fun x => x == "单位") = true := by decide
example : party_26f009961dfc_25 true (fun x => x == "个人") = true := by decide
example : party_26f009961dfc_25 true (fun _ => false) = false := by decide
example : party_26f009961dfc_25 false (fun _ => true) = false := by decide

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十四条（节选）　学校、幼儿园
列举的两种以上主体身份
-/
def party_7927c0488fde_24 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "学校" = true ∨ status "幼儿园" = true))
theorem rule_7927c0488fde_24 (qualified : Bool) (status : String → Bool) :
    party_7927c0488fde_24 qualified status = true ↔ qualified = true ∧ (status "学校" = true ∨ status "幼儿园" = true) := by simp [party_7927c0488fde_24]
example : party_7927c0488fde_24 true (fun x => x == "学校") = true := by decide
example : party_7927c0488fde_24 true (fun x => x == "幼儿园") = true := by decide
example : party_7927c0488fde_24 true (fun _ => false) = false := by decide
example : party_7927c0488fde_24 false (fun _ => true) = false := by decide

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第九条（节选）　企业事业单位
列举的两种以上主体身份
-/
def party_1563c21dc89d_9 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_1563c21dc89d_9 (qualified : Bool) (status : String → Bool) :
    party_1563c21dc89d_9 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_1563c21dc89d_9]
example : party_1563c21dc89d_9 true (fun x => x == "企业") = true := by decide
example : party_1563c21dc89d_9 true (fun x => x == "事业单位") = true := by decide
example : party_1563c21dc89d_9 true (fun _ => false) = false := by decide
example : party_1563c21dc89d_9 false (fun _ => true) = false := by decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十七条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_031f7a523a6c_47 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_031f7a523a6c_47 (qualified : Bool) (status : String → Bool) :
    party_031f7a523a6c_47 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_031f7a523a6c_47]
example : party_031f7a523a6c_47 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_031f7a523a6c_47 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_031f7a523a6c_47 true (fun _ => false) = false := by decide
example : party_031f7a523a6c_47 false (fun _ => true) = false := by decide

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第十条（节选）　单位和个人
列举的两种以上主体身份
-/
def party_92ca26063da8_10 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_92ca26063da8_10 (qualified : Bool) (status : String → Bool) :
    party_92ca26063da8_10 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_92ca26063da8_10]
example : party_92ca26063da8_10 true (fun x => x == "单位") = true := by decide
example : party_92ca26063da8_10 true (fun x => x == "个人") = true := by decide
example : party_92ca26063da8_10 true (fun _ => false) = false := by decide
example : party_92ca26063da8_10 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
