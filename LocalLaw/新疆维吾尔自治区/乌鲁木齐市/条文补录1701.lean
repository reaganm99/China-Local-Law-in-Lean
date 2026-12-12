import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第八条（节选）　市、区（县）人民代表大会常务委员会应当加强组织和协调工作，
加强工作
-/
def check_03b132b1d4ce_8 : Rule := ⟨"市、区（县）人民代表大会常务委员会", .strengthen, "组织和协调工作"⟩
theorem rule_03b132b1d4ce_8 (e : Evidence) :
    review check_03b132b1d4ce_8 e = .missing ↔ gap check_03b132b1d4ce_8 e :=
  gap_iff check_03b132b1d4ce_8 e
example : tests check_03b132b1d4ce_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第五条（节选）　市、区（县）人民政府应当加强对管廊工作的组织指导，
加强工作
-/
def check_34e5a026d9a4_5 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对管廊工作的组织指导"⟩
theorem rule_34e5a026d9a4_5 (e : Evidence) :
    review check_34e5a026d9a4_5 e = .missing ↔ gap check_34e5a026d9a4_5 e :=
  gap_iff check_34e5a026d9a4_5 e
example : tests check_34e5a026d9a4_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十九条（节选）　水务行政主管部门应当加强对城市排水设施的调度管理，
加强工作
-/
def check_50a753d7c8bd_19 : Rule := ⟨"水务行政主管部门", .strengthen, "对城市排水设施的调度管理"⟩
theorem rule_50a753d7c8bd_19 (e : Evidence) :
    review check_50a753d7c8bd_19 e = .missing ↔ gap check_50a753d7c8bd_19 e :=
  gap_iff check_50a753d7c8bd_19 e
example : tests check_50a753d7c8bd_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第二十五条（节选）　市、区（县）人民政府应当加强对城市管理行政综合执法机关实施行政综合执法工作的监督检查。
加强工作
-/
def check_bc659efdb77f_25 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对城市管理行政综合执法机关实施行政综合执法工作的监督检查"⟩
theorem rule_bc659efdb77f_25 (e : Evidence) :
    review check_bc659efdb77f_25 e = .missing ↔ gap check_bc659efdb77f_25 e :=
  gap_iff check_bc659efdb77f_25 e
example : tests check_bc659efdb77f_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十九条（节选）　市城市绿化行政主管部门、区（县）园林主管部门应当加强绿化资源调查、监测，
加强工作
-/
def check_ac4ce39fa7fc_19 : Rule := ⟨"市城市绿化行政主管部门、区（县）园林主管部门", .strengthen, "绿化资源调查、监测"⟩
theorem rule_ac4ce39fa7fc_19 (e : Evidence) :
    review check_ac4ce39fa7fc_19 e = .missing ↔ gap check_ac4ce39fa7fc_19 e :=
  gap_iff check_ac4ce39fa7fc_19 e
example : tests check_ac4ce39fa7fc_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第八条（节选）　市、区（县）人民政府应当开展突发公共卫生事件应急区域合作，
开展活动
-/
def check_69ddfbab9c65_8 : Rule := ⟨"市、区（县）人民政府", .conduct, "突发公共卫生事件应急区域合作"⟩
theorem rule_69ddfbab9c65_8 (e : Evidence) :
    review check_69ddfbab9c65_8 e = .missing ↔ gap check_69ddfbab9c65_8 e :=
  gap_iff check_69ddfbab9c65_8 e
example : tests check_69ddfbab9c65_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第五条（节选）　市、区（县）人民政府应当加强对防雷减灾工作的领导，
加强工作
-/
def check_4dbf274a3075_5 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对防雷减灾工作的领导"⟩
theorem rule_4dbf274a3075_5 (e : Evidence) :
    review check_4dbf274a3075_5 e = .missing ↔ gap check_4dbf274a3075_5 e :=
  gap_iff check_4dbf274a3075_5 e
example : tests check_4dbf274a3075_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
