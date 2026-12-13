import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第三条（节选）　县级以上人民政府应当建立
机关与会议行为对应
-/
def check_6697d04bee62_3 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府" && phase == "应当建立" && sameMatter && scope && onRecord == some true
theorem rule_6697d04bee62_3 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6697d04bee62_3 who act same scope status = true ↔ who = "县级以上人民政府" ∧ act = "应当建立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6697d04bee62_3, and_assoc]
example : check_6697d04bee62_3 "县级以上人民政府" "应当建立" true true (some true) = true := by decide
example : check_6697d04bee62_3 "县级以上人民政府" "应当建立" true true (some false) = false := by decide
example : check_6697d04bee62_3 "县级以上人民政府" "应当建立" true true none = false := by decide
example : check_6697d04bee62_3 "另一机关" "应当建立" true true (some true) = false := by decide
example : check_6697d04bee62_3 "县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十条（节选）　向省人民政府科学技术主管部门提出申请
向特定机关报告或申请
-/
def check_ffc39548f648_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府科学技术主管部门" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_ffc39548f648_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ffc39548f648_10 who act same scope status = true ↔ who = "省人民政府科学技术主管部门" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ffc39548f648_10, and_assoc]
example : check_ffc39548f648_10 "省人民政府科学技术主管部门" "提出申请" true true (some true) = true := by decide
example : check_ffc39548f648_10 "省人民政府科学技术主管部门" "提出申请" true true (some false) = false := by decide
example : check_ffc39548f648_10 "省人民政府科学技术主管部门" "提出申请" true true none = false := by decide
example : check_ffc39548f648_10 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_ffc39548f648_10 "省人民政府科学技术主管部门" "另一环节" true true (some true) = false := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第八条（节选）　有关人民政府应当建立
机关与会议行为对应
-/
def check_c93d9065b1c4_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "有关人民政府" && phase == "应当建立" && sameMatter && scope && onRecord == some true
theorem rule_c93d9065b1c4_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c93d9065b1c4_8 who act same scope status = true ↔ who = "有关人民政府" ∧ act = "应当建立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c93d9065b1c4_8, and_assoc]
example : check_c93d9065b1c4_8 "有关人民政府" "应当建立" true true (some true) = true := by decide
example : check_c93d9065b1c4_8 "有关人民政府" "应当建立" true true (some false) = false := by decide
example : check_c93d9065b1c4_8 "有关人民政府" "应当建立" true true none = false := by decide
example : check_c93d9065b1c4_8 "另一机关" "应当建立" true true (some true) = false := by decide
example : check_c93d9065b1c4_8 "有关人民政府" "另一环节" true true (some true) = false := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第十七条（节选）　向渔政监督管理机构提出申请
向特定机关报告或申请
-/
def check_1f04223f90c3_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "渔政监督管理机构" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_1f04223f90c3_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1f04223f90c3_17 who act same scope status = true ↔ who = "渔政监督管理机构" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1f04223f90c3_17, and_assoc]
example : check_1f04223f90c3_17 "渔政监督管理机构" "提出申请" true true (some true) = true := by decide
example : check_1f04223f90c3_17 "渔政监督管理机构" "提出申请" true true (some false) = false := by decide
example : check_1f04223f90c3_17 "渔政监督管理机构" "提出申请" true true none = false := by decide
example : check_1f04223f90c3_17 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_1f04223f90c3_17 "渔政监督管理机构" "另一环节" true true (some true) = false := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第四十一条（节选）　向本级人民代表大会常务委员会报告
向特定机关报告或申请
-/
def check_591612901918_41 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民代表大会常务委员会" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_591612901918_41 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_591612901918_41 who act same scope status = true ↔ who = "本级人民代表大会常务委员会" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_591612901918_41, and_assoc]
example : check_591612901918_41 "本级人民代表大会常务委员会" "报告" true true (some true) = true := by decide
example : check_591612901918_41 "本级人民代表大会常务委员会" "报告" true true (some false) = false := by decide
example : check_591612901918_41 "本级人民代表大会常务委员会" "报告" true true none = false := by decide
example : check_591612901918_41 "另一机关" "报告" true true (some true) = false := by decide
example : check_591612901918_41 "本级人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
