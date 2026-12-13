import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第十四条（节选）　由各区人民政府指定
明示办理机关与程序步骤
-/
def check_7d869faea8dd_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "各区人民政府" && phase == "指定" && sameMatter && scope && onRecord == some true
theorem rule_7d869faea8dd_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7d869faea8dd_14 who act same scope status = true ↔ who = "各区人民政府" ∧ act = "指定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7d869faea8dd_14, and_assoc]
example : check_7d869faea8dd_14 "各区人民政府" "指定" true true (some true) = true := by decide
example : check_7d869faea8dd_14 "各区人民政府" "指定" true true (some false) = false := by decide
example : check_7d869faea8dd_14 "各区人民政府" "指定" true true none = false := by decide
example : check_7d869faea8dd_14 "另一机关" "指定" true true (some true) = false := by decide
example : check_7d869faea8dd_14 "各区人民政府" "另一环节" true true (some true) = false := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第三十三条（节选）　向渔业行政主管部门报告
向特定机关报告或申请
-/
def check_1e05d82c6c55_33 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "渔业行政主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_1e05d82c6c55_33 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1e05d82c6c55_33 who act same scope status = true ↔ who = "渔业行政主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1e05d82c6c55_33, and_assoc]
example : check_1e05d82c6c55_33 "渔业行政主管部门" "报告" true true (some true) = true := by decide
example : check_1e05d82c6c55_33 "渔业行政主管部门" "报告" true true (some false) = false := by decide
example : check_1e05d82c6c55_33 "渔业行政主管部门" "报告" true true none = false := by decide
example : check_1e05d82c6c55_33 "另一机关" "报告" true true (some true) = false := by decide
example : check_1e05d82c6c55_33 "渔业行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第十八条（节选）　经景区管理机构同意
经指定机关办理的程序前提
-/
def check_f727755933b9_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "景区管理机构" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_f727755933b9_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f727755933b9_18 who act same scope status = true ↔ who = "景区管理机构" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f727755933b9_18, and_assoc]
example : check_f727755933b9_18 "景区管理机构" "同意" true true (some true) = true := by decide
example : check_f727755933b9_18 "景区管理机构" "同意" true true (some false) = false := by decide
example : check_f727755933b9_18 "景区管理机构" "同意" true true none = false := by decide
example : check_f727755933b9_18 "另一机关" "同意" true true (some true) = false := by decide
example : check_f727755933b9_18 "景区管理机构" "另一环节" true true (some true) = false := by decide

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第十四条（节选）　未经水行政主管部门批准
未经批准等前提的核验
-/
def check_4a06e3ccb353_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "水行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some false
theorem rule_4a06e3ccb353_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_4a06e3ccb353_14 who act same scope status = true ↔ who = "水行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some false := by
  simp [check_4a06e3ccb353_14, and_assoc]
example : check_4a06e3ccb353_14 "水行政主管部门" "批准" true true (some false) = true := by decide
example : check_4a06e3ccb353_14 "水行政主管部门" "批准" true true (some true) = false := by decide
example : check_4a06e3ccb353_14 "水行政主管部门" "批准" true true none = false := by decide
example : check_4a06e3ccb353_14 "另一机关" "批准" true true (some false) = false := by decide
example : check_4a06e3ccb353_14 "水行政主管部门" "另一环节" true true (some false) = false := by decide

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第二十一条（节选）　未经水行政主管部门批准
未经批准等前提的核验
-/
def check_4a06e3ccb353_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "水行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some false
theorem rule_4a06e3ccb353_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_4a06e3ccb353_21 who act same scope status = true ↔ who = "水行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some false := by
  simp [check_4a06e3ccb353_21, and_assoc]
example : check_4a06e3ccb353_21 "水行政主管部门" "批准" true true (some false) = true := by decide
example : check_4a06e3ccb353_21 "水行政主管部门" "批准" true true (some true) = false := by decide
example : check_4a06e3ccb353_21 "水行政主管部门" "批准" true true none = false := by decide
example : check_4a06e3ccb353_21 "另一机关" "批准" true true (some false) = false := by decide
example : check_4a06e3ccb353_21 "水行政主管部门" "另一环节" true true (some false) = false := by decide

end LocalLaw.Supplement
