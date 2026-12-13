import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第二十三条（节选）　同级财政
本级和同级财政归属
-/
def budgetMatch_73200ebca73d_23 (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "财政" ∧ sameJurisdiction = true)
theorem rule_73200ebca73d_23 (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_73200ebca73d_23 r a k j = true ↔ r = a ∧ k = "财政" ∧ j = true := by simp [budgetMatch_73200ebca73d_23]
example : budgetMatch_73200ebca73d_23 2 2 "财政" true = true := by decide
example : budgetMatch_73200ebca73d_23 2 3 "财政" true = false := by decide
example : budgetMatch_73200ebca73d_23 2 2 "财政" false = false := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第七条（节选）　本级财政
本级和同级财政归属
-/
def budgetMatch_e5d95655f0a8_7 (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "财政" ∧ sameJurisdiction = true)
theorem rule_e5d95655f0a8_7 (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_e5d95655f0a8_7 r a k j = true ↔ r = a ∧ k = "财政" ∧ j = true := by simp [budgetMatch_e5d95655f0a8_7]
example : budgetMatch_e5d95655f0a8_7 2 2 "财政" true = true := by decide
example : budgetMatch_e5d95655f0a8_7 2 3 "财政" true = false := by decide
example : budgetMatch_e5d95655f0a8_7 2 2 "财政" false = false := by decide

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十一条（节选）　本级财政预算
本级和同级财政归属
-/
def budgetMatch_0149c14be79d_21 (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "财政预算" ∧ sameJurisdiction = true)
theorem rule_0149c14be79d_21 (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_0149c14be79d_21 r a k j = true ↔ r = a ∧ k = "财政预算" ∧ j = true := by simp [budgetMatch_0149c14be79d_21]
example : budgetMatch_0149c14be79d_21 2 2 "财政预算" true = true := by decide
example : budgetMatch_0149c14be79d_21 2 3 "财政预算" true = false := by decide
example : budgetMatch_0149c14be79d_21 2 2 "财政预算" false = false := by decide

end LocalLaw.Supplement
