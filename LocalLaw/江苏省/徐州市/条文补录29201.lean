import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第十六条（节选）　经风景区管理机构审核同意
经指定机关办理的程序前提
-/
def check_1cd05361d3a9_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "风景区管理机构" && phase == "审核同意" && sameMatter && scope && onRecord == some true
theorem rule_1cd05361d3a9_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1cd05361d3a9_16 who act same scope status = true ↔ who = "风景区管理机构" ∧ act = "审核同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1cd05361d3a9_16, and_assoc]
example : check_1cd05361d3a9_16 "风景区管理机构" "审核同意" true true (some true) = true := by decide
example : check_1cd05361d3a9_16 "风景区管理机构" "审核同意" true true (some false) = false := by decide
example : check_1cd05361d3a9_16 "风景区管理机构" "审核同意" true true none = false := by decide
example : check_1cd05361d3a9_16 "另一机关" "审核同意" true true (some true) = false := by decide
example : check_1cd05361d3a9_16 "风景区管理机构" "另一环节" true true (some true) = false := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第六十二条（节选）　向有关主管部门报告
向特定机关报告或申请
-/
def check_80715d826da0_62 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "有关主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_80715d826da0_62 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_80715d826da0_62 who act same scope status = true ↔ who = "有关主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_80715d826da0_62, and_assoc]
example : check_80715d826da0_62 "有关主管部门" "报告" true true (some true) = true := by decide
example : check_80715d826da0_62 "有关主管部门" "报告" true true (some false) = false := by decide
example : check_80715d826da0_62 "有关主管部门" "报告" true true none = false := by decide
example : check_80715d826da0_62 "另一机关" "报告" true true (some true) = false := by decide
example : check_80715d826da0_62 "有关主管部门" "另一环节" true true (some true) = false := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第四十二条（节选）　常务委员会会议审议
机关与会议行为对应
-/
def check_c2deb917b3d7_42 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "会议审议" && sameMatter && scope && onRecord == some true
theorem rule_c2deb917b3d7_42 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c2deb917b3d7_42 who act same scope status = true ↔ who = "常务委员会" ∧ act = "会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c2deb917b3d7_42, and_assoc]
example : check_c2deb917b3d7_42 "常务委员会" "会议审议" true true (some true) = true := by decide
example : check_c2deb917b3d7_42 "常务委员会" "会议审议" true true (some false) = false := by decide
example : check_c2deb917b3d7_42 "常务委员会" "会议审议" true true none = false := by decide
example : check_c2deb917b3d7_42 "另一机关" "会议审议" true true (some true) = false := by decide
example : check_c2deb917b3d7_42 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第五十七条（节选）　省人民代表大会常务委员会会议审议
机关与会议行为对应
-/
def check_c2deb917b3d7_57 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "会议审议" && sameMatter && scope && onRecord == some true
theorem rule_c2deb917b3d7_57 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c2deb917b3d7_57 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c2deb917b3d7_57, and_assoc]
example : check_c2deb917b3d7_57 "省人民代表大会常务委员会" "会议审议" true true (some true) = true := by decide
example : check_c2deb917b3d7_57 "省人民代表大会常务委员会" "会议审议" true true (some false) = false := by decide
example : check_c2deb917b3d7_57 "省人民代表大会常务委员会" "会议审议" true true none = false := by decide
example : check_c2deb917b3d7_57 "另一机关" "会议审议" true true (some true) = false := by decide
example : check_c2deb917b3d7_57 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第八条（节选）　由人民政府依法确定
明示办理机关与程序步骤
-/
def check_daf7360b461e_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人民政府" && phase == "依法确定" && sameMatter && scope && onRecord == some true
theorem rule_daf7360b461e_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_daf7360b461e_8 who act same scope status = true ↔ who = "人民政府" ∧ act = "依法确定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_daf7360b461e_8, and_assoc]
example : check_daf7360b461e_8 "人民政府" "依法确定" true true (some true) = true := by decide
example : check_daf7360b461e_8 "人民政府" "依法确定" true true (some false) = false := by decide
example : check_daf7360b461e_8 "人民政府" "依法确定" true true none = false := by decide
example : check_daf7360b461e_8 "另一机关" "依法确定" true true (some true) = false := by decide
example : check_daf7360b461e_8 "人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
