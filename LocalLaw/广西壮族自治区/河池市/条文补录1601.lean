import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第二十六条（节选）　餐饮服务经营者和国家机关、企事业单位食堂等应当建立餐厨垃圾处置管理制度，
建立或设立事项
-/
def check_95c5dd905a4d_26 : Rule := ⟨.establish, "餐饮服务经营者和国家机关、企事业单位食堂等", "餐厨垃圾处置管理制度"⟩
theorem rule_95c5dd905a4d_26 (e : Evidence) :
    review check_95c5dd905a4d_26 e = .missing ↔ gap check_95c5dd905a4d_26 e :=
  gap_iff check_95c5dd905a4d_26 e
example : tests check_95c5dd905a4d_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第二十七条（节选）　市、城区人民政府应当将建筑垃圾综合利用项目列入科技发展规划和产业发展规划，
纳入或列入事项
-/
def check_409349986b61_27 : Rule := ⟨.includeIn "科技发展规划和产业发展规划", "市、城区人民政府", "建筑垃圾综合利用项目"⟩
theorem rule_409349986b61_27 (e : Evidence) :
    review check_409349986b61_27 e = .missing ↔ gap check_409349986b61_27 e :=
  gap_iff check_409349986b61_27 e
example : tests check_409349986b61_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第三十三条（节选）　市、城区人民政府应当建立执法协作机制，
建立或设立事项
-/
def check_409349986b61_33 : Rule := ⟨.establish, "市、城区人民政府", "执法协作机制"⟩
theorem rule_409349986b61_33 (e : Evidence) :
    review check_409349986b61_33 e = .missing ↔ gap check_409349986b61_33 e :=
  gap_iff check_409349986b61_33 e
example : tests check_409349986b61_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第五条（节选）　市、县（区）人民政府应当将天然优质饮用水资源保护纳入本地区国民经济和社会发展总体规划、国土空间规划、生态环境保护规划，
纳入或列入事项
-/
def check_74554da5cc20_5 : Rule := ⟨.includeIn "本地区国民经济和社会发展总体规划、国土空间规划、生态环境保护规划", "市、县（区）人民政府", "天然优质饮用水资源保护"⟩
theorem rule_74554da5cc20_5 (e : Evidence) :
    review check_74554da5cc20_5 e = .missing ↔ gap check_74554da5cc20_5 e :=
  gap_iff check_74554da5cc20_5 e
example : tests check_74554da5cc20_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第十三条（节选）　实行错时共享停车的，应当制定错时共享停车规则，
制定文件
-/
def check_73ed7a73f7ae_13 : Rule := ⟨.formulate, "实行错时共享停车的，", "错时共享停车规则"⟩
theorem rule_73ed7a73f7ae_13 (e : Evidence) :
    review check_73ed7a73f7ae_13 e = .missing ↔ gap check_73ed7a73f7ae_13 e :=
  gap_iff check_73ed7a73f7ae_13 e
example : tests check_73ed7a73f7ae_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第三条（节选）　市、县（区）人民政府应当建立健全目标管理责任制和工作协调机制，
建立与健全事项
-/
def check_fff945b99c09_3 : Rule := ⟨.both, "市、县（区）人民政府", "目标管理责任制和工作协调机制"⟩
theorem rule_fff945b99c09_3 (e : Evidence) :
    review check_fff945b99c09_3 e = .missing ↔ gap check_fff945b99c09_3 e :=
  gap_iff check_fff945b99c09_3 e
example : tests check_fff945b99c09_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第十五条（节选）　市、县（区）人民政府应当将红色文化遗址纳入全域旅游规划，
纳入或列入事项
-/
def check_53e49207fe77_15 : Rule := ⟨.includeIn "全域旅游规划", "市、县（区）人民政府", "红色文化遗址"⟩
theorem rule_53e49207fe77_15 (e : Evidence) :
    review check_53e49207fe77_15 e = .missing ↔ gap check_53e49207fe77_15 e :=
  gap_iff check_53e49207fe77_15 e
example : tests check_53e49207fe77_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十条（节选）　市、县（区）人民政府应当建立本级代表性项目名录，
建立或设立事项
-/
def check_7554250bfca3_10 : Rule := ⟨.establish, "市、县（区）人民政府", "本级代表性项目名录"⟩
theorem rule_7554250bfca3_10 (e : Evidence) :
    review check_7554250bfca3_10 e = .missing ↔ gap check_7554250bfca3_10 e :=
  gap_iff check_7554250bfca3_10 e
example : tests check_7554250bfca3_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
