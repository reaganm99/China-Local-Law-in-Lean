import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十五条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_b064a02fb8d5_35 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_b064a02fb8d5_35 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_b064a02fb8d5_35 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_b064a02fb8d5_35]
example : linkedEntity_b064a02fb8d5_35 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_b064a02fb8d5_35 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_b064a02fb8d5_35 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第十六条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_23c078f79e1b_16 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_23c078f79e1b_16 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_23c078f79e1b_16 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_23c078f79e1b_16]
example : linkedEntity_23c078f79e1b_16 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_23c078f79e1b_16 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_23c078f79e1b_16 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第十八条（节选）　其所在单位
条款指定单位与人员的关系
-/
def linkedEntity_23c078f79e1b_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_23c078f79e1b_18 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_23c078f79e1b_18 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_23c078f79e1b_18]
example : linkedEntity_23c078f79e1b_18 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_23c078f79e1b_18 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_23c078f79e1b_18 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十一条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_7fa2c991aff9_51 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_7fa2c991aff9_51 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_7fa2c991aff9_51 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_7fa2c991aff9_51]
example : linkedEntity_7fa2c991aff9_51 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_7fa2c991aff9_51 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_7fa2c991aff9_51 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
