import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第九条（节选）　市人民政府、榕城区人民政府应当加强揭阳古城保护相关历史信息资料的收集、整理、宣传和教育等工作，
加强工作
-/
def check_be9b879c95b4_9 : Rule := ⟨"市人民政府、榕城区人民政府", .strengthen, "揭阳古城保护相关历史信息资料的收集、整理、宣传和教育等工作"⟩
theorem rule_be9b879c95b4_9 (e : Evidence) :
    review check_be9b879c95b4_9 e = .missing ↔ gap check_be9b879c95b4_9 e :=
  gap_iff check_be9b879c95b4_9 e
example : tests check_be9b879c95b4_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对住宅小区物业管理工作的组织领导，
加强工作
-/
def check_a0526a89e243_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对住宅小区物业管理工作的组织领导"⟩
theorem rule_a0526a89e243_4 (e : Evidence) :
    review check_a0526a89e243_4 e = .missing ↔ gap check_a0526a89e243_4 e :=
  gap_iff check_a0526a89e243_4 e
example : tests check_a0526a89e243_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对停车场规划、建设和管理等工作的组织领导，
加强工作
-/
def check_218ae6f58736_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对停车场规划、建设和管理等工作的组织领导"⟩
theorem rule_218ae6f58736_4 (e : Evidence) :
    review check_218ae6f58736_4 e = .missing ↔ gap check_218ae6f58736_4 e :=
  gap_iff check_218ae6f58736_4 e
example : tests check_218ae6f58736_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十六条（节选）　市、县（市、区）绿化委员会应当加强监督检查并给予技术指导。
加强工作
-/
def check_1c6400d2e016_16 : Rule := ⟨"市、县（市、区）绿化委员会", .strengthen, "监督检查并给予技术指导"⟩
theorem rule_1c6400d2e016_16 (e : Evidence) :
    review check_1c6400d2e016_16 e = .missing ↔ gap check_1c6400d2e016_16 e :=
  gap_iff check_1c6400d2e016_16 e
example : tests check_1c6400d2e016_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强全民阅读推广工作，
加强工作
-/
def check_83cae6f57241_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "全民阅读推广工作"⟩
theorem rule_83cae6f57241_14 (e : Evidence) :
    review check_83cae6f57241_14 e = .missing ↔ gap check_83cae6f57241_14 e :=
  gap_iff check_83cae6f57241_14 e
example : tests check_83cae6f57241_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第十五条（节选）　国家机关、企业事业单位、社会组织应当加强文明行为宣传教育，
加强工作
-/
def check_649e66a8f6c7_15 : Rule := ⟨"国家机关、企业事业单位、社会组织", .strengthen, "文明行为宣传教育"⟩
theorem rule_649e66a8f6c7_15 (e : Evidence) :
    review check_649e66a8f6c7_15 e = .missing ↔ gap check_649e66a8f6c7_15 e :=
  gap_iff check_649e66a8f6c7_15 e
example : tests check_649e66a8f6c7_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
