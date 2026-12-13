import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十条（节选）　国家机关、事业单位
列举的两种以上主体身份
-/
def party_530fdc978db8_10 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true))
theorem rule_530fdc978db8_10 (qualified : Bool) (status : String → Bool) :
    party_530fdc978db8_10 qualified status = true ↔ qualified = true ∧ (status "国家机关" = true ∨ status "事业单位" = true) := by simp [party_530fdc978db8_10]
example : party_530fdc978db8_10 true (fun x => x == "国家机关") = true := by decide
example : party_530fdc978db8_10 true (fun x => x == "事业单位") = true := by decide
example : party_530fdc978db8_10 true (fun _ => false) = false := by decide
example : party_530fdc978db8_10 false (fun _ => true) = false := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二十二条（节选）　村民委员会、居民委员会
列举的两种以上主体身份
-/
def party_758e72528b0c_22 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true))
theorem rule_758e72528b0c_22 (qualified : Bool) (status : String → Bool) :
    party_758e72528b0c_22 qualified status = true ↔ qualified = true ∧ (status "居民委员会" = true ∨ status "村民委员会" = true) := by simp [party_758e72528b0c_22]
example : party_758e72528b0c_22 true (fun x => x == "居民委员会") = true := by decide
example : party_758e72528b0c_22 true (fun x => x == "村民委员会") = true := by decide
example : party_758e72528b0c_22 true (fun _ => false) = false := by decide
example : party_758e72528b0c_22 false (fun _ => true) = false := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十条（节选）　任何单位和个人
列举的两种以上主体身份
-/
def party_a62c00e7ea04_10 (qualified : Bool) (status : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "单位" = true ∨ status "个人" = true))
theorem rule_a62c00e7ea04_10 (qualified : Bool) (status : String → Bool) :
    party_a62c00e7ea04_10 qualified status = true ↔ qualified = true ∧ (status "单位" = true ∨ status "个人" = true) := by simp [party_a62c00e7ea04_10]
example : party_a62c00e7ea04_10 true (fun x => x == "单位") = true := by decide
example : party_a62c00e7ea04_10 true (fun x => x == "个人") = true := by decide
example : party_a62c00e7ea04_10 true (fun _ => false) = false := by decide
example : party_a62c00e7ea04_10 false (fun _ => true) = false := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第五十条（节选）　邮政企业及其从业人员
单位和所属人员的关联身份
-/
def party_0d2d1d5d9e34_50 (qualified : Bool) (status affiliation : String → Bool) : Bool :=
  decide (qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)))
theorem rule_0d2d1d5d9e34_50 (qualified : Bool) (status affiliation : String → Bool) :
    party_0d2d1d5d9e34_50 qualified status affiliation = true ↔ qualified = true ∧ (status "邮政企业" = true ∨ (status "从业人员" = true ∧ affiliation "邮政企业" = true)) := by simp [party_0d2d1d5d9e34_50]
example : party_0d2d1d5d9e34_50 true (fun x => x == "从业人员") (fun _ => true) = true := by decide
example : party_0d2d1d5d9e34_50 true (fun x => x == "从业人员") (fun _ => false) = false := by decide
example : party_0d2d1d5d9e34_50 true (fun x => x == "邮政企业") (fun _ => false) = true := by decide

end LocalLaw.Supplement
