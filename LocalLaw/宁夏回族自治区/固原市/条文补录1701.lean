import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第十八条（节选）　原州区人民政府应当加强固原古城遗址保护范围、建设控制地带的环境治理，
加强工作
-/
def check_0f3af937d1a9_18 : Rule := ⟨"原州区人民政府", .strengthen, "固原古城遗址保护范围、建设控制地带的环境治理"⟩
theorem rule_0f3af937d1a9_18 (e : Evidence) :
    review check_0f3af937d1a9_18 e = .missing ↔ gap check_0f3af937d1a9_18 e :=
  gap_iff check_0f3af937d1a9_18 e
example : tests check_0f3af937d1a9_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第五条（节选）　市、县（区）人民政府应当组织编制城市市容专项规划并公布实施。
组织活动
-/
def check_dca5e18cc380_5 : Rule := ⟨"市、县（区）人民政府", .organize, "编制城市市容专项规划并公布实施"⟩
theorem rule_dca5e18cc380_5 (e : Evidence) :
    review check_dca5e18cc380_5 e = .missing ↔ gap check_dca5e18cc380_5 e :=
  gap_iff check_dca5e18cc380_5 e
example : tests check_dca5e18cc380_5 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第六条（节选）　市、县（区）水行政主管部门、生态环境主管部门应当加强河道保护信息化建设，
加强工作
-/
def check_ffc351d45fd7_6 : Rule := ⟨"市、县（区）水行政主管部门、生态环境主管部门", .strengthen, "河道保护信息化建设"⟩
theorem rule_ffc351d45fd7_6 (e : Evidence) :
    review check_ffc351d45fd7_6 e = .missing ↔ gap check_ffc351d45fd7_6 e :=
  gap_iff check_ffc351d45fd7_6 e
example : tests check_ffc351d45fd7_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第七条（节选）　市、县（区）人民政府应当加强河道命名、更名管理，
加强工作
-/
def check_ffc351d45fd7_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "河道命名、更名管理"⟩
theorem rule_ffc351d45fd7_7 (e : Evidence) :
    review check_ffc351d45fd7_7 e = .missing ↔ gap check_ffc351d45fd7_7 e :=
  gap_iff check_ffc351d45fd7_7 e
example : tests check_ffc351d45fd7_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第七条（节选）　各级人民政府及有关部门应当加强红色文化及红色文化遗址保护的宣传教育，
加强工作
-/
def check_131dc940e8c6_7 : Rule := ⟨"各级人民政府及有关部门", .strengthen, "红色文化及红色文化遗址保护的宣传教育"⟩
theorem rule_131dc940e8c6_7 (e : Evidence) :
    review check_131dc940e8c6_7 e = .missing ↔ gap check_131dc940e8c6_7 e :=
  gap_iff check_131dc940e8c6_7 e
example : tests check_131dc940e8c6_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第三十三条（节选）　市、县（区）人民政府应当组织有关单位和个人开展红色文化研究，
组织活动
-/
def check_131dc940e8c6_33 : Rule := ⟨"市、县（区）人民政府", .organize, "有关单位和个人开展红色文化研究"⟩
theorem rule_131dc940e8c6_33 (e : Evidence) :
    review check_131dc940e8c6_33 e = .missing ↔ gap check_131dc940e8c6_33 e :=
  gap_iff check_131dc940e8c6_33 e
example : tests check_131dc940e8c6_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第三十五条（节选）　市、县（区）人民政府应当加强红色文化遗址的宣传推介、陈列展示。
加强工作
-/
def check_131dc940e8c6_35 : Rule := ⟨"市、县（区）人民政府", .strengthen, "红色文化遗址的宣传推介、陈列展示"⟩
theorem rule_131dc940e8c6_35 (e : Evidence) :
    review check_131dc940e8c6_35 e = .missing ↔ gap check_131dc940e8c6_35 e :=
  gap_iff check_131dc940e8c6_35 e
example : tests check_131dc940e8c6_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
