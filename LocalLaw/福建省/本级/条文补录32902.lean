import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第五条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_cb1dedc137d1_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_cb1dedc137d1_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_cb1dedc137d1_5 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_cb1dedc137d1_5]
example : linkedEntity_cb1dedc137d1_5 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_cb1dedc137d1_5 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_cb1dedc137d1_5 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第七条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_cb1dedc137d1_7 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_cb1dedc137d1_7 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_cb1dedc137d1_7 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_cb1dedc137d1_7]
example : linkedEntity_cb1dedc137d1_7 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_cb1dedc137d1_7 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_cb1dedc137d1_7 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十三条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_cb1dedc137d1_13 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_cb1dedc137d1_13 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_cb1dedc137d1_13 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_cb1dedc137d1_13]
example : linkedEntity_cb1dedc137d1_13 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_cb1dedc137d1_13 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_cb1dedc137d1_13 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十四条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_cb1dedc137d1_24 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_cb1dedc137d1_24 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_cb1dedc137d1_24 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_cb1dedc137d1_24]
example : linkedEntity_cb1dedc137d1_24 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_cb1dedc137d1_24 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_cb1dedc137d1_24 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第十一条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_6c1afcf18f76_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_6c1afcf18f76_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_6c1afcf18f76_11 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_6c1afcf18f76_11]
example : linkedEntity_6c1afcf18f76_11 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_6c1afcf18f76_11 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_6c1afcf18f76_11 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
