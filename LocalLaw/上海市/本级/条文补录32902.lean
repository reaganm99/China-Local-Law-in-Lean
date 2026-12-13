import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第二十一条（节选）　协调有关部门
有关部门协作的角色与方向
-/
def linkedEntity_0da91c4e8402_21 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "协调" = some true)
theorem rule_0da91c4e8402_21 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_0da91c4e8402_21 a b category relation = true ↔ category b "部门" = true ∧ relation a b "协调" = some true := by simp [linkedEntity_0da91c4e8402_21]
example : linkedEntity_0da91c4e8402_21 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_0da91c4e8402_21 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_0da91c4e8402_21 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第二十二条（节选）　协调有关部门
有关部门协作的角色与方向
-/
def linkedEntity_0da91c4e8402_22 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "协调" = some true)
theorem rule_0da91c4e8402_22 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_0da91c4e8402_22 a b category relation = true ↔ category b "部门" = true ∧ relation a b "协调" = some true := by simp [linkedEntity_0da91c4e8402_22]
example : linkedEntity_0da91c4e8402_22 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_0da91c4e8402_22 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_0da91c4e8402_22 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第二十五条（节选）　会同相关部门
有关部门协作的角色与方向
-/
def linkedEntity_0da91c4e8402_25 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (a ≠ b ∧ category b "部门" = true ∧ relation a b "会同" = some true)
theorem rule_0da91c4e8402_25 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_0da91c4e8402_25 a b category relation = true ↔ a ≠ b ∧ category b "部门" = true ∧ relation a b "会同" = some true := by simp [linkedEntity_0da91c4e8402_25]
example : linkedEntity_0da91c4e8402_25 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_0da91c4e8402_25 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_0da91c4e8402_25 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
