import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第十六条（节选）　企事业单位
列举的两种以上主体身份
-/
def party_53433dbe71d5_16 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true))
theorem rule_53433dbe71d5_16 (qualified : Bool) (status : String → Bool) :
    party_53433dbe71d5_16 qualified status = true ↔ qualified = true ∧ (status "企业" = true ∨ status "事业单位" = true) := by simp [party_53433dbe71d5_16]
example : party_53433dbe71d5_16 true (fun x => x == "企业") = true := by decide
example : party_53433dbe71d5_16 true (fun x => x == "事业单位") = true := by decide
example : party_53433dbe71d5_16 true (fun _ => false) = false := by decide
example : party_53433dbe71d5_16 false (fun _ => true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第六条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_5696afbbb09f_6 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_5696afbbb09f_6 (qualified : Bool) (status : String → Bool) :
    party_5696afbbb09f_6 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_5696afbbb09f_6]
example : party_5696afbbb09f_6 true (fun x => x == "单位") = true := by decide
example : party_5696afbbb09f_6 true (fun x => x == "个人") = true := by decide
example : party_5696afbbb09f_6 true (fun _ => false) = false := by decide
example : party_5696afbbb09f_6 false (fun _ => true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十三条（节选）　单位或个人
列举的两种以上主体身份
-/
def party_5696afbbb09f_23 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_5696afbbb09f_23 (qualified : Bool) (status : String → Bool) :
    party_5696afbbb09f_23 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_5696afbbb09f_23]
example : party_5696afbbb09f_23 true (fun x => x == "单位") = true := by decide
example : party_5696afbbb09f_23 true (fun x => x == "个人") = true := by decide
example : party_5696afbbb09f_23 true (fun _ => false) = false := by decide
example : party_5696afbbb09f_23 false (fun _ => true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十五条（节选）　机关、团体
列举的两种以上主体身份
-/
def party_e68acf1bd3be_35 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "机关" = true ∨ status "团体" = true))
theorem rule_e68acf1bd3be_35 (qualified : Bool) (status : String → Bool) :
    party_e68acf1bd3be_35 qualified status = true ↔ qualified = true ∧ (status "机关" = true ∨ status "团体" = true) := by simp [party_e68acf1bd3be_35]
example : party_e68acf1bd3be_35 true (fun x => x == "机关") = true := by decide
example : party_e68acf1bd3be_35 true (fun x => x == "团体") = true := by decide
example : party_e68acf1bd3be_35 true (fun _ => false) = false := by decide
example : party_e68acf1bd3be_35 false (fun _ => true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第六十二条（节选）　直接负责的主管人员和其他直接责任人员
列举的两种以上主体身份
-/
def party_e68acf1bd3be_62 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true))
theorem rule_e68acf1bd3be_62 (qualified : Bool) (status : String → Bool) :
    party_e68acf1bd3be_62 qualified status = true ↔ qualified = true ∧ (status "直接负责的主管人员" = true ∨ status "其他直接责任人员" = true) := by simp [party_e68acf1bd3be_62]
example : party_e68acf1bd3be_62 true (fun x => x == "直接负责的主管人员") = true := by decide
example : party_e68acf1bd3be_62 true (fun x => x == "其他直接责任人员") = true := by decide
example : party_e68acf1bd3be_62 true (fun _ => false) = false := by decide
example : party_e68acf1bd3be_62 false (fun _ => true) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十七条（节选）　单位、个人
列举的两种以上主体身份
-/
def party_b385f943b587_17 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_b385f943b587_17 (qualified : Bool) (status : String → Bool) :
    party_b385f943b587_17 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_b385f943b587_17]
example : party_b385f943b587_17 true (fun x => x == "单位") = true := by decide
example : party_b385f943b587_17 true (fun x => x == "个人") = true := by decide
example : party_b385f943b587_17 true (fun _ => false) = false := by decide
example : party_b385f943b587_17 false (fun _ => true) = false := by decide

end LocalLaw.Supplement
