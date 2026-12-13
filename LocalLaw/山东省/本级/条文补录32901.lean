import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第三条（节选）　原单位
条款指定单位与人员的关系
-/
def linkedEntity_fab5dfd5c1aa_3 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "原归属" = some true)
theorem rule_fab5dfd5c1aa_3 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_fab5dfd5c1aa_3 a b category relation = true ↔ category b "单位" = true ∧ relation a b "原归属" = some true := by simp [linkedEntity_fab5dfd5c1aa_3]
example : linkedEntity_fab5dfd5c1aa_3 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_fab5dfd5c1aa_3 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_fab5dfd5c1aa_3 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第三十七条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_ff7f1656ee46_37 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_ff7f1656ee46_37 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_ff7f1656ee46_37 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_ff7f1656ee46_37]
example : linkedEntity_ff7f1656ee46_37 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_ff7f1656ee46_37 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_ff7f1656ee46_37 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十九条（节选）　下级人民政府
条款指定单位与人员的关系
-/
def linkedEntity_feb9c044a4c4_49 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "人民政府" = true ∧ relation a b "下级" = some true)
theorem rule_feb9c044a4c4_49 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_feb9c044a4c4_49 a b category relation = true ↔ category b "人民政府" = true ∧ relation a b "下级" = some true := by simp [linkedEntity_feb9c044a4c4_49]
example : linkedEntity_feb9c044a4c4_49 2 3 (fun _ t => t == "人民政府") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_feb9c044a4c4_49 3 2 (fun _ t => t == "人民政府") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_feb9c044a4c4_49 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第六十一条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_e6aa27b1e2a6_61 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_e6aa27b1e2a6_61 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_e6aa27b1e2a6_61 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_e6aa27b1e2a6_61]
example : linkedEntity_e6aa27b1e2a6_61 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_e6aa27b1e2a6_61 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_e6aa27b1e2a6_61 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第八条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_75da99fbd1ba_8 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_75da99fbd1ba_8 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_75da99fbd1ba_8 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_75da99fbd1ba_8]
example : linkedEntity_75da99fbd1ba_8 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_75da99fbd1ba_8 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_75da99fbd1ba_8 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第五十二条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_b3e14f148fa0_52 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_b3e14f148fa0_52 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_b3e14f148fa0_52 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_b3e14f148fa0_52]
example : linkedEntity_b3e14f148fa0_52 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_b3e14f148fa0_52 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_b3e14f148fa0_52 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
