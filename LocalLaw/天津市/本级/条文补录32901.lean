import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第十八条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_545467a8a381_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_545467a8a381_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_545467a8a381_18 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_545467a8a381_18]
example : linkedEntity_545467a8a381_18 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_545467a8a381_18 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_545467a8a381_18 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《天津市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef
原文节选
第十七条（节选）　本部门
条款指定单位与人员的关系
-/
def linkedEntity_a3fc973fb8b5_17 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "本部门" = some true)
theorem rule_a3fc973fb8b5_17 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_a3fc973fb8b5_17 a b category relation = true ↔ category b "部门" = true ∧ relation a b "本部门" = some true := by simp [linkedEntity_a3fc973fb8b5_17]
example : linkedEntity_a3fc973fb8b5_17 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_a3fc973fb8b5_17 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_a3fc973fb8b5_17 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第二十三条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_83ad3ddb4c04_23 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_83ad3ddb4c04_23 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_83ad3ddb4c04_23 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_83ad3ddb4c04_23]
example : linkedEntity_83ad3ddb4c04_23 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_83ad3ddb4c04_23 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_83ad3ddb4c04_23 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
