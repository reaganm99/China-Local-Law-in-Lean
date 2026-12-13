import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十一条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_b22d08aeb300_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_b22d08aeb300_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_b22d08aeb300_11 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_b22d08aeb300_11]
example : linkedEntity_b22d08aeb300_11 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_b22d08aeb300_11 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_b22d08aeb300_11 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第二十四条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_b22d08aeb300_24 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_b22d08aeb300_24 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_b22d08aeb300_24 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_b22d08aeb300_24]
example : linkedEntity_b22d08aeb300_24 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_b22d08aeb300_24 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_b22d08aeb300_24 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第四十二条（节选）　工作单位
条款指定单位与人员的关系
-/
def linkedEntity_169c35ea7c19_42 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "工作关系" = some true)
theorem rule_169c35ea7c19_42 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_169c35ea7c19_42 a b category relation = true ↔ category b "单位" = true ∧ relation a b "工作关系" = some true := by simp [linkedEntity_169c35ea7c19_42]
example : linkedEntity_169c35ea7c19_42 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_169c35ea7c19_42 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_169c35ea7c19_42 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第二十八条（节选）　本系统
条款指定单位与人员的关系
-/
def linkedEntity_d16edf810fe1_28 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "系统" = true ∧ relation a b "本系统" = some true)
theorem rule_d16edf810fe1_28 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_d16edf810fe1_28 a b category relation = true ↔ category b "系统" = true ∧ relation a b "本系统" = some true := by simp [linkedEntity_d16edf810fe1_28]
example : linkedEntity_d16edf810fe1_28 2 3 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_d16edf810fe1_28 3 2 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_d16edf810fe1_28 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
