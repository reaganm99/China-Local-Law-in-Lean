import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第三十九条（节选）　市人民代表大会常务委员会应当编制年度立法计划，
编制文件
-/
def check_c7b1e84ae1de_39 : Rule := ⟨.compile, "市人民代表大会常务委员会", "年度立法计划"⟩
theorem rule_c7b1e84ae1de_39 (e : Evidence) :
    review check_c7b1e84ae1de_39 e = .missing ↔ gap check_c7b1e84ae1de_39 e :=
  gap_iff check_c7b1e84ae1de_39 e
example : tests check_c7b1e84ae1de_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立融资风险补偿机制，
建立或设立事项
-/
def check_ef897582b37c_7 : Rule := ⟨.establish, "市、县（市、区）人民政府", "融资风险补偿机制"⟩
theorem rule_ef897582b37c_7 (e : Evidence) :
    review check_ef897582b37c_7 e = .missing ↔ gap check_ef897582b37c_7 e :=
  gap_iff check_ef897582b37c_7 e
example : tests check_ef897582b37c_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第十条（节选）　市、县（市、区）人民政府应当健全完善先进材料产业质量监管体系，
健全或完善事项
-/
def check_ef897582b37c_10 : Rule := ⟨.improve, "市、县（市、区）人民政府", "完善先进材料产业质量监管体系"⟩
theorem rule_ef897582b37c_10 (e : Evidence) :
    review check_ef897582b37c_10 e = .missing ↔ gap check_ef897582b37c_10 e :=
  gap_iff check_ef897582b37c_10 e
example : tests check_ef897582b37c_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第四条（节选）　县（市、区）人民政府应当将村庄规划和农村住房建设图集编制、集中居住区公共配套设施建设、相关奖励和补助、执法管理等经费纳入本级财政预算。
纳入或列入事项
-/
def check_a48e59a5e5f7_4 : Rule := ⟨.includeIn "本级财政预算", "县（市、区）人民政府", "村庄规划和农村住房建设图集编制、集中居住区公共配套设施建设、相关奖励和补助、执法管理等经费"⟩
theorem rule_a48e59a5e5f7_4 (e : Evidence) :
    review check_a48e59a5e5f7_4 e = .missing ↔ gap check_a48e59a5e5f7_4 e :=
  gap_iff check_a48e59a5e5f7_4 e
example : tests check_a48e59a5e5f7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第二十三条（节选）　县（市、区）人民政府住房城乡建设主管部门应当建立农村建筑工匠、建筑施工企业管理档案；
建立或设立事项
-/
def check_a48e59a5e5f7_23 : Rule := ⟨.establish, "县（市、区）人民政府住房城乡建设主管部门", "农村建筑工匠、建筑施工企业管理档案"⟩
theorem rule_a48e59a5e5f7_23 (e : Evidence) :
    review check_a48e59a5e5f7_23 e = .missing ↔ gap check_a48e59a5e5f7_23 e :=
  gap_iff check_a48e59a5e5f7_23 e
example : tests check_a48e59a5e5f7_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十八条（节选）　文化、旅游、金融、通信、快递、医疗卫生、公共交通等窗口服务行业应当制定行业文明行为规范，
制定文件
-/
def check_b0d5e4261d63_18 : Rule := ⟨.formulate, "文化、旅游、金融、通信、快递、医疗卫生、公共交通等窗口服务行业", "行业文明行为规范"⟩
theorem rule_b0d5e4261d63_18 (e : Evidence) :
    review check_b0d5e4261d63_18 e = .missing ↔ gap check_b0d5e4261d63_18 e :=
  gap_iff check_b0d5e4261d63_18 e
example : tests check_b0d5e4261d63_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第十三条（节选）　市人民政府对锡矿山区域和青峰河、涟溪河流域，以及杨家山区域、大洋江流域的建设项目，应当建立严格的环境保护管控制度，
建立或设立事项
-/
def check_38abec50d712_13 : Rule := ⟨.establish, "市人民政府对锡矿山区域和青峰河、涟溪河流域，以及杨家山区域、大洋江流域的建设项目，", "严格的环境保护管控制度"⟩
theorem rule_38abec50d712_13 (e : Evidence) :
    review check_38abec50d712_13 e = .missing ↔ gap check_38abec50d712_13 e :=
  gap_iff check_38abec50d712_13 e
example : tests check_38abec50d712_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十二条（节选）　市、资江流域县（市）人民政府水行政主管部门应当将生态水量纳入年度水量调度计划，
纳入或列入事项
-/
def check_38abec50d712_22 : Rule := ⟨.includeIn "年度水量调度计划", "市、资江流域县（市）人民政府水行政主管部门", "生态水量"⟩
theorem rule_38abec50d712_22 (e : Evidence) :
    review check_38abec50d712_22 e = .missing ↔ gap check_38abec50d712_22 e :=
  gap_iff check_38abec50d712_22 e
example : tests check_38abec50d712_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
