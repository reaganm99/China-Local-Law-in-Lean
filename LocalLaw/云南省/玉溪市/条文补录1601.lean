import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二十三条（节选）　县（市、区）人民政府应当建立健全农村生活垃圾收集、转运、处置体系。
建立与健全事项
-/
def check_2d4b794c1475_23 : Rule := ⟨.both, "县（市、区）人民政府", "农村生活垃圾收集、转运、处置体系"⟩
theorem rule_2d4b794c1475_23 (e : Evidence) :
    review check_2d4b794c1475_23 e = .missing ↔ gap check_2d4b794c1475_23 e :=
  gap_iff check_2d4b794c1475_23 e
example : tests check_2d4b794c1475_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第二十六条（节选）　实施市政基础设施更新改造的，应当完善道路网络，
健全或完善事项
-/
def check_bf961083adc0_26 : Rule := ⟨.improve, "实施市政基础设施更新改造的，", "道路网络"⟩
theorem rule_bf961083adc0_26 (e : Evidence) :
    review check_bf961083adc0_26 e = .missing ↔ gap check_bf961083adc0_26 e :=
  gap_iff check_bf961083adc0_26 e
example : tests check_bf961083adc0_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ebc49b155cab_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_ebc49b155cab_6 (e : Evidence) :
    review check_ebc49b155cab_6 e = .missing ↔ gap check_ebc49b155cab_6 e :=
  gap_iff check_ebc49b155cab_6 e
example : tests check_ebc49b155cab_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第二十七条（节选）　各窗口服务行业、单位应当将文明行为规范纳入职业规范要求和岗位培训内容，
纳入或列入事项
-/
def check_ebc49b155cab_27 : Rule := ⟨.includeIn "职业规范要求和岗位培训内容", "各窗口服务行业、单位", "文明行为规范"⟩
theorem rule_ebc49b155cab_27 (e : Evidence) :
    review check_ebc49b155cab_27 e = .missing ↔ gap check_ebc49b155cab_27 e :=
  gap_iff check_ebc49b155cab_27 e
example : tests check_ebc49b155cab_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当建立日常巡查制度，
建立或设立事项
-/
def check_ebc49b155cab_30 : Rule := ⟨.establish, "乡（镇）人民政府、街道办事处", "日常巡查制度"⟩
theorem rule_ebc49b155cab_30 (e : Evidence) :
    review check_ebc49b155cab_30 e = .missing ↔ gap check_ebc49b155cab_30 e :=
  gap_iff check_ebc49b155cab_30 e
example : tests check_ebc49b155cab_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
