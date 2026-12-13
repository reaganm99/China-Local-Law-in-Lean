import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第七条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_d11e8bc92dbf_7 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_d11e8bc92dbf_7 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_d11e8bc92dbf_7 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_d11e8bc92dbf_7]
example : linkedEntity_d11e8bc92dbf_7 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_d11e8bc92dbf_7 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_d11e8bc92dbf_7 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十条（节选）　本单位
条款指定单位与人员的关系
-/
def linkedEntity_d11e8bc92dbf_10 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "本单位" = some true)
theorem rule_d11e8bc92dbf_10 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_d11e8bc92dbf_10 a b category relation = true ↔ category b "单位" = true ∧ relation a b "本单位" = some true := by simp [linkedEntity_d11e8bc92dbf_10]
example : linkedEntity_d11e8bc92dbf_10 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_d11e8bc92dbf_10 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_d11e8bc92dbf_10 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第六条（节选）　本部门
条款指定单位与人员的关系
-/
def linkedEntity_d7341324dec9_6 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "部门" = true ∧ relation a b "本部门" = some true)
theorem rule_d7341324dec9_6 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_d7341324dec9_6 a b category relation = true ↔ category b "部门" = true ∧ relation a b "本部门" = some true := by simp [linkedEntity_d7341324dec9_6]
example : linkedEntity_d7341324dec9_6 2 3 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_d7341324dec9_6 3 2 (fun _ t => t == "部门") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_d7341324dec9_6 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十七条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_1ad0fbf75278_27 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_1ad0fbf75278_27 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_1ad0fbf75278_27 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_1ad0fbf75278_27]
example : linkedEntity_1ad0fbf75278_27 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_1ad0fbf75278_27 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_1ad0fbf75278_27 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十八条（节选）　所在单位
条款指定单位与人员的关系
-/
def linkedEntity_1ad0fbf75278_28 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) : Bool := decide (category b "单位" = true ∧ relation a b "归属" = some true)
theorem rule_1ad0fbf75278_28 (a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool) :
    linkedEntity_1ad0fbf75278_28 a b category relation = true ↔ category b "单位" = true ∧ relation a b "归属" = some true := by simp [linkedEntity_1ad0fbf75278_28]
example : linkedEntity_1ad0fbf75278_28 2 3 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_1ad0fbf75278_28 3 2 (fun _ t => t == "单位") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_1ad0fbf75278_28 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
