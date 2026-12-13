import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第十一条（节选）　生产者应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_45a90e957fdf_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_45a90e957fdf_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_45a90e957fdf_11 :=
  if scope && decide (role "生产者" "按照" = some true) then some .obligation else none
theorem rule_45a90e957fdf_11 (s : Bool) (role : String → String → Option Bool) :
    classify_45a90e957fdf_11 s role = some .obligation ↔ s = true ∧ role "生产者" "按照" = some true := by
  simp [classify_45a90e957fdf_11]
example : classify_45a90e957fdf_11 true (fun r act => some (r == "生产者" && act == "按照")) = some .obligation := by decide
example : classify_45a90e957fdf_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_45a90e957fdf_11 false (fun _ _ => some true) = none := by decide
example : classify_45a90e957fdf_11 true (fun _ _ => none) = none := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第十八条（节选）　经营单位应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_a33ab50857a3_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a33ab50857a3_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a33ab50857a3_18 :=
  if scope && decide (role "经营单位" "依法" = some true) then some .obligation else none
theorem rule_a33ab50857a3_18 (s : Bool) (role : String → String → Option Bool) :
    classify_a33ab50857a3_18 s role = some .obligation ↔ s = true ∧ role "经营单位" "依法" = some true := by
  simp [classify_a33ab50857a3_18]
example : classify_a33ab50857a3_18 true (fun r act => some (r == "经营单位" && act == "依法")) = some .obligation := by decide
example : classify_a33ab50857a3_18 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a33ab50857a3_18 false (fun _ _ => some true) = none := by decide
example : classify_a33ab50857a3_18 true (fun _ _ => none) = none := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十一条（节选）　主管部门应当参加
条文主体的义务与禁止类型
-/
inductive LocalMode_e41c11b29d9b_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e41c11b29d9b_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e41c11b29d9b_11 :=
  if scope && decide (role "主管部门" "参加" = some true) then some .obligation else none
theorem rule_e41c11b29d9b_11 (s : Bool) (role : String → String → Option Bool) :
    classify_e41c11b29d9b_11 s role = some .obligation ↔ s = true ∧ role "主管部门" "参加" = some true := by
  simp [classify_e41c11b29d9b_11]
example : classify_e41c11b29d9b_11 true (fun r act => some (r == "主管部门" && act == "参加")) = some .obligation := by decide
example : classify_e41c11b29d9b_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e41c11b29d9b_11 false (fun _ _ => some true) = none := by decide
example : classify_e41c11b29d9b_11 true (fun _ _ => none) = none := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第二十三条（节选）　有关部门应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_22c157c3bc7f_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_22c157c3bc7f_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_22c157c3bc7f_23 :=
  if scope && decide (role "有关部门" "加强" = some true) then some .obligation else none
theorem rule_22c157c3bc7f_23 (s : Bool) (role : String → String → Option Bool) :
    classify_22c157c3bc7f_23 s role = some .obligation ↔ s = true ∧ role "有关部门" "加强" = some true := by
  simp [classify_22c157c3bc7f_23]
example : classify_22c157c3bc7f_23 true (fun r act => some (r == "有关部门" && act == "加强")) = some .obligation := by decide
example : classify_22c157c3bc7f_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_22c157c3bc7f_23 false (fun _ _ => some true) = none := by decide
example : classify_22c157c3bc7f_23 true (fun _ _ => none) = none := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第十九条（节选）　主管部门应当结合
条文主体的义务与禁止类型
-/
inductive LocalMode_6a3d19fac669_19 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_6a3d19fac669_19 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_6a3d19fac669_19 :=
  if scope && decide (role "主管部门" "结合" = some true) then some .obligation else none
theorem rule_6a3d19fac669_19 (s : Bool) (role : String → String → Option Bool) :
    classify_6a3d19fac669_19 s role = some .obligation ↔ s = true ∧ role "主管部门" "结合" = some true := by
  simp [classify_6a3d19fac669_19]
example : classify_6a3d19fac669_19 true (fun r act => some (r == "主管部门" && act == "结合")) = some .obligation := by decide
example : classify_6a3d19fac669_19 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_6a3d19fac669_19 false (fun _ _ => some true) = none := by decide
example : classify_6a3d19fac669_19 true (fun _ _ => none) = none := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第十三条（节选）　企业事业单位应当及时
条文主体的义务与禁止类型
-/
inductive LocalMode_aee67845f267_13 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_aee67845f267_13 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_aee67845f267_13 :=
  if scope && decide (role "企业事业单位" "及时" = some true) then some .obligation else none
theorem rule_aee67845f267_13 (s : Bool) (role : String → String → Option Bool) :
    classify_aee67845f267_13 s role = some .obligation ↔ s = true ∧ role "企业事业单位" "及时" = some true := by
  simp [classify_aee67845f267_13]
example : classify_aee67845f267_13 true (fun r act => some (r == "企业事业单位" && act == "及时")) = some .obligation := by decide
example : classify_aee67845f267_13 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_aee67845f267_13 false (fun _ _ => some true) = none := by decide
example : classify_aee67845f267_13 true (fun _ _ => none) = none := by decide

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第二十五条（节选）　设计单位应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_3c67da2c6372_25 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3c67da2c6372_25 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3c67da2c6372_25 :=
  if scope && decide (role "设计单位" "按照规定" = some true) then some .obligation else none
theorem rule_3c67da2c6372_25 (s : Bool) (role : String → String → Option Bool) :
    classify_3c67da2c6372_25 s role = some .obligation ↔ s = true ∧ role "设计单位" "按照规定" = some true := by
  simp [classify_3c67da2c6372_25]
example : classify_3c67da2c6372_25 true (fun r act => some (r == "设计单位" && act == "按照规定")) = some .obligation := by decide
example : classify_3c67da2c6372_25 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3c67da2c6372_25 false (fun _ _ => some true) = none := by decide
example : classify_3c67da2c6372_25 true (fun _ _ => none) = none := by decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第九条（节选）　建设单位应当进行
条文主体的义务与禁止类型
-/
inductive LocalMode_b42ffe59787e_9 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b42ffe59787e_9 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b42ffe59787e_9 :=
  if scope && decide (role "建设单位" "进行" = some true) then some .obligation else none
theorem rule_b42ffe59787e_9 (s : Bool) (role : String → String → Option Bool) :
    classify_b42ffe59787e_9 s role = some .obligation ↔ s = true ∧ role "建设单位" "进行" = some true := by
  simp [classify_b42ffe59787e_9]
example : classify_b42ffe59787e_9 true (fun r act => some (r == "建设单位" && act == "进行")) = some .obligation := by decide
example : classify_b42ffe59787e_9 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_b42ffe59787e_9 false (fun _ _ => some true) = none := by decide
example : classify_b42ffe59787e_9 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
