import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第四条（节选）　市、旗县级人民政府应当将发展城市供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4b196dc35cd1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县级人民政府", "发展城市供水事业"⟩
theorem rule_4b196dc35cd1_4 (e : Evidence) :
    review check_4b196dc35cd1_4 e = .missing ↔ gap check_4b196dc35cd1_4 e :=
  gap_iff check_4b196dc35cd1_4 e
example : tests check_4b196dc35cd1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第四条（节选）　市、旗县级人民政府应当将发展城市排水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b81ffa0b4bf9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县级人民政府", "发展城市排水事业"⟩
theorem rule_b81ffa0b4bf9_4 (e : Evidence) :
    review check_b81ffa0b4bf9_4 e = .missing ↔ gap check_b81ffa0b4bf9_4 e :=
  gap_iff check_b81ffa0b4bf9_4 e
example : tests check_b81ffa0b4bf9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第二十六条（节选）　市、旗县级人民政府排水主管部门应当建立日常监管机制，
建立或设立事项
-/
def check_b81ffa0b4bf9_26 : Rule := ⟨.establish, "市、旗县级人民政府排水主管部门", "日常监管机制"⟩
theorem rule_b81ffa0b4bf9_26 (e : Evidence) :
    review check_b81ffa0b4bf9_26 e = .missing ↔ gap check_b81ffa0b4bf9_26 e :=
  gap_iff check_b81ffa0b4bf9_26 e
example : tests check_b81ffa0b4bf9_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第六条（节选）　市、旗县级人民政府城市绿化主管部门应当将行道树建设纳入本行政区域绿地系统专项规划，
纳入或列入事项
-/
def check_d6cce980cd24_6 : Rule := ⟨.includeIn "本行政区域绿地系统专项规划", "市、旗县级人民政府城市绿化主管部门", "行道树建设"⟩
theorem rule_d6cce980cd24_6 (e : Evidence) :
    review check_d6cce980cd24_6 e = .missing ↔ gap check_d6cce980cd24_6 e :=
  gap_iff check_d6cce980cd24_6 e
example : tests check_d6cce980cd24_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第四条（节选）　市、旗县级人民政府应当将本行政区域内大气环境质量改善目标、大气污染防治重点任务完成情况纳入政府绩效考核，
纳入或列入事项
-/
def check_85a8039595e2_4 : Rule := ⟨.includeIn "政府绩效考核", "市、旗县级人民政府", "本行政区域内大气环境质量改善目标、大气污染防治重点任务完成情况"⟩
theorem rule_85a8039595e2_4 (e : Evidence) :
    review check_85a8039595e2_4 e = .missing ↔ gap check_85a8039595e2_4 e :=
  gap_iff check_85a8039595e2_4 e
example : tests check_85a8039595e2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第五条（节选）　市、旗县级人民政府应当将落实极端天气应对责任纳入政府绩效考核指标。
纳入或列入事项
-/
def check_aaaf00b61ab1_5 : Rule := ⟨.includeIn "政府绩效考核指标", "市、旗县级人民政府", "落实极端天气应对责任"⟩
theorem rule_aaaf00b61ab1_5 (e : Evidence) :
    review check_aaaf00b61ab1_5 e = .missing ↔ gap check_aaaf00b61ab1_5 e :=
  gap_iff check_aaaf00b61ab1_5 e
example : tests check_aaaf00b61ab1_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第九条（节选）　市、旗县级人民政府有关部门应当制定本部门极端天气应急预案。
制定文件
-/
def check_aaaf00b61ab1_9 : Rule := ⟨.formulate, "市、旗县级人民政府有关部门", "本部门极端天气应急预案"⟩
theorem rule_aaaf00b61ab1_9 (e : Evidence) :
    review check_aaaf00b61ab1_9 e = .missing ↔ gap check_aaaf00b61ab1_9 e :=
  gap_iff check_aaaf00b61ab1_9 e
example : tests check_aaaf00b61ab1_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第四条（节选）　市、旗县级人民政府应当将移风易俗工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_bb92fda25d60_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、旗县级人民政府", "移风易俗工作"⟩
theorem rule_bb92fda25d60_4 (e : Evidence) :
    review check_bb92fda25d60_4 e = .missing ↔ gap check_bb92fda25d60_4 e :=
  gap_iff check_bb92fda25d60_4 e
example : tests check_bb92fda25d60_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第二十条（节选）　市、旗县级人民政府及有关部门应当建立监督举报制度，
建立或设立事项
-/
def check_bb92fda25d60_20 : Rule := ⟨.establish, "市、旗县级人民政府及有关部门", "监督举报制度"⟩
theorem rule_bb92fda25d60_20 (e : Evidence) :
    review check_bb92fda25d60_20 e = .missing ↔ gap check_bb92fda25d60_20 e :=
  gap_iff check_bb92fda25d60_20 e
example : tests check_bb92fda25d60_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第四条（节选）　市、旗县级人民政府应当将肉牛种源管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0c2dd2b2e6f6_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县级人民政府", "肉牛种源管理工作"⟩
theorem rule_0c2dd2b2e6f6_4 (e : Evidence) :
    review check_0c2dd2b2e6f6_4 e = .missing ↔ gap check_0c2dd2b2e6f6_4 e :=
  gap_iff check_0c2dd2b2e6f6_4 e
example : tests check_0c2dd2b2e6f6_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第八条（节选）　市、旗县级人民政府农牧主管部门应当建立肉牛种源相关市场主体信用档案，
建立或设立事项
-/
def check_0c2dd2b2e6f6_8 : Rule := ⟨.establish, "市、旗县级人民政府农牧主管部门", "肉牛种源相关市场主体信用档案"⟩
theorem rule_0c2dd2b2e6f6_8 (e : Evidence) :
    review check_0c2dd2b2e6f6_8 e = .missing ↔ gap check_0c2dd2b2e6f6_8 e :=
  gap_iff check_0c2dd2b2e6f6_8 e
example : tests check_0c2dd2b2e6f6_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第十条（节选）　肉牛种源生产者应当建立生产经营档案，
建立或设立事项
-/
def check_0c2dd2b2e6f6_10 : Rule := ⟨.establish, "肉牛种源生产者", "生产经营档案"⟩
theorem rule_0c2dd2b2e6f6_10 (e : Evidence) :
    review check_0c2dd2b2e6f6_10 e = .missing ↔ gap check_0c2dd2b2e6f6_10 e :=
  gap_iff check_0c2dd2b2e6f6_10 e
example : tests check_0c2dd2b2e6f6_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第十七条（节选）　市、旗县级人民政府应当建立常态化联合执法机制，
建立或设立事项
-/
def check_0c2dd2b2e6f6_17 : Rule := ⟨.establish, "市、旗县级人民政府", "常态化联合执法机制"⟩
theorem rule_0c2dd2b2e6f6_17 (e : Evidence) :
    review check_0c2dd2b2e6f6_17 e = .missing ↔ gap check_0c2dd2b2e6f6_17 e :=
  gap_iff check_0c2dd2b2e6f6_17 e
example : tests check_0c2dd2b2e6f6_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
