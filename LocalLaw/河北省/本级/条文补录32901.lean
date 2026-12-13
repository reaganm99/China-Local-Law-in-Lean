import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第十一条（节选）　所属单位
条款指定单位与人员的关系
-/
def linkedEntity_a0f76a8a81c4_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "隶属" = some true)
theorem rule_a0f76a8a81c4_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_a0f76a8a81c4_11 a b category relation = true ↔ category b "单位" = true ∧ relation a b "隶属" = some true := by simp [linkedEntity_a0f76a8a81c4_11]
example : linkedEntity_a0f76a8a81c4_11 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_a0f76a8a81c4_11 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_a0f76a8a81c4_11 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第二十一条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_452f45bcf5e9_21 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_452f45bcf5e9_21 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_452f45bcf5e9_21 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_452f45bcf5e9_21]
example : linkedEntity_452f45bcf5e9_21 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_452f45bcf5e9_21 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_452f45bcf5e9_21 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第三十一条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_452f45bcf5e9_31 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_452f45bcf5e9_31 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_452f45bcf5e9_31 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_452f45bcf5e9_31]
example : linkedEntity_452f45bcf5e9_31 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_452f45bcf5e9_31 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_452f45bcf5e9_31 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第十四条（节选）　本部门
条款指定单位与人员的关系
-/
def linkedEntity_a614a187900b_14 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "本部门" = some true)
theorem rule_a614a187900b_14 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_a614a187900b_14 a b category relation = true ↔ category b "部门" = true ∧ relation a b "本部门" = some true := by simp [linkedEntity_a614a187900b_14]
example : linkedEntity_a614a187900b_14 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_a614a187900b_14 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_a614a187900b_14 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第十四条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_7b8bcce6671f_14 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_7b8bcce6671f_14 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_7b8bcce6671f_14 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_7b8bcce6671f_14]
example : linkedEntity_7b8bcce6671f_14 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_7b8bcce6671f_14 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_7b8bcce6671f_14 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第十五条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_7b8bcce6671f_15 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_7b8bcce6671f_15 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_7b8bcce6671f_15 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_7b8bcce6671f_15]
example : linkedEntity_7b8bcce6671f_15 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_7b8bcce6671f_15 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_7b8bcce6671f_15 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
