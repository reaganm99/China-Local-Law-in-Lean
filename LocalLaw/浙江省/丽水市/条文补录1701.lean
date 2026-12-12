import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加强高新技术产业园区发展建设，
加强工作
-/
def check_c473d4a755b9_13 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "高新技术产业园区发展建设"⟩
theorem rule_c473d4a755b9_13 (e : Evidence) :
    review check_c473d4a755b9_13 e = .missing ↔ gap check_c473d4a755b9_13 e :=
  gap_iff check_c473d4a755b9_13 e
example : tests check_c473d4a755b9_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第十二条（节选）　生态环境、水行政主管部门应当加强对南明湖水质、水量的监测，
加强工作
-/
def check_2e6147f04e90_12 : Rule := ⟨"生态环境、水行政主管部门", .strengthen, "对南明湖水质、水量的监测"⟩
theorem rule_2e6147f04e90_12 (e : Evidence) :
    review check_2e6147f04e90_12 e = .missing ↔ gap check_2e6147f04e90_12 e :=
  gap_iff check_2e6147f04e90_12 e
example : tests check_2e6147f04e90_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_839a5fcdf7d8_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_839a5fcdf7d8_4 (e : Evidence) :
    review check_839a5fcdf7d8_4 e = .missing ↔ gap check_839a5fcdf7d8_4 e :=
  gap_iff check_839a5fcdf7d8_4 e
example : tests check_839a5fcdf7d8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域内电梯安全工作的领导，
加强工作
-/
def check_3a127ea42977_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内电梯安全工作的领导"⟩
theorem rule_3a127ea42977_3 (e : Evidence) :
    review check_3a127ea42977_3 e = .missing ↔ gap check_3a127ea42977_3 e :=
  gap_iff check_3a127ea42977_3 e
example : tests check_3a127ea42977_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强革命遗址保护、管理和利用工作的组织领导，
加强工作
-/
def check_73fbb7c1012e_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "革命遗址保护、管理和利用工作的组织领导"⟩
theorem rule_73fbb7c1012e_5 (e : Evidence) :
    review check_73fbb7c1012e_5 e = .missing ↔ gap check_73fbb7c1012e_5 e :=
  gap_iff check_73fbb7c1012e_5 e
example : tests check_73fbb7c1012e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十八条（节选）　文化（文物）行政主管部门、党史研究机构等相关部门应当加强革命遗址及其所承载的革命历史的研究，
加强工作
-/
def check_73fbb7c1012e_28 : Rule := ⟨"文化（文物）行政主管部门、党史研究机构等相关部门", .strengthen, "革命遗址及其所承载的革命历史的研究"⟩
theorem rule_73fbb7c1012e_28 (e : Evidence) :
    review check_73fbb7c1012e_28 e = .missing ↔ gap check_73fbb7c1012e_28 e :=
  gap_iff check_73fbb7c1012e_28 e
example : tests check_73fbb7c1012e_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
