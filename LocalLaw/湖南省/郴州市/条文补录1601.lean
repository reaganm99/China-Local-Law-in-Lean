import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第三十九条（节选）　市人民代表大会常务委员会应当编制年度立法计划，
编制文件
-/
def check_a4f0c10d137c_39 : Rule := ⟨.compile, "市人民代表大会常务委员会", "年度立法计划"⟩
theorem rule_a4f0c10d137c_39 (e : Evidence) :
    review check_a4f0c10d137c_39 e = .missing ↔ gap check_a4f0c10d137c_39 e :=
  gap_iff check_a4f0c10d137c_39 e
example : tests check_a4f0c10d137c_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第三条（节选）　市、县（市、区）人民政府应当将农贸市场行政管理工作经费纳入本级预算。
纳入或列入事项
-/
def check_c4557adc36ee_3 : Rule := ⟨.includeIn "本级预算", "市、县（市、区）人民政府", "农贸市场行政管理工作经费"⟩
theorem rule_c4557adc36ee_3 (e : Evidence) :
    review check_c4557adc36ee_3 e = .missing ↔ gap check_c4557adc36ee_3 e :=
  gap_iff check_c4557adc36ee_3 e
example : tests check_c4557adc36ee_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十三条（节选）　市、县（市、区）人民政府应当建立政府购买居家养老基本公共服务制度和服务清单，
建立或设立事项
-/
def check_422c45febc0c_13 : Rule := ⟨.establish, "市、县（市、区）人民政府", "政府购买居家养老基本公共服务制度和服务清单"⟩
theorem rule_422c45febc0c_13 (e : Evidence) :
    review check_422c45febc0c_13 e = .missing ↔ gap check_422c45febc0c_13 e :=
  gap_iff check_422c45febc0c_13 e
example : tests check_422c45febc0c_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立养老服务人员培养、使用、评价和激励机制，
建立或设立事项
-/
def check_422c45febc0c_23 : Rule := ⟨.establish, "市、县（市、区）人民政府", "养老服务人员培养、使用、评价和激励机制"⟩
theorem rule_422c45febc0c_23 (e : Evidence) :
    review check_422c45febc0c_23 e = .missing ↔ gap check_422c45febc0c_23 e :=
  gap_iff check_422c45febc0c_23 e
example : tests check_422c45febc0c_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立健全居家养老服务和老年人护理需求评估制度，
建立与健全事项
-/
def check_422c45febc0c_25 : Rule := ⟨.both, "市、县（市、区）人民政府", "居家养老服务和老年人护理需求评估制度"⟩
theorem rule_422c45febc0c_25 (e : Evidence) :
    review check_422c45febc0c_25 e = .missing ↔ gap check_422c45febc0c_25 e :=
  gap_iff check_422c45febc0c_25 e
example : tests check_422c45febc0c_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第七条（节选）　市、县（市、区）人民政府应当将房屋安全管理所需经费纳入预算，
纳入或列入事项
-/
def check_f75dcba1fc6f_7 : Rule := ⟨.includeIn "预算", "市、县（市、区）人民政府", "房屋安全管理所需经费"⟩
theorem rule_f75dcba1fc6f_7 (e : Evidence) :
    review check_f75dcba1fc6f_7 e = .missing ↔ gap check_f75dcba1fc6f_7 e :=
  gap_iff check_f75dcba1fc6f_7 e
example : tests check_f75dcba1fc6f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第二十九条（节选）　企业事业单位和其他组织应当将文明行为规范纳入本单位职业规范和职业培训内容；
纳入或列入事项
-/
def check_d2315485ce1c_29 : Rule := ⟨.includeIn "本单位职业规范和职业培训内容", "企业事业单位和其他组织", "文明行为规范"⟩
theorem rule_d2315485ce1c_29 (e : Evidence) :
    review check_d2315485ce1c_29 e = .missing ↔ gap check_d2315485ce1c_29 e :=
  gap_iff check_d2315485ce1c_29 e
example : tests check_d2315485ce1c_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第三十条（节选）　文化、旅游、银行、邮政、通信、医疗卫生、公共交通等窗口单位应当制定职业道德规范和优质服务标准，
制定文件
-/
def check_d2315485ce1c_30 : Rule := ⟨.formulate, "文化、旅游、银行、邮政、通信、医疗卫生、公共交通等窗口单位", "职业道德规范和优质服务标准"⟩
theorem rule_d2315485ce1c_30 (e : Evidence) :
    review check_d2315485ce1c_30 e = .missing ↔ gap check_d2315485ce1c_30 e :=
  gap_iff check_d2315485ce1c_30 e
example : tests check_d2315485ce1c_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郴州野外用火管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808
原文节选
第五条（节选）　县（市、区）人民政府应当建立野外用火违法行为举报奖励制度。
建立或设立事项
-/
def check_195b8d762a95_5 : Rule := ⟨.establish, "县（市、区）人民政府", "野外用火违法行为举报奖励制度"⟩
theorem rule_195b8d762a95_5 (e : Evidence) :
    review check_195b8d762a95_5 e = .missing ↔ gap check_195b8d762a95_5 e :=
  gap_iff check_195b8d762a95_5 e
example : tests check_195b8d762a95_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
