import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十五条（节选）　常务委员会批准
机关与会议行为对应
-/
def check_56ec4f7d4708_85 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_56ec4f7d4708_85 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_56ec4f7d4708_85 who act same scope status = true ↔ who = "常务委员会" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_56ec4f7d4708_85, and_assoc]
example : check_56ec4f7d4708_85 "常务委员会" "批准" true true (some true) = true := by decide
example : check_56ec4f7d4708_85 "常务委员会" "批准" true true (some false) = false := by decide
example : check_56ec4f7d4708_85 "常务委员会" "批准" true true none = false := by decide
example : check_56ec4f7d4708_85 "另一机关" "批准" true true (some true) = false := by decide
example : check_56ec4f7d4708_85 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十七条（节选）　提请常务委员会会议审议
提请议决的对象和环节
-/
def check_7e6495edd671_47 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_7e6495edd671_47 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7e6495edd671_47 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7e6495edd671_47, and_assoc]
example : check_7e6495edd671_47 "常务委员会" "提请会议审议" true true (some true) = true := by decide
example : check_7e6495edd671_47 "常务委员会" "提请会议审议" true true (some false) = false := by decide
example : check_7e6495edd671_47 "常务委员会" "提请会议审议" true true none = false := by decide
example : check_7e6495edd671_47 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_7e6495edd671_47 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第十五条（节选）　由乡级人民政府组织实施
明示办理机关与程序步骤
-/
def check_d327951cded6_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "乡级人民政府" && phase == "组织实施" && sameMatter && scope && onRecord == some true
theorem rule_d327951cded6_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d327951cded6_15 who act same scope status = true ↔ who = "乡级人民政府" ∧ act = "组织实施" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d327951cded6_15, and_assoc]
example : check_d327951cded6_15 "乡级人民政府" "组织实施" true true (some true) = true := by decide
example : check_d327951cded6_15 "乡级人民政府" "组织实施" true true (some false) = false := by decide
example : check_d327951cded6_15 "乡级人民政府" "组织实施" true true none = false := by decide
example : check_d327951cded6_15 "另一机关" "组织实施" true true (some true) = false := by decide
example : check_d327951cded6_15 "乡级人民政府" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第二十四条（节选）　由人大常委会决定
明示办理机关与程序步骤
-/
def check_bfd7338bf585_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人大常委会" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_bfd7338bf585_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_bfd7338bf585_24 who act same scope status = true ↔ who = "人大常委会" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_bfd7338bf585_24, and_assoc]
example : check_bfd7338bf585_24 "人大常委会" "决定" true true (some true) = true := by decide
example : check_bfd7338bf585_24 "人大常委会" "决定" true true (some false) = false := by decide
example : check_bfd7338bf585_24 "人大常委会" "决定" true true none = false := by decide
example : check_bfd7338bf585_24 "另一机关" "决定" true true (some true) = false := by decide
example : check_bfd7338bf585_24 "人大常委会" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三十四条（节选）　向县级以上教育行政部门或人民政府提出
向特定机关报告或申请
-/
def check_34ed1c097421_34 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上教育行政部门或人民政府" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_34ed1c097421_34 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_34ed1c097421_34 who act same scope status = true ↔ who = "县级以上教育行政部门或人民政府" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_34ed1c097421_34, and_assoc]
example : check_34ed1c097421_34 "县级以上教育行政部门或人民政府" "提出" true true (some true) = true := by decide
example : check_34ed1c097421_34 "县级以上教育行政部门或人民政府" "提出" true true (some false) = false := by decide
example : check_34ed1c097421_34 "县级以上教育行政部门或人民政府" "提出" true true none = false := by decide
example : check_34ed1c097421_34 "另一机关" "提出" true true (some true) = false := by decide
example : check_34ed1c097421_34 "县级以上教育行政部门或人民政府" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十六条（节选）　经县以上人民政府批准
经指定机关办理的程序前提
-/
def check_68dcd8146f67_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县以上人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_68dcd8146f67_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_68dcd8146f67_26 who act same scope status = true ↔ who = "县以上人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_68dcd8146f67_26, and_assoc]
example : check_68dcd8146f67_26 "县以上人民政府" "批准" true true (some true) = true := by decide
example : check_68dcd8146f67_26 "县以上人民政府" "批准" true true (some false) = false := by decide
example : check_68dcd8146f67_26 "县以上人民政府" "批准" true true none = false := by decide
example : check_68dcd8146f67_26 "另一机关" "批准" true true (some true) = false := by decide
example : check_68dcd8146f67_26 "县以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三十二条（节选）　县级以上人民政府设立
机关与会议行为对应
-/
def check_2faecfb8e650_32 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_2faecfb8e650_32 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2faecfb8e650_32 who act same scope status = true ↔ who = "县级以上人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2faecfb8e650_32, and_assoc]
example : check_2faecfb8e650_32 "县级以上人民政府" "设立" true true (some true) = true := by decide
example : check_2faecfb8e650_32 "县级以上人民政府" "设立" true true (some false) = false := by decide
example : check_2faecfb8e650_32 "县级以上人民政府" "设立" true true none = false := by decide
example : check_2faecfb8e650_32 "另一机关" "设立" true true (some true) = false := by decide
example : check_2faecfb8e650_32 "县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十七条（节选）　向上级主管部门报告
向特定机关报告或申请
-/
def check_8db6c6f9919e_27 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "上级主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_8db6c6f9919e_27 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8db6c6f9919e_27 who act same scope status = true ↔ who = "上级主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8db6c6f9919e_27, and_assoc]
example : check_8db6c6f9919e_27 "上级主管部门" "报告" true true (some true) = true := by decide
example : check_8db6c6f9919e_27 "上级主管部门" "报告" true true (some false) = false := by decide
example : check_8db6c6f9919e_27 "上级主管部门" "报告" true true none = false := by decide
example : check_8db6c6f9919e_27 "另一机关" "报告" true true (some true) = false := by decide
example : check_8db6c6f9919e_27 "上级主管部门" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第十二条（节选）　报本级人民政府批准
报请办理环节与受文机关
-/
def check_e30c4a30459d_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_e30c4a30459d_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e30c4a30459d_12 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e30c4a30459d_12, and_assoc]
example : check_e30c4a30459d_12 "本级人民政府" "报送批准" true true (some true) = true := by decide
example : check_e30c4a30459d_12 "本级人民政府" "报送批准" true true (some false) = false := by decide
example : check_e30c4a30459d_12 "本级人民政府" "报送批准" true true none = false := by decide
example : check_e30c4a30459d_12 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_e30c4a30459d_12 "本级人民政府" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十四条（节选）　由本级或上级人民政府授予
明示办理机关与程序步骤
-/
def check_7ef417de5629_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级或上级人民政府" && phase == "授予" && sameMatter && scope && onRecord == some true
theorem rule_7ef417de5629_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7ef417de5629_24 who act same scope status = true ↔ who = "本级或上级人民政府" ∧ act = "授予" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7ef417de5629_24, and_assoc]
example : check_7ef417de5629_24 "本级或上级人民政府" "授予" true true (some true) = true := by decide
example : check_7ef417de5629_24 "本级或上级人民政府" "授予" true true (some false) = false := by decide
example : check_7ef417de5629_24 "本级或上级人民政府" "授予" true true none = false := by decide
example : check_7ef417de5629_24 "另一机关" "授予" true true (some true) = false := by decide
example : check_7ef417de5629_24 "本级或上级人民政府" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第八条（节选）　向卫生和计划生育行政部门报告
向特定机关报告或申请
-/
def check_0bad8bc0616e_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "卫生和计划生育行政部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_0bad8bc0616e_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0bad8bc0616e_8 who act same scope status = true ↔ who = "卫生和计划生育行政部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0bad8bc0616e_8, and_assoc]
example : check_0bad8bc0616e_8 "卫生和计划生育行政部门" "报告" true true (some true) = true := by decide
example : check_0bad8bc0616e_8 "卫生和计划生育行政部门" "报告" true true (some false) = false := by decide
example : check_0bad8bc0616e_8 "卫生和计划生育行政部门" "报告" true true none = false := by decide
example : check_0bad8bc0616e_8 "另一机关" "报告" true true (some true) = false := by decide
example : check_0bad8bc0616e_8 "卫生和计划生育行政部门" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第二条（节选）　经教育、劳动和社会保障行政部门批准
经指定机关办理的程序前提
-/
def check_98b9df1fa250_2 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "教育、劳动和社会保障行政部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_98b9df1fa250_2 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_98b9df1fa250_2 who act same scope status = true ↔ who = "教育、劳动和社会保障行政部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_98b9df1fa250_2, and_assoc]
example : check_98b9df1fa250_2 "教育、劳动和社会保障行政部门" "批准" true true (some true) = true := by decide
example : check_98b9df1fa250_2 "教育、劳动和社会保障行政部门" "批准" true true (some false) = false := by decide
example : check_98b9df1fa250_2 "教育、劳动和社会保障行政部门" "批准" true true none = false := by decide
example : check_98b9df1fa250_2 "另一机关" "批准" true true (some true) = false := by decide
example : check_98b9df1fa250_2 "教育、劳动和社会保障行政部门" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第十六条（节选）　经省卫生行政部门确认
经指定机关办理的程序前提
-/
def check_2890d68474e8_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省卫生行政部门" && phase == "确认" && sameMatter && scope && onRecord == some true
theorem rule_2890d68474e8_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2890d68474e8_16 who act same scope status = true ↔ who = "省卫生行政部门" ∧ act = "确认" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2890d68474e8_16, and_assoc]
example : check_2890d68474e8_16 "省卫生行政部门" "确认" true true (some true) = true := by decide
example : check_2890d68474e8_16 "省卫生行政部门" "确认" true true (some false) = false := by decide
example : check_2890d68474e8_16 "省卫生行政部门" "确认" true true none = false := by decide
example : check_2890d68474e8_16 "另一机关" "确认" true true (some true) = false := by decide
example : check_2890d68474e8_16 "省卫生行政部门" "另一环节" true true (some true) = false := by decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第二十条（节选）　经大会主席团审议通过
经指定机关办理的程序前提
-/
def check_8cc466d56f62_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "大会主席团" && phase == "审议通过" && sameMatter && scope && onRecord == some true
theorem rule_8cc466d56f62_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8cc466d56f62_20 who act same scope status = true ↔ who = "大会主席团" ∧ act = "审议通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8cc466d56f62_20, and_assoc]
example : check_8cc466d56f62_20 "大会主席团" "审议通过" true true (some true) = true := by decide
example : check_8cc466d56f62_20 "大会主席团" "审议通过" true true (some false) = false := by decide
example : check_8cc466d56f62_20 "大会主席团" "审议通过" true true none = false := by decide
example : check_8cc466d56f62_20 "另一机关" "审议通过" true true (some true) = false := by decide
example : check_8cc466d56f62_20 "大会主席团" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
