import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第三十五条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_1f71c0aa5ab6_35 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_1f71c0aa5ab6_35 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_1f71c0aa5ab6_35 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_1f71c0aa5ab6_35]
example : linkedEntity_1f71c0aa5ab6_35 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_1f71c0aa5ab6_35 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_1f71c0aa5ab6_35 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第十九条（节选）　本系统
条款指定单位与人员的关系
-/
def linkedEntity_6a34983e078d_19 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "系统" = true ∧ relation a b "本系统" = some true)
theorem rule_6a34983e078d_19 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_6a34983e078d_19 a b category relation = true ↔ category b "系统" = true ∧ relation a b "本系统" = some true := by simp [linkedEntity_6a34983e078d_19]
example : linkedEntity_6a34983e078d_19 2 3 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_6a34983e078d_19 3 2 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_6a34983e078d_19 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第十四条（节选）　本系统
条款指定单位与人员的关系
-/
def linkedEntity_7e0b5c96dda3_14 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "系统" = true ∧ relation a b "本系统" = some true)
theorem rule_7e0b5c96dda3_14 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_7e0b5c96dda3_14 a b category relation = true ↔ category b "系统" = true ∧ relation a b "本系统" = some true := by simp [linkedEntity_7e0b5c96dda3_14]
example : linkedEntity_7e0b5c96dda3_14 2 3 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_7e0b5c96dda3_14 3 2 (fun _ t => t == "系统") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_7e0b5c96dda3_14 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第二十二条（节选）　所属单位
条款指定单位与人员的关系
-/
def linkedEntity_199f3cada03f_22 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "隶属" = some true)
theorem rule_199f3cada03f_22 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_199f3cada03f_22 a b category relation = true ↔ category b "单位" = true ∧ relation a b "隶属" = some true := by simp [linkedEntity_199f3cada03f_22]
example : linkedEntity_199f3cada03f_22 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_199f3cada03f_22 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_199f3cada03f_22 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第四十八条（节选）　其所在单位
条款指定单位与人员的关系
-/
def linkedEntity_f2c9fc2b78f2_48 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_f2c9fc2b78f2_48 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_f2c9fc2b78f2_48 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_f2c9fc2b78f2_48]
example : linkedEntity_f2c9fc2b78f2_48 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_f2c9fc2b78f2_48 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_f2c9fc2b78f2_48 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三十三条（节选）　用人单位
条款指定单位与人员的关系
-/
def linkedEntity_13379cd1c1cf_33 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "用工关系" = some true)
theorem rule_13379cd1c1cf_33 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_13379cd1c1cf_33 a b category relation = true ↔ category b "单位" = true ∧ relation a b "用工关系" = some true := by simp [linkedEntity_13379cd1c1cf_33]
example : linkedEntity_13379cd1c1cf_33 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_13379cd1c1cf_33 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_13379cd1c1cf_33 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
