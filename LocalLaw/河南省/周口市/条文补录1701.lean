import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第八条（节选）　市、县（市）、区人民政府应当加强中医药服务体系建设，
加强工作
-/
def check_672dc4b1f792_8 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "中医药服务体系建设"⟩
theorem rule_672dc4b1f792_8 (e : Evidence) :
    review check_672dc4b1f792_8 e = .missing ↔ gap check_672dc4b1f792_8 e :=
  gap_iff check_672dc4b1f792_8 e
example : tests check_672dc4b1f792_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_36b59f62c8a6_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_36b59f62c8a6_4 (e : Evidence) :
    review check_36b59f62c8a6_4 e = .missing ↔ gap check_36b59f62c8a6_4 e :=
  gap_iff check_36b59f62c8a6_4 e
example : tests check_36b59f62c8a6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市绿化的领导，
加强工作
-/
def check_c638dae2c9b7_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市绿化的领导"⟩
theorem rule_c638dae2c9b7_4 (e : Evidence) :
    review check_c638dae2c9b7_4 e = .missing ↔ gap check_c638dae2c9b7_4 e :=
  gap_iff check_c638dae2c9b7_4 e
example : tests check_c638dae2c9b7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对大气污染防治工作的领导，
加强工作
-/
def check_d287388a737c_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对大气污染防治工作的领导"⟩
theorem rule_d287388a737c_4 (e : Evidence) :
    review check_d287388a737c_4 e = .missing ↔ gap check_d287388a737c_4 e :=
  gap_iff check_d287388a737c_4 e
example : tests check_d287388a737c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强道路、广场、停车场和其他公共场所的清扫保洁管理，
加强工作
-/
def check_d287388a737c_29 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "道路、广场、停车场和其他公共场所的清扫保洁管理"⟩
theorem rule_d287388a737c_29 (e : Evidence) :
    review check_d287388a737c_29 e = .missing ↔ gap check_d287388a737c_29 e :=
  gap_iff check_d287388a737c_29 e
example : tests check_d287388a737c_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十四条（节选）　市、县（市）、区人民政府及其有关部门应当实施大中型灌区续建配套与改造，
实施事项
-/
def check_15da487a9699_14 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", .implement, "大中型灌区续建配套与改造"⟩
theorem rule_15da487a9699_14 (e : Evidence) :
    review check_15da487a9699_14 e = .missing ↔ gap check_15da487a9699_14 e :=
  gap_iff check_15da487a9699_14 e
example : tests check_15da487a9699_14 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第五条（节选）　市人民政府、淮阳区人民政府应当加强对淮阳龙湖保护工作的领导，
加强工作
-/
def check_9205a9b4e796_5 : Rule := ⟨"市人民政府、淮阳区人民政府", .strengthen, "对淮阳龙湖保护工作的领导"⟩
theorem rule_9205a9b4e796_5 (e : Evidence) :
    review check_9205a9b4e796_5 e = .missing ↔ gap check_9205a9b4e796_5 e :=
  gap_iff check_9205a9b4e796_5 e
example : tests check_9205a9b4e796_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第二十九条（节选）　市人民政府应当加强对淮阳龙湖保护和管理工作的组织、协调、指导和监督，
加强工作
-/
def check_9205a9b4e796_29 : Rule := ⟨"市人民政府", .strengthen, "对淮阳龙湖保护和管理工作的组织、协调、指导和监督"⟩
theorem rule_9205a9b4e796_29 (e : Evidence) :
    review check_9205a9b4e796_29 e = .missing ↔ gap check_9205a9b4e796_29 e :=
  gap_iff check_9205a9b4e796_29 e
example : tests check_9205a9b4e796_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第三十一条（节选）　市、淮阳区人民政府环保、林业、水利等行政主管部门应当加强淮阳龙湖保护区的生态监测，
加强工作
-/
def check_9205a9b4e796_31 : Rule := ⟨"市、淮阳区人民政府环保、林业、水利等行政主管部门", .strengthen, "淮阳龙湖保护区的生态监测"⟩
theorem rule_9205a9b4e796_31 (e : Evidence) :
    review check_9205a9b4e796_31 e = .missing ↔ gap check_9205a9b4e796_31 e :=
  gap_iff check_9205a9b4e796_31 e
example : tests check_9205a9b4e796_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十三条（节选）　港航管理部门应当加强对项目单位验收活动和验收结果的监督检查。
加强工作
-/
def check_d8893af754f2_13 : Rule := ⟨"港航管理部门", .strengthen, "对项目单位验收活动和验收结果的监督检查"⟩
theorem rule_d8893af754f2_13 (e : Evidence) :
    review check_d8893af754f2_13 e = .missing ↔ gap check_d8893af754f2_13 e :=
  gap_iff check_d8893af754f2_13 e
example : tests check_d8893af754f2_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当组织港航管理以及生态环境、城市管理、交通运输、文化和旅游等部门，
组织活动
-/
def check_d8893af754f2_47 : Rule := ⟨"市、县（市、区）人民政府", .organize, "港航管理以及生态环境、城市管理、交通运输、文化和旅游等部门"⟩
theorem rule_d8893af754f2_47 (e : Evidence) :
    review check_d8893af754f2_47 e = .missing ↔ gap check_d8893af754f2_47 e :=
  gap_iff check_d8893af754f2_47 e
example : tests check_d8893af754f2_47 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四条（节选）　市、贾鲁河流域县、区人民政府应当加强对贾鲁河流域保护工作的领导，
加强工作
-/
def check_d6b620e80e3c_4 : Rule := ⟨"市、贾鲁河流域县、区人民政府", .strengthen, "对贾鲁河流域保护工作的领导"⟩
theorem rule_d6b620e80e3c_4 (e : Evidence) :
    review check_d6b620e80e3c_4 e = .missing ↔ gap check_d6b620e80e3c_4 e :=
  gap_iff check_d6b620e80e3c_4 e
example : tests check_d6b620e80e3c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第六条（节选）　市、贾鲁河流域县、区人民政府及其有关部门应当开展贾鲁河流域保护相关法律、法规和保护措施的宣传教育，
开展活动
-/
def check_d6b620e80e3c_6 : Rule := ⟨"市、贾鲁河流域县、区人民政府及其有关部门", .conduct, "贾鲁河流域保护相关法律、法规和保护措施的宣传教育"⟩
theorem rule_d6b620e80e3c_6 (e : Evidence) :
    review check_d6b620e80e3c_6 e = .missing ↔ gap check_d6b620e80e3c_6 e :=
  gap_iff check_d6b620e80e3c_6 e
example : tests check_d6b620e80e3c_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第六条（节选）　市、县（市）、区人民政府及其有关部门应当加强对高标准农田有关法律法规和政策的宣传，
加强工作
-/
def check_04415d1bb956_6 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", .strengthen, "对高标准农田有关法律法规和政策的宣传"⟩
theorem rule_04415d1bb956_6 (e : Evidence) :
    review check_04415d1bb956_6 e = .missing ↔ gap check_04415d1bb956_6 e :=
  gap_iff check_04415d1bb956_6 e
example : tests check_04415d1bb956_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
