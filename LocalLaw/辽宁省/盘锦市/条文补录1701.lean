import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第七条（节选）　市、县（区）人民政府应当加强城乡容貌和环境卫生的宣传教育，
加强工作
-/
def check_7431e7d7edf4_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城乡容貌和环境卫生的宣传教育"⟩
theorem rule_7431e7d7edf4_7 (e : Evidence) :
    review check_7431e7d7edf4_7 e = .missing ↔ gap check_7431e7d7edf4_7 e :=
  gap_iff check_7431e7d7edf4_7 e
example : tests check_7431e7d7edf4_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第四十七条（节选）　市、县（区）人民政府应当加强乡村集贸市场建设和管理，
加强工作
-/
def check_7431e7d7edf4_47 : Rule := ⟨"市、县（区）人民政府", .strengthen, "乡村集贸市场建设和管理"⟩
theorem rule_7431e7d7edf4_47 (e : Evidence) :
    review check_7431e7d7edf4_47 e = .missing ↔ gap check_7431e7d7edf4_47 e :=
  gap_iff check_7431e7d7edf4_47 e
example : tests check_7431e7d7edf4_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第三条（节选）　市、县（区）人民政府应当加强对殡葬工作的领导，
加强工作
-/
def check_dad7e0fe9aa0_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对殡葬工作的领导"⟩
theorem rule_dad7e0fe9aa0_3 (e : Evidence) :
    review check_dad7e0fe9aa0_3 e = .missing ↔ gap check_dad7e0fe9aa0_3 e :=
  gap_iff check_dad7e0fe9aa0_3 e
example : tests check_dad7e0fe9aa0_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第四条（节选）　市、县（区）人民政府应当加强对气象灾害防御工作的组织、领导和协调，
加强工作
-/
def check_5f91d40d7d95_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对气象灾害防御工作的组织、领导和协调"⟩
theorem rule_5f91d40d7d95_4 (e : Evidence) :
    review check_5f91d40d7d95_4 e = .missing ↔ gap check_5f91d40d7d95_4 e :=
  gap_iff check_5f91d40d7d95_4 e
example : tests check_5f91d40d7d95_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第十一条（节选）　市、县（区）气象主管机构应当组织对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。
组织活动
-/
def check_5f91d40d7d95_11 : Rule := ⟨"市、县（区）气象主管机构", .organize, "对国土空间规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证"⟩
theorem rule_5f91d40d7d95_11 (e : Evidence) :
    review check_5f91d40d7d95_11 e = .missing ↔ gap check_5f91d40d7d95_11 e :=
  gap_iff check_5f91d40d7d95_11 e
example : tests check_5f91d40d7d95_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第十四条（节选）　市、县（区）人民政府、有关部门应当加强对台风、大风灾害的预防，
加强工作
-/
def check_5f91d40d7d95_14 : Rule := ⟨"市、县（区）人民政府、有关部门", .strengthen, "对台风、大风灾害的预防"⟩
theorem rule_5f91d40d7d95_14 (e : Evidence) :
    review check_5f91d40d7d95_14 e = .missing ↔ gap check_5f91d40d7d95_14 e :=
  gap_iff check_5f91d40d7d95_14 e
example : tests check_5f91d40d7d95_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第十五条（节选）　市、县（区）人民政府、有关部门应当加强对暴雨灾害的预防，
加强工作
-/
def check_5f91d40d7d95_15 : Rule := ⟨"市、县（区）人民政府、有关部门", .strengthen, "对暴雨灾害的预防"⟩
theorem rule_5f91d40d7d95_15 (e : Evidence) :
    review check_5f91d40d7d95_15 e = .missing ↔ gap check_5f91d40d7d95_15 e :=
  gap_iff check_5f91d40d7d95_15 e
example : tests check_5f91d40d7d95_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第四条（节选）　市、区（县）人民政府应当加强对物业管理工作的领导，
加强工作
-/
def check_7ec2117abf3f_4 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对物业管理工作的领导"⟩
theorem rule_7ec2117abf3f_4 (e : Evidence) :
    review check_7ec2117abf3f_4 e = .missing ↔ gap check_7ec2117abf3f_4 e :=
  gap_iff check_7ec2117abf3f_4 e
example : tests check_7ec2117abf3f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第五条（节选）　市、县（区）人民政府应当加强对城乡生活垃圾分类管理工作的领导，
加强工作
-/
def check_89320eefb500_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城乡生活垃圾分类管理工作的领导"⟩
theorem rule_89320eefb500_5 (e : Evidence) :
    review check_89320eefb500_5 e = .missing ↔ gap check_89320eefb500_5 e :=
  gap_iff check_89320eefb500_5 e
example : tests check_89320eefb500_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
