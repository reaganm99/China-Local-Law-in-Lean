import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二十四条（节选）　经省人民代表大会常务委员会任命
经指定机关办理的程序前提
-/
def check_ee171fc82013_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "任命" && sameMatter && scope && onRecord == some true
theorem rule_ee171fc82013_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ee171fc82013_24 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "任命" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ee171fc82013_24, and_assoc]
example : check_ee171fc82013_24 "省人民代表大会常务委员会" "任命" true true (some true) = true := by decide
example : check_ee171fc82013_24 "省人民代表大会常务委员会" "任命" true true (some false) = false := by decide
example : check_ee171fc82013_24 "省人民代表大会常务委员会" "任命" true true none = false := by decide
example : check_ee171fc82013_24 "另一机关" "任命" true true (some true) = false := by decide
example : check_ee171fc82013_24 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第十五条（节选）　向设区的市人民政府农业农村主管部门备案
向特定机关报告或申请
-/
def check_e318118f0e45_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "设区的市人民政府农业农村主管部门" && phase == "备案" && sameMatter && scope && onRecord == some true
theorem rule_e318118f0e45_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e318118f0e45_15 who act same scope status = true ↔ who = "设区的市人民政府农业农村主管部门" ∧ act = "备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e318118f0e45_15, and_assoc]
example : check_e318118f0e45_15 "设区的市人民政府农业农村主管部门" "备案" true true (some true) = true := by decide
example : check_e318118f0e45_15 "设区的市人民政府农业农村主管部门" "备案" true true (some false) = false := by decide
example : check_e318118f0e45_15 "设区的市人民政府农业农村主管部门" "备案" true true none = false := by decide
example : check_e318118f0e45_15 "另一机关" "备案" true true (some true) = false := by decide
example : check_e318118f0e45_15 "设区的市人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第二十四条（节选）　报上一级人民政府备案
报请办理环节与受文机关
-/
def check_e318118f0e45_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "上一级人民政府" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_e318118f0e45_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e318118f0e45_24 who act same scope status = true ↔ who = "上一级人民政府" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e318118f0e45_24, and_assoc]
example : check_e318118f0e45_24 "上一级人民政府" "报送备案" true true (some true) = true := by decide
example : check_e318118f0e45_24 "上一级人民政府" "报送备案" true true (some false) = false := by decide
example : check_e318118f0e45_24 "上一级人民政府" "报送备案" true true none = false := by decide
example : check_e318118f0e45_24 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_e318118f0e45_24 "上一级人民政府" "另一环节" true true (some true) = false := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第四十一条（节选）　经所在地县级以上人民政府批准
经指定机关办理的程序前提
-/
def check_e318118f0e45_41 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地县级以上人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_e318118f0e45_41 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e318118f0e45_41 who act same scope status = true ↔ who = "所在地县级以上人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e318118f0e45_41, and_assoc]
example : check_e318118f0e45_41 "所在地县级以上人民政府" "批准" true true (some true) = true := by decide
example : check_e318118f0e45_41 "所在地县级以上人民政府" "批准" true true (some false) = false := by decide
example : check_e318118f0e45_41 "所在地县级以上人民政府" "批准" true true none = false := by decide
example : check_e318118f0e45_41 "另一机关" "批准" true true (some true) = false := by decide
example : check_e318118f0e45_41 "所在地县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第四条（节选）　向本级人民代表大会及其常务委员会提出
向特定机关报告或申请
-/
def check_69e05ddb7c53_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民代表大会及其常务委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_69e05ddb7c53_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_69e05ddb7c53_4 who act same scope status = true ↔ who = "本级人民代表大会及其常务委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_69e05ddb7c53_4, and_assoc]
example : check_69e05ddb7c53_4 "本级人民代表大会及其常务委员会" "提出" true true (some true) = true := by decide
example : check_69e05ddb7c53_4 "本级人民代表大会及其常务委员会" "提出" true true (some false) = false := by decide
example : check_69e05ddb7c53_4 "本级人民代表大会及其常务委员会" "提出" true true none = false := by decide
example : check_69e05ddb7c53_4 "另一机关" "提出" true true (some true) = false := by decide
example : check_69e05ddb7c53_4 "本级人民代表大会及其常务委员会" "另一环节" true true (some true) = false := by decide

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十八条（节选）　向省人民政府提出申请
向特定机关报告或申请
-/
def check_6acfc96cd556_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_6acfc96cd556_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6acfc96cd556_18 who act same scope status = true ↔ who = "省人民政府" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6acfc96cd556_18, and_assoc]
example : check_6acfc96cd556_18 "省人民政府" "提出申请" true true (some true) = true := by decide
example : check_6acfc96cd556_18 "省人民政府" "提出申请" true true (some false) = false := by decide
example : check_6acfc96cd556_18 "省人民政府" "提出申请" true true none = false := by decide
example : check_6acfc96cd556_18 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_6acfc96cd556_18 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第二十四条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_bbfd0346473f_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_bbfd0346473f_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_bbfd0346473f_24 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_bbfd0346473f_24, and_assoc]
example : check_bbfd0346473f_24 "省人民政府" "批准" true true (some true) = true := by decide
example : check_bbfd0346473f_24 "省人民政府" "批准" true true (some false) = false := by decide
example : check_bbfd0346473f_24 "省人民政府" "批准" true true none = false := by decide
example : check_bbfd0346473f_24 "另一机关" "批准" true true (some true) = false := by decide
example : check_bbfd0346473f_24 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第二十二条（节选）　向当地县级人民政府林业主管部门备案
向特定机关报告或申请
-/
def check_061885a49bbc_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地县级人民政府林业主管部门" && phase == "备案" && sameMatter && scope && onRecord == some true
theorem rule_061885a49bbc_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_061885a49bbc_22 who act same scope status = true ↔ who = "当地县级人民政府林业主管部门" ∧ act = "备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_061885a49bbc_22, and_assoc]
example : check_061885a49bbc_22 "当地县级人民政府林业主管部门" "备案" true true (some true) = true := by decide
example : check_061885a49bbc_22 "当地县级人民政府林业主管部门" "备案" true true (some false) = false := by decide
example : check_061885a49bbc_22 "当地县级人民政府林业主管部门" "备案" true true none = false := by decide
example : check_061885a49bbc_22 "另一机关" "备案" true true (some true) = false := by decide
example : check_061885a49bbc_22 "当地县级人民政府林业主管部门" "另一环节" true true (some true) = false := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第八条（节选）　有关人民政府应当建立
机关与会议行为对应
-/
def check_06fceebdb4c2_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "有关人民政府" && phase == "应当建立" && sameMatter && scope && onRecord == some true
theorem rule_06fceebdb4c2_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_06fceebdb4c2_8 who act same scope status = true ↔ who = "有关人民政府" ∧ act = "应当建立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_06fceebdb4c2_8, and_assoc]
example : check_06fceebdb4c2_8 "有关人民政府" "应当建立" true true (some true) = true := by decide
example : check_06fceebdb4c2_8 "有关人民政府" "应当建立" true true (some false) = false := by decide
example : check_06fceebdb4c2_8 "有关人民政府" "应当建立" true true none = false := by decide
example : check_06fceebdb4c2_8 "另一机关" "应当建立" true true (some true) = false := by decide
example : check_06fceebdb4c2_8 "有关人民政府" "另一环节" true true (some true) = false := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第七条（节选）　报本级人民政府批准
报请办理环节与受文机关
-/
def check_57b3eac4a48f_7 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_57b3eac4a48f_7 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_57b3eac4a48f_7 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_57b3eac4a48f_7, and_assoc]
example : check_57b3eac4a48f_7 "本级人民政府" "报送批准" true true (some true) = true := by decide
example : check_57b3eac4a48f_7 "本级人民政府" "报送批准" true true (some false) = false := by decide
example : check_57b3eac4a48f_7 "本级人民政府" "报送批准" true true none = false := by decide
example : check_57b3eac4a48f_7 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_57b3eac4a48f_7 "本级人民政府" "另一环节" true true (some true) = false := by decide

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第十八条（节选）　经资源综合利用主管部门和建设主管部门审核
经指定机关办理的程序前提
-/
def check_2df9c29578e6_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "资源综合利用主管部门和建设主管部门" && phase == "审核" && sameMatter && scope && onRecord == some true
theorem rule_2df9c29578e6_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2df9c29578e6_18 who act same scope status = true ↔ who = "资源综合利用主管部门和建设主管部门" ∧ act = "审核" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2df9c29578e6_18, and_assoc]
example : check_2df9c29578e6_18 "资源综合利用主管部门和建设主管部门" "审核" true true (some true) = true := by decide
example : check_2df9c29578e6_18 "资源综合利用主管部门和建设主管部门" "审核" true true (some false) = false := by decide
example : check_2df9c29578e6_18 "资源综合利用主管部门和建设主管部门" "审核" true true none = false := by decide
example : check_2df9c29578e6_18 "另一机关" "审核" true true (some true) = false := by decide
example : check_2df9c29578e6_18 "资源综合利用主管部门和建设主管部门" "另一环节" true true (some true) = false := by decide

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第二十一条（节选）　经资源综合利用主管部门审核
经指定机关办理的程序前提
-/
def check_2df9c29578e6_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "资源综合利用主管部门" && phase == "审核" && sameMatter && scope && onRecord == some true
theorem rule_2df9c29578e6_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2df9c29578e6_21 who act same scope status = true ↔ who = "资源综合利用主管部门" ∧ act = "审核" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2df9c29578e6_21, and_assoc]
example : check_2df9c29578e6_21 "资源综合利用主管部门" "审核" true true (some true) = true := by decide
example : check_2df9c29578e6_21 "资源综合利用主管部门" "审核" true true (some false) = false := by decide
example : check_2df9c29578e6_21 "资源综合利用主管部门" "审核" true true none = false := by decide
example : check_2df9c29578e6_21 "另一机关" "审核" true true (some true) = false := by decide
example : check_2df9c29578e6_21 "资源综合利用主管部门" "另一环节" true true (some true) = false := by decide

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第二十二条（节选）　经省人民政府卫生主管部门确认
经指定机关办理的程序前提
-/
def check_81daaf1c6ef2_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府卫生主管部门" && phase == "确认" && sameMatter && scope && onRecord == some true
theorem rule_81daaf1c6ef2_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_81daaf1c6ef2_22 who act same scope status = true ↔ who = "省人民政府卫生主管部门" ∧ act = "确认" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_81daaf1c6ef2_22, and_assoc]
example : check_81daaf1c6ef2_22 "省人民政府卫生主管部门" "确认" true true (some true) = true := by decide
example : check_81daaf1c6ef2_22 "省人民政府卫生主管部门" "确认" true true (some false) = false := by decide
example : check_81daaf1c6ef2_22 "省人民政府卫生主管部门" "确认" true true none = false := by decide
example : check_81daaf1c6ef2_22 "另一机关" "确认" true true (some true) = false := by decide
example : check_81daaf1c6ef2_22 "省人民政府卫生主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
