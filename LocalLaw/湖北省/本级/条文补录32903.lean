import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第十三条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_0a42eeb04ecb_13 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_0a42eeb04ecb_13 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_0a42eeb04ecb_13 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_0a42eeb04ecb_13]
example : linkedEntity_0a42eeb04ecb_13 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_0a42eeb04ecb_13 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_0a42eeb04ecb_13 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第十六条（节选）　其所在单位
条款指定单位与人员的关系
-/
def linkedEntity_0a42eeb04ecb_16 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_0a42eeb04ecb_16 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_0a42eeb04ecb_16 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_0a42eeb04ecb_16]
example : linkedEntity_0a42eeb04ecb_16 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_0a42eeb04ecb_16 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_0a42eeb04ecb_16 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十七条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_0a42eeb04ecb_27 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_0a42eeb04ecb_27 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_0a42eeb04ecb_27 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_0a42eeb04ecb_27]
example : linkedEntity_0a42eeb04ecb_27 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_0a42eeb04ecb_27 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_0a42eeb04ecb_27 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
