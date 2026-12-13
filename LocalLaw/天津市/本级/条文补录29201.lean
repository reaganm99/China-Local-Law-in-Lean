import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二十六条（节选）　市人大常委会任免
机关与会议行为对应
-/
def check_989fe93b7488_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人大常委会" && phase == "任免" && sameMatter && scope && onRecord == some true
theorem rule_989fe93b7488_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_989fe93b7488_26 who act same scope status = true ↔ who = "市人大常委会" ∧ act = "任免" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_989fe93b7488_26, and_assoc]
example : check_989fe93b7488_26 "市人大常委会" "任免" true true (some true) = true := by decide
example : check_989fe93b7488_26 "市人大常委会" "任免" true true (some false) = false := by decide
example : check_989fe93b7488_26 "市人大常委会" "任免" true true none = false := by decide
example : check_989fe93b7488_26 "另一机关" "任免" true true (some true) = false := by decide
example : check_989fe93b7488_26 "市人大常委会" "另一环节" true true (some true) = false := by decide

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十四条（节选）　市人大常委会讨论
机关与会议行为对应
-/
def check_d4c2df3fc5cd_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人大常委会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_d4c2df3fc5cd_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d4c2df3fc5cd_14 who act same scope status = true ↔ who = "市人大常委会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d4c2df3fc5cd_14, and_assoc]
example : check_d4c2df3fc5cd_14 "市人大常委会" "讨论" true true (some true) = true := by decide
example : check_d4c2df3fc5cd_14 "市人大常委会" "讨论" true true (some false) = false := by decide
example : check_d4c2df3fc5cd_14 "市人大常委会" "讨论" true true none = false := by decide
example : check_d4c2df3fc5cd_14 "另一机关" "讨论" true true (some true) = false := by decide
example : check_d4c2df3fc5cd_14 "市人大常委会" "另一环节" true true (some true) = false := by decide

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十五条（节选）　提请全国人民代表大会常务委员会批准
提请议决的对象和环节
-/
def check_afc2181346ad_55 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "全国人民代表大会常务委员会" && phase == "提请批准" && sameMatter && scope && onRecord == some true
theorem rule_afc2181346ad_55 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_afc2181346ad_55 who act same scope status = true ↔ who = "全国人民代表大会常务委员会" ∧ act = "提请批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_afc2181346ad_55, and_assoc]
example : check_afc2181346ad_55 "全国人民代表大会常务委员会" "提请批准" true true (some true) = true := by decide
example : check_afc2181346ad_55 "全国人民代表大会常务委员会" "提请批准" true true (some false) = false := by decide
example : check_afc2181346ad_55 "全国人民代表大会常务委员会" "提请批准" true true none = false := by decide
example : check_afc2181346ad_55 "另一机关" "提请批准" true true (some true) = false := by decide
example : check_afc2181346ad_55 "全国人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第十五条（节选）　由市人民政府依法确认
明示办理机关与程序步骤
-/
def check_a4b35057b5bb_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "依法确认" && sameMatter && scope && onRecord == some true
theorem rule_a4b35057b5bb_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a4b35057b5bb_15 who act same scope status = true ↔ who = "市人民政府" ∧ act = "依法确认" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a4b35057b5bb_15, and_assoc]
example : check_a4b35057b5bb_15 "市人民政府" "依法确认" true true (some true) = true := by decide
example : check_a4b35057b5bb_15 "市人民政府" "依法确认" true true (some false) = false := by decide
example : check_a4b35057b5bb_15 "市人民政府" "依法确认" true true none = false := by decide
example : check_a4b35057b5bb_15 "另一机关" "依法确认" true true (some true) = false := by decide
example : check_a4b35057b5bb_15 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第十三条（节选）　向当地政府及上一级渔业主管部门报告
向特定机关报告或申请
-/
def check_d30e0f7c973c_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地政府及上一级渔业主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_d30e0f7c973c_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d30e0f7c973c_13 who act same scope status = true ↔ who = "当地政府及上一级渔业主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d30e0f7c973c_13, and_assoc]
example : check_d30e0f7c973c_13 "当地政府及上一级渔业主管部门" "报告" true true (some true) = true := by decide
example : check_d30e0f7c973c_13 "当地政府及上一级渔业主管部门" "报告" true true (some false) = false := by decide
example : check_d30e0f7c973c_13 "当地政府及上一级渔业主管部门" "报告" true true none = false := by decide
example : check_d30e0f7c973c_13 "另一机关" "报告" true true (some true) = false := by decide
example : check_d30e0f7c973c_13 "当地政府及上一级渔业主管部门" "另一环节" true true (some true) = false := by decide

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十三条（节选）　由市人民政府授予
明示办理机关与程序步骤
-/
def check_43572fc1f7f1_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "授予" && sameMatter && scope && onRecord == some true
theorem rule_43572fc1f7f1_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_43572fc1f7f1_13 who act same scope status = true ↔ who = "市人民政府" ∧ act = "授予" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_43572fc1f7f1_13, and_assoc]
example : check_43572fc1f7f1_13 "市人民政府" "授予" true true (some true) = true := by decide
example : check_43572fc1f7f1_13 "市人民政府" "授予" true true (some false) = false := by decide
example : check_43572fc1f7f1_13 "市人民政府" "授予" true true none = false := by decide
example : check_43572fc1f7f1_13 "另一机关" "授予" true true (some true) = false := by decide
example : check_43572fc1f7f1_13 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十七条（节选）　经大会主席团审议通过
经指定机关办理的程序前提
-/
def check_83d7a4b95db2_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "大会主席团" && phase == "审议通过" && sameMatter && scope && onRecord == some true
theorem rule_83d7a4b95db2_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_83d7a4b95db2_17 who act same scope status = true ↔ who = "大会主席团" ∧ act = "审议通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_83d7a4b95db2_17, and_assoc]
example : check_83d7a4b95db2_17 "大会主席团" "审议通过" true true (some true) = true := by decide
example : check_83d7a4b95db2_17 "大会主席团" "审议通过" true true (some false) = false := by decide
example : check_83d7a4b95db2_17 "大会主席团" "审议通过" true true none = false := by decide
example : check_83d7a4b95db2_17 "另一机关" "审议通过" true true (some true) = false := by decide
example : check_83d7a4b95db2_17 "大会主席团" "另一环节" true true (some true) = false := by decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十条（节选）　市、区人大常委会听取和审议
机关与会议行为对应
-/
def check_83d7a4b95db2_30 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市、区人大常委会" && phase == "听取和审议" && sameMatter && scope && onRecord == some true
theorem rule_83d7a4b95db2_30 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_83d7a4b95db2_30 who act same scope status = true ↔ who = "市、区人大常委会" ∧ act = "听取和审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_83d7a4b95db2_30, and_assoc]
example : check_83d7a4b95db2_30 "市、区人大常委会" "听取和审议" true true (some true) = true := by decide
example : check_83d7a4b95db2_30 "市、区人大常委会" "听取和审议" true true (some false) = false := by decide
example : check_83d7a4b95db2_30 "市、区人大常委会" "听取和审议" true true none = false := by decide
example : check_83d7a4b95db2_30 "另一机关" "听取和审议" true true (some true) = false := by decide
example : check_83d7a4b95db2_30 "市、区人大常委会" "另一环节" true true (some true) = false := by decide

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十四条（节选）　市、区人大常委会听取和审议
机关与会议行为对应
-/
def check_83d7a4b95db2_34 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市、区人大常委会" && phase == "听取和审议" && sameMatter && scope && onRecord == some true
theorem rule_83d7a4b95db2_34 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_83d7a4b95db2_34 who act same scope status = true ↔ who = "市、区人大常委会" ∧ act = "听取和审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_83d7a4b95db2_34, and_assoc]
example : check_83d7a4b95db2_34 "市、区人大常委会" "听取和审议" true true (some true) = true := by decide
example : check_83d7a4b95db2_34 "市、区人大常委会" "听取和审议" true true (some false) = false := by decide
example : check_83d7a4b95db2_34 "市、区人大常委会" "听取和审议" true true none = false := by decide
example : check_83d7a4b95db2_34 "另一机关" "听取和审议" true true (some true) = false := by decide
example : check_83d7a4b95db2_34 "市、区人大常委会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
