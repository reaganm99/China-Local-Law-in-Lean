import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第八条（节选）　经省人民政府同意
经指定机关办理的程序前提
-/
def check_a52e78b2d8da_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_a52e78b2d8da_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a52e78b2d8da_8 who act same scope status = true ↔ who = "省人民政府" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a52e78b2d8da_8, and_assoc]
example : check_a52e78b2d8da_8 "省人民政府" "同意" true true (some true) = true := by decide
example : check_a52e78b2d8da_8 "省人民政府" "同意" true true (some false) = false := by decide
example : check_a52e78b2d8da_8 "省人民政府" "同意" true true none = false := by decide
example : check_a52e78b2d8da_8 "另一机关" "同意" true true (some true) = false := by decide
example : check_a52e78b2d8da_8 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十六条（节选）　向省人民代表大会提出
向特定机关报告或申请
-/
def check_3f7a809d3a08_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_3f7a809d3a08_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3f7a809d3a08_26 who act same scope status = true ↔ who = "省人民代表大会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3f7a809d3a08_26, and_assoc]
example : check_3f7a809d3a08_26 "省人民代表大会" "提出" true true (some true) = true := by decide
example : check_3f7a809d3a08_26 "省人民代表大会" "提出" true true (some false) = false := by decide
example : check_3f7a809d3a08_26 "省人民代表大会" "提出" true true none = false := by decide
example : check_3f7a809d3a08_26 "另一机关" "提出" true true (some true) = false := by decide
example : check_3f7a809d3a08_26 "省人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第三十五条（节选）　向省人大常委会会议报告
向特定机关报告或申请
-/
def check_94d34cf9a1e6_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人大常委会" && phase == "会议报告" && sameMatter && scope && onRecord == some true
theorem rule_94d34cf9a1e6_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_94d34cf9a1e6_35 who act same scope status = true ↔ who = "省人大常委会" ∧ act = "会议报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_94d34cf9a1e6_35, and_assoc]
example : check_94d34cf9a1e6_35 "省人大常委会" "会议报告" true true (some true) = true := by decide
example : check_94d34cf9a1e6_35 "省人大常委会" "会议报告" true true (some false) = false := by decide
example : check_94d34cf9a1e6_35 "省人大常委会" "会议报告" true true none = false := by decide
example : check_94d34cf9a1e6_35 "另一机关" "会议报告" true true (some true) = false := by decide
example : check_94d34cf9a1e6_35 "省人大常委会" "另一环节" true true (some true) = false := by decide

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十条（节选）　常务委员会全体会议听取
机关与会议行为对应
-/
def check_f38deb8c9401_30 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "全体会议听取" && sameMatter && scope && onRecord == some true
theorem rule_f38deb8c9401_30 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f38deb8c9401_30 who act same scope status = true ↔ who = "常务委员会" ∧ act = "全体会议听取" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f38deb8c9401_30, and_assoc]
example : check_f38deb8c9401_30 "常务委员会" "全体会议听取" true true (some true) = true := by decide
example : check_f38deb8c9401_30 "常务委员会" "全体会议听取" true true (some false) = false := by decide
example : check_f38deb8c9401_30 "常务委员会" "全体会议听取" true true none = false := by decide
example : check_f38deb8c9401_30 "另一机关" "全体会议听取" true true (some true) = false := by decide
example : check_f38deb8c9401_30 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第五条（节选）　省人民政府设立
机关与会议行为对应
-/
def check_77ac511e913e_5 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_77ac511e913e_5 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_77ac511e913e_5 who act same scope status = true ↔ who = "省人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_77ac511e913e_5, and_assoc]
example : check_77ac511e913e_5 "省人民政府" "设立" true true (some true) = true := by decide
example : check_77ac511e913e_5 "省人民政府" "设立" true true (some false) = false := by decide
example : check_77ac511e913e_5 "省人民政府" "设立" true true none = false := by decide
example : check_77ac511e913e_5 "另一机关" "设立" true true (some true) = false := by decide
example : check_77ac511e913e_5 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第四十七条（节选）　经用种地县级以上人民政府批准
经指定机关办理的程序前提
-/
def check_77ac511e913e_47 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "用种地县级以上人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_77ac511e913e_47 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_77ac511e913e_47 who act same scope status = true ↔ who = "用种地县级以上人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_77ac511e913e_47, and_assoc]
example : check_77ac511e913e_47 "用种地县级以上人民政府" "批准" true true (some true) = true := by decide
example : check_77ac511e913e_47 "用种地县级以上人民政府" "批准" true true (some false) = false := by decide
example : check_77ac511e913e_47 "用种地县级以上人民政府" "批准" true true none = false := by decide
example : check_77ac511e913e_47 "另一机关" "批准" true true (some true) = false := by decide
example : check_77ac511e913e_47 "用种地县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第四条（节选）　人大常委会讨论
机关与会议行为对应
-/
def check_f34db8474072_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人大常委会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_f34db8474072_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f34db8474072_4 who act same scope status = true ↔ who = "人大常委会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f34db8474072_4, and_assoc]
example : check_f34db8474072_4 "人大常委会" "讨论" true true (some true) = true := by decide
example : check_f34db8474072_4 "人大常委会" "讨论" true true (some false) = false := by decide
example : check_f34db8474072_4 "人大常委会" "讨论" true true none = false := by decide
example : check_f34db8474072_4 "另一机关" "讨论" true true (some true) = false := by decide
example : check_f34db8474072_4 "人大常委会" "另一环节" true true (some true) = false := by decide

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第五条（节选）　人大常委会讨论
机关与会议行为对应
-/
def check_f34db8474072_5 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人大常委会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_f34db8474072_5 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f34db8474072_5 who act same scope status = true ↔ who = "人大常委会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f34db8474072_5, and_assoc]
example : check_f34db8474072_5 "人大常委会" "讨论" true true (some true) = true := by decide
example : check_f34db8474072_5 "人大常委会" "讨论" true true (some false) = false := by decide
example : check_f34db8474072_5 "人大常委会" "讨论" true true none = false := by decide
example : check_f34db8474072_5 "另一机关" "讨论" true true (some true) = false := by decide
example : check_f34db8474072_5 "人大常委会" "另一环节" true true (some true) = false := by decide

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第六条（节选）　人大常委会讨论
机关与会议行为对应
-/
def check_f34db8474072_6 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人大常委会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_f34db8474072_6 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f34db8474072_6 who act same scope status = true ↔ who = "人大常委会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f34db8474072_6, and_assoc]
example : check_f34db8474072_6 "人大常委会" "讨论" true true (some true) = true := by decide
example : check_f34db8474072_6 "人大常委会" "讨论" true true (some false) = false := by decide
example : check_f34db8474072_6 "人大常委会" "讨论" true true none = false := by decide
example : check_f34db8474072_6 "另一机关" "讨论" true true (some true) = false := by decide
example : check_f34db8474072_6 "人大常委会" "另一环节" true true (some true) = false := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三条（节选）　常务委员会行使
机关与会议行为对应
-/
def check_8c311be551e7_3 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "行使" && sameMatter && scope && onRecord == some true
theorem rule_8c311be551e7_3 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8c311be551e7_3 who act same scope status = true ↔ who = "常务委员会" ∧ act = "行使" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8c311be551e7_3, and_assoc]
example : check_8c311be551e7_3 "常务委员会" "行使" true true (some true) = true := by decide
example : check_8c311be551e7_3 "常务委员会" "行使" true true (some false) = false := by decide
example : check_8c311be551e7_3 "常务委员会" "行使" true true none = false := by decide
example : check_8c311be551e7_3 "另一机关" "行使" true true (some true) = false := by decide
example : check_8c311be551e7_3 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第九条（节选）　常务委员会听取和审议
机关与会议行为对应
-/
def check_8c311be551e7_9 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "听取和审议" && sameMatter && scope && onRecord == some true
theorem rule_8c311be551e7_9 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8c311be551e7_9 who act same scope status = true ↔ who = "常务委员会" ∧ act = "听取和审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8c311be551e7_9, and_assoc]
example : check_8c311be551e7_9 "常务委员会" "听取和审议" true true (some true) = true := by decide
example : check_8c311be551e7_9 "常务委员会" "听取和审议" true true (some false) = false := by decide
example : check_8c311be551e7_9 "常务委员会" "听取和审议" true true none = false := by decide
example : check_8c311be551e7_9 "另一机关" "听取和审议" true true (some true) = false := by decide
example : check_8c311be551e7_9 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十八条（节选）　常务委员会每年审查
机关与会议行为对应
-/
def check_8c311be551e7_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "每年审查" && sameMatter && scope && onRecord == some true
theorem rule_8c311be551e7_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8c311be551e7_28 who act same scope status = true ↔ who = "常务委员会" ∧ act = "每年审查" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8c311be551e7_28, and_assoc]
example : check_8c311be551e7_28 "常务委员会" "每年审查" true true (some true) = true := by decide
example : check_8c311be551e7_28 "常务委员会" "每年审查" true true (some false) = false := by decide
example : check_8c311be551e7_28 "常务委员会" "每年审查" true true none = false := by decide
example : check_8c311be551e7_28 "另一机关" "每年审查" true true (some true) = false := by decide
example : check_8c311be551e7_28 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十三条（节选）　报主管部门和劳动行政部门备案
报请办理环节与受文机关
-/
def check_6661b50fcd3a_23 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主管部门和劳动行政部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_6661b50fcd3a_23 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6661b50fcd3a_23 who act same scope status = true ↔ who = "主管部门和劳动行政部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6661b50fcd3a_23, and_assoc]
example : check_6661b50fcd3a_23 "主管部门和劳动行政部门" "报送备案" true true (some true) = true := by decide
example : check_6661b50fcd3a_23 "主管部门和劳动行政部门" "报送备案" true true (some false) = false := by decide
example : check_6661b50fcd3a_23 "主管部门和劳动行政部门" "报送备案" true true none = false := by decide
example : check_6661b50fcd3a_23 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_6661b50fcd3a_23 "主管部门和劳动行政部门" "另一环节" true true (some true) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第二十五条（节选）　向本级人民政府提出
向特定机关报告或申请
-/
def check_788e56ce49a4_25 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_788e56ce49a4_25 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_788e56ce49a4_25 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_788e56ce49a4_25, and_assoc]
example : check_788e56ce49a4_25 "本级人民政府" "提出" true true (some true) = true := by decide
example : check_788e56ce49a4_25 "本级人民政府" "提出" true true (some false) = false := by decide
example : check_788e56ce49a4_25 "本级人民政府" "提出" true true none = false := by decide
example : check_788e56ce49a4_25 "另一机关" "提出" true true (some true) = false := by decide
example : check_788e56ce49a4_25 "本级人民政府" "另一环节" true true (some true) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六十条（节选）　经当地县级以上人民政府批准
经指定机关办理的程序前提
-/
def check_788e56ce49a4_60 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地县级以上人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_788e56ce49a4_60 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_788e56ce49a4_60 who act same scope status = true ↔ who = "当地县级以上人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_788e56ce49a4_60, and_assoc]
example : check_788e56ce49a4_60 "当地县级以上人民政府" "批准" true true (some true) = true := by decide
example : check_788e56ce49a4_60 "当地县级以上人民政府" "批准" true true (some false) = false := by decide
example : check_788e56ce49a4_60 "当地县级以上人民政府" "批准" true true none = false := by decide
example : check_788e56ce49a4_60 "另一机关" "批准" true true (some true) = false := by decide
example : check_788e56ce49a4_60 "当地县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第二十七条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_49e360636412_27 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_49e360636412_27 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_49e360636412_27 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_49e360636412_27, and_assoc]
example : check_49e360636412_27 "省人民政府" "批准" true true (some true) = true := by decide
example : check_49e360636412_27 "省人民政府" "批准" true true (some false) = false := by decide
example : check_49e360636412_27 "省人民政府" "批准" true true none = false := by decide
example : check_49e360636412_27 "另一机关" "批准" true true (some true) = false := by decide
example : check_49e360636412_27 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第十条（节选）　经省人民政府同意
经指定机关办理的程序前提
-/
def check_60f8bc77ca1d_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_60f8bc77ca1d_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_60f8bc77ca1d_10 who act same scope status = true ↔ who = "省人民政府" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_60f8bc77ca1d_10, and_assoc]
example : check_60f8bc77ca1d_10 "省人民政府" "同意" true true (some true) = true := by decide
example : check_60f8bc77ca1d_10 "省人民政府" "同意" true true (some false) = false := by decide
example : check_60f8bc77ca1d_10 "省人民政府" "同意" true true none = false := by decide
example : check_60f8bc77ca1d_10 "另一机关" "同意" true true (some true) = false := by decide
example : check_60f8bc77ca1d_10 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第三十二条（节选）　报省环境保护行政主管部门备案
报请办理环节与受文机关
-/
def check_480a04fad682_32 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省环境保护行政主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_480a04fad682_32 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_480a04fad682_32 who act same scope status = true ↔ who = "省环境保护行政主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_480a04fad682_32, and_assoc]
example : check_480a04fad682_32 "省环境保护行政主管部门" "报送备案" true true (some true) = true := by decide
example : check_480a04fad682_32 "省环境保护行政主管部门" "报送备案" true true (some false) = false := by decide
example : check_480a04fad682_32 "省环境保护行政主管部门" "报送备案" true true none = false := by decide
example : check_480a04fad682_32 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_480a04fad682_32 "省环境保护行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第二十三条（节选）　报县级以上人民政府有关部门批准
报请办理环节与受文机关
-/
def check_72b5d14dd88c_23 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府有关部门" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_72b5d14dd88c_23 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_72b5d14dd88c_23 who act same scope status = true ↔ who = "县级以上人民政府有关部门" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_72b5d14dd88c_23, and_assoc]
example : check_72b5d14dd88c_23 "县级以上人民政府有关部门" "报送批准" true true (some true) = true := by decide
example : check_72b5d14dd88c_23 "县级以上人民政府有关部门" "报送批准" true true (some false) = false := by decide
example : check_72b5d14dd88c_23 "县级以上人民政府有关部门" "报送批准" true true none = false := by decide
example : check_72b5d14dd88c_23 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_72b5d14dd88c_23 "县级以上人民政府有关部门" "另一环节" true true (some true) = false := by decide

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十二条（节选）　向当地乡（镇）政府或林业和草原主管部门报告
向特定机关报告或申请
-/
def check_97747815740f_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地乡（镇）政府或林业和草原主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_97747815740f_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_97747815740f_22 who act same scope status = true ↔ who = "当地乡（镇）政府或林业和草原主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_97747815740f_22, and_assoc]
example : check_97747815740f_22 "当地乡（镇）政府或林业和草原主管部门" "报告" true true (some true) = true := by decide
example : check_97747815740f_22 "当地乡（镇）政府或林业和草原主管部门" "报告" true true (some false) = false := by decide
example : check_97747815740f_22 "当地乡（镇）政府或林业和草原主管部门" "报告" true true none = false := by decide
example : check_97747815740f_22 "另一机关" "报告" true true (some true) = false := by decide
example : check_97747815740f_22 "当地乡（镇）政府或林业和草原主管部门" "另一环节" true true (some true) = false := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第十五条（节选）　向大会主席团提出
向特定机关报告或申请
-/
def check_18f635aab24a_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "大会主席团" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_18f635aab24a_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_18f635aab24a_15 who act same scope status = true ↔ who = "大会主席团" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_18f635aab24a_15, and_assoc]
example : check_18f635aab24a_15 "大会主席团" "提出" true true (some true) = true := by decide
example : check_18f635aab24a_15 "大会主席团" "提出" true true (some false) = false := by decide
example : check_18f635aab24a_15 "大会主席团" "提出" true true none = false := by decide
example : check_18f635aab24a_15 "另一机关" "提出" true true (some true) = false := by decide
example : check_18f635aab24a_15 "大会主席团" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
