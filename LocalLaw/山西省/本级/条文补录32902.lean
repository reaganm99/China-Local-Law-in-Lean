import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第十五条（节选）　工作单位
条款指定单位与人员的关系
-/
def linkedEntity_f9f04e62cf01_15 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "工作关系" = some true)
theorem rule_f9f04e62cf01_15 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_f9f04e62cf01_15 a b category relation = true ↔ category b "单位" = true ∧ relation a b "工作关系" = some true := by simp [linkedEntity_f9f04e62cf01_15]
example : linkedEntity_f9f04e62cf01_15 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_f9f04e62cf01_15 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_f9f04e62cf01_15 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第三十三条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_b38087747f40_33 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_b38087747f40_33 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_b38087747f40_33 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_b38087747f40_33]
example : linkedEntity_b38087747f40_33 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_b38087747f40_33 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_b38087747f40_33 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
