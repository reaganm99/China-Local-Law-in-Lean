import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第四条（节选）　市、东海县人民政府应当将东海水晶产业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8bf48785989b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、东海县人民政府", "东海水晶产业发展"⟩
theorem rule_8bf48785989b_4 (e : Evidence) :
    review check_8bf48785989b_4 e = .missing ↔ gap check_8bf48785989b_4 e :=
  gap_iff check_8bf48785989b_4 e
example : tests check_8bf48785989b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十三条（节选）　市、东海县工业和信息化、商务、自然资源和规划等部门应当建立东海水晶产业招商项目落地保障机制，
建立或设立事项
-/
def check_8bf48785989b_13 : Rule := ⟨.establish, "市、东海县工业和信息化、商务、自然资源和规划等部门", "东海水晶产业招商项目落地保障机制"⟩
theorem rule_8bf48785989b_13 (e : Evidence) :
    review check_8bf48785989b_13 e = .missing ↔ gap check_8bf48785989b_13 e :=
  gap_iff check_8bf48785989b_13 e
example : tests check_8bf48785989b_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第四十五条（节选）　市、东海县人民政府应当制定东海水晶产业人才引进优惠政策，
制定文件
-/
def check_8bf48785989b_45 : Rule := ⟨.formulate, "市、东海县人民政府", "东海水晶产业人才引进优惠政策"⟩
theorem rule_8bf48785989b_45 (e : Evidence) :
    review check_8bf48785989b_45 e = .missing ↔ gap check_8bf48785989b_45 e :=
  gap_iff check_8bf48785989b_45 e
example : tests check_8bf48785989b_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十三条（节选）　市、县（区）人民政府与人民法院应当完善企业破产处置协调联动机制，
健全或完善事项
-/
def check_ee3cb8939a94_43 : Rule := ⟨.improve, "市、县（区）人民政府与人民法院", "企业破产处置协调联动机制"⟩
theorem rule_ee3cb8939a94_43 (e : Evidence) :
    review check_ee3cb8939a94_43 e = .missing ↔ gap check_ee3cb8939a94_43 e :=
  gap_iff check_ee3cb8939a94_43 e
example : tests check_ee3cb8939a94_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四条（节选）　市、县（区）人民政府应当将养老服务工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fa42ff21b7f9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "养老服务工作"⟩
theorem rule_fa42ff21b7f9_4 (e : Evidence) :
    review check_fa42ff21b7f9_4 e = .missing ↔ gap check_fa42ff21b7f9_4 e :=
  gap_iff check_fa42ff21b7f9_4 e
example : tests check_fa42ff21b7f9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十一条（节选）　市、县（区）人民政府应当制定促进医疗卫生与养老服务结合的政策措施，
制定文件
-/
def check_fa42ff21b7f9_41 : Rule := ⟨.formulate, "市、县（区）人民政府", "促进医疗卫生与养老服务结合的政策措施"⟩
theorem rule_fa42ff21b7f9_41 (e : Evidence) :
    review check_fa42ff21b7f9_41 e = .missing ↔ gap check_fa42ff21b7f9_41 e :=
  gap_iff check_fa42ff21b7f9_41 e
example : tests check_fa42ff21b7f9_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第五十二条（节选）　市、县（区）人民政府民政行政主管部门应当建立养老服务综合信息平台，
建立或设立事项
-/
def check_fa42ff21b7f9_52 : Rule := ⟨.establish, "市、县（区）人民政府民政行政主管部门", "养老服务综合信息平台"⟩
theorem rule_fa42ff21b7f9_52 (e : Evidence) :
    review check_fa42ff21b7f9_52 e = .missing ↔ gap check_fa42ff21b7f9_52 e :=
  gap_iff check_fa42ff21b7f9_52 e
example : tests check_fa42ff21b7f9_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第六条（节选）　市、县（区）人民政府应当将农贸市场建设管理工作纳入年度目标考核，
纳入或列入事项
-/
def check_066b49700ce5_6 : Rule := ⟨.includeIn "年度目标考核", "市、县（区）人民政府", "农贸市场建设管理工作"⟩
theorem rule_066b49700ce5_6 (e : Evidence) :
    review check_066b49700ce5_6 e = .missing ↔ gap check_066b49700ce5_6 e :=
  gap_iff check_066b49700ce5_6 e
example : tests check_066b49700ce5_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第五条（节选）　市、县（区）人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0159163edfa0_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "市容和环境卫生事业"⟩
theorem rule_0159163edfa0_5 (e : Evidence) :
    review check_0159163edfa0_5 e = .missing ↔ gap check_0159163edfa0_5 e :=
  gap_iff check_0159163edfa0_5 e
example : tests check_0159163edfa0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第四十四条（节选）　市、县（区）人民政府应当建立健全市容和环境卫生有关管理部门之间的信息互通、资源共享、联动执法工作机制。
建立与健全事项
-/
def check_0159163edfa0_44 : Rule := ⟨.both, "市、县（区）人民政府", "市容和环境卫生有关管理部门之间的信息互通、资源共享、联动执法工作机制"⟩
theorem rule_0159163edfa0_44 (e : Evidence) :
    review check_0159163edfa0_44 e = .missing ↔ gap check_0159163edfa0_44 e :=
  gap_iff check_0159163edfa0_44 e
example : tests check_0159163edfa0_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第三十一条（节选）　市、县（区）人民政府应当制定促进乡村旅游发展的政策措施，
制定文件
-/
def check_1f5b34e1be37_31 : Rule := ⟨.formulate, "市、县（区）人民政府", "促进乡村旅游发展的政策措施"⟩
theorem rule_1f5b34e1be37_31 (e : Evidence) :
    review check_1f5b34e1be37_31 e = .missing ↔ gap check_1f5b34e1be37_31 e :=
  gap_iff check_1f5b34e1be37_31 e
example : tests check_1f5b34e1be37_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第三十四条（节选）　市旅游主管部门应当制定民宿发展扶持政策，
制定文件
-/
def check_1f5b34e1be37_34 : Rule := ⟨.formulate, "市旅游主管部门", "民宿发展扶持政策"⟩
theorem rule_1f5b34e1be37_34 (e : Evidence) :
    review check_1f5b34e1be37_34 e = .missing ↔ gap check_1f5b34e1be37_34 e :=
  gap_iff check_1f5b34e1be37_34 e
example : tests check_1f5b34e1be37_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第四十一条（节选）　市、县（区）人民政府应当制定有利于旅游业持续健康发展的财政、土地、金融等产业扶持政策，
制定文件
-/
def check_1f5b34e1be37_41 : Rule := ⟨.formulate, "市、县（区）人民政府", "有利于旅游业持续健康发展的财政、土地、金融等产业扶持政策"⟩
theorem rule_1f5b34e1be37_41 (e : Evidence) :
    review check_1f5b34e1be37_41 e = .missing ↔ gap check_1f5b34e1be37_41 e :=
  gap_iff check_1f5b34e1be37_41 e
example : tests check_1f5b34e1be37_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第八条（节选）　司法行政部门和残疾人联合会应当建立残疾人法律救助工作协调机制，
建立或设立事项
-/
def check_7040f54ed273_8 : Rule := ⟨.establish, "司法行政部门和残疾人联合会", "残疾人法律救助工作协调机制"⟩
theorem rule_7040f54ed273_8 (e : Evidence) :
    review check_7040f54ed273_8 e = .missing ↔ gap check_7040f54ed273_8 e :=
  gap_iff check_7040f54ed273_8 e
example : tests check_7040f54ed273_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门和残疾人联合会应当建立、完善残疾人康复救助制度。
建立与健全事项
-/
def check_7040f54ed273_15 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门和残疾人联合会", "残疾人康复救助制度"⟩
theorem rule_7040f54ed273_15 (e : Evidence) :
    review check_7040f54ed273_15 e = .missing ↔ gap check_7040f54ed273_15 e :=
  gap_iff check_7040f54ed273_15 e
example : tests check_7040f54ed273_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十六条（节选）　市、县（区）人民政府应当将残疾人教育纳入教育事业发展总体规划和教育发展评价考核体系，
纳入或列入事项
-/
def check_7040f54ed273_16 : Rule := ⟨.includeIn "教育事业发展总体规划和教育发展评价考核体系", "市、县（区）人民政府", "残疾人教育"⟩
theorem rule_7040f54ed273_16 (e : Evidence) :
    review check_7040f54ed273_16 e = .missing ↔ gap check_7040f54ed273_16 e :=
  gap_iff check_7040f54ed273_16 e
example : tests check_7040f54ed273_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十七条（节选）　市、县（区）人民政府及其有关部门应当制定保障残疾人平等参与文化体育活动的政策措施，
制定文件
-/
def check_7040f54ed273_27 : Rule := ⟨.formulate, "市、县（区）人民政府及其有关部门", "保障残疾人平等参与文化体育活动的政策措施"⟩
theorem rule_7040f54ed273_27 (e : Evidence) :
    review check_7040f54ed273_27 e = .missing ↔ gap check_7040f54ed273_27 e :=
  gap_iff check_7040f54ed273_27 e
example : tests check_7040f54ed273_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三十条（节选）　市、县（区）人民政府应当将残疾人体育活动纳入全民健身计划，
纳入或列入事项
-/
def check_7040f54ed273_30 : Rule := ⟨.includeIn "全民健身计划", "市、县（区）人民政府", "残疾人体育活动"⟩
theorem rule_7040f54ed273_30 (e : Evidence) :
    review check_7040f54ed273_30 e = .missing ↔ gap check_7040f54ed273_30 e :=
  gap_iff check_7040f54ed273_30 e
example : tests check_7040f54ed273_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三十八条（节选）　公安、交通运输等行政部门和残疾人联合会应当完善残疾人驾驶机动车管理制度，
健全或完善事项
-/
def check_7040f54ed273_38 : Rule := ⟨.improve, "公安、交通运输等行政部门和残疾人联合会", "残疾人驾驶机动车管理制度"⟩
theorem rule_7040f54ed273_38 (e : Evidence) :
    review check_7040f54ed273_38 e = .missing ↔ gap check_7040f54ed273_38 e :=
  gap_iff check_7040f54ed273_38 e
example : tests check_7040f54ed273_38 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三十九条（节选）　市、县（区）人民政府及其有关部门应当将无障碍信息建设纳入信息化建设规划，
纳入或列入事项
-/
def check_7040f54ed273_39 : Rule := ⟨.includeIn "信息化建设规划", "市、县（区）人民政府及其有关部门", "无障碍信息建设"⟩
theorem rule_7040f54ed273_39 (e : Evidence) :
    review check_7040f54ed273_39 e = .missing ↔ gap check_7040f54ed273_39 e :=
  gap_iff check_7040f54ed273_39 e
example : tests check_7040f54ed273_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第五条（节选）　市、县（区）、乡（镇）人民政府应当建立和完善河湖管理保护经费保障机制，
建立与健全事项
-/
def check_57a5cf561ff8_5 : Rule := ⟨.both, "市、县（区）、乡（镇）人民政府", "河湖管理保护经费保障机制"⟩
theorem rule_57a5cf561ff8_5 (e : Evidence) :
    review check_57a5cf561ff8_5 e = .missing ↔ gap check_57a5cf561ff8_5 e :=
  gap_iff check_57a5cf561ff8_5 e
example : tests check_57a5cf561ff8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第八条（节选）　市、县（区）人民政府应当建立和完善河湖保护公众参与机制，
建立与健全事项
-/
def check_57a5cf561ff8_8 : Rule := ⟨.both, "市、县（区）人民政府", "河湖保护公众参与机制"⟩
theorem rule_57a5cf561ff8_8 (e : Evidence) :
    review check_57a5cf561ff8_8 e = .missing ↔ gap check_57a5cf561ff8_8 e :=
  gap_iff check_57a5cf561ff8_8 e
example : tests check_57a5cf561ff8_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第二十五条（节选）　对于本市内跨行政区域的河湖，流经的县（区）、乡镇（街道）、村（居）应当建立河湖治理联防联控机制，
建立或设立事项
-/
def check_57a5cf561ff8_25 : Rule := ⟨.establish, "对于本市内跨行政区域的河湖，流经的县（区）、乡镇（街道）、村（居）", "河湖治理联防联控机制"⟩
theorem rule_57a5cf561ff8_25 (e : Evidence) :
    review check_57a5cf561ff8_25 e = .missing ↔ gap check_57a5cf561ff8_25 e :=
  gap_iff check_57a5cf561ff8_25 e
example : tests check_57a5cf561ff8_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三十六条（节选）　市、县（区）人民政府应当建立健全河长制工作社会评价机制，
建立与健全事项
-/
def check_57a5cf561ff8_36 : Rule := ⟨.both, "市、县（区）人民政府", "河长制工作社会评价机制"⟩
theorem rule_57a5cf561ff8_36 (e : Evidence) :
    review check_57a5cf561ff8_36 e = .missing ↔ gap check_57a5cf561ff8_36 e :=
  gap_iff check_57a5cf561ff8_36 e
example : tests check_57a5cf561ff8_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第五条（节选）　市、县（区）人民政府应当建立海岛保护考核制度，
建立或设立事项
-/
def check_6cff3ba4926c_5 : Rule := ⟨.establish, "市、县（区）人民政府", "海岛保护考核制度"⟩
theorem rule_6cff3ba4926c_5 (e : Evidence) :
    review check_6cff3ba4926c_5 e = .missing ↔ gap check_6cff3ba4926c_5 e :=
  gap_iff check_6cff3ba4926c_5 e
example : tests check_6cff3ba4926c_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二十四条（节选）　市、县（区）人民政府有关部门应当建立海岛保护巡查制度，
建立或设立事项
-/
def check_6cff3ba4926c_24 : Rule := ⟨.establish, "市、县（区）人民政府有关部门", "海岛保护巡查制度"⟩
theorem rule_6cff3ba4926c_24 (e : Evidence) :
    review check_6cff3ba4926c_24 e = .missing ↔ gap check_6cff3ba4926c_24 e :=
  gap_iff check_6cff3ba4926c_24 e
example : tests check_6cff3ba4926c_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二十五条（节选）　市、县（区）海洋行政主管部门应当建立海岛管理信息系统，
建立或设立事项
-/
def check_6cff3ba4926c_25 : Rule := ⟨.establish, "市、县（区）海洋行政主管部门", "海岛管理信息系统"⟩
theorem rule_6cff3ba4926c_25 (e : Evidence) :
    review check_6cff3ba4926c_25 e = .missing ↔ gap check_6cff3ba4926c_25 e :=
  gap_iff check_6cff3ba4926c_25 e
example : tests check_6cff3ba4926c_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第八条（节选）　干部培训机构应当将消防法律法规和消防安全知识纳入培训内容，
纳入或列入事项
-/
def check_e341f0e8bb79_8 : Rule := ⟨.includeIn "培训内容", "干部培训机构", "消防法律法规和消防安全知识"⟩
theorem rule_e341f0e8bb79_8 (e : Evidence) :
    review check_e341f0e8bb79_8 e = .missing ↔ gap check_e341f0e8bb79_8 e :=
  gap_iff check_e341f0e8bb79_8 e
example : tests check_e341f0e8bb79_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十九条（节选）　化工园区内企业应当制定本单位消防应急预案，
制定文件
-/
def check_e341f0e8bb79_19 : Rule := ⟨.formulate, "化工园区内企业", "本单位消防应急预案"⟩
theorem rule_e341f0e8bb79_19 (e : Evidence) :
    review check_e341f0e8bb79_19 e = .missing ↔ gap check_e341f0e8bb79_19 e :=
  gap_iff check_e341f0e8bb79_19 e
example : tests check_e341f0e8bb79_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十三条（节选）　市、县（区）人民政府应当将消防安全纳入老旧住宅小区改造计划。
纳入或列入事项
-/
def check_e341f0e8bb79_23 : Rule := ⟨.includeIn "老旧住宅小区改造计划", "市、县（区）人民政府", "消防安全"⟩
theorem rule_e341f0e8bb79_23 (e : Evidence) :
    review check_e341f0e8bb79_23 e = .missing ↔ gap check_e341f0e8bb79_23 e :=
  gap_iff check_e341f0e8bb79_23 e
example : tests check_e341f0e8bb79_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第三十一条（节选）　利用村民自建房从事生产经营活动的，应当建立消防安全隐患定期排查制度，
建立或设立事项
-/
def check_e341f0e8bb79_31 : Rule := ⟨.establish, "利用村民自建房从事生产经营活动的，", "消防安全隐患定期排查制度"⟩
theorem rule_e341f0e8bb79_31 (e : Evidence) :
    review check_e341f0e8bb79_31 e = .missing ↔ gap check_e341f0e8bb79_31 e :=
  gap_iff check_e341f0e8bb79_31 e
example : tests check_e341f0e8bb79_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第三十六条（节选）　市、县（区）人民政府应当完善社会保障资源应急筹措和联勤联动保障机制，
健全或完善事项
-/
def check_e341f0e8bb79_36 : Rule := ⟨.improve, "市、县（区）人民政府", "社会保障资源应急筹措和联勤联动保障机制"⟩
theorem rule_e341f0e8bb79_36 (e : Evidence) :
    review check_e341f0e8bb79_36 e = .missing ↔ gap check_e341f0e8bb79_36 e :=
  gap_iff check_e341f0e8bb79_36 e
example : tests check_e341f0e8bb79_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第五条（节选）　市、县（区）人民政府对本行政区域内的滨海湿地保护负总责，应当将滨海湿地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d34e704fd617_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府对本行政区域内的滨海湿地保护负总责，", "滨海湿地保护"⟩
theorem rule_d34e704fd617_5 (e : Evidence) :
    review check_d34e704fd617_5 e = .missing ↔ gap check_d34e704fd617_5 e :=
  gap_iff check_d34e704fd617_5 e
example : tests check_d34e704fd617_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第二十三条（节选）　市、县（区）人民政府应当制定滨海湿地保护修复实施方案，
制定文件
-/
def check_d34e704fd617_23 : Rule := ⟨.formulate, "市、县（区）人民政府", "滨海湿地保护修复实施方案"⟩
theorem rule_d34e704fd617_23 (e : Evidence) :
    review check_d34e704fd617_23 e = .missing ↔ gap check_d34e704fd617_23 e :=
  gap_iff check_d34e704fd617_23 e
example : tests check_d34e704fd617_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立以大数据、空间地理信息、移动互联网等现代信息技术为支撑的监测管理系统，
建立或设立事项
-/
def check_d34e704fd617_35 : Rule := ⟨.establish, "市、县（区）人民政府", "以大数据、空间地理信息、移动互联网等现代信息技术为支撑的监测管理系统"⟩
theorem rule_d34e704fd617_35 (e : Evidence) :
    review check_d34e704fd617_35 e = .missing ↔ gap check_d34e704fd617_35 e :=
  gap_iff check_d34e704fd617_35 e
example : tests check_d34e704fd617_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第三十三条（节选）　国家机关、企业事业单位和其他组织应当建立健全献血激励机制，
建立与健全事项
-/
def check_2a7c3c549887_33 : Rule := ⟨.both, "国家机关、企业事业单位和其他组织", "献血激励机制"⟩
theorem rule_2a7c3c549887_33 (e : Evidence) :
    review check_2a7c3c549887_33 e = .missing ↔ gap check_2a7c3c549887_33 e :=
  gap_iff check_2a7c3c549887_33 e
example : tests check_2a7c3c549887_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第五条（节选）　市、县（区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_27144837d422_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_27144837d422_5 (e : Evidence) :
    review check_27144837d422_5 e = .missing ↔ gap check_27144837d422_5 e :=
  gap_iff check_27144837d422_5 e
example : tests check_27144837d422_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第二十六条（节选）　市、县（区）人民政府应当将电梯应急救援纳入本地区应急救援体系，
纳入或列入事项
-/
def check_27f5de6fba15_26 : Rule := ⟨.includeIn "本地区应急救援体系", "市、县（区）人民政府", "电梯应急救援"⟩
theorem rule_27f5de6fba15_26 (e : Evidence) :
    review check_27f5de6fba15_26 e = .missing ↔ gap check_27f5de6fba15_26 e :=
  gap_iff check_27f5de6fba15_26 e
example : tests check_27f5de6fba15_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第十二条（节选）　人民法院、人民检察院、公安机关应当建立健全知识产权司法保护协作联动机制，
建立与健全事项
-/
def check_6a915530506b_12 : Rule := ⟨.both, "人民法院、人民检察院、公安机关", "知识产权司法保护协作联动机制"⟩
theorem rule_6a915530506b_12 (e : Evidence) :
    review check_6a915530506b_12 e = .missing ↔ gap check_6a915530506b_12 e :=
  gap_iff check_6a915530506b_12 e
example : tests check_6a915530506b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十六条（节选）　市、县（区）人民政府及其有关部门应当建立政府、银行、保险、担保多方联动机制。
建立或设立事项
-/
def check_6a915530506b_36 : Rule := ⟨.establish, "市、县（区）人民政府及其有关部门", "政府、银行、保险、担保多方联动机制"⟩
theorem rule_6a915530506b_36 (e : Evidence) :
    review check_6a915530506b_36 e = .missing ↔ gap check_6a915530506b_36 e :=
  gap_iff check_6a915530506b_36 e
example : tests check_6a915530506b_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第四条（节选）　市、县（区）人民政府是集中式饮用水水源建设、保护和管理的责任主体，应当将集中式饮用水水源保护工作优先纳入本地区国民经济和社会发展规划、水资源保护规划和水污染防治规划，
纳入或列入事项
-/
def check_52b7c05a78a8_4 : Rule := ⟨.includeIn "本地区国民经济和社会发展规划、水资源保护规划和水污染防治规划", "市、县（区）人民政府是集中式饮用水水源建设、保护和管理的责任主体，", "集中式饮用水水源保护工作优先"⟩
theorem rule_52b7c05a78a8_4 (e : Evidence) :
    review check_52b7c05a78a8_4 e = .missing ↔ gap check_52b7c05a78a8_4 e :=
  gap_iff check_52b7c05a78a8_4 e
example : tests check_52b7c05a78a8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第二十九条（节选）　市、县（区）人民政府应当建立集中式饮用水水源水质保护综合管理信息平台、水质实时监测预警预报系统和水量、水质信息管理数据库，
建立或设立事项
-/
def check_52b7c05a78a8_29 : Rule := ⟨.establish, "市、县（区）人民政府", "集中式饮用水水源水质保护综合管理信息平台、水质实时监测预警预报系统和水量、水质信息管理数据库"⟩
theorem rule_52b7c05a78a8_29 (e : Evidence) :
    review check_52b7c05a78a8_29 e = .missing ↔ gap check_52b7c05a78a8_29 e :=
  gap_iff check_52b7c05a78a8_29 e
example : tests check_52b7c05a78a8_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十四条（节选）　石化产业基地应当建立专业化应急救援队伍，
建立或设立事项
-/
def check_b1fcfe8310a3_24 : Rule := ⟨.establish, "石化产业基地", "专业化应急救援队伍"⟩
theorem rule_b1fcfe8310a3_24 (e : Evidence) :
    review check_b1fcfe8310a3_24 e = .missing ↔ gap check_b1fcfe8310a3_24 e :=
  gap_iff check_b1fcfe8310a3_24 e
example : tests check_b1fcfe8310a3_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第三十三条（节选）　石化产业基地应当建立环境风险防控体系，
建立或设立事项
-/
def check_b1fcfe8310a3_33 : Rule := ⟨.establish, "石化产业基地", "环境风险防控体系"⟩
theorem rule_b1fcfe8310a3_33 (e : Evidence) :
    review check_b1fcfe8310a3_33 e = .missing ↔ gap check_b1fcfe8310a3_33 e :=
  gap_iff check_b1fcfe8310a3_33 e
example : tests check_b1fcfe8310a3_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
