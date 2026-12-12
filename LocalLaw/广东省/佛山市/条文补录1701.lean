import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第九条（节选）　市、区人民政府及其有关部门应当开展人口老龄化国情教育和生命教育，
开展活动
-/
def check_cb2e96c044b7_9 : Rule := ⟨"市、区人民政府及其有关部门", .conduct, "人口老龄化国情教育和生命教育"⟩
theorem rule_cb2e96c044b7_9 (e : Evidence) :
    review check_cb2e96c044b7_9 e = .missing ↔ gap check_cb2e96c044b7_9 e :=
  gap_iff check_cb2e96c044b7_9 e
example : tests check_cb2e96c044b7_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十二条（节选）　市人民政府民政部门应当加强对家庭适老化改造的宣传，
加强工作
-/
def check_cb2e96c044b7_32 : Rule := ⟨"市人民政府民政部门", .strengthen, "对家庭适老化改造的宣传"⟩
theorem rule_cb2e96c044b7_32 (e : Evidence) :
    review check_cb2e96c044b7_32 e = .missing ↔ gap check_cb2e96c044b7_32 e :=
  gap_iff check_cb2e96c044b7_32 e
example : tests check_cb2e96c044b7_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第五十三条（节选）　市、区人民政府中医药部门应当组织开展中医药继续教育，
组织开展活动
-/
def check_cb2e96c044b7_53 : Rule := ⟨"市、区人民政府中医药部门", .organizeConduct, "中医药继续教育"⟩
theorem rule_cb2e96c044b7_53 (e : Evidence) :
    review check_cb2e96c044b7_53 e = .missing ↔ gap check_cb2e96c044b7_53 e :=
  gap_iff check_cb2e96c044b7_53 e
example : tests check_cb2e96c044b7_53 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第十七条（节选）　商务、交通运输、发展改革、市场监督管理等部门应当加强口岸收费目录清单管理。
加强工作
-/
def check_72e00d8bb50e_17 : Rule := ⟨"商务、交通运输、发展改革、市场监督管理等部门", .strengthen, "口岸收费目录清单管理"⟩
theorem rule_72e00d8bb50e_17 (e : Evidence) :
    review check_72e00d8bb50e_17 e = .missing ↔ gap check_72e00d8bb50e_17 e :=
  gap_iff check_72e00d8bb50e_17 e
example : tests check_72e00d8bb50e_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二十四条（节选）　市人民政府各有关部门应当加强涉及市场主体服务的法律、法规、规章和政策措施的宣传力度，
加强工作
-/
def check_72e00d8bb50e_24 : Rule := ⟨"市人民政府各有关部门", .strengthen, "涉及市场主体服务的法律、法规、规章和政策措施的宣传力度"⟩
theorem rule_72e00d8bb50e_24 (e : Evidence) :
    review check_72e00d8bb50e_24 e = .missing ↔ gap check_72e00d8bb50e_24 e :=
  gap_iff check_72e00d8bb50e_24 e
example : tests check_72e00d8bb50e_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第三十二条（节选）　市、区司法行政部门应当加强公共法律服务体系建设，
加强工作
-/
def check_72e00d8bb50e_32 : Rule := ⟨"市、区司法行政部门", .strengthen, "公共法律服务体系建设"⟩
theorem rule_72e00d8bb50e_32 (e : Evidence) :
    review check_72e00d8bb50e_32 e = .missing ↔ gap check_72e00d8bb50e_32 e :=
  gap_iff check_72e00d8bb50e_32 e
example : tests check_72e00d8bb50e_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第四条（节选）　市、区人民政府应当加强对排水工作的领导，
加强工作
-/
def check_a285240b510d_4 : Rule := ⟨"市、区人民政府", .strengthen, "对排水工作的领导"⟩
theorem rule_a285240b510d_4 (e : Evidence) :
    review check_a285240b510d_4 e = .missing ↔ gap check_a285240b510d_4 e :=
  gap_iff check_a285240b510d_4 e
example : tests check_a285240b510d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十三条（节选）　市、区人民政府应当加强标准化特殊教育学校建设，
加强工作
-/
def check_ad368ed28607_23 : Rule := ⟨"市、区人民政府", .strengthen, "标准化特殊教育学校建设"⟩
theorem rule_ad368ed28607_23 (e : Evidence) :
    review check_ad368ed28607_23 e = .missing ↔ gap check_ad368ed28607_23 e :=
  gap_iff check_ad368ed28607_23 e
example : tests check_ad368ed28607_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第三条（节选）　市人民政府应当加强对治理货物运输车辆超限超载工作的领导，
加强工作
-/
def check_55ea5c3b1fac_3 : Rule := ⟨"市人民政府", .strengthen, "对治理货物运输车辆超限超载工作的领导"⟩
theorem rule_55ea5c3b1fac_3 (e : Evidence) :
    review check_55ea5c3b1fac_3 e = .missing ↔ gap check_55ea5c3b1fac_3 e :=
  gap_iff check_55ea5c3b1fac_3 e
example : tests check_55ea5c3b1fac_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第五条（节选）　市、区人民政府应当加强对货物运输车辆超限超载治理工作的监督检查；
加强工作
-/
def check_55ea5c3b1fac_5 : Rule := ⟨"市、区人民政府", .strengthen, "对货物运输车辆超限超载治理工作的监督检查"⟩
theorem rule_55ea5c3b1fac_5 (e : Evidence) :
    review check_55ea5c3b1fac_5 e = .missing ↔ gap check_55ea5c3b1fac_5 e :=
  gap_iff check_55ea5c3b1fac_5 e
example : tests check_55ea5c3b1fac_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
