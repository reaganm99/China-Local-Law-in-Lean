import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十三条（节选）　主管部门应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_63e1be03f22c_13 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_63e1be03f22c_13 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_63e1be03f22c_13 :=
  if scope && decide (role "主管部门" "根据" = some true) then some .obligation else none
theorem rule_63e1be03f22c_13 (s : Bool) (role : String → String → Option Bool) :
    classify_63e1be03f22c_13 s role = some .obligation ↔ s = true ∧ role "主管部门" "根据" = some true := by
  simp [classify_63e1be03f22c_13]
example : classify_63e1be03f22c_13 true (fun r act => some (r == "主管部门" && act == "根据")) = some .obligation := by decide
example : classify_63e1be03f22c_13 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_63e1be03f22c_13 false (fun _ _ => some true) = none := by decide
example : classify_63e1be03f22c_13 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第十条（节选）　单位应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_e68acf1bd3be_10 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e68acf1bd3be_10 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e68acf1bd3be_10 :=
  if scope && decide (role "单位" "建立" = some true) then some .obligation else none
theorem rule_e68acf1bd3be_10 (s : Bool) (role : String → String → Option Bool) :
    classify_e68acf1bd3be_10 s role = some .obligation ↔ s = true ∧ role "单位" "建立" = some true := by
  simp [classify_e68acf1bd3be_10]
example : classify_e68acf1bd3be_10 true (fun r act => some (r == "单位" && act == "建立")) = some .obligation := by decide
example : classify_e68acf1bd3be_10 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e68acf1bd3be_10 false (fun _ _ => some true) = none := by decide
example : classify_e68acf1bd3be_10 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二十一条（节选）　主管部门应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_e68acf1bd3be_21 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e68acf1bd3be_21 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e68acf1bd3be_21 :=
  if scope && decide (role "主管部门" "根据" = some true) then some .obligation else none
theorem rule_e68acf1bd3be_21 (s : Bool) (role : String → String → Option Bool) :
    classify_e68acf1bd3be_21 s role = some .obligation ↔ s = true ∧ role "主管部门" "根据" = some true := by
  simp [classify_e68acf1bd3be_21]
example : classify_e68acf1bd3be_21 true (fun r act => some (r == "主管部门" && act == "根据")) = some .obligation := by decide
example : classify_e68acf1bd3be_21 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e68acf1bd3be_21 false (fun _ _ => some true) = none := by decide
example : classify_e68acf1bd3be_21 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二十三条（节选）　有关单位应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_e68acf1bd3be_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e68acf1bd3be_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e68acf1bd3be_23 :=
  if scope && decide (role "有关单位" "根据" = some true) then some .obligation else none
theorem rule_e68acf1bd3be_23 (s : Bool) (role : String → String → Option Bool) :
    classify_e68acf1bd3be_23 s role = some .obligation ↔ s = true ∧ role "有关单位" "根据" = some true := by
  simp [classify_e68acf1bd3be_23]
example : classify_e68acf1bd3be_23 true (fun r act => some (r == "有关单位" && act == "根据")) = some .obligation := by decide
example : classify_e68acf1bd3be_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e68acf1bd3be_23 false (fun _ _ => some true) = none := by decide
example : classify_e68acf1bd3be_23 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二十七条（节选）　有关部门应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_e68acf1bd3be_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e68acf1bd3be_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e68acf1bd3be_27 :=
  if scope && decide (role "有关部门" "建立" = some true) then some .obligation else none
theorem rule_e68acf1bd3be_27 (s : Bool) (role : String → String → Option Bool) :
    classify_e68acf1bd3be_27 s role = some .obligation ↔ s = true ∧ role "有关部门" "建立" = some true := by
  simp [classify_e68acf1bd3be_27]
example : classify_e68acf1bd3be_27 true (fun r act => some (r == "有关部门" && act == "建立")) = some .obligation := by decide
example : classify_e68acf1bd3be_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e68acf1bd3be_27 false (fun _ _ => some true) = none := by decide
example : classify_e68acf1bd3be_27 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十二条（节选）　领导机构应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_e68acf1bd3be_32 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e68acf1bd3be_32 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e68acf1bd3be_32 :=
  if scope && decide (role "领导机构" "建立健全" = some true) then some .obligation else none
theorem rule_e68acf1bd3be_32 (s : Bool) (role : String → String → Option Bool) :
    classify_e68acf1bd3be_32 s role = some .obligation ↔ s = true ∧ role "领导机构" "建立健全" = some true := by
  simp [classify_e68acf1bd3be_32]
example : classify_e68acf1bd3be_32 true (fun r act => some (r == "领导机构" && act == "建立健全")) = some .obligation := by decide
example : classify_e68acf1bd3be_32 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e68acf1bd3be_32 false (fun _ _ => some true) = none := by decide
example : classify_e68acf1bd3be_32 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十八条（节选）　管理机构应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_65f87b0c8753_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_65f87b0c8753_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_65f87b0c8753_18 :=
  if scope && decide (role "管理机构" "根据" = some true) then some .obligation else none
theorem rule_65f87b0c8753_18 (s : Bool) (role : String → String → Option Bool) :
    classify_65f87b0c8753_18 s role = some .obligation ↔ s = true ∧ role "管理机构" "根据" = some true := by
  simp [classify_65f87b0c8753_18]
example : classify_65f87b0c8753_18 true (fun r act => some (r == "管理机构" && act == "根据")) = some .obligation := by decide
example : classify_65f87b0c8753_18 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_65f87b0c8753_18 false (fun _ _ => some true) = none := by decide
example : classify_65f87b0c8753_18 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第六条（节选）　公安机关应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_b385f943b587_6 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b385f943b587_6 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b385f943b587_6 :=
  if scope && decide (role "公安机关" "加强" = some true) then some .obligation else none
theorem rule_b385f943b587_6 (s : Bool) (role : String → String → Option Bool) :
    classify_b385f943b587_6 s role = some .obligation ↔ s = true ∧ role "公安机关" "加强" = some true := by
  simp [classify_b385f943b587_6]
example : classify_b385f943b587_6 true (fun r act => some (r == "公安机关" && act == "加强")) = some .obligation := by decide
example : classify_b385f943b587_6 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_b385f943b587_6 false (fun _ _ => some true) = none := by decide
example : classify_b385f943b587_6 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第八条（节选）　行业主管部门应当制定
条文主体的义务与禁止类型
-/
inductive LocalMode_b385f943b587_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b385f943b587_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b385f943b587_8 :=
  if scope && decide (role "行业主管部门" "制定" = some true) then some .obligation else none
theorem rule_b385f943b587_8 (s : Bool) (role : String → String → Option Bool) :
    classify_b385f943b587_8 s role = some .obligation ↔ s = true ∧ role "行业主管部门" "制定" = some true := by
  simp [classify_b385f943b587_8]
example : classify_b385f943b587_8 true (fun r act => some (r == "行业主管部门" && act == "制定")) = some .obligation := by decide
example : classify_b385f943b587_8 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_b385f943b587_8 false (fun _ _ => some true) = none := by decide
example : classify_b385f943b587_8 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十九条（节选）　服务机构应当符合
条文主体的义务与禁止类型
-/
inductive LocalMode_a2e0db76f97d_49 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a2e0db76f97d_49 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a2e0db76f97d_49 :=
  if scope && decide (role "服务机构" "符合" = some true) then some .obligation else none
theorem rule_a2e0db76f97d_49 (s : Bool) (role : String → String → Option Bool) :
    classify_a2e0db76f97d_49 s role = some .obligation ↔ s = true ∧ role "服务机构" "符合" = some true := by
  simp [classify_a2e0db76f97d_49]
example : classify_a2e0db76f97d_49 true (fun r act => some (r == "服务机构" && act == "符合")) = some .obligation := by decide
example : classify_a2e0db76f97d_49 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a2e0db76f97d_49 false (fun _ _ => some true) = none := by decide
example : classify_a2e0db76f97d_49 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十一条（节选）　用人单位不得安排
条文主体的义务与禁止类型
-/
inductive LocalMode_2931ddd6b3a4_41 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2931ddd6b3a4_41 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2931ddd6b3a4_41 :=
  if scope && decide (role "用人单位" "安排" = some true) then some .prohibition else none
theorem rule_2931ddd6b3a4_41 (s : Bool) (role : String → String → Option Bool) :
    classify_2931ddd6b3a4_41 s role = some .prohibition ↔ s = true ∧ role "用人单位" "安排" = some true := by
  simp [classify_2931ddd6b3a4_41]
example : classify_2931ddd6b3a4_41 true (fun r act => some (r == "用人单位" && act == "安排")) = some .prohibition := by decide
example : classify_2931ddd6b3a4_41 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_2931ddd6b3a4_41 false (fun _ _ => some true) = none := by decide
example : classify_2931ddd6b3a4_41 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
