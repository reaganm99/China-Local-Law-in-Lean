import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第六条（节选）　市、县（市）、区人民政府应当加强对仰韶文化遗址保护工作的领导，
加强工作
-/
def check_249386732b22_6 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对仰韶文化遗址保护工作的领导"⟩
theorem rule_249386732b22_6 (e : Evidence) :
    review check_249386732b22_6 e = .missing ↔ gap check_249386732b22_6 e :=
  gap_iff check_249386732b22_6 e
example : tests check_249386732b22_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对传统村落保护工作的领导，
加强工作
-/
def check_f9f1e2a64f0d_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对传统村落保护工作的领导"⟩
theorem rule_f9f1e2a64f0d_4 (e : Evidence) :
    review check_f9f1e2a64f0d_4 e = .missing ↔ gap check_f9f1e2a64f0d_4 e :=
  gap_iff check_f9f1e2a64f0d_4 e
example : tests check_f9f1e2a64f0d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第五条（节选）　市、县（市）、区人民政府应当加强对古树名木保护管理工作的组织领导，
加强工作
-/
def check_14725648f1b8_5 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对古树名木保护管理工作的组织领导"⟩
theorem rule_14725648f1b8_5 (e : Evidence) :
    review check_14725648f1b8_5 e = .missing ↔ gap check_14725648f1b8_5 e :=
  gap_iff check_14725648f1b8_5 e
example : tests check_14725648f1b8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对居家社区养老服务工作的领导，
加强工作
-/
def check_5af196fa6a08_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对居家社区养老服务工作的领导"⟩
theorem rule_5af196fa6a08_4 (e : Evidence) :
    review check_5af196fa6a08_4 e = .missing ↔ gap check_5af196fa6a08_4 e :=
  gap_iff check_5af196fa6a08_4 e
example : tests check_5af196fa6a08_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第八条（节选）　各级人民政府及其有关部门、企事业单位、有关组织应当开展山体保护宣传教育，
开展活动
-/
def check_1f33dbecf7bf_8 : Rule := ⟨"各级人民政府及其有关部门、企事业单位、有关组织", .conduct, "山体保护宣传教育"⟩
theorem rule_1f33dbecf7bf_8 (e : Evidence) :
    review check_1f33dbecf7bf_8 e = .missing ↔ gap check_1f33dbecf7bf_8 e :=
  gap_iff check_1f33dbecf7bf_8 e
example : tests check_1f33dbecf7bf_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十八条（节选）　负有山体保护责任的单位和个人应当加强山体巡查，
加强工作
-/
def check_1f33dbecf7bf_28 : Rule := ⟨"负有山体保护责任的单位和个人", .strengthen, "山体巡查"⟩
theorem rule_1f33dbecf7bf_28 (e : Evidence) :
    review check_1f33dbecf7bf_28 e = .missing ↔ gap check_1f33dbecf7bf_28 e :=
  gap_iff check_1f33dbecf7bf_28 e
example : tests check_1f33dbecf7bf_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第二十八条（节选）　设施管理单位应当加强日常检查，
加强工作
-/
def check_dfe6c882ef56_28 : Rule := ⟨"设施管理单位", .strengthen, "日常检查"⟩
theorem rule_dfe6c882ef56_28 (e : Evidence) :
    review check_dfe6c882ef56_28 e = .missing ↔ gap check_dfe6c882ef56_28 e :=
  gap_iff check_dfe6c882ef56_28 e
example : tests check_dfe6c882ef56_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第五条（节选）　市、县（市）、区人民政府应当加强对本行政区域内红色资源保护利用工作的领导，
加强工作
-/
def check_481235dcac19_5 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对本行政区域内红色资源保护利用工作的领导"⟩
theorem rule_481235dcac19_5 (e : Evidence) :
    review check_481235dcac19_5 e = .missing ↔ gap check_481235dcac19_5 e :=
  gap_iff check_481235dcac19_5 e
example : tests check_481235dcac19_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
