import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第六条（节选）　市、县（区）人民政府应当建立健全人才引进、培养、使用、评价、激励、保障机制，
建立与健全事项
-/
def check_48e94eece620_6 : Rule := ⟨.both, "市、县（区）人民政府", "人才引进、培养、使用、评价、激励、保障机制"⟩
theorem rule_48e94eece620_6 (e : Evidence) :
    review check_48e94eece620_6 e = .missing ↔ gap check_48e94eece620_6 e :=
  gap_iff check_48e94eece620_6 e
example : tests check_48e94eece620_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第二十四条（节选）　行政机关、司法机关应当健全调解、仲裁、行政裁决、行政复议、诉讼等有机衔接的多元化纠纷解决机制，
健全或完善事项
-/
def check_48e94eece620_24 : Rule := ⟨.improve, "行政机关、司法机关", "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接的多元化纠纷解决机制"⟩
theorem rule_48e94eece620_24 (e : Evidence) :
    review check_48e94eece620_24 e = .missing ↔ gap check_48e94eece620_24 e :=
  gap_iff check_48e94eece620_24 e
example : tests check_48e94eece620_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第十二条（节选）　城市管理行政执法部门应当建立和完善日常巡查机制，
建立与健全事项
-/
def check_dd412df72c76_12 : Rule := ⟨.both, "城市管理行政执法部门", "日常巡查机制"⟩
theorem rule_dd412df72c76_12 (e : Evidence) :
    review check_dd412df72c76_12 e = .missing ↔ gap check_dd412df72c76_12 e :=
  gap_iff check_dd412df72c76_12 e
example : tests check_dd412df72c76_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第二十三条（节选）　市、县（区）人民政府应当完善数字化城市管理平台，
健全或完善事项
-/
def check_dd412df72c76_23 : Rule := ⟨.improve, "市、县（区）人民政府", "数字化城市管理平台"⟩
theorem rule_dd412df72c76_23 (e : Evidence) :
    review check_dd412df72c76_23 e = .missing ↔ gap check_dd412df72c76_23 e :=
  gap_iff check_dd412df72c76_23 e
example : tests check_dd412df72c76_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第十二条（节选）　建设工程项目应当制定绿化配置方案，
制定文件
-/
def check_82f56865cb01_12 : Rule := ⟨.formulate, "建设工程项目", "绿化配置方案"⟩
theorem rule_82f56865cb01_12 (e : Evidence) :
    review check_82f56865cb01_12 e = .missing ↔ gap check_82f56865cb01_12 e :=
  gap_iff check_82f56865cb01_12 e
example : tests check_82f56865cb01_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_31e7b31fb763_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_31e7b31fb763_4 (e : Evidence) :
    review check_31e7b31fb763_4 e = .missing ↔ gap check_31e7b31fb763_4 e :=
  gap_iff check_31e7b31fb763_4 e
example : tests check_31e7b31fb763_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第四条（节选）　市、县（区）人民政府应当将海绵城市建设管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f5a665315370_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "海绵城市建设管理工作"⟩
theorem rule_f5a665315370_4 (e : Evidence) :
    review check_f5a665315370_4 e = .missing ↔ gap check_f5a665315370_4 e :=
  gap_iff check_f5a665315370_4 e
example : tests check_f5a665315370_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第十九条（节选）　市、县（区）人民政府应当建立海绵城市设施运行维护管理制度，
建立或设立事项
-/
def check_f5a665315370_19 : Rule := ⟨.establish, "市、县（区）人民政府", "海绵城市设施运行维护管理制度"⟩
theorem rule_f5a665315370_19 (e : Evidence) :
    review check_f5a665315370_19 e = .missing ↔ gap check_f5a665315370_19 e :=
  gap_iff check_f5a665315370_19 e
example : tests check_f5a665315370_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第三条（节选）　市、县（区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fd6373e643ed_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_fd6373e643ed_3 (e : Evidence) :
    review check_fd6373e643ed_3 e = .missing ↔ gap check_fd6373e643ed_3 e :=
  gap_iff check_fd6373e643ed_3 e
example : tests check_fd6373e643ed_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第十四条（节选）　司法行政部门应当完善人民调解、行政调解、行政裁决、行政复议工作机制；
健全或完善事项
-/
def check_9f4c4a6d8c16_14 : Rule := ⟨.improve, "司法行政部门", "人民调解、行政调解、行政裁决、行政复议工作机制"⟩
theorem rule_9f4c4a6d8c16_14 (e : Evidence) :
    review check_9f4c4a6d8c16_14 e = .missing ↔ gap check_9f4c4a6d8c16_14 e :=
  gap_iff check_9f4c4a6d8c16_14 e
example : tests check_9f4c4a6d8c16_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第二十条（节选）　市、县（区）人民政府及有关部门应当将矛盾纠纷预防化解工作经费纳入预算管理，
纳入或列入事项
-/
def check_9f4c4a6d8c16_20 : Rule := ⟨.includeIn "预算管理", "市、县（区）人民政府及有关部门", "矛盾纠纷预防化解工作经费"⟩
theorem rule_9f4c4a6d8c16_20 (e : Evidence) :
    review check_9f4c4a6d8c16_20 e = .missing ↔ gap check_9f4c4a6d8c16_20 e :=
  gap_iff check_9f4c4a6d8c16_20 e
example : tests check_9f4c4a6d8c16_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第五条（节选）　市、县（区）人民政府应当将革命遗址遗迹保护纳入本级国民经济和社会发展规划、政府目标责任考核管理；
纳入或列入事项
-/
def check_11cf1ac2f1c6_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、政府目标责任考核管理", "市、县（区）人民政府", "革命遗址遗迹保护"⟩
theorem rule_11cf1ac2f1c6_5 (e : Evidence) :
    review check_11cf1ac2f1c6_5 e = .missing ↔ gap check_11cf1ac2f1c6_5 e :=
  gap_iff check_11cf1ac2f1c6_5 e
example : tests check_11cf1ac2f1c6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
