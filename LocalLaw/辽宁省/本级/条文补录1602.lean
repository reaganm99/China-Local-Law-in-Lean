import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十九条（节选）　职业学校应当建立健全行业企业、第三方评价机构等参与的专业人才培养方案动态调整机制；
建立与健全事项
-/
def check_b0b24fbeb586_19 : Rule := ⟨.both, "职业学校", "行业企业、第三方评价机构等参与的专业人才培养方案动态调整机制"⟩
theorem rule_b0b24fbeb586_19 (e : Evidence) :
    review check_b0b24fbeb586_19 e = .missing ↔ gap check_b0b24fbeb586_19 e :=
  gap_iff check_b0b24fbeb586_19 e
example : tests check_b0b24fbeb586_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第二十六条（节选）　教育、人力资源社会保障行政部门应当建立健全符合职业教育特点和发展要求的职业学校教师岗位设置和职务（职称）评聘制度。
建立与健全事项
-/
def check_b0b24fbeb586_26 : Rule := ⟨.both, "教育、人力资源社会保障行政部门", "符合职业教育特点和发展要求的职业学校教师岗位设置和职务（职称）评聘制度"⟩
theorem rule_b0b24fbeb586_26 (e : Evidence) :
    review check_b0b24fbeb586_26 e = .missing ↔ gap check_b0b24fbeb586_26 e :=
  gap_iff check_b0b24fbeb586_26 e
example : tests check_b0b24fbeb586_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十二条（节选）　市域产教联合体、行业产教融合共同体应当建立健全实体运行机制，
建立与健全事项
-/
def check_b0b24fbeb586_42 : Rule := ⟨.both, "市域产教联合体、行业产教融合共同体", "实体运行机制"⟩
theorem rule_b0b24fbeb586_42 (e : Evidence) :
    review check_b0b24fbeb586_42 e = .missing ↔ gap check_b0b24fbeb586_42 e :=
  gap_iff check_b0b24fbeb586_42 e
example : tests check_b0b24fbeb586_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当将节约用水纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cb89febb3c18_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县（含县级市、区，下同）人民政府", "节约用水"⟩
theorem rule_cb89febb3c18_4 (e : Evidence) :
    review check_cb89febb3c18_4 e = .missing ↔ gap check_cb89febb3c18_4 e :=
  gap_iff check_cb89febb3c18_4 e
example : tests check_cb89febb3c18_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十五条（节选）　新建、改建、扩建的建设项目，应当制定节水方案，
制定文件
-/
def check_cb89febb3c18_25 : Rule := ⟨.formulate, "新建、改建、扩建的建设项目，", "节水方案"⟩
theorem rule_cb89febb3c18_25 (e : Evidence) :
    review check_cb89febb3c18_25 e = .missing ↔ gap check_cb89febb3c18_25 e :=
  gap_iff check_cb89febb3c18_25 e
example : tests check_cb89febb3c18_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第五条（节选）　省、市、县人民政府是本行政区域内货运车辆超限超载治理工作的责任主体，应当建立健全货运车辆超限超载治理工作机制，
建立与健全事项
-/
def check_1d06e046d1dc_5 : Rule := ⟨.both, "省、市、县人民政府是本行政区域内货运车辆超限超载治理工作的责任主体，", "货运车辆超限超载治理工作机制"⟩
theorem rule_1d06e046d1dc_5 (e : Evidence) :
    review check_1d06e046d1dc_5 e = .missing ↔ gap check_1d06e046d1dc_5 e :=
  gap_iff check_1d06e046d1dc_5 e
example : tests check_1d06e046d1dc_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第十一条（节选）　省及铁路沿线市、县人民政府有关部门、铁路监督管理部门和铁路运输企业应当建立健全铁路危险货物运输安全风险隐患排查治理体系。
建立与健全事项
-/
def check_6c13638bc8ac_11 : Rule := ⟨.both, "省及铁路沿线市、县人民政府有关部门、铁路监督管理部门和铁路运输企业", "铁路危险货物运输安全风险隐患排查治理体系"⟩
theorem rule_6c13638bc8ac_11 (e : Evidence) :
    review check_6c13638bc8ac_11 e = .missing ↔ gap check_6c13638bc8ac_11 e :=
  gap_iff check_6c13638bc8ac_11 e
example : tests check_6c13638bc8ac_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第四条（节选）　省及沙化土地所在地区的县以上人民政府，应当将防沙治沙纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d260a09f575a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省及沙化土地所在地区的县以上人民政府，", "防沙治沙"⟩
theorem rule_d260a09f575a_4 (e : Evidence) :
    review check_d260a09f575a_4 e = .missing ↔ gap check_d260a09f575a_4 e :=
  gap_iff check_d260a09f575a_4 e
example : tests check_d260a09f575a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第二十四条（节选）　省、市、县人民政府应当建立金融风险防范和化解工作机制，
建立或设立事项
-/
def check_319c27a2b260_24 : Rule := ⟨.establish, "省、市、县人民政府", "金融风险防范和化解工作机制"⟩
theorem rule_319c27a2b260_24 (e : Evidence) :
    review check_319c27a2b260_24 e = .missing ↔ gap check_319c27a2b260_24 e :=
  gap_iff check_319c27a2b260_24 e
example : tests check_319c27a2b260_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四条（节选）　省、市、县人民代表大会及其常务委员会应当健全预算审查监督机构。
健全或完善事项
-/
def check_1310e570443d_4 : Rule := ⟨.improve, "省、市、县人民代表大会及其常务委员会", "预算审查监督机构"⟩
theorem rule_1310e570443d_4 (e : Evidence) :
    review check_1310e570443d_4 e = .missing ↔ gap check_1310e570443d_4 e :=
  gap_iff check_1310e570443d_4 e
example : tests check_1310e570443d_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第五条（节选）　省、市、县人民政府应当设立食品安全委员会，
建立或设立事项
-/
def check_7eb974fe22eb_5 : Rule := ⟨.establish, "省、市、县人民政府", "食品安全委员会"⟩
theorem rule_7eb974fe22eb_5 (e : Evidence) :
    review check_7eb974fe22eb_5 e = .missing ↔ gap check_7eb974fe22eb_5 e :=
  gap_iff check_7eb974fe22eb_5 e
example : tests check_7eb974fe22eb_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第五十七条（节选）　省、市、县人民政府应当制定本行政区域食品安全年度监督管理计划，
制定文件
-/
def check_7eb974fe22eb_57 : Rule := ⟨.formulate, "省、市、县人民政府", "本行政区域食品安全年度监督管理计划"⟩
theorem rule_7eb974fe22eb_57 (e : Evidence) :
    review check_7eb974fe22eb_57 e = .missing ↔ gap check_7eb974fe22eb_57 e :=
  gap_iff check_7eb974fe22eb_57 e
example : tests check_7eb974fe22eb_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第十二条（节选）　省、市、县人民政府应当将黑土地保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_84b33b841b09_12 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县人民政府", "黑土地保护工作"⟩
theorem rule_84b33b841b09_12 (e : Evidence) :
    review check_84b33b841b09_12 e = .missing ↔ gap check_84b33b841b09_12 e :=
  gap_iff check_84b33b841b09_12 e
example : tests check_84b33b841b09_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
