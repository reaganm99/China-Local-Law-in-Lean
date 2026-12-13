import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第二十三条（节选）　学校应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_a5c6ea98f137_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a5c6ea98f137_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a5c6ea98f137_23 :=
  if scope && decide (role "学校" "建立" = some true) then some .obligation else none
theorem rule_a5c6ea98f137_23 (s : Bool) (role : String → String → Option Bool) :
    classify_a5c6ea98f137_23 s role = some .obligation ↔ s = true ∧ role "学校" "建立" = some true := by
  simp [classify_a5c6ea98f137_23]
example : classify_a5c6ea98f137_23 true (fun r act => some (r == "学校" && act == "建立")) = some .obligation := by decide
example : classify_a5c6ea98f137_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a5c6ea98f137_23 false (fun _ _ => some true) = none := by decide
example : classify_a5c6ea98f137_23 true (fun _ _ => none) = none := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三十六条（节选）　经营者应当做好
条文主体的义务与禁止类型
-/
inductive LocalMode_d2738782f38e_36 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_d2738782f38e_36 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_d2738782f38e_36 :=
  if scope && decide (role "经营者" "做好" = some true) then some .obligation else none
theorem rule_d2738782f38e_36 (s : Bool) (role : String → String → Option Bool) :
    classify_d2738782f38e_36 s role = some .obligation ↔ s = true ∧ role "经营者" "做好" = some true := by
  simp [classify_d2738782f38e_36]
example : classify_d2738782f38e_36 true (fun r act => some (r == "经营者" && act == "做好")) = some .obligation := by decide
example : classify_d2738782f38e_36 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_d2738782f38e_36 false (fun _ _ => some true) = none := by decide
example : classify_d2738782f38e_36 true (fun _ _ => none) = none := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二十三条（节选）　公安机关应当协助
条文主体的义务与禁止类型
-/
inductive LocalMode_42a50e4b00ba_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_42a50e4b00ba_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_42a50e4b00ba_23 :=
  if scope && decide (role "公安机关" "协助" = some true) then some .obligation else none
theorem rule_42a50e4b00ba_23 (s : Bool) (role : String → String → Option Bool) :
    classify_42a50e4b00ba_23 s role = some .obligation ↔ s = true ∧ role "公安机关" "协助" = some true := by
  simp [classify_42a50e4b00ba_23]
example : classify_42a50e4b00ba_23 true (fun r act => some (r == "公安机关" && act == "协助")) = some .obligation := by decide
example : classify_42a50e4b00ba_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_42a50e4b00ba_23 false (fun _ _ => some true) = none := by decide
example : classify_42a50e4b00ba_23 true (fun _ _ => none) = none := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二十七条（节选）　新闻媒体应当配合
条文主体的义务与禁止类型
-/
inductive LocalMode_42a50e4b00ba_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_42a50e4b00ba_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_42a50e4b00ba_27 :=
  if scope && decide (role "新闻媒体" "配合" = some true) then some .obligation else none
theorem rule_42a50e4b00ba_27 (s : Bool) (role : String → String → Option Bool) :
    classify_42a50e4b00ba_27 s role = some .obligation ↔ s = true ∧ role "新闻媒体" "配合" = some true := by
  simp [classify_42a50e4b00ba_27]
example : classify_42a50e4b00ba_27 true (fun r act => some (r == "新闻媒体" && act == "配合")) = some .obligation := by decide
example : classify_42a50e4b00ba_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_42a50e4b00ba_27 false (fun _ _ => some true) = none := by decide
example : classify_42a50e4b00ba_27 true (fun _ _ => none) = none := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十九条（节选）　服务机构应当符合
条文主体的义务与禁止类型
-/
inductive LocalMode_94c68ecf1065_49 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_94c68ecf1065_49 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_94c68ecf1065_49 :=
  if scope && decide (role "服务机构" "符合" = some true) then some .obligation else none
theorem rule_94c68ecf1065_49 (s : Bool) (role : String → String → Option Bool) :
    classify_94c68ecf1065_49 s role = some .obligation ↔ s = true ∧ role "服务机构" "符合" = some true := by
  simp [classify_94c68ecf1065_49]
example : classify_94c68ecf1065_49 true (fun r act => some (r == "服务机构" && act == "符合")) = some .obligation := by decide
example : classify_94c68ecf1065_49 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_94c68ecf1065_49 false (fun _ _ => some true) = none := by decide
example : classify_94c68ecf1065_49 true (fun _ _ => none) = none := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第二十一条（节选）　公安机关应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_1856cfe5cbc9_21 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1856cfe5cbc9_21 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1856cfe5cbc9_21 :=
  if scope && decide (role "公安机关" "建立健全" = some true) then some .obligation else none
theorem rule_1856cfe5cbc9_21 (s : Bool) (role : String → String → Option Bool) :
    classify_1856cfe5cbc9_21 s role = some .obligation ↔ s = true ∧ role "公安机关" "建立健全" = some true := by
  simp [classify_1856cfe5cbc9_21]
example : classify_1856cfe5cbc9_21 true (fun r act => some (r == "公安机关" && act == "建立健全")) = some .obligation := by decide
example : classify_1856cfe5cbc9_21 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_1856cfe5cbc9_21 false (fun _ _ => some true) = none := by decide
example : classify_1856cfe5cbc9_21 true (fun _ _ => none) = none := by decide

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十九条（节选）　有关单位应当给予
条文主体的义务与禁止类型
-/
inductive LocalMode_2745e50a0608_29 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2745e50a0608_29 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2745e50a0608_29 :=
  if scope && decide (role "有关单位" "给予" = some true) then some .obligation else none
theorem rule_2745e50a0608_29 (s : Bool) (role : String → String → Option Bool) :
    classify_2745e50a0608_29 s role = some .obligation ↔ s = true ∧ role "有关单位" "给予" = some true := by
  simp [classify_2745e50a0608_29]
example : classify_2745e50a0608_29 true (fun r act => some (r == "有关单位" && act == "给予")) = some .obligation := by decide
example : classify_2745e50a0608_29 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_2745e50a0608_29 false (fun _ _ => some true) = none := by decide
example : classify_2745e50a0608_29 true (fun _ _ => none) = none := by decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第八条（节选）　经营者应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_45366ff3a45e_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_45366ff3a45e_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_45366ff3a45e_8 :=
  if scope && decide (role "经营者" "建立健全" = some true) then some .obligation else none
theorem rule_45366ff3a45e_8 (s : Bool) (role : String → String → Option Bool) :
    classify_45366ff3a45e_8 s role = some .obligation ↔ s = true ∧ role "经营者" "建立健全" = some true := by
  simp [classify_45366ff3a45e_8]
example : classify_45366ff3a45e_8 true (fun r act => some (r == "经营者" && act == "建立健全")) = some .obligation := by decide
example : classify_45366ff3a45e_8 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_45366ff3a45e_8 false (fun _ _ => some true) = none := by decide
example : classify_45366ff3a45e_8 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
