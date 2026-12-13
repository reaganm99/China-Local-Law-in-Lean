import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第十三条（节选）　协调有关部门
有关部门协作的角色与方向
-/
def linkedEntity_6a34983e078d_13 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "协调" = some true)
theorem rule_6a34983e078d_13 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_6a34983e078d_13 a b category relation = true ↔ category b "部门" = true ∧ relation a b "协调" = some true := by simp [linkedEntity_6a34983e078d_13]
example : linkedEntity_6a34983e078d_13 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_6a34983e078d_13 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_6a34983e078d_13 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第五条（节选）　协助有关部门
有关部门协作的角色与方向
-/
def linkedEntity_caba268d0afc_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "协助" = some true)
theorem rule_caba268d0afc_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_caba268d0afc_5 a b category relation = true ↔ category b "部门" = true ∧ relation a b "协助" = some true := by simp [linkedEntity_caba268d0afc_5]
example : linkedEntity_caba268d0afc_5 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_caba268d0afc_5 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_caba268d0afc_5 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第十七条（节选）　督促有关部门
有关部门协作的角色与方向
-/
def linkedEntity_8d80eb2d91e9_17 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "督促" = some true)
theorem rule_8d80eb2d91e9_17 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_8d80eb2d91e9_17 a b category relation = true ↔ category b "部门" = true ∧ relation a b "督促" = some true := by simp [linkedEntity_8d80eb2d91e9_17]
example : linkedEntity_8d80eb2d91e9_17 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_8d80eb2d91e9_17 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_8d80eb2d91e9_17 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
