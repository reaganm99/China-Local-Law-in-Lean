import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第三十三条（节选）　经当地县级以上地方人民政府批准
经指定机关办理的程序前提
-/
def check_971ca9ff90e5_33 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地县级以上地方人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_971ca9ff90e5_33 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_971ca9ff90e5_33 who act same scope status = true ↔ who = "当地县级以上地方人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_971ca9ff90e5_33, and_assoc]
example : check_971ca9ff90e5_33 "当地县级以上地方人民政府" "批准" true true (some true) = true := by decide
example : check_971ca9ff90e5_33 "当地县级以上地方人民政府" "批准" true true (some false) = false := by decide
example : check_971ca9ff90e5_33 "当地县级以上地方人民政府" "批准" true true none = false := by decide
example : check_971ca9ff90e5_33 "另一机关" "批准" true true (some true) = false := by decide
example : check_971ca9ff90e5_33 "当地县级以上地方人民政府" "另一环节" true true (some true) = false := by decide

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第九条（节选）　报省人民政府核定
报请办理环节与受文机关
-/
def check_3c5f79f45f1b_9 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送核定" && sameMatter && scope && onRecord == some true
theorem rule_3c5f79f45f1b_9 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3c5f79f45f1b_9 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送核定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3c5f79f45f1b_9, and_assoc]
example : check_3c5f79f45f1b_9 "省人民政府" "报送核定" true true (some true) = true := by decide
example : check_3c5f79f45f1b_9 "省人民政府" "报送核定" true true (some false) = false := by decide
example : check_3c5f79f45f1b_9 "省人民政府" "报送核定" true true none = false := by decide
example : check_3c5f79f45f1b_9 "另一机关" "报送核定" true true (some true) = false := by decide
example : check_3c5f79f45f1b_9 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十四条（节选）　由省人民政府确认
明示办理机关与程序步骤
-/
def check_9fa4ccb2e777_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "确认" && sameMatter && scope && onRecord == some true
theorem rule_9fa4ccb2e777_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_9fa4ccb2e777_24 who act same scope status = true ↔ who = "省人民政府" ∧ act = "确认" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_9fa4ccb2e777_24, and_assoc]
example : check_9fa4ccb2e777_24 "省人民政府" "确认" true true (some true) = true := by decide
example : check_9fa4ccb2e777_24 "省人民政府" "确认" true true (some false) = false := by decide
example : check_9fa4ccb2e777_24 "省人民政府" "确认" true true none = false := by decide
example : check_9fa4ccb2e777_24 "另一机关" "确认" true true (some true) = false := by decide
example : check_9fa4ccb2e777_24 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十三条（节选）　向省人民政府世界遗产主管部门提出申请
向特定机关报告或申请
-/
def check_bd567fc22f64_23 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府世界遗产主管部门" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_bd567fc22f64_23 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_bd567fc22f64_23 who act same scope status = true ↔ who = "省人民政府世界遗产主管部门" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_bd567fc22f64_23, and_assoc]
example : check_bd567fc22f64_23 "省人民政府世界遗产主管部门" "提出申请" true true (some true) = true := by decide
example : check_bd567fc22f64_23 "省人民政府世界遗产主管部门" "提出申请" true true (some false) = false := by decide
example : check_bd567fc22f64_23 "省人民政府世界遗产主管部门" "提出申请" true true none = false := by decide
example : check_bd567fc22f64_23 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_bd567fc22f64_23 "省人民政府世界遗产主管部门" "另一环节" true true (some true) = false := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三条（节选）　向省人民代表大会及其常务委员会提出
向特定机关报告或申请
-/
def check_fd90b509d8b8_3 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会及其常务委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_fd90b509d8b8_3 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_fd90b509d8b8_3 who act same scope status = true ↔ who = "省人民代表大会及其常务委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_fd90b509d8b8_3, and_assoc]
example : check_fd90b509d8b8_3 "省人民代表大会及其常务委员会" "提出" true true (some true) = true := by decide
example : check_fd90b509d8b8_3 "省人民代表大会及其常务委员会" "提出" true true (some false) = false := by decide
example : check_fd90b509d8b8_3 "省人民代表大会及其常务委员会" "提出" true true none = false := by decide
example : check_fd90b509d8b8_3 "另一机关" "提出" true true (some true) = false := by decide
example : check_fd90b509d8b8_3 "省人民代表大会及其常务委员会" "另一环节" true true (some true) = false := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第四十三条（节选）　向省人民代表大会常务委员会报告
向特定机关报告或申请
-/
def check_fd90b509d8b8_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_fd90b509d8b8_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_fd90b509d8b8_43 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_fd90b509d8b8_43, and_assoc]
example : check_fd90b509d8b8_43 "省人民代表大会常务委员会" "报告" true true (some true) = true := by decide
example : check_fd90b509d8b8_43 "省人民代表大会常务委员会" "报告" true true (some false) = false := by decide
example : check_fd90b509d8b8_43 "省人民代表大会常务委员会" "报告" true true none = false := by decide
example : check_fd90b509d8b8_43 "另一机关" "报告" true true (some true) = false := by decide
example : check_fd90b509d8b8_43 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第五条（节选）　省人民代表大会常务委员会任免
机关与会议行为对应
-/
def check_18882679a19f_5 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "任免" && sameMatter && scope && onRecord == some true
theorem rule_18882679a19f_5 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_18882679a19f_5 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "任免" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_18882679a19f_5, and_assoc]
example : check_18882679a19f_5 "省人民代表大会常务委员会" "任免" true true (some true) = true := by decide
example : check_18882679a19f_5 "省人民代表大会常务委员会" "任免" true true (some false) = false := by decide
example : check_18882679a19f_5 "省人民代表大会常务委员会" "任免" true true none = false := by decide
example : check_18882679a19f_5 "另一机关" "任免" true true (some true) = false := by decide
example : check_18882679a19f_5 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二十条（节选）　由省人民代表大会常务委员会任免
明示办理机关与程序步骤
-/
def check_18882679a19f_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "任免" && sameMatter && scope && onRecord == some true
theorem rule_18882679a19f_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_18882679a19f_20 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "任免" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_18882679a19f_20, and_assoc]
example : check_18882679a19f_20 "省人民代表大会常务委员会" "任免" true true (some true) = true := by decide
example : check_18882679a19f_20 "省人民代表大会常务委员会" "任免" true true (some false) = false := by decide
example : check_18882679a19f_20 "省人民代表大会常务委员会" "任免" true true none = false := by decide
example : check_18882679a19f_20 "另一机关" "任免" true true (some true) = false := by decide
example : check_18882679a19f_20 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第十一条（节选）　报上一级人民政府备案
报请办理环节与受文机关
-/
def check_7cfa0f38d60f_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "上一级人民政府" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_7cfa0f38d60f_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7cfa0f38d60f_11 who act same scope status = true ↔ who = "上一级人民政府" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7cfa0f38d60f_11, and_assoc]
example : check_7cfa0f38d60f_11 "上一级人民政府" "报送备案" true true (some true) = true := by decide
example : check_7cfa0f38d60f_11 "上一级人民政府" "报送备案" true true (some false) = false := by decide
example : check_7cfa0f38d60f_11 "上一级人民政府" "报送备案" true true none = false := by decide
example : check_7cfa0f38d60f_11 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_7cfa0f38d60f_11 "上一级人民政府" "另一环节" true true (some true) = false := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第九条（节选）　经上一级地方人民政府卫生健康主管部门审核
经指定机关办理的程序前提
-/
def check_c250768a7f1e_9 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "上一级地方人民政府卫生健康主管部门" && phase == "审核" && sameMatter && scope && onRecord == some true
theorem rule_c250768a7f1e_9 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c250768a7f1e_9 who act same scope status = true ↔ who = "上一级地方人民政府卫生健康主管部门" ∧ act = "审核" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c250768a7f1e_9, and_assoc]
example : check_c250768a7f1e_9 "上一级地方人民政府卫生健康主管部门" "审核" true true (some true) = true := by decide
example : check_c250768a7f1e_9 "上一级地方人民政府卫生健康主管部门" "审核" true true (some false) = false := by decide
example : check_c250768a7f1e_9 "上一级地方人民政府卫生健康主管部门" "审核" true true none = false := by decide
example : check_c250768a7f1e_9 "另一机关" "审核" true true (some true) = false := by decide
example : check_c250768a7f1e_9 "上一级地方人民政府卫生健康主管部门" "另一环节" true true (some true) = false := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五十四条（节选）　经人民代表大会常务委员会主任会议通过
经指定机关办理的程序前提
-/
def check_7247cfc6f78e_54 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人民代表大会常务委员会主任会议" && phase == "通过" && sameMatter && scope && onRecord == some true
theorem rule_7247cfc6f78e_54 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7247cfc6f78e_54 who act same scope status = true ↔ who = "人民代表大会常务委员会主任会议" ∧ act = "通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7247cfc6f78e_54, and_assoc]
example : check_7247cfc6f78e_54 "人民代表大会常务委员会主任会议" "通过" true true (some true) = true := by decide
example : check_7247cfc6f78e_54 "人民代表大会常务委员会主任会议" "通过" true true (some false) = false := by decide
example : check_7247cfc6f78e_54 "人民代表大会常务委员会主任会议" "通过" true true none = false := by decide
example : check_7247cfc6f78e_54 "另一机关" "通过" true true (some true) = false := by decide
example : check_7247cfc6f78e_54 "人民代表大会常务委员会主任会议" "另一环节" true true (some true) = false := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十九条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_b96fa3783d71_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_b96fa3783d71_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b96fa3783d71_29 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b96fa3783d71_29, and_assoc]
example : check_b96fa3783d71_29 "省人民政府" "批准" true true (some true) = true := by decide
example : check_b96fa3783d71_29 "省人民政府" "批准" true true (some false) = false := by decide
example : check_b96fa3783d71_29 "省人民政府" "批准" true true none = false := by decide
example : check_b96fa3783d71_29 "另一机关" "批准" true true (some true) = false := by decide
example : check_b96fa3783d71_29 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第三十条（节选）　报经省人民政府林业行政主管部门批准
报经批准等前提核验
-/
def check_b96fa3783d71_30 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府林业行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_b96fa3783d71_30 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b96fa3783d71_30 who act same scope status = true ↔ who = "省人民政府林业行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b96fa3783d71_30, and_assoc]
example : check_b96fa3783d71_30 "省人民政府林业行政主管部门" "批准" true true (some true) = true := by decide
example : check_b96fa3783d71_30 "省人民政府林业行政主管部门" "批准" true true (some false) = false := by decide
example : check_b96fa3783d71_30 "省人民政府林业行政主管部门" "批准" true true none = false := by decide
example : check_b96fa3783d71_30 "另一机关" "批准" true true (some true) = false := by decide
example : check_b96fa3783d71_30 "省人民政府林业行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十二条（节选）　向当地人民政府和省农业农村主管部门、林业草原主管部门报告
向特定机关报告或申请
-/
def check_e3255757ff90_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地人民政府和省农业农村主管部门、林业草原主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_e3255757ff90_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e3255757ff90_12 who act same scope status = true ↔ who = "当地人民政府和省农业农村主管部门、林业草原主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e3255757ff90_12, and_assoc]
example : check_e3255757ff90_12 "当地人民政府和省农业农村主管部门、林业草原主管部门" "报告" true true (some true) = true := by decide
example : check_e3255757ff90_12 "当地人民政府和省农业农村主管部门、林业草原主管部门" "报告" true true (some false) = false := by decide
example : check_e3255757ff90_12 "当地人民政府和省农业农村主管部门、林业草原主管部门" "报告" true true none = false := by decide
example : check_e3255757ff90_12 "另一机关" "报告" true true (some true) = false := by decide
example : check_e3255757ff90_12 "当地人民政府和省农业农村主管部门、林业草原主管部门" "另一环节" true true (some true) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十七条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_e3255757ff90_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_e3255757ff90_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e3255757ff90_17 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e3255757ff90_17, and_assoc]
example : check_e3255757ff90_17 "省人民政府" "批准" true true (some true) = true := by decide
example : check_e3255757ff90_17 "省人民政府" "批准" true true (some false) = false := by decide
example : check_e3255757ff90_17 "省人民政府" "批准" true true none = false := by decide
example : check_e3255757ff90_17 "另一机关" "批准" true true (some true) = false := by decide
example : check_e3255757ff90_17 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第十四条（节选）　经省人民代表大会常务委员会批准
经指定机关办理的程序前提
-/
def check_b079fe003397_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_b079fe003397_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b079fe003397_14 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b079fe003397_14, and_assoc]
example : check_b079fe003397_14 "省人民代表大会常务委员会" "批准" true true (some true) = true := by decide
example : check_b079fe003397_14 "省人民代表大会常务委员会" "批准" true true (some false) = false := by decide
example : check_b079fe003397_14 "省人民代表大会常务委员会" "批准" true true none = false := by decide
example : check_b079fe003397_14 "另一机关" "批准" true true (some true) = false := by decide
example : check_b079fe003397_14 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十六条（节选）　经自然保护区行政主管部门审查同意
经指定机关办理的程序前提
-/
def check_b90efb018fd0_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自然保护区行政主管部门" && phase == "审查同意" && sameMatter && scope && onRecord == some true
theorem rule_b90efb018fd0_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b90efb018fd0_26 who act same scope status = true ↔ who = "自然保护区行政主管部门" ∧ act = "审查同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b90efb018fd0_26, and_assoc]
example : check_b90efb018fd0_26 "自然保护区行政主管部门" "审查同意" true true (some true) = true := by decide
example : check_b90efb018fd0_26 "自然保护区行政主管部门" "审查同意" true true (some false) = false := by decide
example : check_b90efb018fd0_26 "自然保护区行政主管部门" "审查同意" true true none = false := by decide
example : check_b90efb018fd0_26 "另一机关" "审查同意" true true (some true) = false := by decide
example : check_b90efb018fd0_26 "自然保护区行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第三十四条（节选）　经本级人民政府批准
经指定机关办理的程序前提
-/
def check_1efee7485f97_34 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_1efee7485f97_34 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1efee7485f97_34 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1efee7485f97_34, and_assoc]
example : check_1efee7485f97_34 "本级人民政府" "批准" true true (some true) = true := by decide
example : check_1efee7485f97_34 "本级人民政府" "批准" true true (some false) = false := by decide
example : check_1efee7485f97_34 "本级人民政府" "批准" true true none = false := by decide
example : check_1efee7485f97_34 "另一机关" "批准" true true (some true) = false := by decide
example : check_1efee7485f97_34 "本级人民政府" "另一环节" true true (some true) = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第八条（节选）　报国务院林业行政主管部门批准
报请办理环节与受文机关
-/
def check_e5ac3e7d973e_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国务院林业行政主管部门" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_e5ac3e7d973e_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e5ac3e7d973e_8 who act same scope status = true ↔ who = "国务院林业行政主管部门" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e5ac3e7d973e_8, and_assoc]
example : check_e5ac3e7d973e_8 "国务院林业行政主管部门" "报送批准" true true (some true) = true := by decide
example : check_e5ac3e7d973e_8 "国务院林业行政主管部门" "报送批准" true true (some false) = false := by decide
example : check_e5ac3e7d973e_8 "国务院林业行政主管部门" "报送批准" true true none = false := by decide
example : check_e5ac3e7d973e_8 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_e5ac3e7d973e_8 "国务院林业行政主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
