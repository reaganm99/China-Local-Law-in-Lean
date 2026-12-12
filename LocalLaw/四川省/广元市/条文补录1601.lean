import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第四十六条（节选）　市、县（区）人民政府应当建立优化营商环境工作成效评估和激励约束机制，
建立或设立事项
-/
def check_d8e580e6f49d_46 : Rule := ⟨.establish, "市、县（区）人民政府", "优化营商环境工作成效评估和激励约束机制"⟩
theorem rule_d8e580e6f49d_46 (e : Evidence) :
    review check_d8e580e6f49d_46 e = .missing ↔ gap check_d8e580e6f49d_46 e :=
  gap_iff check_d8e580e6f49d_46 e
example : tests check_d8e580e6f49d_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十六条（节选）　在剑门蜀道保护范围内举办文旅体活动，应当制订保护预案，
制定文件
-/
def check_d683bfa29475_26 : Rule := ⟨.formulate, "在剑门蜀道保护范围内举办文旅体活动，", "保护预案"⟩
theorem rule_d683bfa29475_26 (e : Evidence) :
    review check_d683bfa29475_26 e = .missing ↔ gap check_d683bfa29475_26 e :=
  gap_iff check_d683bfa29475_26 e
example : tests check_d683bfa29475_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第五条（节选）　市、县（区）人民政府应当将城市园林绿化工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_861956b7227f_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市园林绿化工作"⟩
theorem rule_861956b7227f_5 (e : Evidence) :
    review check_861956b7227f_5 e = .missing ↔ gap check_861956b7227f_5 e :=
  gap_iff check_861956b7227f_5 e
example : tests check_861956b7227f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第六条（节选）　市、县（区）人民政府应当将城市市容和环境卫生工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_76ff025e8a28_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市市容和环境卫生工作"⟩
theorem rule_76ff025e8a28_6 (e : Evidence) :
    review check_76ff025e8a28_6 e = .missing ↔ gap check_76ff025e8a28_6 e :=
  gap_iff check_76ff025e8a28_6 e
example : tests check_76ff025e8a28_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第二十六条（节选）　市、县（区）精神文明建设指导机构的办事机构及有关部门应当建立健全道德模范、最美人物、优秀志愿者等文明行为先进人物的推荐、评选、帮扶、礼遇等机制。
建立与健全事项
-/
def check_b4f5e94db980_26 : Rule := ⟨.both, "市、县（区）精神文明建设指导机构的办事机构及有关部门", "道德模范、最美人物、优秀志愿者等文明行为先进人物的推荐、评选、帮扶、礼遇等机制"⟩
theorem rule_b4f5e94db980_26 (e : Evidence) :
    review check_b4f5e94db980_26 e = .missing ↔ gap check_b4f5e94db980_26 e :=
  gap_iff check_b4f5e94db980_26 e
example : tests check_b4f5e94db980_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第二十八条（节选）　县（区）、乡镇（街道）、村（社区）应当建立文明劝导员和文明实践志愿服务队伍。
建立或设立事项
-/
def check_b4f5e94db980_28 : Rule := ⟨.establish, "县（区）、乡镇（街道）、村（社区）", "文明劝导员和文明实践志愿服务队伍"⟩
theorem rule_b4f5e94db980_28 (e : Evidence) :
    review check_b4f5e94db980_28 e = .missing ↔ gap check_b4f5e94db980_28 e :=
  gap_iff check_b4f5e94db980_28 e
example : tests check_b4f5e94db980_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第五条（节选）　市、县（区）人民政府是全面推进海绵城市建设的责任主体，应当将海绵城市建设纳入国民经济和社会发展规划及国土空间规划，
纳入或列入事项
-/
def check_f0810309e45a_5 : Rule := ⟨.includeIn "国民经济和社会发展规划及国土空间规划", "市、县（区）人民政府是全面推进海绵城市建设的责任主体，", "海绵城市建设"⟩
theorem rule_f0810309e45a_5 (e : Evidence) :
    review check_f0810309e45a_5 e = .missing ↔ gap check_f0810309e45a_5 e :=
  gap_iff check_f0810309e45a_5 e
example : tests check_f0810309e45a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二十五条（节选）　市、县（区）人民政府应当将海绵城市建设专项规划编制经费、市政公用海绵城市设施建设及运行维护费用纳入本级预算。
纳入或列入事项
-/
def check_f0810309e45a_25 : Rule := ⟨.includeIn "本级预算", "市、县（区）人民政府", "海绵城市建设专项规划编制经费、市政公用海绵城市设施建设及运行维护费用"⟩
theorem rule_f0810309e45a_25 (e : Evidence) :
    review check_f0810309e45a_25 e = .missing ↔ gap check_f0810309e45a_25 e :=
  gap_iff check_f0810309e45a_25 e
example : tests check_f0810309e45a_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第五条（节选）　市人民政府和苍溪县、剑阁县、青川县、利州区、昭化区人民政府应当将湖区生态环境和资源保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4ee2f5f66ba0_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府和苍溪县、剑阁县、青川县、利州区、昭化区人民政府", "湖区生态环境和资源保护"⟩
theorem rule_4ee2f5f66ba0_5 (e : Evidence) :
    review check_4ee2f5f66ba0_5 e = .missing ↔ gap check_4ee2f5f66ba0_5 e :=
  gap_iff check_4ee2f5f66ba0_5 e
example : tests check_4ee2f5f66ba0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第十九条（节选）　应当将湖区（风景名胜区）特色小镇、传统村落、文物古迹、历史建筑、红色文化遗址遗迹等人文景观资源列入保护范围，
纳入或列入事项
-/
def check_4ee2f5f66ba0_19 : Rule := ⟨.includeIn "保护范围", "", "湖区（风景名胜区）特色小镇、传统村落、文物古迹、历史建筑、红色文化遗址遗迹等人文景观资源"⟩
theorem rule_4ee2f5f66ba0_19 (e : Evidence) :
    review check_4ee2f5f66ba0_19 e = .missing ↔ gap check_4ee2f5f66ba0_19 e :=
  gap_iff check_4ee2f5f66ba0_19 e
example : tests check_4ee2f5f66ba0_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第二十五条（节选）　市人民政府应当建立船舶动力环保升级补偿机制，
建立或设立事项
-/
def check_4ee2f5f66ba0_25 : Rule := ⟨.establish, "市人民政府", "船舶动力环保升级补偿机制"⟩
theorem rule_4ee2f5f66ba0_25 (e : Evidence) :
    review check_4ee2f5f66ba0_25 e = .missing ↔ gap check_4ee2f5f66ba0_25 e :=
  gap_iff check_4ee2f5f66ba0_25 e
example : tests check_4ee2f5f66ba0_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第七条（节选）　市、县区人民政府应当将本行政区域内的红色革命遗址遗迹保护工作纳入本级国民经济和社会发展规划、国土空间规划。
纳入或列入事项
-/
def check_51abef99a56e_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、国土空间规划", "市、县区人民政府", "本行政区域内的红色革命遗址遗迹保护工作"⟩
theorem rule_51abef99a56e_7 (e : Evidence) :
    review check_51abef99a56e_7 e = .missing ↔ gap check_51abef99a56e_7 e :=
  gap_iff check_51abef99a56e_7 e
example : tests check_51abef99a56e_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第五条（节选）　市、县区人民政府负责本辖区内饮用水水源地保护和管理工作，应当将饮用水水源地保护纳入本级国民经济和社会发展规划、土地利用总体规划、城乡总体规划和水资源综合规划，
纳入或列入事项
-/
def check_8c227f46cd81_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、土地利用总体规划、城乡总体规划和水资源综合规划", "市、县区人民政府负责本辖区内饮用水水源地保护和管理工作，", "饮用水水源地保护"⟩
theorem rule_8c227f46cd81_5 (e : Evidence) :
    review check_8c227f46cd81_5 e = .missing ↔ gap check_8c227f46cd81_5 e :=
  gap_iff check_8c227f46cd81_5 e
example : tests check_8c227f46cd81_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
