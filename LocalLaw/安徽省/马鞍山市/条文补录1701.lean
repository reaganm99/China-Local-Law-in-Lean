import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第六条（节选）　市、县（区）人民政府应当加强对本级人民政府有关部门以及下级人民政府优化营商环境工作的监督检查，
加强工作
-/
def check_1135e221887c_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本级人民政府有关部门以及下级人民政府优化营商环境工作的监督检查"⟩
theorem rule_1135e221887c_6 (e : Evidence) :
    review check_1135e221887c_6 e = .missing ↔ gap check_1135e221887c_6 e :=
  gap_iff check_1135e221887c_6 e
example : tests check_1135e221887c_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第十六条（节选）　市、县（区）人民政府应当加强道路、通信、水电等乡村旅游基础设施建设，
加强工作
-/
def check_d7957285c5c0_16 : Rule := ⟨"市、县（区）人民政府", .strengthen, "道路、通信、水电等乡村旅游基础设施建设"⟩
theorem rule_d7957285c5c0_16 (e : Evidence) :
    review check_d7957285c5c0_16 e = .missing ↔ gap check_d7957285c5c0_16 e :=
  gap_iff check_d7957285c5c0_16 e
example : tests check_d7957285c5c0_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第五条（节选）　市、县（区）人民政府应当加强对健康影响评估工作的领导，
加强工作
-/
def check_7ec458a6a509_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对健康影响评估工作的领导"⟩
theorem rule_7ec458a6a509_5 (e : Evidence) :
    review check_7ec458a6a509_5 e = .missing ↔ gap check_7ec458a6a509_5 e :=
  gap_iff check_7ec458a6a509_5 e
example : tests check_7ec458a6a509_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十六条（节选）　住房和城乡建设、自然资源和规划等部门应当加强城市更新与存量土地再开发的政策协同，
加强工作
-/
def check_3c89a3d34a41_16 : Rule := ⟨"住房和城乡建设、自然资源和规划等部门", .strengthen, "城市更新与存量土地再开发的政策协同"⟩
theorem rule_3c89a3d34a41_16 (e : Evidence) :
    review check_3c89a3d34a41_16 e = .missing ↔ gap check_3c89a3d34a41_16 e :=
  gap_iff check_3c89a3d34a41_16 e
example : tests check_3c89a3d34a41_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第八条（节选）　市、县（区）人民政府应当加强文物保护宣传教育，
加强工作
-/
def check_ca0e308ea003_8 : Rule := ⟨"市、县（区）人民政府", .strengthen, "文物保护宣传教育"⟩
theorem rule_ca0e308ea003_8 (e : Evidence) :
    review check_ca0e308ea003_8 e = .missing ↔ gap check_ca0e308ea003_8 e :=
  gap_iff check_ca0e308ea003_8 e
example : tests check_ca0e308ea003_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第五条（节选）　市、县（区）人民政府应当加强对生活垃圾分类管理工作的领导，
加强工作
-/
def check_4bf8addc7eae_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对生活垃圾分类管理工作的领导"⟩
theorem rule_4bf8addc7eae_5 (e : Evidence) :
    review check_4bf8addc7eae_5 e = .missing ↔ gap check_4bf8addc7eae_5 e :=
  gap_iff check_4bf8addc7eae_5 e
example : tests check_4bf8addc7eae_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第三条（节选）　市、县（区）人民政府应当加强对院前医疗急救工作的领导，
加强工作
-/
def check_c13008f716c7_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对院前医疗急救工作的领导"⟩
theorem rule_c13008f716c7_3 (e : Evidence) :
    review check_c13008f716c7_3 e = .missing ↔ gap check_c13008f716c7_3 e :=
  gap_iff check_c13008f716c7_3 e
example : tests check_c13008f716c7_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第十四条（节选）　市、县（区）人民政府应当加强院前医疗急救接报调度能力建设，
加强工作
-/
def check_c13008f716c7_14 : Rule := ⟨"市、县（区）人民政府", .strengthen, "院前医疗急救接报调度能力建设"⟩
theorem rule_c13008f716c7_14 (e : Evidence) :
    review check_c13008f716c7_14 e = .missing ↔ gap check_c13008f716c7_14 e :=
  gap_iff check_c13008f716c7_14 e
example : tests check_c13008f716c7_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第十九条（节选）　文化主管部门和有关部门应当加强监督管理。
加强工作
-/
def check_db93bfc20414_19 : Rule := ⟨"文化主管部门和有关部门", .strengthen, "监督管理"⟩
theorem rule_db93bfc20414_19 (e : Evidence) :
    review check_db93bfc20414_19 e = .missing ↔ gap check_db93bfc20414_19 e :=
  gap_iff check_db93bfc20414_19 e
example : tests check_db93bfc20414_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
