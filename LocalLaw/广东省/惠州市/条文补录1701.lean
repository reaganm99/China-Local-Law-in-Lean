import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第七条（节选）　各级人民政府、街道办事处和有关部门应当组织开展依法养犬、文明养犬宣传教育工作。
组织开展活动
-/
def check_88a671645e71_7 : Rule := ⟨"各级人民政府、街道办事处和有关部门", .organizeConduct, "依法养犬、文明养犬宣传教育工作"⟩
theorem rule_88a671645e71_7 (e : Evidence) :
    review check_88a671645e71_7 e = .missing ↔ gap check_88a671645e71_7 e :=
  gap_iff check_88a671645e71_7 e
example : tests check_88a671645e71_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第十一条（节选）　市、县（区）人民政府应当加强暴雨监测和预警系统的建设、维护，
加强工作
-/
def check_827649f3ef20_11 : Rule := ⟨"市、县（区）人民政府", .strengthen, "暴雨监测和预警系统的建设、维护"⟩
theorem rule_827649f3ef20_11 (e : Evidence) :
    review check_827649f3ef20_11 e = .missing ↔ gap check_827649f3ef20_11 e :=
  gap_iff check_827649f3ef20_11 e
example : tests check_827649f3ef20_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第二十二条（节选）　市人民政府和博罗县人民政府、罗浮山风景名胜区管理机构应当加强对罗浮山红色文化的挖掘，
加强工作
-/
def check_2f0eb137315d_22 : Rule := ⟨"市人民政府和博罗县人民政府、罗浮山风景名胜区管理机构", .strengthen, "对罗浮山红色文化的挖掘"⟩
theorem rule_2f0eb137315d_22 (e : Evidence) :
    review check_2f0eb137315d_22 e = .missing ↔ gap check_2f0eb137315d_22 e :=
  gap_iff check_2f0eb137315d_22 e
example : tests check_2f0eb137315d_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文节选
第六条（节选）　中小学校应当开展野外用火安全教育。
开展活动
-/
def check_7d65edd5e64d_6 : Rule := ⟨"中小学校", .conduct, "野外用火安全教育"⟩
theorem rule_7d65edd5e64d_6 (e : Evidence) :
    review check_7d65edd5e64d_6 e = .missing ↔ gap check_7d65edd5e64d_6 e :=
  gap_iff check_7d65edd5e64d_6 e
example : tests check_7d65edd5e64d_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
