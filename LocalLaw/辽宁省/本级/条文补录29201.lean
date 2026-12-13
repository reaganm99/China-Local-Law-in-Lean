import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第六条（节选）　常务委员会任免
机关与会议行为对应
-/
def check_8b1f4985a375_6 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "任免" && sameMatter && scope && onRecord == some true
theorem rule_8b1f4985a375_6 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8b1f4985a375_6 who act same scope status = true ↔ who = "常务委员会" ∧ act = "任免" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8b1f4985a375_6, and_assoc]
example : check_8b1f4985a375_6 "常务委员会" "任免" true true (some true) = true := by decide
example : check_8b1f4985a375_6 "常务委员会" "任免" true true (some false) = false := by decide
example : check_8b1f4985a375_6 "常务委员会" "任免" true true none = false := by decide
example : check_8b1f4985a375_6 "另一机关" "任免" true true (some true) = false := by decide
example : check_8b1f4985a375_6 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第九条（节选）　常务委员会批准
机关与会议行为对应
-/
def check_8b1f4985a375_9 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_8b1f4985a375_9 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8b1f4985a375_9 who act same scope status = true ↔ who = "常务委员会" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8b1f4985a375_9, and_assoc]
example : check_8b1f4985a375_9 "常务委员会" "批准" true true (some true) = true := by decide
example : check_8b1f4985a375_9 "常务委员会" "批准" true true (some false) = false := by decide
example : check_8b1f4985a375_9 "常务委员会" "批准" true true none = false := by decide
example : check_8b1f4985a375_9 "另一机关" "批准" true true (some true) = false := by decide
example : check_8b1f4985a375_9 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第十一条（节选）　由省人民代表大会常务委员会讨论
明示办理机关与程序步骤
-/
def check_0912efa70dc0_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_0912efa70dc0_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0912efa70dc0_11 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0912efa70dc0_11, and_assoc]
example : check_0912efa70dc0_11 "省人民代表大会常务委员会" "讨论" true true (some true) = true := by decide
example : check_0912efa70dc0_11 "省人民代表大会常务委员会" "讨论" true true (some false) = false := by decide
example : check_0912efa70dc0_11 "省人民代表大会常务委员会" "讨论" true true none = false := by decide
example : check_0912efa70dc0_11 "另一机关" "讨论" true true (some true) = false := by decide
example : check_0912efa70dc0_11 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十九条（节选）　提请常务委员会会议审议
提请议决的对象和环节
-/
def check_fce6857bffaa_39 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_fce6857bffaa_39 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_fce6857bffaa_39 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_fce6857bffaa_39, and_assoc]
example : check_fce6857bffaa_39 "常务委员会" "提请会议审议" true true (some true) = true := by decide
example : check_fce6857bffaa_39 "常务委员会" "提请会议审议" true true (some false) = false := by decide
example : check_fce6857bffaa_39 "常务委员会" "提请会议审议" true true none = false := by decide
example : check_fce6857bffaa_39 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_fce6857bffaa_39 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十八条（节选）　由主席团提出
明示办理机关与程序步骤
-/
def check_43e1d2b81e64_48 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_43e1d2b81e64_48 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_43e1d2b81e64_48 who act same scope status = true ↔ who = "主席团" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_43e1d2b81e64_48, and_assoc]
example : check_43e1d2b81e64_48 "主席团" "提出" true true (some true) = true := by decide
example : check_43e1d2b81e64_48 "主席团" "提出" true true (some false) = false := by decide
example : check_43e1d2b81e64_48 "主席团" "提出" true true none = false := by decide
example : check_43e1d2b81e64_48 "另一机关" "提出" true true (some true) = false := by decide
example : check_43e1d2b81e64_48 "主席团" "另一环节" true true (some true) = false := by decide

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第十八条（节选）　行政管理部门应当委托
机关与会议行为对应
-/
def check_cbac84cf4eac_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "行政管理部门" && phase == "应当委托" && sameMatter && scope && onRecord == some true
theorem rule_cbac84cf4eac_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_cbac84cf4eac_18 who act same scope status = true ↔ who = "行政管理部门" ∧ act = "应当委托" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_cbac84cf4eac_18, and_assoc]
example : check_cbac84cf4eac_18 "行政管理部门" "应当委托" true true (some true) = true := by decide
example : check_cbac84cf4eac_18 "行政管理部门" "应当委托" true true (some false) = false := by decide
example : check_cbac84cf4eac_18 "行政管理部门" "应当委托" true true none = false := by decide
example : check_cbac84cf4eac_18 "另一机关" "应当委托" true true (some true) = false := by decide
example : check_cbac84cf4eac_18 "行政管理部门" "另一环节" true true (some true) = false := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十条（节选）　经省野生动物主管部门批准
经指定机关办理的程序前提
-/
def check_031e4642103b_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省野生动物主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_031e4642103b_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_031e4642103b_20 who act same scope status = true ↔ who = "省野生动物主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_031e4642103b_20, and_assoc]
example : check_031e4642103b_20 "省野生动物主管部门" "批准" true true (some true) = true := by decide
example : check_031e4642103b_20 "省野生动物主管部门" "批准" true true (some false) = false := by decide
example : check_031e4642103b_20 "省野生动物主管部门" "批准" true true none = false := by decide
example : check_031e4642103b_20 "另一机关" "批准" true true (some true) = false := by decide
example : check_031e4642103b_20 "省野生动物主管部门" "另一环节" true true (some true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第十三条（节选）　报本级人民政府批准
报请办理环节与受文机关
-/
def check_a57b32c2d1d4_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_a57b32c2d1d4_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a57b32c2d1d4_13 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a57b32c2d1d4_13, and_assoc]
example : check_a57b32c2d1d4_13 "本级人民政府" "报送批准" true true (some true) = true := by decide
example : check_a57b32c2d1d4_13 "本级人民政府" "报送批准" true true (some false) = false := by decide
example : check_a57b32c2d1d4_13 "本级人民政府" "报送批准" true true none = false := by decide
example : check_a57b32c2d1d4_13 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_a57b32c2d1d4_13 "本级人民政府" "另一环节" true true (some true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_a57b32c2d1d4_30 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_a57b32c2d1d4_30 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a57b32c2d1d4_30 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a57b32c2d1d4_30, and_assoc]
example : check_a57b32c2d1d4_30 "省人民政府" "批准" true true (some true) = true := by decide
example : check_a57b32c2d1d4_30 "省人民政府" "批准" true true (some false) = false := by decide
example : check_a57b32c2d1d4_30 "省人民政府" "批准" true true none = false := by decide
example : check_a57b32c2d1d4_30 "另一机关" "批准" true true (some true) = false := by decide
example : check_a57b32c2d1d4_30 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十三条（节选）　报林业主管部门同意
报请办理环节与受文机关
-/
def check_a57b32c2d1d4_33 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "林业主管部门" && phase == "报送同意" && sameMatter && scope && onRecord == some true
theorem rule_a57b32c2d1d4_33 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a57b32c2d1d4_33 who act same scope status = true ↔ who = "林业主管部门" ∧ act = "报送同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a57b32c2d1d4_33, and_assoc]
example : check_a57b32c2d1d4_33 "林业主管部门" "报送同意" true true (some true) = true := by decide
example : check_a57b32c2d1d4_33 "林业主管部门" "报送同意" true true (some false) = false := by decide
example : check_a57b32c2d1d4_33 "林业主管部门" "报送同意" true true none = false := by decide
example : check_a57b32c2d1d4_33 "另一机关" "报送同意" true true (some true) = false := by decide
example : check_a57b32c2d1d4_33 "林业主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
