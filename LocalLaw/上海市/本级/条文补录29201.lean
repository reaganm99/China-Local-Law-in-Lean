import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十五条（节选）　专门委员会提出
机关与会议行为对应
-/
def check_67e45eb19923_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "专门委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_67e45eb19923_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_67e45eb19923_15 who act same scope status = true ↔ who = "专门委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_67e45eb19923_15, and_assoc]
example : check_67e45eb19923_15 "专门委员会" "提出" true true (some true) = true := by decide
example : check_67e45eb19923_15 "专门委员会" "提出" true true (some false) = false := by decide
example : check_67e45eb19923_15 "专门委员会" "提出" true true none = false := by decide
example : check_67e45eb19923_15 "另一机关" "提出" true true (some true) = false := by decide
example : check_67e45eb19923_15 "专门委员会" "另一环节" true true (some true) = false := by decide

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十四条（节选）　由市人大常委会任命
明示办理机关与程序步骤
-/
def check_01c31fa0278a_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人大常委会" && phase == "任命" && sameMatter && scope && onRecord == some true
theorem rule_01c31fa0278a_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_01c31fa0278a_24 who act same scope status = true ↔ who = "市人大常委会" ∧ act = "任命" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_01c31fa0278a_24, and_assoc]
example : check_01c31fa0278a_24 "市人大常委会" "任命" true true (some true) = true := by decide
example : check_01c31fa0278a_24 "市人大常委会" "任命" true true (some false) = false := by decide
example : check_01c31fa0278a_24 "市人大常委会" "任命" true true none = false := by decide
example : check_01c31fa0278a_24 "另一机关" "任命" true true (some true) = false := by decide
example : check_01c31fa0278a_24 "市人大常委会" "另一环节" true true (some true) = false := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十二条（节选）　报市人民政府批准
报请办理环节与受文机关
-/
def check_a738fb39af4d_52 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_a738fb39af4d_52 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a738fb39af4d_52 who act same scope status = true ↔ who = "市人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a738fb39af4d_52, and_assoc]
example : check_a738fb39af4d_52 "市人民政府" "报送批准" true true (some true) = true := by decide
example : check_a738fb39af4d_52 "市人民政府" "报送批准" true true (some false) = false := by decide
example : check_a738fb39af4d_52 "市人民政府" "报送批准" true true none = false := by decide
example : check_a738fb39af4d_52 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_a738fb39af4d_52 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第十六条（节选）　向水务行政管理部门申请
向特定机关报告或申请
-/
def check_fd9a52212196_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "水务行政管理部门" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_fd9a52212196_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_fd9a52212196_16 who act same scope status = true ↔ who = "水务行政管理部门" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_fd9a52212196_16, and_assoc]
example : check_fd9a52212196_16 "水务行政管理部门" "申请" true true (some true) = true := by decide
example : check_fd9a52212196_16 "水务行政管理部门" "申请" true true (some false) = false := by decide
example : check_fd9a52212196_16 "水务行政管理部门" "申请" true true none = false := by decide
example : check_fd9a52212196_16 "另一机关" "申请" true true (some true) = false := by decide
example : check_fd9a52212196_16 "水务行政管理部门" "另一环节" true true (some true) = false := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第三十二条（节选）　由市人民政府决定
明示办理机关与程序步骤
-/
def check_0ff6f9b14ffd_32 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_0ff6f9b14ffd_32 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0ff6f9b14ffd_32 who act same scope status = true ↔ who = "市人民政府" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0ff6f9b14ffd_32, and_assoc]
example : check_0ff6f9b14ffd_32 "市人民政府" "决定" true true (some true) = true := by decide
example : check_0ff6f9b14ffd_32 "市人民政府" "决定" true true (some false) = false := by decide
example : check_0ff6f9b14ffd_32 "市人民政府" "决定" true true none = false := by decide
example : check_0ff6f9b14ffd_32 "另一机关" "决定" true true (some true) = false := by decide
example : check_0ff6f9b14ffd_32 "市人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
