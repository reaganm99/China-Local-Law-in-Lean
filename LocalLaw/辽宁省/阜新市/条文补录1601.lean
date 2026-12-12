import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第十三条（节选）　中介服务行业主管部门应当建立中介服务机构失信惩戒和竞争淘汰机制。
建立或设立事项
-/
def check_be9b4bb2d1ff_13 : Rule := ⟨.establish, "中介服务行业主管部门", "中介服务机构失信惩戒和竞争淘汰机制"⟩
theorem rule_be9b4bb2d1ff_13 (e : Evidence) :
    review check_be9b4bb2d1ff_13 e = .missing ↔ gap check_be9b4bb2d1ff_13 e :=
  gap_iff check_be9b4bb2d1ff_13 e
example : tests check_be9b4bb2d1ff_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第十四条（节选）　市、县人民政府应当完善生产要素供应市场化机制，
健全或完善事项
-/
def check_be9b4bb2d1ff_14 : Rule := ⟨.improve, "市、县人民政府", "生产要素供应市场化机制"⟩
theorem rule_be9b4bb2d1ff_14 (e : Evidence) :
    review check_be9b4bb2d1ff_14 e = .missing ↔ gap check_be9b4bb2d1ff_14 e :=
  gap_iff check_be9b4bb2d1ff_14 e
example : tests check_be9b4bb2d1ff_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第六条（节选）　市、县人民政府应当将农村垃圾治理工作纳入国民经济和社会发展规划和年度计划。
纳入或列入事项
-/
def check_d37c537ce573_6 : Rule := ⟨.includeIn "国民经济和社会发展规划和年度计划", "市、县人民政府", "农村垃圾治理工作"⟩
theorem rule_d37c537ce573_6 (e : Evidence) :
    review check_d37c537ce573_6 e = .missing ↔ gap check_d37c537ce573_6 e :=
  gap_iff check_d37c537ce573_6 e
example : tests check_d37c537ce573_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第八条（节选）　市、县教育行政主管部门应当将农村垃圾治理知识纳入地方课程内容，
纳入或列入事项
-/
def check_d37c537ce573_8 : Rule := ⟨.includeIn "地方课程内容", "市、县教育行政主管部门", "农村垃圾治理知识"⟩
theorem rule_d37c537ce573_8 (e : Evidence) :
    review check_d37c537ce573_8 e = .missing ↔ gap check_d37c537ce573_8 e :=
  gap_iff check_d37c537ce573_8 e
example : tests check_d37c537ce573_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第十八条（节选）　城乡结合部、人口密集的农村地区和其他有条件的地区，应当建立城乡一体的生活垃圾管理系统；
建立或设立事项
-/
def check_d37c537ce573_18 : Rule := ⟨.establish, "城乡结合部、人口密集的农村地区和其他有条件的地区，", "城乡一体的生活垃圾管理系统"⟩
theorem rule_d37c537ce573_18 (e : Evidence) :
    review check_d37c537ce573_18 e = .missing ↔ gap check_d37c537ce573_18 e :=
  gap_iff check_d37c537ce573_18 e
example : tests check_d37c537ce573_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第四条（节选）　市、县（含区，下同）人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7e4537d1923e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（含区，下同）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_7e4537d1923e_4 (e : Evidence) :
    review check_7e4537d1923e_4 e = .missing ↔ gap check_7e4537d1923e_4 e :=
  gap_iff check_7e4537d1923e_4 e
example : tests check_7e4537d1923e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第八条（节选）　市、县人民政府应当将查海文化遗址保护经费纳入本级财政预算。
纳入或列入事项
-/
def check_f1358fea9ff0_8 : Rule := ⟨.includeIn "本级财政预算", "市、县人民政府", "查海文化遗址保护经费"⟩
theorem rule_f1358fea9ff0_8 (e : Evidence) :
    review check_f1358fea9ff0_8 e = .missing ↔ gap check_f1358fea9ff0_8 e :=
  gap_iff check_f1358fea9ff0_8 e
example : tests check_f1358fea9ff0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第六条（节选）　市、县人民政府应当健全以气象灾害预警为先导的防灾减灾应急联动机制，
健全或完善事项
-/
def check_8191661c3847_6 : Rule := ⟨.improve, "市、县人民政府", "以气象灾害预警为先导的防灾减灾应急联动机制"⟩
theorem rule_8191661c3847_6 (e : Evidence) :
    review check_8191661c3847_6 e = .missing ↔ gap check_8191661c3847_6 e :=
  gap_iff check_8191661c3847_6 e
example : tests check_8191661c3847_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第四条（节选）　市、县人民政府应当建立清洁取暖促进工作协调机制，
建立或设立事项
-/
def check_272fcc10bcc2_4 : Rule := ⟨.establish, "市、县人民政府", "清洁取暖促进工作协调机制"⟩
theorem rule_272fcc10bcc2_4 (e : Evidence) :
    review check_272fcc10bcc2_4 e = .missing ↔ gap check_272fcc10bcc2_4 e :=
  gap_iff check_272fcc10bcc2_4 e
example : tests check_272fcc10bcc2_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第三十一条（节选）　市、细河流域县人民政府应当建立细河分段巡查保洁机制，
建立或设立事项
-/
def check_99b2301e1739_31 : Rule := ⟨.establish, "市、细河流域县人民政府", "细河分段巡查保洁机制"⟩
theorem rule_99b2301e1739_31 (e : Evidence) :
    review check_99b2301e1739_31 e = .missing ↔ gap check_99b2301e1739_31 e :=
  gap_iff check_99b2301e1739_31 e
example : tests check_99b2301e1739_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第二十二条（节选）　市、县人民政府应当编制林下经济发展规划，
编制文件
-/
def check_b8d03d69c54a_22 : Rule := ⟨.compile, "市、县人民政府", "林下经济发展规划"⟩
theorem rule_b8d03d69c54a_22 (e : Evidence) :
    review check_b8d03d69c54a_22 e = .missing ↔ gap check_b8d03d69c54a_22 e :=
  gap_iff check_b8d03d69c54a_22 e
example : tests check_b8d03d69c54a_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
