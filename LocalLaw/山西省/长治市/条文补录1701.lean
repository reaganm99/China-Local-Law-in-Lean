import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第十条（节选）　市、县（区）人民政府应当组织教育、规划和自然资源等部门，
组织活动
-/
def check_0262f14c67f1_10 : Rule := ⟨"市、县（区）人民政府", .organize, "教育、规划和自然资源等部门"⟩
theorem rule_0262f14c67f1_10 (e : Evidence) :
    review check_0262f14c67f1_10 e = .missing ↔ gap check_0262f14c67f1_10 e :=
  gap_iff check_0262f14c67f1_10 e
example : tests check_0262f14c67f1_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十六条（节选）　市、县（区）人民政府应当加强基本养老服务供给能力建设，
加强工作
-/
def check_2a31c16b0e0b_16 : Rule := ⟨"市、县（区）人民政府", .strengthen, "基本养老服务供给能力建设"⟩
theorem rule_2a31c16b0e0b_16 (e : Evidence) :
    review check_2a31c16b0e0b_16 e = .missing ↔ gap check_2a31c16b0e0b_16 e :=
  gap_iff check_2a31c16b0e0b_16 e
example : tests check_2a31c16b0e0b_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十八条（节选）　市、县（区）人民政府应当组织开展老年人能力综合评估工作，
组织开展活动
-/
def check_2a31c16b0e0b_18 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "老年人能力综合评估工作"⟩
theorem rule_2a31c16b0e0b_18 (e : Evidence) :
    review check_2a31c16b0e0b_18 e = .missing ↔ gap check_2a31c16b0e0b_18 e :=
  gap_iff check_2a31c16b0e0b_18 e
example : tests check_2a31c16b0e0b_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第五条（节选）　市、县人民政府应当加强国家湿地公园保护工作的领导，
加强工作
-/
def check_812771473c87_5 : Rule := ⟨"市、县人民政府", .strengthen, "国家湿地公园保护工作的领导"⟩
theorem rule_812771473c87_5 (e : Evidence) :
    review check_812771473c87_5 e = .missing ↔ gap check_812771473c87_5 e :=
  gap_iff check_812771473c87_5 e
example : tests check_812771473c87_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第六条（节选）　市、县人民政府应当加强国家湿地保护宣传教育和科学知识普及工作，
加强工作
-/
def check_812771473c87_6 : Rule := ⟨"市、县人民政府", .strengthen, "国家湿地保护宣传教育和科学知识普及工作"⟩
theorem rule_812771473c87_6 (e : Evidence) :
    review check_812771473c87_6 e = .missing ↔ gap check_812771473c87_6 e :=
  gap_iff check_812771473c87_6 e
example : tests check_812771473c87_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第二十条（节选）　市、县（区）人民政府应当加强民用散煤管理。
加强工作
-/
def check_7d1c0d672e3e_20 : Rule := ⟨"市、县（区）人民政府", .strengthen, "民用散煤管理"⟩
theorem rule_7d1c0d672e3e_20 (e : Evidence) :
    review check_7d1c0d672e3e_20 e = .missing ↔ gap check_7d1c0d672e3e_20 e :=
  gap_iff check_7d1c0d672e3e_20 e
example : tests check_7d1c0d672e3e_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第二十六条（节选）　市、县（区）人民政府环境卫生主管部门应当加强道路、广场、停车场和其他公共场所的清扫保洁管理，
加强工作
-/
def check_7d1c0d672e3e_26 : Rule := ⟨"市、县（区）人民政府环境卫生主管部门", .strengthen, "道路、广场、停车场和其他公共场所的清扫保洁管理"⟩
theorem rule_7d1c0d672e3e_26 (e : Evidence) :
    review check_7d1c0d672e3e_26 e = .missing ↔ gap check_7d1c0d672e3e_26 e :=
  gap_iff check_7d1c0d672e3e_26 e
example : tests check_7d1c0d672e3e_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第十八条（节选）　长子县、沁县人民政府应当加强浊漳南源源头、浊漳西源源头的自然修复和保护，
加强工作
-/
def check_c4f8107887d8_18 : Rule := ⟨"长子县、沁县人民政府", .strengthen, "浊漳南源源头、浊漳西源源头的自然修复和保护"⟩
theorem rule_c4f8107887d8_18 (e : Evidence) :
    review check_c4f8107887d8_18 e = .missing ↔ gap check_c4f8107887d8_18 e :=
  gap_iff check_c4f8107887d8_18 e
example : tests check_c4f8107887d8_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十三条（节选）　市、县（区）人民政府应当组织生态环境、规划和自然资源（林草）、水行政等主管部门，
组织活动
-/
def check_c4f8107887d8_33 : Rule := ⟨"市、县（区）人民政府", .organize, "生态环境、规划和自然资源（林草）、水行政等主管部门"⟩
theorem rule_c4f8107887d8_33 (e : Evidence) :
    review check_c4f8107887d8_33 e = .missing ↔ gap check_c4f8107887d8_33 e :=
  gap_iff check_c4f8107887d8_33 e
example : tests check_c4f8107887d8_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第二十八条（节选）　市、县（区）人民政府应当加强电梯安全监管队伍建设和装备保障，
加强工作
-/
def check_c8d1b7493e21_28 : Rule := ⟨"市、县（区）人民政府", .strengthen, "电梯安全监管队伍建设和装备保障"⟩
theorem rule_c8d1b7493e21_28 (e : Evidence) :
    review check_c8d1b7493e21_28 e = .missing ↔ gap check_c8d1b7493e21_28 e :=
  gap_iff check_c8d1b7493e21_28 e
example : tests check_c8d1b7493e21_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第三十条（节选）　住房城乡建设主管部门应当加强辛安泉饮用水水源地保护区生活污水、垃圾集中收集和处置工作的监督管理；
加强工作
-/
def check_2d76088cec0c_30 : Rule := ⟨"住房城乡建设主管部门", .strengthen, "辛安泉饮用水水源地保护区生活污水、垃圾集中收集和处置工作的监督管理"⟩
theorem rule_2d76088cec0c_30 (e : Evidence) :
    review check_2d76088cec0c_30 e = .missing ↔ gap check_2d76088cec0c_30 e :=
  gap_iff check_2d76088cec0c_30 e
example : tests check_2d76088cec0c_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
