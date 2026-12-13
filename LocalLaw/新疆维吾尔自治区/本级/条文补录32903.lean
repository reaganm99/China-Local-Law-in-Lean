import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十六条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_d9ce1acfd9b9_16 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_d9ce1acfd9b9_16 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_d9ce1acfd9b9_16 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_d9ce1acfd9b9_16]
example : linkedEntity_d9ce1acfd9b9_16 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_d9ce1acfd9b9_16 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_d9ce1acfd9b9_16 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第二十三条（节选）　工作单位
条款指定单位与人员的关系
-/
def linkedEntity_2661f2031802_23 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "工作关系" = some true)
theorem rule_2661f2031802_23 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_2661f2031802_23 a b category relation = true ↔ category b "单位" = true ∧ relation a b "工作关系" = some true := by simp [linkedEntity_2661f2031802_23]
example : linkedEntity_2661f2031802_23 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_2661f2031802_23 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_2661f2031802_23 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第十一条（节选）　本系统
条款指定单位与人员的关系
-/
def linkedEntity_53433dbe71d5_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "系统" = true ∧ relation a b "本系统" = some true)
theorem rule_53433dbe71d5_11 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_53433dbe71d5_11 a b category relation = true ↔ category b "系统" = true ∧ relation a b "本系统" = some true := by simp [linkedEntity_53433dbe71d5_11]
example : linkedEntity_53433dbe71d5_11 2 3 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_53433dbe71d5_11 3 2 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_53433dbe71d5_11 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第五条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_b385f943b587_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_b385f943b587_5 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_b385f943b587_5 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_b385f943b587_5]
example : linkedEntity_b385f943b587_5 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_b385f943b587_5 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_b385f943b587_5 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第五十条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_ff72401dd178_50 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_ff72401dd178_50 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_ff72401dd178_50 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_ff72401dd178_50]
example : linkedEntity_ff72401dd178_50 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_ff72401dd178_50 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_ff72401dd178_50 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
