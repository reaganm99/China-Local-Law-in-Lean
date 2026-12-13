import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《甘肃省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dffb51d37
原文节选
第十四条（节选）　其所在单位
条款指定单位与人员的关系
-/
def linkedEntity_4bb9b6de2c35_14 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_4bb9b6de2c35_14 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_4bb9b6de2c35_14 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_4bb9b6de2c35_14]
example : linkedEntity_4bb9b6de2c35_14 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_4bb9b6de2c35_14 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_4bb9b6de2c35_14 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第四十一条（节选）　工作单位
条款指定单位与人员的关系
-/
def linkedEntity_42a50e4b00ba_41 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "工作关系" = some true)
theorem rule_42a50e4b00ba_41 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_42a50e4b00ba_41 a b category relation = true ↔ category b "单位" = true ∧ relation a b "工作关系" = some true := by simp [linkedEntity_42a50e4b00ba_41]
example : linkedEntity_42a50e4b00ba_41 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_42a50e4b00ba_41 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_42a50e4b00ba_41 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第十八条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_b260650b176f_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_b260650b176f_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_b260650b176f_18 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_b260650b176f_18]
example : linkedEntity_b260650b176f_18 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_b260650b176f_18 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_b260650b176f_18 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三十八条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_b260650b176f_38 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_b260650b176f_38 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_b260650b176f_38 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_b260650b176f_38]
example : linkedEntity_b260650b176f_38 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_b260650b176f_38 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_b260650b176f_38 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
