import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第二十八条（节选）　同级财政
本级和同级财政归属
-/
def budgetMatch_bf2ee9bb75b2_28 (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "财政" ∧ sameJurisdiction = true)
theorem rule_bf2ee9bb75b2_28 (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_bf2ee9bb75b2_28 r a k j = true ↔ r = a ∧ k = "财政" ∧ j = true := by simp [budgetMatch_bf2ee9bb75b2_28]
example : budgetMatch_bf2ee9bb75b2_28 2 2 "财政" true = true := by decide
example : budgetMatch_bf2ee9bb75b2_28 2 3 "财政" true = false := by decide
example : budgetMatch_bf2ee9bb75b2_28 2 2 "财政" false = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十六条（节选）　同级财政预算
本级和同级财政归属
-/
def budgetMatch_fdfd2162f3a1_26 (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "财政预算" ∧ sameJurisdiction = true)
theorem rule_fdfd2162f3a1_26 (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_fdfd2162f3a1_26 r a k j = true ↔ r = a ∧ k = "财政预算" ∧ j = true := by simp [budgetMatch_fdfd2162f3a1_26]
example : budgetMatch_fdfd2162f3a1_26 2 2 "财政预算" true = true := by decide
example : budgetMatch_fdfd2162f3a1_26 2 3 "财政预算" true = false := by decide
example : budgetMatch_fdfd2162f3a1_26 2 2 "财政预算" false = false := by decide

end LocalLaw.Supplement
