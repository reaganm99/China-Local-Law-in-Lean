import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第五条（节选）　本系统
条款指定单位与人员的关系
-/
def linkedEntity_22c157c3bc7f_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "系统" = true ∧ relation a b "本系统" = some true)
theorem rule_22c157c3bc7f_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_22c157c3bc7f_5 a b category relation = true ↔ category b "系统" = true ∧ relation a b "本系统" = some true := by simp [linkedEntity_22c157c3bc7f_5]
example : linkedEntity_22c157c3bc7f_5 2 3 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_22c157c3bc7f_5 3 2 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_22c157c3bc7f_5 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第四条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_2d702b0d0b3c_4 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_2d702b0d0b3c_4 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_2d702b0d0b3c_4 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_2d702b0d0b3c_4]
example : linkedEntity_2d702b0d0b3c_4 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_2d702b0d0b3c_4 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_2d702b0d0b3c_4 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
