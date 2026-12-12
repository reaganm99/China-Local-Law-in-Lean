import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第三十一条（节选）　市和区（市、县）人民政府应当健全投资人、项目、产业全生命周期服务体系，
健全或完善事项
-/
def check_493a3e7989c6_31 : Rule := ⟨.improve, "市和区（市、县）人民政府", "投资人、项目、产业全生命周期服务体系"⟩
theorem rule_493a3e7989c6_31 (e : Evidence) :
    review check_493a3e7989c6_31 e = .missing ↔ gap check_493a3e7989c6_31 e :=
  gap_iff check_493a3e7989c6_31 e
example : tests check_493a3e7989c6_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第四十二条（节选）　本市与周边其他城市、本市行政区域内的区（市、县）以及乡镇（街道）之间，应当建立协同机制，
建立或设立事项
-/
def check_2f28138581ab_42 : Rule := ⟨.establish, "本市与周边其他城市、本市行政区域内的区（市、县）以及乡镇（街道）之间，", "协同机制"⟩
theorem rule_2f28138581ab_42 (e : Evidence) :
    review check_2f28138581ab_42 e = .missing ↔ gap check_2f28138581ab_42 e :=
  gap_iff check_2f28138581ab_42 e
example : tests check_2f28138581ab_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_75944c281c74_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_75944c281c74_5 (e : Evidence) :
    review check_75944c281c74_5 e = .missing ↔ gap check_75944c281c74_5 e :=
  gap_iff check_75944c281c74_5 e
example : tests check_75944c281c74_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十条（节选）　市、县（市、区）目标绩效管理部门应当将文明行为促进工作纳入年度目标绩效综合考核。
纳入或列入事项
-/
def check_75944c281c74_30 : Rule := ⟨.includeIn "年度目标绩效综合考核", "市、县（市、区）目标绩效管理部门", "文明行为促进工作"⟩
theorem rule_75944c281c74_30 (e : Evidence) :
    review check_75944c281c74_30 e = .missing ↔ gap check_75944c281c74_30 e :=
  gap_iff check_75944c281c74_30 e
example : tests check_75944c281c74_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第五条（节选）　市和区（市、县）人民政府应当将海绵城市建设管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6807aac419f3_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区（市、县）人民政府", "海绵城市建设管理工作"⟩
theorem rule_6807aac419f3_5 (e : Evidence) :
    review check_6807aac419f3_5 e = .missing ↔ gap check_6807aac419f3_5 e :=
  gap_iff check_6807aac419f3_5 e
example : tests check_6807aac419f3_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十九条（节选）　市和区（市、县）人民政府应当将市政公用海绵城市设施建设及运行维护费用纳入本级财政预算。
纳入或列入事项
-/
def check_6807aac419f3_19 : Rule := ⟨.includeIn "本级财政预算", "市和区（市、县）人民政府", "市政公用海绵城市设施建设及运行维护费用"⟩
theorem rule_6807aac419f3_19 (e : Evidence) :
    review check_6807aac419f3_19 e = .missing ↔ gap check_6807aac419f3_19 e :=
  gap_iff check_6807aac419f3_19 e
example : tests check_6807aac419f3_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第二十七条（节选）　市和区（市、县）人民政府住房城乡建设主管部门应当制定老旧住宅小区（院落）物业管理规划及年度计划。
制定文件
-/
def check_aaa98b92eee5_27 : Rule := ⟨.formulate, "市和区（市、县）人民政府住房城乡建设主管部门", "老旧住宅小区（院落）物业管理规划及年度计划"⟩
theorem rule_aaa98b92eee5_27 (e : Evidence) :
    review check_aaa98b92eee5_27 e = .missing ↔ gap check_aaa98b92eee5_27 e :=
  gap_iff check_aaa98b92eee5_27 e
example : tests check_aaa98b92eee5_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第二十八条（节选）　实施基本物业服务的，街道办事处（乡镇人民政府）应当制定基本物业服务方案，
制定文件
-/
def check_aaa98b92eee5_28 : Rule := ⟨.formulate, "实施基本物业服务的，街道办事处（乡镇人民政府）", "基本物业服务方案"⟩
theorem rule_aaa98b92eee5_28 (e : Evidence) :
    review check_aaa98b92eee5_28 e = .missing ↔ gap check_aaa98b92eee5_28 e :=
  gap_iff check_aaa98b92eee5_28 e
example : tests check_aaa98b92eee5_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十五条（节选）　市、县（市、区）人民政府应当建立健全重大突发事件处置保障体系，
建立与健全事项
-/
def check_62f0ed91e0b8_15 : Rule := ⟨.both, "市、县（市、区）人民政府", "重大突发事件处置保障体系"⟩
theorem rule_62f0ed91e0b8_15 (e : Evidence) :
    review check_62f0ed91e0b8_15 e = .missing ↔ gap check_62f0ed91e0b8_15 e :=
  gap_iff check_62f0ed91e0b8_15 e
example : tests check_62f0ed91e0b8_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十六条（节选）　市、县（市、区）人民政府应当将社区治理所需经费纳入本级财政预算，
纳入或列入事项
-/
def check_62f0ed91e0b8_16 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "社区治理所需经费"⟩
theorem rule_62f0ed91e0b8_16 (e : Evidence) :
    review check_62f0ed91e0b8_16 e = .missing ↔ gap check_62f0ed91e0b8_16 e :=
  gap_iff check_62f0ed91e0b8_16 e
example : tests check_62f0ed91e0b8_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十七条（节选）　市、县（市、区）人民政府应当将社区工作者队伍建设纳入本级人才发展规划，
纳入或列入事项
-/
def check_62f0ed91e0b8_17 : Rule := ⟨.includeIn "本级人才发展规划", "市、县（市、区）人民政府", "社区工作者队伍建设"⟩
theorem rule_62f0ed91e0b8_17 (e : Evidence) :
    review check_62f0ed91e0b8_17 e = .missing ↔ gap check_62f0ed91e0b8_17 e :=
  gap_iff check_62f0ed91e0b8_17 e
example : tests check_62f0ed91e0b8_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十九条（节选）　县（市、区）人民政府应当建立街道办事处（乡镇人民政府）评价职能部门服务社区的工作机制，
建立或设立事项
-/
def check_62f0ed91e0b8_19 : Rule := ⟨.establish, "县（市、区）人民政府", "街道办事处（乡镇人民政府）评价职能部门服务社区的工作机制"⟩
theorem rule_62f0ed91e0b8_19 (e : Evidence) :
    review check_62f0ed91e0b8_19 e = .missing ↔ gap check_62f0ed91e0b8_19 e :=
  gap_iff check_62f0ed91e0b8_19 e
example : tests check_62f0ed91e0b8_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
