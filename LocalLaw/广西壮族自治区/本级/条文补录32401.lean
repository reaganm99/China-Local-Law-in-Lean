import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十七条（节选）　有关部门应当保障
条文主体的义务与禁止类型
-/
inductive LocalMode_0725ff15442c_37 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0725ff15442c_37 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0725ff15442c_37 :=
  if scope && decide (role "有关部门" "保障" = some true) then some .obligation else none
theorem rule_0725ff15442c_37 (s : Bool) (role : String → String → Option Bool) :
    classify_0725ff15442c_37 s role = some .obligation ↔ s = true ∧ role "有关部门" "保障" = some true := by
  simp [classify_0725ff15442c_37]
example : classify_0725ff15442c_37 true (fun r act => some (r == "有关部门" && act == "保障")) = some .obligation := by decide
example : classify_0725ff15442c_37 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0725ff15442c_37 false (fun _ _ => some true) = none := by decide
example : classify_0725ff15442c_37 true (fun _ _ => none) = none := by decide

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第九条（节选）　学校应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_e77a4d17dba5_9 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e77a4d17dba5_9 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e77a4d17dba5_9 :=
  if scope && decide (role "学校" "按照规定" = some true) then some .obligation else none
theorem rule_e77a4d17dba5_9 (s : Bool) (role : String → String → Option Bool) :
    classify_e77a4d17dba5_9 s role = some .obligation ↔ s = true ∧ role "学校" "按照规定" = some true := by
  simp [classify_e77a4d17dba5_9]
example : classify_e77a4d17dba5_9 true (fun r act => some (r == "学校" && act == "按照规定")) = some .obligation := by decide
example : classify_e77a4d17dba5_9 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e77a4d17dba5_9 false (fun _ _ => some true) = none := by decide
example : classify_e77a4d17dba5_9 true (fun _ _ => none) = none := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十六条（节选）　机构应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_869e5ca53212_16 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_869e5ca53212_16 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_869e5ca53212_16 :=
  if scope && decide (role "机构" "按照" = some true) then some .obligation else none
theorem rule_869e5ca53212_16 (s : Bool) (role : String → String → Option Bool) :
    classify_869e5ca53212_16 s role = some .obligation ↔ s = true ∧ role "机构" "按照" = some true := by
  simp [classify_869e5ca53212_16]
example : classify_869e5ca53212_16 true (fun r act => some (r == "机构" && act == "按照")) = some .obligation := by decide
example : classify_869e5ca53212_16 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_869e5ca53212_16 false (fun _ _ => some true) = none := by decide
example : classify_869e5ca53212_16 true (fun _ _ => none) = none := by decide

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十四条（节选）　医疗卫生机构应当遵守
条文主体的义务与禁止类型
-/
inductive LocalMode_6bd0c9510954_24 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_6bd0c9510954_24 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_6bd0c9510954_24 :=
  if scope && decide (role "医疗卫生机构" "遵守" = some true) then some .obligation else none
theorem rule_6bd0c9510954_24 (s : Bool) (role : String → String → Option Bool) :
    classify_6bd0c9510954_24 s role = some .obligation ↔ s = true ∧ role "医疗卫生机构" "遵守" = some true := by
  simp [classify_6bd0c9510954_24]
example : classify_6bd0c9510954_24 true (fun r act => some (r == "医疗卫生机构" && act == "遵守")) = some .obligation := by decide
example : classify_6bd0c9510954_24 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_6bd0c9510954_24 false (fun _ _ => some true) = none := by decide
example : classify_6bd0c9510954_24 true (fun _ _ => none) = none := by decide

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十七条（节选）　医疗机构应当开展
条文主体的义务与禁止类型
-/
inductive LocalMode_6bd0c9510954_37 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_6bd0c9510954_37 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_6bd0c9510954_37 :=
  if scope && decide (role "医疗机构" "开展" = some true) then some .obligation else none
theorem rule_6bd0c9510954_37 (s : Bool) (role : String → String → Option Bool) :
    classify_6bd0c9510954_37 s role = some .obligation ↔ s = true ∧ role "医疗机构" "开展" = some true := by
  simp [classify_6bd0c9510954_37]
example : classify_6bd0c9510954_37 true (fun r act => some (r == "医疗机构" && act == "开展")) = some .obligation := by decide
example : classify_6bd0c9510954_37 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_6bd0c9510954_37 false (fun _ _ => some true) = none := by decide
example : classify_6bd0c9510954_37 true (fun _ _ => none) = none := by decide

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第八条（节选）　工作人员必须严格
条文主体的义务与禁止类型
-/
inductive LocalMode_bb4dc76cee02_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_bb4dc76cee02_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_bb4dc76cee02_8 :=
  if scope && decide (role "工作人员" "严格" = some true) then some .obligation else none
theorem rule_bb4dc76cee02_8 (s : Bool) (role : String → String → Option Bool) :
    classify_bb4dc76cee02_8 s role = some .obligation ↔ s = true ∧ role "工作人员" "严格" = some true := by
  simp [classify_bb4dc76cee02_8]
example : classify_bb4dc76cee02_8 true (fun r act => some (r == "工作人员" && act == "严格")) = some .obligation := by decide
example : classify_bb4dc76cee02_8 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_bb4dc76cee02_8 false (fun _ _ => some true) = none := by decide
example : classify_bb4dc76cee02_8 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
