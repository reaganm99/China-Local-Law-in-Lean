import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第四十七条（节选）　省人民代表大会常务委员会审查
机关与会议行为对应
-/
def check_ad2f08168a05_47 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "审查" && sameMatter && scope && onRecord == some true
theorem rule_ad2f08168a05_47 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ad2f08168a05_47 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "审查" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ad2f08168a05_47, and_assoc]
example : check_ad2f08168a05_47 "省人民代表大会常务委员会" "审查" true true (some true) = true := by decide
example : check_ad2f08168a05_47 "省人民代表大会常务委员会" "审查" true true (some false) = false := by decide
example : check_ad2f08168a05_47 "省人民代表大会常务委员会" "审查" true true none = false := by decide
example : check_ad2f08168a05_47 "另一机关" "审查" true true (some true) = false := by decide
example : check_ad2f08168a05_47 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十二条（节选）　市人民代表大会会议设立
机关与会议行为对应
-/
def check_2a43a59234a9_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民代表大会" && phase == "会议设立" && sameMatter && scope && onRecord == some true
theorem rule_2a43a59234a9_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2a43a59234a9_22 who act same scope status = true ↔ who = "市人民代表大会" ∧ act = "会议设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2a43a59234a9_22, and_assoc]
example : check_2a43a59234a9_22 "市人民代表大会" "会议设立" true true (some true) = true := by decide
example : check_2a43a59234a9_22 "市人民代表大会" "会议设立" true true (some false) = false := by decide
example : check_2a43a59234a9_22 "市人民代表大会" "会议设立" true true none = false := by decide
example : check_2a43a59234a9_22 "另一机关" "会议设立" true true (some true) = false := by decide
example : check_2a43a59234a9_22 "市人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第二十九条（节选）　报城市道路行政主管部门审查
报请办理环节与受文机关
-/
def check_683f3652a228_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "城市道路行政主管部门" && phase == "报送审查" && sameMatter && scope && onRecord == some true
theorem rule_683f3652a228_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_683f3652a228_29 who act same scope status = true ↔ who = "城市道路行政主管部门" ∧ act = "报送审查" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_683f3652a228_29, and_assoc]
example : check_683f3652a228_29 "城市道路行政主管部门" "报送审查" true true (some true) = true := by decide
example : check_683f3652a228_29 "城市道路行政主管部门" "报送审查" true true (some false) = false := by decide
example : check_683f3652a228_29 "城市道路行政主管部门" "报送审查" true true none = false := by decide
example : check_683f3652a228_29 "另一机关" "报送审查" true true (some true) = false := by decide
example : check_683f3652a228_29 "城市道路行政主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
