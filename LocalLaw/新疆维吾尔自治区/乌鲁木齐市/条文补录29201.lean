import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十八条（节选）　经市人民代表大会常务委员会会议审议通过
经指定机关办理的程序前提
-/
def check_6c0ccca11d67_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民代表大会常务委员会" && phase == "会议审议通过" && sameMatter && scope && onRecord == some true
theorem rule_6c0ccca11d67_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6c0ccca11d67_18 who act same scope status = true ↔ who = "市人民代表大会常务委员会" ∧ act = "会议审议通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6c0ccca11d67_18, and_assoc]
example : check_6c0ccca11d67_18 "市人民代表大会常务委员会" "会议审议通过" true true (some true) = true := by decide
example : check_6c0ccca11d67_18 "市人民代表大会常务委员会" "会议审议通过" true true (some false) = false := by decide
example : check_6c0ccca11d67_18 "市人民代表大会常务委员会" "会议审议通过" true true none = false := by decide
example : check_6c0ccca11d67_18 "另一机关" "会议审议通过" true true (some true) = false := by decide
example : check_6c0ccca11d67_18 "市人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三十八条（节选）　向市人民政府提出
向特定机关报告或申请
-/
def check_55f0e797b17b_38 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_55f0e797b17b_38 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_55f0e797b17b_38 who act same scope status = true ↔ who = "市人民政府" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_55f0e797b17b_38, and_assoc]
example : check_55f0e797b17b_38 "市人民政府" "提出" true true (some true) = true := by decide
example : check_55f0e797b17b_38 "市人民政府" "提出" true true (some false) = false := by decide
example : check_55f0e797b17b_38 "市人民政府" "提出" true true none = false := by decide
example : check_55f0e797b17b_38 "另一机关" "提出" true true (some true) = false := by decide
example : check_55f0e797b17b_38 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十二条（节选）　报经水务行政主管部门批准
报经批准等前提核验
-/
def check_50a753d7c8bd_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "水务行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_50a753d7c8bd_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_50a753d7c8bd_22 who act same scope status = true ↔ who = "水务行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_50a753d7c8bd_22, and_assoc]
example : check_50a753d7c8bd_22 "水务行政主管部门" "批准" true true (some true) = true := by decide
example : check_50a753d7c8bd_22 "水务行政主管部门" "批准" true true (some false) = false := by decide
example : check_50a753d7c8bd_22 "水务行政主管部门" "批准" true true none = false := by decide
example : check_50a753d7c8bd_22 "另一机关" "批准" true true (some true) = false := by decide
example : check_50a753d7c8bd_22 "水务行政主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
