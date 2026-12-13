import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十五条（节选）　中医药主管部门
部门的职能领域与原文称谓
-/
def dept_731d4972a73f_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "中医药" "主管部门" = some true)
theorem rule_731d4972a73f_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_731d4972a73f_25 subject inScope competent = true ↔ inScope = true ∧ competent subject "中医药" "主管部门" = some true := by simp [dept_731d4972a73f_25]
example : dept_731d4972a73f_25 1 true (fun _ a f => some (a == "中医药" && f == "主管部门")) = true := by decide
example : dept_731d4972a73f_25 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_731d4972a73f_25 1 true (fun _ _ _ => none) = false := by decide
example : dept_731d4972a73f_25 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十八条（节选）　保密行政管理部门
部门的职能领域与原文称谓
-/
def dept_9e7a6b658a8c_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "保密" "行政管理部门" = some true)
theorem rule_9e7a6b658a8c_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9e7a6b658a8c_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "保密" "行政管理部门" = some true := by simp [dept_9e7a6b658a8c_18]
example : dept_9e7a6b658a8c_18 1 true (fun _ a f => some (a == "保密" && f == "行政管理部门")) = true := by decide
example : dept_9e7a6b658a8c_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9e7a6b658a8c_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_9e7a6b658a8c_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十七条（节选）　保密行政管理部门
部门的职能领域与原文称谓
-/
def dept_9e7a6b658a8c_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "保密" "行政管理部门" = some true)
theorem rule_9e7a6b658a8c_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9e7a6b658a8c_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "保密" "行政管理部门" = some true := by simp [dept_9e7a6b658a8c_27]
example : dept_9e7a6b658a8c_27 1 true (fun _ a f => some (a == "保密" && f == "行政管理部门")) = true := by decide
example : dept_9e7a6b658a8c_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9e7a6b658a8c_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_9e7a6b658a8c_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三十九条（节选）　保密行政管理部门
部门的职能领域与原文称谓
-/
def dept_9e7a6b658a8c_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "保密" "行政管理部门" = some true)
theorem rule_9e7a6b658a8c_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9e7a6b658a8c_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "保密" "行政管理部门" = some true := by simp [dept_9e7a6b658a8c_39]
example : dept_9e7a6b658a8c_39 1 true (fun _ a f => some (a == "保密" && f == "行政管理部门")) = true := by decide
example : dept_9e7a6b658a8c_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9e7a6b658a8c_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_9e7a6b658a8c_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十一条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_b1ab13f06661_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_b1ab13f06661_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b1ab13f06661_11 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_b1ab13f06661_11]
example : dept_b1ab13f06661_11 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_b1ab13f06661_11 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b1ab13f06661_11 1 true (fun _ _ _ => none) = false := by decide
example : dept_b1ab13f06661_11 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第十条（节选）　工商行政主管部门
部门的职能领域与原文称谓
-/
def dept_53433dbe71d5_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "主管部门" = some true)
theorem rule_53433dbe71d5_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_53433dbe71d5_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "主管部门" = some true := by simp [dept_53433dbe71d5_10]
example : dept_53433dbe71d5_10 1 true (fun _ a f => some (a == "工商行政" && f == "主管部门")) = true := by decide
example : dept_53433dbe71d5_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_53433dbe71d5_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_53433dbe71d5_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十三条（节选）　水行政主管部门
部门的职能领域与原文称谓
-/
def dept_8786994bacf9_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "水" "行政主管部门" = some true)
theorem rule_8786994bacf9_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_8786994bacf9_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "水" "行政主管部门" = some true := by simp [dept_8786994bacf9_13]
example : dept_8786994bacf9_13 1 true (fun _ a f => some (a == "水" && f == "行政主管部门")) = true := by decide
example : dept_8786994bacf9_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_8786994bacf9_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_8786994bacf9_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_5696afbbb09f_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_5696afbbb09f_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5696afbbb09f_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_5696afbbb09f_12]
example : dept_5696afbbb09f_12 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_5696afbbb09f_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5696afbbb09f_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_5696afbbb09f_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第三十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_5696afbbb09f_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_5696afbbb09f_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5696afbbb09f_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_5696afbbb09f_32]
example : dept_5696afbbb09f_32 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_5696afbbb09f_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5696afbbb09f_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_5696afbbb09f_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第十五条（节选）　反洗钱行政主管部门
部门的职能领域与原文称谓
-/
def dept_e68acf1bd3be_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true)
theorem rule_e68acf1bd3be_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e68acf1bd3be_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true := by simp [dept_e68acf1bd3be_15]
example : dept_e68acf1bd3be_15 1 true (fun _ a f => some (a == "反洗钱" && f == "行政主管部门")) = true := by decide
example : dept_e68acf1bd3be_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e68acf1bd3be_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_e68acf1bd3be_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第十七条（节选）　人力资源和社会保障主管部门
部门的职能领域与原文称谓
-/
def dept_e68acf1bd3be_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人力资源和社会保障" "主管部门" = some true)
theorem rule_e68acf1bd3be_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e68acf1bd3be_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "人力资源和社会保障" "主管部门" = some true := by simp [dept_e68acf1bd3be_17]
example : dept_e68acf1bd3be_17 1 true (fun _ a f => some (a == "人力资源和社会保障" && f == "主管部门")) = true := by decide
example : dept_e68acf1bd3be_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e68acf1bd3be_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_e68acf1bd3be_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第十八条（节选）　宗教事务主管部门
部门的职能领域与原文称谓
-/
def dept_e68acf1bd3be_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "宗教事务" "主管部门" = some true)
theorem rule_e68acf1bd3be_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e68acf1bd3be_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "宗教事务" "主管部门" = some true := by simp [dept_e68acf1bd3be_18]
example : dept_e68acf1bd3be_18 1 true (fun _ a f => some (a == "宗教事务" && f == "主管部门")) = true := by decide
example : dept_e68acf1bd3be_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e68acf1bd3be_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_e68acf1bd3be_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十三条（节选）　司法行政机关
部门的职能领域与原文称谓
-/
def dept_e68acf1bd3be_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政机关" = some true)
theorem rule_e68acf1bd3be_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e68acf1bd3be_43 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政机关" = some true := by simp [dept_e68acf1bd3be_43]
example : dept_e68acf1bd3be_43 1 true (fun _ a f => some (a == "司法" && f == "行政机关")) = true := by decide
example : dept_e68acf1bd3be_43 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e68acf1bd3be_43 1 true (fun _ _ _ => none) = false := by decide
example : dept_e68acf1bd3be_43 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第五十一条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_bed1f4886268_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_bed1f4886268_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_bed1f4886268_51 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_bed1f4886268_51]
example : dept_bed1f4886268_51 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_bed1f4886268_51 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_bed1f4886268_51 1 true (fun _ _ _ => none) = false := by decide
example : dept_bed1f4886268_51 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_bed1f4886268_60 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_bed1f4886268_60 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_bed1f4886268_60 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_bed1f4886268_60]
example : dept_bed1f4886268_60 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_bed1f4886268_60 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_bed1f4886268_60 1 true (fun _ _ _ => none) = false := by decide
example : dept_bed1f4886268_60 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第四条（节选）　市场监督管理部门
部门的职能领域与原文称谓
-/
def dept_b385f943b587_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "市场" "监督管理部门" = some true)
theorem rule_b385f943b587_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b385f943b587_4 subject inScope competent = true ↔ inScope = true ∧ competent subject "市场" "监督管理部门" = some true := by simp [dept_b385f943b587_4]
example : dept_b385f943b587_4 1 true (fun _ a f => some (a == "市场" && f == "监督管理部门")) = true := by decide
example : dept_b385f943b587_4 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b385f943b587_4 1 true (fun _ _ _ => none) = false := by decide
example : dept_b385f943b587_4 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五十七条（节选）　邮政管理机构
部门的职能领域与原文称谓
-/
def dept_2a37d639f7de_57 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "邮政" "管理机构" = some true)
theorem rule_2a37d639f7de_57 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2a37d639f7de_57 subject inScope competent = true ↔ inScope = true ∧ competent subject "邮政" "管理机构" = some true := by simp [dept_2a37d639f7de_57]
example : dept_2a37d639f7de_57 1 true (fun _ a f => some (a == "邮政" && f == "管理机构")) = true := by decide
example : dept_2a37d639f7de_57 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2a37d639f7de_57 1 true (fun _ _ _ => none) = false := by decide
example : dept_2a37d639f7de_57 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
