import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对亚高山草甸保护、利用和管理，
加强工作
-/
def check_a749ce24d6e2_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对亚高山草甸保护、利用和管理"⟩
theorem rule_a749ce24d6e2_4 (e : Evidence) :
    review check_a749ce24d6e2_4 e = .missing ↔ gap check_a749ce24d6e2_4 e :=
  gap_iff check_a749ce24d6e2_4 e
example : tests check_a749ce24d6e2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第十九条（节选）　县（市、区）人民政府应当加强对农村自建房屋用作经营场所的管理，
加强工作
-/
def check_43854c23a3e5_19 : Rule := ⟨"县（市、区）人民政府", .strengthen, "对农村自建房屋用作经营场所的管理"⟩
theorem rule_43854c23a3e5_19 (e : Evidence) :
    review check_43854c23a3e5_19 e = .missing ↔ gap check_43854c23a3e5_19 e :=
  gap_iff check_43854c23a3e5_19 e
example : tests check_43854c23a3e5_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对有机旱作农业发展的组织领导，
加强工作
-/
def check_f9ee8a9e03da_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对有机旱作农业发展的组织领导"⟩
theorem rule_f9ee8a9e03da_4 (e : Evidence) :
    review check_f9ee8a9e03da_4 e = .missing ↔ gap check_f9ee8a9e03da_4 e :=
  gap_iff check_f9ee8a9e03da_4 e
example : tests check_f9ee8a9e03da_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第三十一条（节选）　市、相关县（市、区）人民政府及有关部门应当加强法兰产业的宣传推广，
加强工作
-/
def check_30a8bf37de5d_31 : Rule := ⟨"市、相关县（市、区）人民政府及有关部门", .strengthen, "法兰产业的宣传推广"⟩
theorem rule_30a8bf37de5d_31 (e : Evidence) :
    review check_30a8bf37de5d_31 e = .missing ↔ gap check_30a8bf37de5d_31 e :=
  gap_iff check_30a8bf37de5d_31 e
example : tests check_30a8bf37de5d_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对社区医疗服务的组织领导，
加强工作
-/
def check_84180c84804b_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对社区医疗服务的组织领导"⟩
theorem rule_84180c84804b_4 (e : Evidence) :
    review check_84180c84804b_4 e = .missing ↔ gap check_84180c84804b_4 e :=
  gap_iff check_84180c84804b_4 e
example : tests check_84180c84804b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强农田节水设施建设，
加强工作
-/
def check_7661bf7ace8c_18 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "农田节水设施建设"⟩
theorem rule_7661bf7ace8c_18 (e : Evidence) :
    review check_7661bf7ace8c_18 e = .missing ↔ gap check_7661bf7ace8c_18 e :=
  gap_iff check_7661bf7ace8c_18 e
example : tests check_7661bf7ace8c_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当加强对长城保护的法律法规进行宣传。
加强工作
-/
def check_b2f38f12b7e2_20 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对长城保护的法律法规进行宣传"⟩
theorem rule_b2f38f12b7e2_20 (e : Evidence) :
    review check_b2f38f12b7e2_20 e = .missing ↔ gap check_b2f38f12b7e2_20 e :=
  gap_iff check_b2f38f12b7e2_20 e
example : tests check_b2f38f12b7e2_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第三十条（节选）　市、县（市、区）人民政府、文物主管部门应当加强同有关科研单位、院校和组织的交流合作，
加强工作
-/
def check_b2f38f12b7e2_30 : Rule := ⟨"市、县（市、区）人民政府、文物主管部门", .strengthen, "同有关科研单位、院校和组织的交流合作"⟩
theorem rule_b2f38f12b7e2_30 (e : Evidence) :
    review check_b2f38f12b7e2_30 e = .missing ↔ gap check_b2f38f12b7e2_30 e :=
  gap_iff check_b2f38f12b7e2_30 e
example : tests check_b2f38f12b7e2_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
