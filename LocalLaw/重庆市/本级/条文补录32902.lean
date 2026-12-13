import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第二十八条（节选）　协调有关部门
有关部门协作的角色与方向
-/
def linkedEntity_ea413b64fcc3_28 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "协调" = some true)
theorem rule_ea413b64fcc3_28 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_ea413b64fcc3_28 a b category relation = true ↔ category b "部门" = true ∧ relation a b "协调" = some true := by simp [linkedEntity_ea413b64fcc3_28]
example : linkedEntity_ea413b64fcc3_28 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_ea413b64fcc3_28 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_ea413b64fcc3_28 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第二十九条（节选）　会同有关部门
有关部门协作的角色与方向
-/
def linkedEntity_ea413b64fcc3_29 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (a ≠ b ∧ category b "部门" = true ∧ relation a b "会同" = some true)
theorem rule_ea413b64fcc3_29 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_ea413b64fcc3_29 a b category relation = true ↔ a ≠ b ∧ category b "部门" = true ∧ relation a b "会同" = some true := by simp [linkedEntity_ea413b64fcc3_29]
example : linkedEntity_ea413b64fcc3_29 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_ea413b64fcc3_29 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_ea413b64fcc3_29 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十三条（节选）　督促有关部门
有关部门协作的角色与方向
-/
def linkedEntity_bbaa37f8d789_33 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "督促" = some true)
theorem rule_bbaa37f8d789_33 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_bbaa37f8d789_33 a b category relation = true ↔ category b "部门" = true ∧ relation a b "督促" = some true := by simp [linkedEntity_bbaa37f8d789_33]
example : linkedEntity_bbaa37f8d789_33 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_bbaa37f8d789_33 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_bbaa37f8d789_33 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第十二条（节选）　会同有关部门
有关部门协作的角色与方向
-/
def linkedEntity_dd5608711513_12 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (a ≠ b ∧ category b "部门" = true ∧ relation a b "会同" = some true)
theorem rule_dd5608711513_12 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_dd5608711513_12 a b category relation = true ↔ a ≠ b ∧ category b "部门" = true ∧ relation a b "会同" = some true := by simp [linkedEntity_dd5608711513_12]
example : linkedEntity_dd5608711513_12 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_dd5608711513_12 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_dd5608711513_12 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
