import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第二十七条（节选）　施工单位应当实行
条文主体的义务与禁止类型
-/
inductive LocalMode_27bf1934bd0d_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_27bf1934bd0d_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_27bf1934bd0d_27 :=
  if scope && decide (role "施工单位" "实行" = some true) then some .obligation else none
theorem rule_27bf1934bd0d_27 (s : Bool) (role : String → String → Option Bool) :
    classify_27bf1934bd0d_27 s role = some .obligation ↔ s = true ∧ role "施工单位" "实行" = some true := by
  simp [classify_27bf1934bd0d_27]
example : classify_27bf1934bd0d_27 true (fun r act => some (r == "施工单位" && act == "实行")) = some .obligation := by decide
example : classify_27bf1934bd0d_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_27bf1934bd0d_27 false (fun _ _ => some true) = none := by decide
example : classify_27bf1934bd0d_27 true (fun _ _ => none) = none := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第三十条（节选）　管理单位应当采取措施
条文主体的义务与禁止类型
-/
inductive LocalMode_1e6ac418b375_30 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1e6ac418b375_30 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1e6ac418b375_30 :=
  if scope && decide (role "管理单位" "采取措施" = some true) then some .obligation else none
theorem rule_1e6ac418b375_30 (s : Bool) (role : String → String → Option Bool) :
    classify_1e6ac418b375_30 s role = some .obligation ↔ s = true ∧ role "管理单位" "采取措施" = some true := by
  simp [classify_1e6ac418b375_30]
example : classify_1e6ac418b375_30 true (fun r act => some (r == "管理单位" && act == "采取措施")) = some .obligation := by decide
example : classify_1e6ac418b375_30 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_1e6ac418b375_30 false (fun _ _ => some true) = none := by decide
example : classify_1e6ac418b375_30 true (fun _ _ => none) = none := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第二十六条（节选）　机关应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_a2d805f53855_26 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a2d805f53855_26 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a2d805f53855_26 :=
  if scope && decide (role "机关" "依法" = some true) then some .obligation else none
theorem rule_a2d805f53855_26 (s : Bool) (role : String → String → Option Bool) :
    classify_a2d805f53855_26 s role = some .obligation ↔ s = true ∧ role "机关" "依法" = some true := by
  simp [classify_a2d805f53855_26]
example : classify_a2d805f53855_26 true (fun r act => some (r == "机关" && act == "依法")) = some .obligation := by decide
example : classify_a2d805f53855_26 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a2d805f53855_26 false (fun _ _ => some true) = none := by decide
example : classify_a2d805f53855_26 true (fun _ _ => none) = none := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第四十四条（节选）　工作人员应当予以
条文主体的义务与禁止类型
-/
inductive LocalMode_a2d805f53855_44 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a2d805f53855_44 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a2d805f53855_44 :=
  if scope && decide (role "工作人员" "予以" = some true) then some .obligation else none
theorem rule_a2d805f53855_44 (s : Bool) (role : String → String → Option Bool) :
    classify_a2d805f53855_44 s role = some .obligation ↔ s = true ∧ role "工作人员" "予以" = some true := by
  simp [classify_a2d805f53855_44]
example : classify_a2d805f53855_44 true (fun r act => some (r == "工作人员" && act == "予以")) = some .obligation := by decide
example : classify_a2d805f53855_44 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a2d805f53855_44 false (fun _ _ => some true) = none := by decide
example : classify_a2d805f53855_44 true (fun _ _ => none) = none := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第四十八条（节选）　企业事业单位应当协助
条文主体的义务与禁止类型
-/
inductive LocalMode_a2d805f53855_48 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a2d805f53855_48 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a2d805f53855_48 :=
  if scope && decide (role "企业事业单位" "协助" = some true) then some .obligation else none
theorem rule_a2d805f53855_48 (s : Bool) (role : String → String → Option Bool) :
    classify_a2d805f53855_48 s role = some .obligation ↔ s = true ∧ role "企业事业单位" "协助" = some true := by
  simp [classify_a2d805f53855_48]
example : classify_a2d805f53855_48 true (fun r act => some (r == "企业事业单位" && act == "协助")) = some .obligation := by decide
example : classify_a2d805f53855_48 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a2d805f53855_48 false (fun _ _ => some true) = none := by decide
example : classify_a2d805f53855_48 true (fun _ _ => none) = none := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第十七条（节选）　新闻媒体应当无偿
条文主体的义务与禁止类型
-/
inductive LocalMode_57b3eac4a48f_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_57b3eac4a48f_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_57b3eac4a48f_17 :=
  if scope && decide (role "新闻媒体" "无偿" = some true) then some .obligation else none
theorem rule_57b3eac4a48f_17 (s : Bool) (role : String → String → Option Bool) :
    classify_57b3eac4a48f_17 s role = some .obligation ↔ s = true ∧ role "新闻媒体" "无偿" = some true := by
  simp [classify_57b3eac4a48f_17]
example : classify_57b3eac4a48f_17 true (fun r act => some (r == "新闻媒体" && act == "无偿")) = some .obligation := by decide
example : classify_57b3eac4a48f_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_57b3eac4a48f_17 false (fun _ _ => some true) = none := by decide
example : classify_57b3eac4a48f_17 true (fun _ _ => none) = none := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三十七条（节选）　医疗机构应当优先
条文主体的义务与禁止类型
-/
inductive LocalMode_4cf6228e3d8f_37 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_4cf6228e3d8f_37 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_4cf6228e3d8f_37 :=
  if scope && decide (role "医疗机构" "优先" = some true) then some .obligation else none
theorem rule_4cf6228e3d8f_37 (s : Bool) (role : String → String → Option Bool) :
    classify_4cf6228e3d8f_37 s role = some .obligation ↔ s = true ∧ role "医疗机构" "优先" = some true := by
  simp [classify_4cf6228e3d8f_37]
example : classify_4cf6228e3d8f_37 true (fun r act => some (r == "医疗机构" && act == "优先")) = some .obligation := by decide
example : classify_4cf6228e3d8f_37 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_4cf6228e3d8f_37 false (fun _ _ => some true) = none := by decide
example : classify_4cf6228e3d8f_37 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
