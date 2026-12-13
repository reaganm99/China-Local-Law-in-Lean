import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第十四条（节选）　人民政府应当立即
条文主体的义务与禁止类型
-/
inductive LocalMode_5f807ff1a5ba_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_5f807ff1a5ba_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_5f807ff1a5ba_14 :=
  if scope && decide (role "人民政府" "立即" = some true) then some .obligation else none
theorem rule_5f807ff1a5ba_14 (s : Bool) (role : String → String → Option Bool) :
    classify_5f807ff1a5ba_14 s role = some .obligation ↔ s = true ∧ role "人民政府" "立即" = some true := by
  simp [classify_5f807ff1a5ba_14]
example : classify_5f807ff1a5ba_14 true (fun r act => some (r == "人民政府" && act == "立即")) = some .obligation := by decide
example : classify_5f807ff1a5ba_14 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_5f807ff1a5ba_14 false (fun _ _ => some true) = none := by decide
example : classify_5f807ff1a5ba_14 true (fun _ _ => none) = none := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十二条（节选）　人民政府应当组织开展
条文主体的义务与禁止类型
-/
inductive LocalMode_a57b32c2d1d4_32 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a57b32c2d1d4_32 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a57b32c2d1d4_32 :=
  if scope && decide (role "人民政府" "组织开展" = some true) then some .obligation else none
theorem rule_a57b32c2d1d4_32 (s : Bool) (role : String → String → Option Bool) :
    classify_a57b32c2d1d4_32 s role = some .obligation ↔ s = true ∧ role "人民政府" "组织开展" = some true := by
  simp [classify_a57b32c2d1d4_32]
example : classify_a57b32c2d1d4_32 true (fun r act => some (r == "人民政府" && act == "组织开展")) = some .obligation := by decide
example : classify_a57b32c2d1d4_32 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a57b32c2d1d4_32 false (fun _ _ => some true) = none := by decide
example : classify_a57b32c2d1d4_32 true (fun _ _ => none) = none := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十八条（节选）　其所在单位应当提供
条文主体的义务与禁止类型
-/
inductive LocalMode_a57b32c2d1d4_38 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a57b32c2d1d4_38 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a57b32c2d1d4_38 :=
  if scope && decide (role "其所在单位" "提供" = some true) then some .obligation else none
theorem rule_a57b32c2d1d4_38 (s : Bool) (role : String → String → Option Bool) :
    classify_a57b32c2d1d4_38 s role = some .obligation ↔ s = true ∧ role "其所在单位" "提供" = some true := by
  simp [classify_a57b32c2d1d4_38]
example : classify_a57b32c2d1d4_38 true (fun r act => some (r == "其所在单位" && act == "提供")) = some .obligation := by decide
example : classify_a57b32c2d1d4_38 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a57b32c2d1d4_38 false (fun _ _ => some true) = none := by decide
example : classify_a57b32c2d1d4_38 true (fun _ _ => none) = none := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第十七条（节选）　医务人员应当严格
条文主体的义务与禁止类型
-/
inductive LocalMode_e4c371b8f299_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e4c371b8f299_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e4c371b8f299_17 :=
  if scope && decide (role "医务人员" "严格" = some true) then some .obligation else none
theorem rule_e4c371b8f299_17 (s : Bool) (role : String → String → Option Bool) :
    classify_e4c371b8f299_17 s role = some .obligation ↔ s = true ∧ role "医务人员" "严格" = some true := by
  simp [classify_e4c371b8f299_17]
example : classify_e4c371b8f299_17 true (fun r act => some (r == "医务人员" && act == "严格")) = some .obligation := by decide
example : classify_e4c371b8f299_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e4c371b8f299_17 false (fun _ _ => some true) = none := by decide
example : classify_e4c371b8f299_17 true (fun _ _ => none) = none := by decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第十七条（节选）　公安机关应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_df5549b40c7b_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_df5549b40c7b_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_df5549b40c7b_17 :=
  if scope && decide (role "公安机关" "依法" = some true) then some .obligation else none
theorem rule_df5549b40c7b_17 (s : Bool) (role : String → String → Option Bool) :
    classify_df5549b40c7b_17 s role = some .obligation ↔ s = true ∧ role "公安机关" "依法" = some true := by
  simp [classify_df5549b40c7b_17]
example : classify_df5549b40c7b_17 true (fun r act => some (r == "公安机关" && act == "依法")) = some .obligation := by decide
example : classify_df5549b40c7b_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_df5549b40c7b_17 false (fun _ _ => some true) = none := by decide
example : classify_df5549b40c7b_17 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
