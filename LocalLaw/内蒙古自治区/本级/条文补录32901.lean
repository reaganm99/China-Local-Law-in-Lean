import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第二十三条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_5ece0de69ede_23 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_5ece0de69ede_23 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_5ece0de69ede_23 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_5ece0de69ede_23]
example : linkedEntity_5ece0de69ede_23 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_5ece0de69ede_23 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_5ece0de69ede_23 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十九条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_1ea174deb3c7_29 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_1ea174deb3c7_29 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_1ea174deb3c7_29 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_1ea174deb3c7_29]
example : linkedEntity_1ea174deb3c7_29 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_1ea174deb3c7_29 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_1ea174deb3c7_29 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
