import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第四十二条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_06ea8b6e57bf_42 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_06ea8b6e57bf_42 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_06ea8b6e57bf_42 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_06ea8b6e57bf_42]
example : linkedEntity_06ea8b6e57bf_42 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_06ea8b6e57bf_42 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_06ea8b6e57bf_42 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第三十四条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_573444d651a1_34 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_573444d651a1_34 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_573444d651a1_34 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_573444d651a1_34]
example : linkedEntity_573444d651a1_34 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_573444d651a1_34 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_573444d651a1_34 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第三十三条（节选）　本机关
条款指定单位与人员的关系
-/
def linkedEntity_d6e4d08b4c84_33 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "机关" = true ∧ relation a b "本机关" = some true)
theorem rule_d6e4d08b4c84_33 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_d6e4d08b4c84_33 a b category relation = true ↔ category b "机关" = true ∧ relation a b "本机关" = some true := by simp [linkedEntity_d6e4d08b4c84_33]
example : linkedEntity_d6e4d08b4c84_33 2 3 (fun _ t => t == "机关") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_d6e4d08b4c84_33 3 2 (fun _ t => t == "机关") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_d6e4d08b4c84_33 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
