import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第四条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_fe6b5380da82_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_4 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_fe6b5380da82_4]
example : dept_fe6b5380da82_4 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_fe6b5380da82_4 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_4 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_4 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十六条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_fe6b5380da82_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_fe6b5380da82_16]
example : dept_fe6b5380da82_16 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_fe6b5380da82_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十八条（节选）　生态环境主管部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "生态环境" "主管部门" = some true)
theorem rule_fe6b5380da82_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "生态环境" "主管部门" = some true := by simp [dept_fe6b5380da82_18]
example : dept_fe6b5380da82_18 1 true (fun _ a f => some (a == "生态环境" && f == "主管部门")) = true := by decide
example : dept_fe6b5380da82_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十九条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_fe6b5380da82_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_fe6b5380da82_19]
example : dept_fe6b5380da82_19 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_fe6b5380da82_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十条（节选）　住房城乡建设主管部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "住房城乡建设" "主管部门" = some true)
theorem rule_fe6b5380da82_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "住房城乡建设" "主管部门" = some true := by simp [dept_fe6b5380da82_20]
example : dept_fe6b5380da82_20 1 true (fun _ a f => some (a == "住房城乡建设" && f == "主管部门")) = true := by decide
example : dept_fe6b5380da82_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十四条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_fe6b5380da82_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_fe6b5380da82_24]
example : dept_fe6b5380da82_24 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_fe6b5380da82_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十七条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_fe6b5380da82_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_fe6b5380da82_27]
example : dept_fe6b5380da82_27 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_fe6b5380da82_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十九条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_fe6b5380da82_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_fe6b5380da82_29]
example : dept_fe6b5380da82_29 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_fe6b5380da82_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第三十七条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_fe6b5380da82_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_fe6b5380da82_37]
example : dept_fe6b5380da82_37 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_fe6b5380da82_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第三十八条（节选）　卫生计生监督机构
部门的职能领域与原文称谓
-/
def dept_fe6b5380da82_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生计生" "监督机构" = some true)
theorem rule_fe6b5380da82_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_fe6b5380da82_38 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生计生" "监督机构" = some true := by simp [dept_fe6b5380da82_38]
example : dept_fe6b5380da82_38 1 true (fun _ a f => some (a == "卫生计生" && f == "监督机构")) = true := by decide
example : dept_fe6b5380da82_38 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_fe6b5380da82_38 1 true (fun _ _ _ => none) = false := by decide
example : dept_fe6b5380da82_38 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第五条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_5]
example : dept_19da1a6ddcf5_5 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第八条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_8]
example : dept_19da1a6ddcf5_8 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_8 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_10]
example : dept_19da1a6ddcf5_10 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十二条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_12]
example : dept_19da1a6ddcf5_12 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十六条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_16]
example : dept_19da1a6ddcf5_16 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第十九条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_19]
example : dept_19da1a6ddcf5_19 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_19da1a6ddcf5_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_19da1a6ddcf5_20]
example : dept_19da1a6ddcf5_20 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十一条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_21]
example : dept_19da1a6ddcf5_21 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十九条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_29]
example : dept_19da1a6ddcf5_29 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十一条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_31 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_31]
example : dept_19da1a6ddcf5_31 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_31 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_31 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_31 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四十条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_40 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_40]
example : dept_19da1a6ddcf5_40 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_40 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_40 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_40 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四十一条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_41 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_41]
example : dept_19da1a6ddcf5_41 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_41 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_41 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_41 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四十五条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_45 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_45 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_45 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_45]
example : dept_19da1a6ddcf5_45 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_45 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_45 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_45 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四十六条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_46 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_46]
example : dept_19da1a6ddcf5_46 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_46 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_46 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_46 1 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第四十九条（节选）　文化和旅游主管部门
部门的职能领域与原文称谓
-/
def dept_19da1a6ddcf5_49 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true)
theorem rule_19da1a6ddcf5_49 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_19da1a6ddcf5_49 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化和旅游" "主管部门" = some true := by simp [dept_19da1a6ddcf5_49]
example : dept_19da1a6ddcf5_49 1 true (fun _ a f => some (a == "文化和旅游" && f == "主管部门")) = true := by decide
example : dept_19da1a6ddcf5_49 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_19da1a6ddcf5_49 1 true (fun _ _ _ => none) = false := by decide
example : dept_19da1a6ddcf5_49 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
