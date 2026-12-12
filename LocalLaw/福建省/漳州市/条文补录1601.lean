import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第五条（节选）　市、县（区）人民政府应当将漳州古城保护经费列入财政预算。
纳入或列入事项
-/
def check_ee2e672cd247_5 : Rule := ⟨.includeIn "财政预算", "市、县（区）人民政府", "漳州古城保护经费"⟩
theorem rule_ee2e672cd247_5 (e : Evidence) :
    review check_ee2e672cd247_5 e = .missing ↔ gap check_ee2e672cd247_5 e :=
  gap_iff check_ee2e672cd247_5 e
example : tests check_ee2e672cd247_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第二十七条（节选）　在漳州古城范围内进行影视摄制、举办大型群众性活动等，组织者应当制定保护方案，
制定文件
-/
def check_ee2e672cd247_27 : Rule := ⟨.formulate, "在漳州古城范围内进行影视摄制、举办大型群众性活动等，组织者", "保护方案"⟩
theorem rule_ee2e672cd247_27 (e : Evidence) :
    review check_ee2e672cd247_27 e = .missing ↔ gap check_ee2e672cd247_27 e :=
  gap_iff check_ee2e672cd247_27 e
example : tests check_ee2e672cd247_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第十一条（节选）　农民专业合作社、家庭农场、家庭林场等从事农业生产活动的单位，应当建立农药、化肥和农用薄膜使用量台账，
建立或设立事项
-/
def check_14f6752e9731_11 : Rule := ⟨.establish, "农民专业合作社、家庭农场、家庭林场等从事农业生产活动的单位，", "农药、化肥和农用薄膜使用量台账"⟩
theorem rule_14f6752e9731_11 (e : Evidence) :
    review check_14f6752e9731_11 e = .missing ↔ gap check_14f6752e9731_11 e :=
  gap_iff check_14f6752e9731_11 e
example : tests check_14f6752e9731_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第十二条（节选）　农药、化肥和农用薄膜经营者应当建立采购和销售台账，
建立或设立事项
-/
def check_14f6752e9731_12 : Rule := ⟨.establish, "农药、化肥和农用薄膜经营者", "采购和销售台账"⟩
theorem rule_14f6752e9731_12 (e : Evidence) :
    review check_14f6752e9731_12 e = .missing ↔ gap check_14f6752e9731_12 e :=
  gap_iff check_14f6752e9731_12 e
example : tests check_14f6752e9731_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第十三条（节选）　市、县（区）人民政府应当建立和完善大气污染防治协调机制，
建立与健全事项
-/
def check_63f46cd41419_13 : Rule := ⟨.both, "市、县（区）人民政府", "大气污染防治协调机制"⟩
theorem rule_63f46cd41419_13 (e : Evidence) :
    review check_63f46cd41419_13 e = .missing ↔ gap check_63f46cd41419_13 e :=
  gap_iff check_63f46cd41419_13 e
example : tests check_63f46cd41419_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第二十四条（节选）　市、县（区）人民政府应当制定高排放在用机动车和非道路移动机械治理方案，
制定文件
-/
def check_63f46cd41419_24 : Rule := ⟨.formulate, "市、县（区）人民政府", "高排放在用机动车和非道路移动机械治理方案"⟩
theorem rule_63f46cd41419_24 (e : Evidence) :
    review check_63f46cd41419_24 e = .missing ↔ gap check_63f46cd41419_24 e :=
  gap_iff check_63f46cd41419_24 e
example : tests check_63f46cd41419_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第十四条（节选）　政务服务机构应当编制模拟办件服务事项清单，
编制文件
-/
def check_04c9c217521d_14 : Rule := ⟨.compile, "政务服务机构", "模拟办件服务事项清单"⟩
theorem rule_04c9c217521d_14 (e : Evidence) :
    review check_04c9c217521d_14 e = .missing ↔ gap check_04c9c217521d_14 e :=
  gap_iff check_04c9c217521d_14 e
example : tests check_04c9c217521d_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二十九条（节选）　文明城市（城区）、文明单位（社区）、文明校园、文明村镇、文明家庭等精神文明创建活动应当将生活垃圾分类与减量的实施纳入测评内容。
纳入或列入事项
-/
def check_cbaa54626751_29 : Rule := ⟨.includeIn "测评内容", "文明城市（城区）、文明单位（社区）、文明校园、文明村镇、文明家庭等精神文明创建活动", "生活垃圾分类与减量的实施"⟩
theorem rule_cbaa54626751_29 (e : Evidence) :
    review check_cbaa54626751_29 e = .missing ↔ gap check_cbaa54626751_29 e :=
  gap_iff check_cbaa54626751_29 e
example : tests check_cbaa54626751_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第十二条（节选）　市、县级人民政府应当建立饮用水水源保护生态补偿机制，
建立或设立事项
-/
def check_2b80cc9487a2_12 : Rule := ⟨.establish, "市、县级人民政府", "饮用水水源保护生态补偿机制"⟩
theorem rule_2b80cc9487a2_12 (e : Evidence) :
    review check_2b80cc9487a2_12 e = .missing ↔ gap check_2b80cc9487a2_12 e :=
  gap_iff check_2b80cc9487a2_12 e
example : tests check_2b80cc9487a2_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第十三条（节选）　市、县级人民政府应当建立信息共享平台，
建立或设立事项
-/
def check_2b80cc9487a2_13 : Rule := ⟨.establish, "市、县级人民政府", "信息共享平台"⟩
theorem rule_2b80cc9487a2_13 (e : Evidence) :
    review check_2b80cc9487a2_13 e = .missing ↔ gap check_2b80cc9487a2_13 e :=
  gap_iff check_2b80cc9487a2_13 e
example : tests check_2b80cc9487a2_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
