import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立畅通有效的政企沟通机制和常态高效的企业意见征集机制，
建立或设立事项
-/
def check_8dd29563165c_11 : Rule := ⟨.establish, "市、县（市、区）人民政府", "畅通有效的政企沟通机制和常态高效的企业意见征集机制"⟩
theorem rule_8dd29563165c_11 (e : Evidence) :
    review check_8dd29563165c_11 e = .missing ↔ gap check_8dd29563165c_11 e :=
  gap_iff check_8dd29563165c_11 e
example : tests check_8dd29563165c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当完善人力资源服务机制。
健全或完善事项
-/
def check_8dd29563165c_25 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "人力资源服务机制"⟩
theorem rule_8dd29563165c_25 (e : Evidence) :
    review check_8dd29563165c_25 e = .missing ↔ gap check_8dd29563165c_25 e :=
  gap_iff check_8dd29563165c_25 e
example : tests check_8dd29563165c_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立部门联合检查制度，
建立或设立事项
-/
def check_28c996611771_20 : Rule := ⟨.establish, "市、县（市、区）人民政府", "部门联合检查制度"⟩
theorem rule_28c996611771_20 (e : Evidence) :
    review check_28c996611771_20 e = .missing ↔ gap check_28c996611771_20 e :=
  gap_iff check_28c996611771_20 e
example : tests check_28c996611771_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二十条（节选）　有关部门、单位应当制定文明行为规范引导措施和落实行业文明行为标准，
制定文件
-/
def check_7f85c67e7fd1_20 : Rule := ⟨.formulate, "有关部门、单位", "文明行为规范引导措施和落实行业文明行为标准"⟩
theorem rule_7f85c67e7fd1_20 (e : Evidence) :
    review check_7f85c67e7fd1_20 e = .missing ↔ gap check_7f85c67e7fd1_20 e :=
  gap_iff check_7f85c67e7fd1_20 e
example : tests check_7f85c67e7fd1_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二十三条（节选）　行政执法部门应当制定文明执法规范，
制定文件
-/
def check_7f85c67e7fd1_23 : Rule := ⟨.formulate, "行政执法部门", "文明执法规范"⟩
theorem rule_7f85c67e7fd1_23 (e : Evidence) :
    review check_7f85c67e7fd1_23 e = .missing ↔ gap check_7f85c67e7fd1_23 e :=
  gap_iff check_7f85c67e7fd1_23 e
example : tests check_7f85c67e7fd1_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二十五条（节选）　市、县（市、区）精神文明建设指导机构应当建立健全文明行为促进工作的目标责任制和考评奖惩机制；
建立与健全事项
-/
def check_7f85c67e7fd1_25 : Rule := ⟨.both, "市、县（市、区）精神文明建设指导机构", "文明行为促进工作的目标责任制和考评奖惩机制"⟩
theorem rule_7f85c67e7fd1_25 (e : Evidence) :
    review check_7f85c67e7fd1_25 e = .missing ↔ gap check_7f85c67e7fd1_25 e :=
  gap_iff check_7f85c67e7fd1_25 e
example : tests check_7f85c67e7fd1_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第七条（节选）　市、县（市、区）人民政府应当将市政基础设施项目的海绵城市设施建设及运行维护费用纳入本级财政预算。
纳入或列入事项
-/
def check_d9e259300634_7 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "市政基础设施项目的海绵城市设施建设及运行维护费用"⟩
theorem rule_d9e259300634_7 (e : Evidence) :
    review check_d9e259300634_7 e = .missing ↔ gap check_d9e259300634_7 e :=
  gap_iff check_d9e259300634_7 e
example : tests check_d9e259300634_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第四条（节选）　市、县（市、区）人民政府应当将生活垃圾管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d0bb90d4f38e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "生活垃圾管理工作"⟩
theorem rule_d0bb90d4f38e_4 (e : Evidence) :
    review check_d0bb90d4f38e_4 e = .missing ↔ gap check_d0bb90d4f38e_4 e :=
  gap_iff check_d0bb90d4f38e_4 e
example : tests check_d0bb90d4f38e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第十五条（节选）　市、县（市、区）人民政府应当制定循环经济发展扶持政策，
制定文件
-/
def check_d0bb90d4f38e_15 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "循环经济发展扶持政策"⟩
theorem rule_d0bb90d4f38e_15 (e : Evidence) :
    review check_d0bb90d4f38e_15 e = .missing ↔ gap check_d0bb90d4f38e_15 e :=
  gap_iff check_d0bb90d4f38e_15 e
example : tests check_d0bb90d4f38e_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第九条（节选）　石窟石刻保护管理机构应当建立健全安全管理制度，
建立与健全事项
-/
def check_6023f0a55c06_9 : Rule := ⟨.both, "石窟石刻保护管理机构", "安全管理制度"⟩
theorem rule_6023f0a55c06_9 (e : Evidence) :
    review check_6023f0a55c06_9 e = .missing ↔ gap check_6023f0a55c06_9 e :=
  gap_iff check_6023f0a55c06_9 e
example : tests check_6023f0a55c06_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第十三条（节选）　市、县（市、区）人民政府应当建立违法建设信息数据库和治理信息共享平台，
建立或设立事项
-/
def check_ba3efecb2ba9_13 : Rule := ⟨.establish, "市、县（市、区）人民政府", "违法建设信息数据库和治理信息共享平台"⟩
theorem rule_ba3efecb2ba9_13 (e : Evidence) :
    review check_ba3efecb2ba9_13 e = .missing ↔ gap check_ba3efecb2ba9_13 e :=
  gap_iff check_ba3efecb2ba9_13 e
example : tests check_ba3efecb2ba9_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
