import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第十一条（节选）　本系统
条款指定单位与人员的关系
-/
def linkedEntity_2734ba00ba2a_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "系统" = true ∧ relation a b "本系统" = some true)
theorem rule_2734ba00ba2a_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_2734ba00ba2a_11 a b category relation = true ↔ category b "系统" = true ∧ relation a b "本系统" = some true := by simp [linkedEntity_2734ba00ba2a_11]
example : linkedEntity_2734ba00ba2a_11 2 3 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_2734ba00ba2a_11 3 2 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_2734ba00ba2a_11 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十五条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_4596a561c399_15 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_4596a561c399_15 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_4596a561c399_15 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_4596a561c399_15]
example : linkedEntity_4596a561c399_15 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_4596a561c399_15 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_4596a561c399_15 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十八条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_98b3c83a6de2_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_98b3c83a6de2_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_98b3c83a6de2_18 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_98b3c83a6de2_18]
example : linkedEntity_98b3c83a6de2_18 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_98b3c83a6de2_18 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_98b3c83a6de2_18 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
