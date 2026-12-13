import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第二十五条（节选）　经营者应当积极
条文主体的义务与禁止类型
-/
inductive LocalMode_7d869faea8dd_25 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_7d869faea8dd_25 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_7d869faea8dd_25 :=
  if scope && decide (role "经营者" "积极" = some true) then some .obligation else none
theorem rule_7d869faea8dd_25 (s : Bool) (role : String → String → Option Bool) :
    classify_7d869faea8dd_25 s role = some .obligation ↔ s = true ∧ role "经营者" "积极" = some true := by
  simp [classify_7d869faea8dd_25]
example : classify_7d869faea8dd_25 true (fun r act => some (r == "经营者" && act == "积极")) = some .obligation := by decide
example : classify_7d869faea8dd_25 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_7d869faea8dd_25 false (fun _ _ => some true) = none := by decide
example : classify_7d869faea8dd_25 true (fun _ _ => none) = none := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第四十九条（节选）　施工单位应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_6713cf1183f8_49 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_6713cf1183f8_49 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_6713cf1183f8_49 :=
  if scope && decide (role "施工单位" "依法" = some true) then some .obligation else none
theorem rule_6713cf1183f8_49 (s : Bool) (role : String → String → Option Bool) :
    classify_6713cf1183f8_49 s role = some .obligation ↔ s = true ∧ role "施工单位" "依法" = some true := by
  simp [classify_6713cf1183f8_49]
example : classify_6713cf1183f8_49 true (fun r act => some (r == "施工单位" && act == "依法")) = some .obligation := by decide
example : classify_6713cf1183f8_49 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_6713cf1183f8_49 false (fun _ _ => some true) = none := by decide
example : classify_6713cf1183f8_49 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
