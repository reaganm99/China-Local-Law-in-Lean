import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第二十三条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_df76a975640b_23 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_df76a975640b_23 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_df76a975640b_23 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_df76a975640b_23]
example : linkedEntity_df76a975640b_23 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_df76a975640b_23 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_df76a975640b_23 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第二十条（节选）　所在企业
条款指定单位与人员的关系
-/
def linkedEntity_dbcb42a5546b_20 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "企业" = true ∧ relation a b "归属" = some true)
theorem rule_dbcb42a5546b_20 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_dbcb42a5546b_20 a b category relation = true ↔ category b "企业" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_dbcb42a5546b_20]
example : linkedEntity_dbcb42a5546b_20 2 3 (fun _ t => t == "企业") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_dbcb42a5546b_20 3 2 (fun _ t => t == "企业") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_dbcb42a5546b_20 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第九条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_94404d7f15c9_9 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_94404d7f15c9_9 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_94404d7f15c9_9 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_94404d7f15c9_9]
example : linkedEntity_94404d7f15c9_9 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_94404d7f15c9_9 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_94404d7f15c9_9 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
