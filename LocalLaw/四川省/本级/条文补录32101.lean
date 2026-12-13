import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第五十条（节选）　公路管理机构
部门的职能领域与原文称谓
-/
def dept_2767d51d3de0_50 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公路" "管理机构" = some true)
theorem rule_2767d51d3de0_50 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2767d51d3de0_50 subject inScope competent = true ↔ inScope = true ∧ competent subject "公路" "管理机构" = some true := by simp [dept_2767d51d3de0_50]
example : dept_2767d51d3de0_50 1 true (fun _ a f => some (a == "公路" && f == "管理机构")) = true := by decide
example : dept_2767d51d3de0_50 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2767d51d3de0_50 1 true (fun _ _ _ => none) = false := by decide
example : dept_2767d51d3de0_50 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第二十六条（节选）　兽医主管部门
部门的职能领域与原文称谓
-/
def dept_971ca9ff90e5_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "兽医" "主管部门" = some true)
theorem rule_971ca9ff90e5_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_971ca9ff90e5_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "兽医" "主管部门" = some true := by simp [dept_971ca9ff90e5_26]
example : dept_971ca9ff90e5_26 1 true (fun _ a f => some (a == "兽医" && f == "主管部门")) = true := by decide
example : dept_971ca9ff90e5_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_971ca9ff90e5_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_971ca9ff90e5_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第十条（节选）　司法行政机关
部门的职能领域与原文称谓
-/
def dept_2734ba00ba2a_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政机关" = some true)
theorem rule_2734ba00ba2a_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2734ba00ba2a_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政机关" = some true := by simp [dept_2734ba00ba2a_10]
example : dept_2734ba00ba2a_10 1 true (fun _ a f => some (a == "司法" && f == "行政机关")) = true := by decide
example : dept_2734ba00ba2a_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2734ba00ba2a_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_2734ba00ba2a_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第三十一条（节选）　价格主管部门
部门的职能领域与原文称谓
-/
def dept_b18bf3acba7a_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "价格" "主管部门" = some true)
theorem rule_b18bf3acba7a_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b18bf3acba7a_31 subject inScope competent = true ↔ inScope = true ∧ competent subject "价格" "主管部门" = some true := by simp [dept_b18bf3acba7a_31]
example : dept_b18bf3acba7a_31 1 true (fun _ a f => some (a == "价格" && f == "主管部门")) = true := by decide
example : dept_b18bf3acba7a_31 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b18bf3acba7a_31 1 true (fun _ _ _ => none) = false := by decide
example : dept_b18bf3acba7a_31 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第十三条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_ca6aba71fa52_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_ca6aba71fa52_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ca6aba71fa52_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_ca6aba71fa52_13]
example : dept_ca6aba71fa52_13 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_ca6aba71fa52_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ca6aba71fa52_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_ca6aba71fa52_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十三条（节选）　园林绿化行政主管部门
部门的职能领域与原文称谓
-/
def dept_69c6da57150c_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "园林绿化" "行政主管部门" = some true)
theorem rule_69c6da57150c_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_69c6da57150c_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "园林绿化" "行政主管部门" = some true := by simp [dept_69c6da57150c_33]
example : dept_69c6da57150c_33 1 true (fun _ a f => some (a == "园林绿化" && f == "行政主管部门")) = true := by decide
example : dept_69c6da57150c_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_69c6da57150c_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_69c6da57150c_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第八十三条（节选）　安全生产监督管理部门
部门的职能领域与原文称谓
-/
def dept_57de30009e03_83 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "安全生产" "监督管理部门" = some true)
theorem rule_57de30009e03_83 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_57de30009e03_83 subject inScope competent = true ↔ inScope = true ∧ competent subject "安全生产" "监督管理部门" = some true := by simp [dept_57de30009e03_83]
example : dept_57de30009e03_83 1 true (fun _ a f => some (a == "安全生产" && f == "监督管理部门")) = true := by decide
example : dept_57de30009e03_83 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_57de30009e03_83 1 true (fun _ _ _ => none) = false := by decide
example : dept_57de30009e03_83 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第二十八条（节选）　反洗钱行政主管部门
部门的职能领域与原文称谓
-/
def dept_7458e3c7f8a3_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true)
theorem rule_7458e3c7f8a3_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7458e3c7f8a3_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true := by simp [dept_7458e3c7f8a3_28]
example : dept_7458e3c7f8a3_28 1 true (fun _ a f => some (a == "反洗钱" && f == "行政主管部门")) = true := by decide
example : dept_7458e3c7f8a3_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7458e3c7f8a3_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_7458e3c7f8a3_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二十六条（节选）　农业行政主管部门
部门的职能领域与原文称谓
-/
def dept_d25c6b33b03c_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业" "行政主管部门" = some true)
theorem rule_d25c6b33b03c_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d25c6b33b03c_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业" "行政主管部门" = some true := by simp [dept_d25c6b33b03c_26]
example : dept_d25c6b33b03c_26 1 true (fun _ a f => some (a == "农业" && f == "行政主管部门")) = true := by decide
example : dept_d25c6b33b03c_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d25c6b33b03c_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_d25c6b33b03c_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第五十五条（节选）　道路运输管理机构
部门的职能领域与原文称谓
-/
def dept_64d4165d6897_55 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "道路运输" "管理机构" = some true)
theorem rule_64d4165d6897_55 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_64d4165d6897_55 subject inScope competent = true ↔ inScope = true ∧ competent subject "道路运输" "管理机构" = some true := by simp [dept_64d4165d6897_55]
example : dept_64d4165d6897_55 1 true (fun _ a f => some (a == "道路运输" && f == "管理机构")) = true := by decide
example : dept_64d4165d6897_55 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_64d4165d6897_55 1 true (fun _ _ _ => none) = false := by decide
example : dept_64d4165d6897_55 1 false (fun _ _ _ => some true) = false := by decide

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第二十九条（节选）　公路管理机构
部门的职能领域与原文称谓
-/
def dept_e5669cdbddaf_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公路" "管理机构" = some true)
theorem rule_e5669cdbddaf_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e5669cdbddaf_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "公路" "管理机构" = some true := by simp [dept_e5669cdbddaf_29]
example : dept_e5669cdbddaf_29 1 true (fun _ a f => some (a == "公路" && f == "管理机构")) = true := by decide
example : dept_e5669cdbddaf_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e5669cdbddaf_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_e5669cdbddaf_29 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
