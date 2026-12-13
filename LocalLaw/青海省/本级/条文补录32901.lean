import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第五条（节选）　本级财政预算
本级和同级财政归属
-/
def budgetMatch_9b97a36c3f65_5 (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "财政预算" ∧ sameJurisdiction = true)
theorem rule_9b97a36c3f65_5 (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_9b97a36c3f65_5 r a k j = true ↔ r = a ∧ k = "财政预算" ∧ j = true := by simp [budgetMatch_9b97a36c3f65_5]
example : budgetMatch_9b97a36c3f65_5 2 2 "财政预算" true = true := by decide
example : budgetMatch_9b97a36c3f65_5 2 3 "财政预算" true = false := by decide
example : budgetMatch_9b97a36c3f65_5 2 2 "财政预算" false = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第三十五条（节选）　本级财政预算
本级和同级财政归属
-/
def budgetMatch_36f94840e319_35 (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "财政预算" ∧ sameJurisdiction = true)
theorem rule_36f94840e319_35 (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_36f94840e319_35 r a k j = true ↔ r = a ∧ k = "财政预算" ∧ j = true := by simp [budgetMatch_36f94840e319_35]
example : budgetMatch_36f94840e319_35 2 2 "财政预算" true = true := by decide
example : budgetMatch_36f94840e319_35 2 3 "财政预算" true = false := by decide
example : budgetMatch_36f94840e319_35 2 2 "财政预算" false = false := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第四十四条（节选）　同级财政预算
本级和同级财政归属
-/
def budgetMatch_dc3f6704bba5_44 (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "财政预算" ∧ sameJurisdiction = true)
theorem rule_dc3f6704bba5_44 (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_dc3f6704bba5_44 r a k j = true ↔ r = a ∧ k = "财政预算" ∧ j = true := by simp [budgetMatch_dc3f6704bba5_44]
example : budgetMatch_dc3f6704bba5_44 2 2 "财政预算" true = true := by decide
example : budgetMatch_dc3f6704bba5_44 2 3 "财政预算" true = false := by decide
example : budgetMatch_dc3f6704bba5_44 2 2 "财政预算" false = false := by decide

end LocalLaw.Supplement
