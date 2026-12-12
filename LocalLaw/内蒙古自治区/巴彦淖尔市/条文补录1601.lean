import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第二十四条（节选）　市、旗县区人民政府林业草原主管部门应当建立流域鸟类及其他陆生野生动物科研监测和救护机制，
建立或设立事项
-/
def check_48e279dddc45_24 : Rule := ⟨.establish, "市、旗县区人民政府林业草原主管部门", "流域鸟类及其他陆生野生动物科研监测和救护机制"⟩
theorem rule_48e279dddc45_24 (e : Evidence) :
    review check_48e279dddc45_24 e = .missing ↔ gap check_48e279dddc45_24 e :=
  gap_iff check_48e279dddc45_24 e
example : tests check_48e279dddc45_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第二十八条（节选）　市人民政府水行政主管部门应当编制水中长期供求规划，
编制文件
-/
def check_48e279dddc45_28 : Rule := ⟨.compile, "市人民政府水行政主管部门", "水中长期供求规划"⟩
theorem rule_48e279dddc45_28 (e : Evidence) :
    review check_48e279dddc45_28 e = .missing ↔ gap check_48e279dddc45_28 e :=
  gap_iff check_48e279dddc45_28 e
example : tests check_48e279dddc45_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第五十一条（节选）　市、旗县区、苏木乡镇人民政府应当建立执法协调机制，
建立或设立事项
-/
def check_48e279dddc45_51 : Rule := ⟨.establish, "市、旗县区、苏木乡镇人民政府", "执法协调机制"⟩
theorem rule_48e279dddc45_51 (e : Evidence) :
    review check_48e279dddc45_51 e = .missing ↔ gap check_48e279dddc45_51 e :=
  gap_iff check_48e279dddc45_51 e
example : tests check_48e279dddc45_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第三十三条（节选）　市、旗县区人民政府应当建立环境污染、农药中毒、药害事故应急预案，
建立或设立事项
-/
def check_96e963d41a3b_33 : Rule := ⟨.establish, "市、旗县区人民政府", "环境污染、农药中毒、药害事故应急预案"⟩
theorem rule_96e963d41a3b_33 (e : Evidence) :
    review check_96e963d41a3b_33 e = .missing ↔ gap check_96e963d41a3b_33 e :=
  gap_iff check_96e963d41a3b_33 e
example : tests check_96e963d41a3b_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第十三条（节选）　市、旗县区人民政府应当建立城市公共汽电车客运运营成本核算以及补贴补偿机制，
建立或设立事项
-/
def check_b15b544c0e05_13 : Rule := ⟨.establish, "市、旗县区人民政府", "城市公共汽电车客运运营成本核算以及补贴补偿机制"⟩
theorem rule_b15b544c0e05_13 (e : Evidence) :
    review check_b15b544c0e05_13 e = .missing ↔ gap check_b15b544c0e05_13 e :=
  gap_iff check_b15b544c0e05_13 e
example : tests check_b15b544c0e05_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第四十一条（节选）　城市客运交通经营者应当建立卫星定位终端系统平台，
建立或设立事项
-/
def check_b15b544c0e05_41 : Rule := ⟨.establish, "城市客运交通经营者", "卫星定位终端系统平台"⟩
theorem rule_b15b544c0e05_41 (e : Evidence) :
    review check_b15b544c0e05_41 e = .missing ↔ gap check_b15b544c0e05_41 e :=
  gap_iff check_b15b544c0e05_41 e
example : tests check_b15b544c0e05_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第四条（节选）　市、旗县区人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_08783636acd4_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、旗县区人民政府", "市容和环境卫生事业"⟩
theorem rule_08783636acd4_4 (e : Evidence) :
    review check_08783636acd4_4 e = .missing ↔ gap check_08783636acd4_4 e :=
  gap_iff check_08783636acd4_4 e
example : tests check_08783636acd4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第十九条（节选）　旗县级以上人民政府应当建立灌区水利工程运行维护经费合理负担机制，
建立或设立事项
-/
def check_846b11b91c01_19 : Rule := ⟨.establish, "旗县级以上人民政府", "灌区水利工程运行维护经费合理负担机制"⟩
theorem rule_846b11b91c01_19 (e : Evidence) :
    review check_846b11b91c01_19 e = .missing ↔ gap check_846b11b91c01_19 e :=
  gap_iff check_846b11b91c01_19 e
example : tests check_846b11b91c01_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第六条（节选）　市、旗县区人民政府应当将阴山岩画保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_fdd9be111385_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、旗县区人民政府", "阴山岩画保护"⟩
theorem rule_fdd9be111385_6 (e : Evidence) :
    review check_fdd9be111385_6 e = .missing ↔ gap check_fdd9be111385_6 e :=
  gap_iff check_fdd9be111385_6 e
example : tests check_fdd9be111385_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第四条（节选）　市、旗县区人民政府负责本行政区域内饮用水水源保护工作，应当将饮用水水源保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_53f7e8d3f7b3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县区人民政府负责本行政区域内饮用水水源保护工作，", "饮用水水源保护工作"⟩
theorem rule_53f7e8d3f7b3_4 (e : Evidence) :
    review check_53f7e8d3f7b3_4 e = .missing ↔ gap check_53f7e8d3f7b3_4 e :=
  gap_iff check_53f7e8d3f7b3_4 e
example : tests check_53f7e8d3f7b3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十八条（节选）　饮用水供水单位应当建立值班巡查制度，
建立或设立事项
-/
def check_53f7e8d3f7b3_28 : Rule := ⟨.establish, "饮用水供水单位", "值班巡查制度"⟩
theorem rule_53f7e8d3f7b3_28 (e : Evidence) :
    review check_53f7e8d3f7b3_28 e = .missing ↔ gap check_53f7e8d3f7b3_28 e :=
  gap_iff check_53f7e8d3f7b3_28 e
example : tests check_53f7e8d3f7b3_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
