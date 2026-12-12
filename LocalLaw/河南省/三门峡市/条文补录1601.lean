import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第二十四条（节选）　市、县（市）、区人民政府古树名木主管部门应当建立健全古树名木损害投诉、举报制度，
建立与健全事项
-/
def check_14725648f1b8_24 : Rule := ⟨.both, "市、县（市）、区人民政府古树名木主管部门", "古树名木损害投诉、举报制度"⟩
theorem rule_14725648f1b8_24 (e : Evidence) :
    review check_14725648f1b8_24 e = .missing ↔ gap check_14725648f1b8_24 e :=
  gap_iff check_14725648f1b8_24 e
example : tests check_14725648f1b8_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第五条（节选）　市、县（市、区）人民政府应当将环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_82213b7c4ea9_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "环境卫生事业"⟩
theorem rule_82213b7c4ea9_5 (e : Evidence) :
    review check_82213b7c4ea9_5 e = .missing ↔ gap check_82213b7c4ea9_5 e :=
  gap_iff check_82213b7c4ea9_5 e
example : tests check_82213b7c4ea9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二十四条（节选）　环境卫生行政主管部门应当建立健全环境卫生设施档案制度，
建立与健全事项
-/
def check_82213b7c4ea9_24 : Rule := ⟨.both, "环境卫生行政主管部门", "环境卫生设施档案制度"⟩
theorem rule_82213b7c4ea9_24 (e : Evidence) :
    review check_82213b7c4ea9_24 e = .missing ↔ gap check_82213b7c4ea9_24 e :=
  gap_iff check_82213b7c4ea9_24 e
example : tests check_82213b7c4ea9_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第三十七条（节选）　环境卫生行政主管部门应当建立健全投诉、举报的受理和处理制度，
建立与健全事项
-/
def check_82213b7c4ea9_37 : Rule := ⟨.both, "环境卫生行政主管部门", "投诉、举报的受理和处理制度"⟩
theorem rule_82213b7c4ea9_37 (e : Evidence) :
    review check_82213b7c4ea9_37 e = .missing ↔ gap check_82213b7c4ea9_37 e :=
  gap_iff check_82213b7c4ea9_37 e
example : tests check_82213b7c4ea9_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当制定重污染天气应对预案，
制定文件
-/
def check_6706978b09b5_42 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "重污染天气应对预案"⟩
theorem rule_6706978b09b5_42 (e : Evidence) :
    review check_6706978b09b5_42 e = .missing ↔ gap check_6706978b09b5_42 e :=
  gap_iff check_6706978b09b5_42 e
example : tests check_6706978b09b5_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十条（节选）　市、县（市）、区人民政府应当将适老化无障碍出行环境建设纳入交通运输相关规划，
纳入或列入事项
-/
def check_5af196fa6a08_20 : Rule := ⟨.includeIn "交通运输相关规划", "市、县（市）、区人民政府", "适老化无障碍出行环境建设"⟩
theorem rule_5af196fa6a08_20 (e : Evidence) :
    review check_5af196fa6a08_20 e = .missing ↔ gap check_5af196fa6a08_20 e :=
  gap_iff check_5af196fa6a08_20 e
example : tests check_5af196fa6a08_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十五条（节选）　从事居家社区养老服务的组织应当制定突发事件处置和消防安全应急预案，
制定文件
-/
def check_5af196fa6a08_25 : Rule := ⟨.formulate, "从事居家社区养老服务的组织", "突发事件处置和消防安全应急预案"⟩
theorem rule_5af196fa6a08_25 (e : Evidence) :
    review check_5af196fa6a08_25 e = .missing ↔ gap check_5af196fa6a08_25 e :=
  gap_iff check_5af196fa6a08_25 e
example : tests check_5af196fa6a08_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十八条（节选）　市、县（市）、区人民政府应当将居家社区养老服务人才培养纳入人才培养体系，
纳入或列入事项
-/
def check_5af196fa6a08_28 : Rule := ⟨.includeIn "人才培养体系", "市、县（市）、区人民政府", "居家社区养老服务人才培养"⟩
theorem rule_5af196fa6a08_28 (e : Evidence) :
    review check_5af196fa6a08_28 e = .missing ↔ gap check_5af196fa6a08_28 e :=
  gap_iff check_5af196fa6a08_28 e
example : tests check_5af196fa6a08_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第三十三条（节选）　市、县（市）、区人民政府应当建立健全居家社区养老服务综合监管制度，
建立与健全事项
-/
def check_5af196fa6a08_33 : Rule := ⟨.both, "市、县（市）、区人民政府", "居家社区养老服务综合监管制度"⟩
theorem rule_5af196fa6a08_33 (e : Evidence) :
    review check_5af196fa6a08_33 e = .missing ↔ gap check_5af196fa6a08_33 e :=
  gap_iff check_5af196fa6a08_33 e
example : tests check_5af196fa6a08_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第三十四条（节选）　市、县（市）、区人民政府民政部门应当建立居家社区养老服务投诉举报制度，
建立或设立事项
-/
def check_5af196fa6a08_34 : Rule := ⟨.establish, "市、县（市）、区人民政府民政部门", "居家社区养老服务投诉举报制度"⟩
theorem rule_5af196fa6a08_34 (e : Evidence) :
    review check_5af196fa6a08_34 e = .missing ↔ gap check_5af196fa6a08_34 e :=
  gap_iff check_5af196fa6a08_34 e
example : tests check_5af196fa6a08_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第五条（节选）　市、县（市、区）人民政府应当将山体保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1f33dbecf7bf_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "山体保护工作"⟩
theorem rule_1f33dbecf7bf_5 (e : Evidence) :
    review check_1f33dbecf7bf_5 e = .missing ↔ gap check_1f33dbecf7bf_5 e :=
  gap_iff check_1f33dbecf7bf_5 e
example : tests check_1f33dbecf7bf_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十六条（节选）　市人民政府应当将山体保护纳入县（市、区）人民政府年度工作考核内容。
纳入或列入事项
-/
def check_1f33dbecf7bf_26 : Rule := ⟨.includeIn "县（市、区）人民政府年度工作考核内容", "市人民政府", "山体保护"⟩
theorem rule_1f33dbecf7bf_26 (e : Evidence) :
    review check_1f33dbecf7bf_26 e = .missing ↔ gap check_1f33dbecf7bf_26 e :=
  gap_iff check_1f33dbecf7bf_26 e
example : tests check_1f33dbecf7bf_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立山体保护联合执法机制，
建立或设立事项
-/
def check_1f33dbecf7bf_29 : Rule := ⟨.establish, "市、县（市、区）人民政府", "山体保护联合执法机制"⟩
theorem rule_1f33dbecf7bf_29 (e : Evidence) :
    review check_1f33dbecf7bf_29 e = .missing ↔ gap check_1f33dbecf7bf_29 e :=
  gap_iff check_1f33dbecf7bf_29 e
example : tests check_1f33dbecf7bf_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_dfe6c882ef56_27 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_dfe6c882ef56_27 (e : Evidence) :
    review check_dfe6c882ef56_27 e = .missing ↔ gap check_dfe6c882ef56_27 e :=
  gap_iff check_dfe6c882ef56_27 e
example : tests check_dfe6c882ef56_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第三十三条（节选）　市、县（市、区）人民政府、精神文明建设办事机构应当建立健全文明行为促进工作目标责任制和考评制度，
建立与健全事项
-/
def check_dfe6c882ef56_33 : Rule := ⟨.both, "市、县（市、区）人民政府、精神文明建设办事机构", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_dfe6c882ef56_33 (e : Evidence) :
    review check_dfe6c882ef56_33 e = .missing ↔ gap check_dfe6c882ef56_33 e :=
  gap_iff check_dfe6c882ef56_33 e
example : tests check_dfe6c882ef56_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第三十四条（节选）　市、县（市、区）人民政府及相关部门、精神文明建设办事机构应当建立健全文明行为表彰奖励制度，
建立与健全事项
-/
def check_dfe6c882ef56_34 : Rule := ⟨.both, "市、县（市、区）人民政府及相关部门、精神文明建设办事机构", "文明行为表彰奖励制度"⟩
theorem rule_dfe6c882ef56_34 (e : Evidence) :
    review check_dfe6c882ef56_34 e = .missing ↔ gap check_dfe6c882ef56_34 e :=
  gap_iff check_dfe6c882ef56_34 e
example : tests check_dfe6c882ef56_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第十八条（节选）　市、县（市）、区人民政府应当建立红色资源安全保护机制，
建立或设立事项
-/
def check_481235dcac19_18 : Rule := ⟨.establish, "市、县（市）、区人民政府", "红色资源安全保护机制"⟩
theorem rule_481235dcac19_18 (e : Evidence) :
    review check_481235dcac19_18 e = .missing ↔ gap check_481235dcac19_18 e :=
  gap_iff check_481235dcac19_18 e
example : tests check_481235dcac19_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十四条（节选）　各级各类干部培训机构应当将红色资源纳入教育教学内容，
纳入或列入事项
-/
def check_481235dcac19_24 : Rule := ⟨.includeIn "教育教学内容", "各级各类干部培训机构", "红色资源"⟩
theorem rule_481235dcac19_24 (e : Evidence) :
    review check_481235dcac19_24 e = .missing ↔ gap check_481235dcac19_24 e :=
  gap_iff check_481235dcac19_24 e
example : tests check_481235dcac19_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
