import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十八条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_766e483c27e4_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_766e483c27e4_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_766e483c27e4_18 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_766e483c27e4_18]
example : linkedEntity_766e483c27e4_18 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_766e483c27e4_18 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_766e483c27e4_18 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第二十条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_7edd109c8392_20 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_7edd109c8392_20 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_7edd109c8392_20 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_7edd109c8392_20]
example : linkedEntity_7edd109c8392_20 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_7edd109c8392_20 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_7edd109c8392_20 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第五条（节选）　下级人民政府
条款指定单位与人员的关系
-/
def linkedEntity_d8ce8b1f2201_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "人民政府" = true ∧ relation a b "下级" = some true)
theorem rule_d8ce8b1f2201_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_d8ce8b1f2201_5 a b category relation = true ↔ category b "人民政府" = true ∧ relation a b "下级" = some true := by simp [linkedEntity_d8ce8b1f2201_5]
example : linkedEntity_d8ce8b1f2201_5 2 3 (fun _ t => t == "人民政府") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_d8ce8b1f2201_5 3 2 (fun _ t => t == "人民政府") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_d8ce8b1f2201_5 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
